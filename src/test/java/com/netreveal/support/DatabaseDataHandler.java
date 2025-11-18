package com.netreveal.support;

import com.netreveal.support.pages.AlertCheckEntry;
import com.netreveal.support.pages.User;
import com.netreveal.support.helperRecords.*;
import com.opencsv.CSVReader;
import com.opencsv.exceptions.CsvValidationException;
import com.util.Config;
import jline.internal.Log;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.testng.Assert;

import java.io.*;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class DatabaseDataHandler {
    private static final Logger logger = LogManager.getLogger();

    public ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private Utils utils = new Utils();
    private NetRevealDatabase netRevealDatabase = NetRevealDatabase.getInstance();
    private SimpleSupport simpleSupport;
    private static DatabaseDataHandler instance;
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private HashSet<Orgunit> orgunits;


    public static DatabaseDataHandler getInstance() {
        if (instance == null) {
            instance = new DatabaseDataHandler();
        }
        return instance;
    }

    public String executeSelectStatementAndGetSpecificColumnFirstValue(String query, String col) {
        netRevealDatabase.loadQueryResultSet(query);
        return netRevealDatabase.getSingleColumnValuesFromResultSet(col).get(0);
    }

    public boolean isListImportedWithErrors(String listName) {
        String queryForError = String.format("select\n"
                + "=case when count(1) <> '0' then 'True' else 'False' end as ERROR\n"
                + "from list_definition\n"
                + "where list_definition_name = '%s'\n"
                + "and import_state <> '-5'", listName);
        return Boolean.parseBoolean(executeSelectStatementAndGetSpecificColumnFirstValue(queryForError, "ERROR"));
    }

    public boolean isListImportedLately(String listName) {
        String queryImported = String.format("select\n"
                + "case when count(1) <> '0' then 'True' else 'False' end as IS_IMPORTED\n"
                + "from list_definition\n"
                + "where list_definition_name = '%s'\n"
                + "and import_start_timestamp > current_timestamp - 0.15\n"
                + "and import_completed_timestamp > import_start_timestamp", listName);
        return Boolean.parseBoolean(executeSelectStatementAndGetSpecificColumnFirstValue(queryImported, "IS_IMPORTED"));
    }

    private TestDataHandler getTestDataHandler() {
        return TestDataHandler.getInstance();
    }

    public void storeAllUsersData() {
        netRevealDatabase.loadQueryResultSet("select * from USERS");

        ArrayList<String> loginList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "login");
        ArrayList<String> userDbIdList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "id");
        ArrayList<String> userFirstNameList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "first_name");
        ArrayList<String> userLastNameList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "last_name");
        List<User> usersList = new ArrayList<>();
        for (int i = 0; i < userDbIdList.size(); i++) {
            usersList.add(new User(loginList.get(i), userFirstNameList.get(i),
                    userLastNameList.get(i), userDbIdList.get(i)));
        }
        scenarioDataContainer.putUsers(usersList);
    }

    //AML
    public int getNumberOfAmlOrchProcessesAfterStartingAmlOperation(String processName, String notes) {
        int amlorchJobId = Integer.parseInt(executeSelectStatementAndGetSpecificColumnFirstValue(
                String.format("select amlorch_job_id from metro_amloperations where operation_type = '%s' "
                                + "and to_char(begin_timestamp, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s' "
                                + "and operation_notes = '%s' and to_char(processing_date, 'yyyyMMdd') = '%s'",
                        processName, getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries(),
                        notes, scenarioDataContainer.getValue("CURRENTDAY")), "amlorch_job_id"));
        String condition = String.format("id = %d", amlorchJobId);
        return getNumberOfRowsInTable("amlorch_job_run", condition);
    }

    //AML
    public int getNumberOfAmlOrchProcessesAfterStartingAmlOperationWithoutProcessingDate(String processName,
                                                                                         String notes) {
        int amlorchJobId = Integer.parseInt(executeSelectStatementAndGetSpecificColumnFirstValue(
                String.format("select amlorch_job_id from metro_amloperations where operation_type = '%s' "
                                + "and to_char(begin_timestamp, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s' "
                                + "and operation_notes = '%s'",
                        processName, getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries(),
                        notes), "amlorch_job_id"));
        String condition = String.format("id = %d", amlorchJobId);
        return getNumberOfRowsInTable("amlorch_job_run", condition);
    }

    //AML
    public int getNumberOfRowsFromAmlOrchJobTableForProcessNameAndEndofday(String processName) {
        String date = "%" + scenarioDataContainer.getValue("CURRENTDAY") + "%";
        String condition = String.format("process_name = '%s' and to_char(CREATED_TIMESTAMP, "
                + "'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s' and TO_CHAR(start_date, 'yyyyMMdd') LIKE '%s'",
                processName, getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries(), date);
        return getNumberOfRowsInTable("amlorch_job_run", condition);
    }

    //AML
    public int getNumberOfRowsFromAmlOrchJobTableForProcessNameAndDate(String processName, String date) {
        String condition = String.format("process_name = '%s' and to_char(CREATED_TIMESTAMP, "
                        + "'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s' and TO_CHAR(start_date, 'yyyyMMdd') LIKE '%s'",
                processName, getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries(), date);
        return getNumberOfRowsInTable("amlorch_job_run", condition);
    }

    //AML
    public String getStatusOfProceededAmlOperationWithProcessNameDateAndNotes(String processName, String notes) {
        int amlorchJobId = Integer.parseInt(executeSelectStatementAndGetSpecificColumnFirstValue(
                String.format("select amlorch_job_id from metro_amloperations where operation_type = '%s'\n"
                                + "and to_char(begin_timestamp, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s'\n"
                                + "and operation_notes = '%s' and to_char(processing_date, 'yyyyMMdd') = '%s'",
                        processName, getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries(), notes,
                        scenarioDataContainer.getValue("CURRENTDAY")), "amlorch_job_id"));
        String query = String.format("select status from amlorch_job_run where id = %d", amlorchJobId);
        return executeSelectStatementAndGetSpecificColumnFirstValue(query, "status");
    }

    //CDD
    public int getNumberOfRowsFromMetroCddAdjudicationTableWithGivenData(String custId, String metroMessageId,
                                                                         String sentFlag) {
        String sentOnCondition = sentFlag.equals("Y") ? "and to_char(sent_on, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '"
                + getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries() + "'" : "and sent_on is null";
        String condition = String.format("customer_id = '%s' and metro_message_id = '%s' "
                + "and to_char(created_at, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s' and sent_flag = '%s'", custId,
                metroMessageId, getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries(), sentFlag) + sentOnCondition;
        return getNumberOfRowsInTable("metro_cdd_adjudication_message_log", condition);
    }

    //AML
    public String getStatusOfProceededAmlOperationWithProcessNameDateAndNotesWithoutProcessingDate(String processName,
                                                                                                   String notes) {
        int amlorchJobId = Integer.parseInt(executeSelectStatementAndGetSpecificColumnFirstValue(
                String.format("select amlorch_job_id from metro_amloperations where operation_type = '%s'\n"
                                + "and to_char(begin_timestamp, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s'\n"
                                + "and operation_notes = '%s'",
                        processName, getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries(), notes),
                "amlorch_job_id"));
        String query = String.format("select status from amlorch_job_run where id = %d", amlorchJobId);
        return executeSelectStatementAndGetSpecificColumnFirstValue(query, "status");
    }

    public String getStatusOfAmlOrchWithProcessNameAndEndofday(String processName) {
        String date = "%" + scenarioDataContainer.getValue("CURRENTDAY") + "%";
        String query = String.format("select status from amlorch_job_run where process_name = '%s'\n"
                + "and to_char(created_timestamp, 'yyyy-MM-dd HH:mm:ss.SSS') like '%s'\n"
                + "and to_char(start_date, 'yyyyMMdd') LIKE '%s'", processName,
                getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries(), date);
        return executeSelectStatementAndGetSpecificColumnFirstValue(query, "status");
    }

    public String getStatusOfAmlOrchWithProcessNameAndDate(String processName, String date) {
        String query = String.format("select status from amlorch_job_run where process_name = '%s'\n"
                        + "and to_char(created_timestamp, 'yyyy-MM-dd HH:mm:ss.SSS') like '%s'\n"
                        + "and to_char(start_date, 'yyyyMMdd') LIKE '%s'", processName,
                getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries(), date);
        return executeSelectStatementAndGetSpecificColumnFirstValue(query, "status");
    }

    public String getParamValueFromAcqGroupRunParamForGroupName(String groupName) {
        return executeSelectStatementAndGetSpecificColumnFirstValue(String.format("select param_value from "
                        + "acq_batch_group_run_param where batch_group_name = '%s'", groupName), "param_value");
    }

    public int getNumberOfCalendarSignalsWithNameForTheCurrentDay(String calendarSignalName) {
        return getNumberOfRowsInTable("calendar_signal", String.format("business_day = '%s' "
                        + "AND signal_group_name = '%s'",
                scenarioDataContainer.getValue("CURRENTDAY"), calendarSignalName));
    }

    public String getEndofdayFromCalendarSignal() {
        return executeSelectStatementAndGetSpecificColumnFirstValue("select endofday from calendar_state",
                "endofday");
    }

    public String getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries() {
        String currentDateQuery = "SELECT CURRENT_DATE";
        return "%" + executeSelectStatementAndGetSpecificColumnFirstValue(currentDateQuery,
                "current_date") + "%";
    }

    //AML
    public int getNumberOfSmbdDetections() {
        String condition = String.format("TO_CHAR(DETECTION_TIMESTAMP, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s'",
                getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries());
        return getNumberOfRowsInTable("SMBD_DETECTION", condition);
    }

    //AML
    public int getNumberOfAmlAlerts() {
        String alertIdentifier = "A%";
        String condition = String.format("TO_CHAR(ww_creation_timestamp, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s' "
                        + "AND alert_identifier LIKE '%s' AND source_system = 'SM'",
                getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries(), alertIdentifier);
        return getNumberOfRowsInTable("alert_header", condition);
    }

    //AML
    public void storeNumberOfSmbdDetectionsInContainer() {
        String condition = String.format("TO_CHAR(DETECTION_TIMESTAMP, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s'",
                getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries());
        scenarioDataContainer.putValue("numberOfDetections", String.valueOf(getNumberOfRowsInTable(
                "SMBD_DETECTION", condition)));
    }

    //AML
    public void storeNumberOfAmlAlertsInContainer() {
        String alertIdentifier = "A%";
        String condition = String.format("TO_CHAR(ww_creation_timestamp, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s' "
                        + "AND alert_identifier LIKE '%s' AND source_system = 'SM'",
                getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries(), alertIdentifier);
        scenarioDataContainer.putValue("numberOfAmlAlerts", String.valueOf(getNumberOfRowsInTable(
                "alert_header", condition)));
    }

    public int getNumberUndeletedCalendarSignals() {
        return getNumberOfRowsInTable("CALENDAR_SIGNAL", "DELETED='N'");
    }

    //CDD
    public void getHighScoreForRiskAndOrgUnitRiskModelCurrentlyInProduction(String risk, String orgUnit) {
        String query = String.format("SELECT HIGH_SCORE FROM RISK_LEVEL WHERE RISK_LEVEL='%s' \n"
                + "AND ORGUNIT_ID=(\n"
                + "SELECT ID FROM ORGANIZATION_UNITS WHERE NAME='%s')\n"
                + "AND RISK_MODEL_ID=(\n"
                + "SELECT ID FROM RISK_MODEL WHERE CURRENT_PRODUCTION=1\n"
                + ")", risk, orgUnit);
        scenarioDataContainer.putValue("highScore", executeSelectStatementAndGetSpecificColumnFirstValue(
                query, "high_score"));
    }

    public void storeExampleWlmAlertsData() {
        netRevealDatabase.loadQueryResultSet("with mrcte as(\n"
                + "select * from (\n"
                + "select count(distinct ar.REASON_RAISED_ON_REF_ID) as wl_counts\n"
                + ",ar.ALERT_KEY\n"
                + "from alert_reasons ar\n"
                + "group by ar.alert_key)arcte\n"
                + "where arcte.wl_counts > 0\n"
                + ")\n"
                + "select "
                + "mrcte.*\n"
                + ",ah.alert_identifier\n"
                + ",ws.name as alert_status\n"
                + "from mrcte\n"
                + "join alert_header ah on mrcte.alert_key = ah.alerT_key\n"
                + "join workflow_statuses ws on ws.id = ah.ww_status_id\n"
                + "where ww_domain_code = 'WLM_PEP' limit 5000");

        ArrayList<String> numberOfMatchesList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "wl_counts");
        ArrayList<String> statusesList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "alert_status");
        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "alert_identifier");
        List<AlertCheckEntry> alertCheckEntryList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertCheckEntryList.add(new AlertCheckEntry(alertIdList.get(i), statusesList.get(i),
                    numberOfMatchesList.get(i)));
        }
        scenarioDataContainer.putAlertCheckEntries(alertCheckEntryList);
    }

    public LinkedHashMap<String, String> getMapOfCountryCodesAndNamesFromDb() {
        String query = "SELECT \n"
                + "  c.country_code as country_code,\n"
                + "  c.country_name as country_name\n"
                + "FROM country c\n";
        netRevealDatabase.loadQueryResultSet(query);

        ArrayList<String> countryCodeList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "country_code");
        ArrayList<String> countryNameList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "country_name");

        LinkedHashMap<String, String> countryCodesAndNamesMap = new LinkedHashMap<>();
        for (int i = 0; i < countryCodeList.size(); i++) {
            countryCodesAndNamesMap.put(countryCodeList.get(i), countryNameList.get(i));
        }
        return countryCodesAndNamesMap;
    }

    public void getAndStoreWlmAlertIdThatMeetsConditions(List<Map<String, String>> listOfFieldMaps) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setPhantomAlert(listOfFieldMaps);
        AlertCheckEntry phantomAlertCheckEntry = simpleSupport.getPhantomAlert();

        String withs = "";
        withs = phantomAlertCheckEntry.getActionNotInAuditLog() != null ? withs
                + ", alerts_with_action_in_audit_log as(\n"
                + "        select ah.alert_key from alert_header ah\n"
                + "        join workflow_action_log wal on wal.entity_key = ah.alert_key\n"
                + "        join workflow_actions wa on wa.id = wal.workflow_action_id\n"
                + "        where ww_domain_code = 'WLM_PEP'\n"
                + "        and wal.entity_name = 'WL AlertCheckEntry'\n"
                + "        and wa.name like '%ZIC%" + phantomAlertCheckEntry.getActionNotInAuditLog() + "%'\n"
                + "        )\n" : withs;

        String joins = "";
        joins = phantomAlertCheckEntry.getActionInAuditLog() != null ? joins
                + "join workflow_action_log wal on wal.entity_key = ah.alert_key\n"
                + "join workflow_actions wa on wa.id = wal.workflow_action_id\n" : joins;

        String conditions = "";
        conditions = phantomAlertCheckEntry.getAlertId() != null ? conditions + " and alert_identifier = '"
                + phantomAlertCheckEntry.getAlertId() + "'\n" : conditions;
        conditions = phantomAlertCheckEntry.getStatus() != null ? conditions + " and ws.name = '"
                + phantomAlertCheckEntry.getStatus() + "'\n" : conditions;
        conditions = phantomAlertCheckEntry.getNumberOfMatches() != null ? conditions + " and wl_counts = "
                + phantomAlertCheckEntry.getNumberOfMatches() + "\n" : conditions;
        conditions = phantomAlertCheckEntry.getActionInAuditLog() != null ? conditions
                + "and wal.entity_name = 'WL AlertCheckEntry'\n"
                + "and wa.name like '%ZIC%" + phantomAlertCheckEntry.getActionInAuditLog() + "%'\n" : conditions;
        conditions = phantomAlertCheckEntry.getActionNotInAuditLog() != null ? conditions + "and ah.alert_key not in "
                + "(select alert_key from alerts_with_action_in_audit_log)\n" : conditions;

        String query = "with mrcte as(\n"
                + "select * from (\n"
                + "select count(distinct ar.REASON_RAISED_ON_REF_ID) as wl_counts\n"
                + ",ar.ALERT_KEY\n"
                + "from alert_reasons ar\n"
                + "group by ar.alert_key)arcte\n"
                + "where arcte.wl_counts > 0\n"
                + ")\n"
                + withs
                + "select "
                + "mrcte.*\n"
                + ",ah.alert_identifier\n"
                + ",ws.name as alert_status\n"
                + "from mrcte\n"
                + "join alert_header ah on mrcte.alert_key = ah.alert_key\n"
                + "join workflow_statuses ws on ws.id = ah.ww_status_id\n"
                + joins
                + "where ww_domain_code = 'WLM_PEP'\n"
                + conditions
                + "limit 1\n";
        netRevealDatabase.loadQueryResultSet(query);
        scenarioDataContainer.putValue("justUsedSqlQuery", query);
        ArrayList<String> numberOfMatchesList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "wl_counts");
        ArrayList<String> statusesList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "alert_status");
        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "alert_identifier");
        List<AlertCheckEntry> alertCheckEntryList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertCheckEntryList.add(new AlertCheckEntry(alertIdList.get(i), statusesList.get(i),
                    numberOfMatchesList.get(i)));
        }

        String alertId = alertCheckEntryList.size() > 0 ? alertCheckEntryList.get(0).getAlertId() : "ALERT NOT FOUND";
        logger.info("--- ALERT ID THAT WAS FOUND: " + alertId + " ----");
        scenarioDataContainer.putValue("alertId", alertId);
    }

    public void getFromDbAndStoreAlertsFromAtTransactionGroupIdList(List<String> aTTransactionGroupIdList) {

        String inCondition = null;

        for (String atTransactionGroupId : aTTransactionGroupIdList) {
            atTransactionGroupId = atTransactionGroupId.equals("") ? "0" : atTransactionGroupId;
            inCondition = inCondition == null ? "'" + atTransactionGroupId + "'" : inCondition + ",'"
                    + atTransactionGroupId + "'";
        }
        String query = "SELECT \n"
                + "  AH.alert_identifier as alert_id,\n"
                + "  AR.reason_score as match_score,\n"
                + "  AH.subject_name as subject_name,\n"
                + "  AH.subject_source_ref_id as subject_id,\n"
                + "  AR.reason_raised_on_list_name as list_name,\n"
                + "  AR.reason_group AS check_name,\n"
                + "  ARC.context as all_match_data,\n"
                + "  AH.source_system as source_system,\n"
                + "  AR.reason_raised_on_ref_id as watchlist_index,\n"
                + "  AR.reason_check_reason as match_reason\n"
                + "FROM alert_reasons AR\n"
                + "JOIN alert_reason_context ARC ON AR.alert_reason_key = ARC.alert_reason_key\n"
                + "JOIN alert_header AH on AR.alert_key=AH.alert_key\n"
                + "where AH.at_transaction_group_id in (" + inCondition + ")";
        netRevealDatabase.loadQueryResultSet(query);
        scenarioDataContainer.putValue("justUsedSqlQuery", query);
        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "alert_id");
        ArrayList<String> autoTestId = utils.generateNumberList(1, alertIdList.size());
        ArrayList<String> matchScoreList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "match_score");
        ArrayList<String> subjectNameList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "subject_name");
        ArrayList<String> subjectIdList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "subject_id");
        ArrayList<String> listNameList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "list_name");
        ArrayList<String> checkNameList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "check_name");
        ArrayList<String> allMatchDataList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "all_match_data");
        ArrayList<String> sourceSystemDataList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "source_system");
        ArrayList<String> watchlistIndexList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "watchlist_index");
        ArrayList<String> matchReasonList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "match_reason");

        List<AlertCheckEntry> alertCheckEntryList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertCheckEntryList.add(new AlertCheckEntry(alertIdList.get(i),
                    autoTestId.get(i),
                    matchScoreList.get(i),
                    subjectNameList.get(i),
                    subjectIdList.get(i),
                    listNameList.get(i),
                    checkNameList.get(i),
                    allMatchDataList.get(i),
                    sourceSystemDataList.get(i),
                    watchlistIndexList.get(i),
                    matchReasonList.get(i)
            ));
        }
        scenarioDataContainer.putAlertCheckEntries(alertCheckEntryList);
    }

    public String getAndStoreCurrentTimeFromDb() {
        String queries = "set time zone 'Etc/UTC';SELECT LOCALTIMESTAMP";
        netRevealDatabase.executeQueriesAndLoadLastResultSet(queries);
        String currentDbTime = netRevealDatabase.getSingleColumnValuesFromResultSet("localtimestamp").get(0);
        currentDbTime = utils.getDateFormatted(currentDbTime, "yyyy-MM-dd HH:mm", "yyyy-MM-dd HH:mm");
        scenarioDataContainer.putValue("currentDbTime", currentDbTime);
        return currentDbTime;
    }

    public void iCheckAndStoreCurrentDayDateInDb() {
        String query = "select CURRENTDAY from calendar_state";
        String currentDay = executeSelectStatementAndGetSpecificColumnFirstValue(query, "CURRENTDAY");
        logger.info("CURRENTDAY: " + currentDay);
        scenarioDataContainer.putValue("CURRENTDAY", currentDay);
    }

    public void  iAmGettingLogMessageArgsForRunningRuleWithNameForToday(String ruleName) {
        String query = "SELECT LOG_MESSAGE_ARGS FROM WF_QUEUE_RULE_AUDIT_LOG\n"
                + "WHERE TO_CHAR(LOG_TIMESTAMP, 'yyyy-MM-dd HH:mm:ss.SSS') "
                + "LIKE '" + getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries() + "'\n"
                + "AND OBJECT_ID=(SELECT ID FROM WF_RULE WHERE NAME = '" + ruleName + "')"
                + "ORDER BY LOG_TIMESTAMP DESC";
        scenarioDataContainer.putValue("logMessageArgs", executeSelectStatementAndGetSpecificColumnFirstValue(query,
                "log_message_args"));
    }

    //CDD
    public void getRiskModelCurrentlyInProduction() {
        String query = "SELECT ID FROM RISK_MODEL WHERE CURRENT_PRODUCTION = 1";
        scenarioDataContainer.putValue("riskModelCurrentlyInProduction", String.valueOf(
                executeSelectStatementAndGetSpecificColumnFirstValue(query, "id")));
    }

    //CDD
    public void getCddConfigurationCurrentlyInProduction() {
        String query = "SELECT ID FROM SCENARIO_MODEL WHERE CURRENT_PRODUCTION = 1 AND APPLICATION_DOMAIN_ID = "
                + "(SELECT ID FROM apps.domains WHERE NAME = 'CDD - Customer Acceptance')\n";
        scenarioDataContainer.putValue("cddConfCurrentlyInProdNum", String.valueOf(
                executeSelectStatementAndGetSpecificColumnFirstValue(query, "id")));
    }

    //WLM
    public int checkIfGivenDataSourceCheckExistInDbAndItIsActive(String checkName) {
        return getNumberOfRowsInTable("CHECK_DEFINITION", String.format("IS_DELETED=0 AND ACTIVE = -2"
                + " AND CHECK_NAME = '%s'", checkName));
    }

    public void getFromDbAndStoreAlertsDataGeneratedInBatchProcessAfterDate(List<String> subjectIdSourceList,
                                                                            String alertsGenerationDate,
                                                                            String fullOrDelta) {
        logger.info("I assume that alerts were generated after: " + alertsGenerationDate);
        String inCondition = null;
        fullOrDelta = fullOrDelta.equals("full") ? "fullsubject" : "deltasubject";
        for (String subjectId : subjectIdSourceList) {
            inCondition = inCondition == null ? "'" + subjectId + "'" : inCondition + ",'"
                    + subjectId + "'";
        }
        String query = "SELECT \n"
                + "  AH.alert_identifier as alert_id,\n"
                + "  AR.reason_score as match_score,\n"
                + "  AH.subject_name as subject_name,\n"
                + "  AH.subject_id as subject_id,\n"
                + "  AR.reason_raised_on_list_name as list_name,\n"
                + "  AR.reason_group AS check_name,\n"
                + "  ARC.context as all_match_data,\n"
                + "  AH.source_system as source_system,\n"
                + "  AR.reason_raised_on_ref_id as watchlist_index,\n"
                + "  AR.reason_check_reason as match_reason\n"
                + "FROM alert_reasons AR\n"
                + "JOIN alert_reason_context ARC ON AR.alert_reason_key = ARC.alert_reason_key\n"
                + "JOIN alert_header AH on AR.alert_key=AH.alert_key\n"
                + "where AH.subject_id in (" + inCondition + ")\n"
                + "and source_system = 'WLM BATCH'\n"
                + "and lower(ah.batch_name) not like '%batchwatch%'\n"
                + "and lower(ah.batch_name) like '%" + fullOrDelta + "%'\n"
                + "and to_char(ww_creation_timestamp, 'YYYY-MM-DD HH24:MI:SS') >= '" + alertsGenerationDate + "'";
        netRevealDatabase.loadQueryResultSet(query);
        scenarioDataContainer.putValue("justUsedSqlQuery", query);

        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "alert_id");
        ArrayList<String> autoTestId = utils.generateNumberList(1, alertIdList.size());
        ArrayList<String> matchScoreList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "match_score");
        ArrayList<String> subjectNameList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "subject_name");
        ArrayList<String> subjectIdList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "subject_id");
        ArrayList<String> listNameList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "list_name");
        ArrayList<String> checkNameList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "check_name");
        ArrayList<String> allMatchDataList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "all_match_data");
        ArrayList<String> sourceSystemDataList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "source_system");
        ArrayList<String> watchlistIndexList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "watchlist_index");
        ArrayList<String> matchReasonList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "match_reason");

        List<AlertCheckEntry> alertCheckEntryList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertCheckEntryList.add(new AlertCheckEntry(alertIdList.get(i),
                    autoTestId.get(i),
                    matchScoreList.get(i),
                    subjectNameList.get(i),
                    subjectIdList.get(i),
                    listNameList.get(i),
                    checkNameList.get(i),
                    allMatchDataList.get(i),
                    sourceSystemDataList.get(i),
                    watchlistIndexList.get(i),
                    matchReasonList.get(i)
            ));
        }
        scenarioDataContainer.putAlertCheckEntries(alertCheckEntryList);
    }

    public int getNumberOfRowsInTable(String tableName, String condition) {
        String query = String.format("SELECT COUNT(*) FROM %s WHERE %s", tableName, condition);
        return Integer.parseInt(executeSelectStatementAndGetSpecificColumnFirstValue(query, "count"));
    }

    public void getFromDbAndStoreAlertsDataGeneratedInBatchwatchProcessAfterDate(List<String> subjectIdSourceList,
                                                                                 String alertsGenerationDate) {
        logger.info("I assume that alerts were generated after: " + alertsGenerationDate);
        String inCondition = null;

        for (String subjectId : subjectIdSourceList) {
            inCondition = inCondition == null ? "'" + subjectId + "'" : inCondition + ",'"
                    + subjectId + "'";
        }
        String query = "SELECT \n"
                + "  AH.alert_identifier as alert_id,\n"
                + "  AR.reason_score as match_score,\n"
                + "  AH.subject_name as subject_name,\n"
                + "  AH.subject_id as subject_id,\n"
                + "  AR.reason_raised_on_list_name as list_name,\n"
                + "  AR.reason_group AS check_name,\n"
                + "  ARC.context as all_match_data,\n"
                + "  AH.source_system as source_system,\n"
                + "  AR.reason_raised_on_ref_id as watchlist_index,\n"
                + "  AR.reason_check_reason as match_reason\n"
                + "FROM alert_reasons AR\n"
                + "JOIN alert_reason_context ARC ON AR.alert_reason_key = ARC.alert_reason_key\n"
                + "JOIN alert_header AH on AR.alert_key=AH.alert_key\n"
                + "where AH.subject_id in (" + inCondition + ")\n"
                + "and source_system = 'WLM BATCH'\n"
                + "and lower(ah.batch_name) like '%batchwatch%'\n"
                + "and to_char(ww_creation_timestamp, 'YYYY-MM-DD HH24:MI:SS') >= '" + alertsGenerationDate + "'";
        netRevealDatabase.loadQueryResultSet(query);
        scenarioDataContainer.putValue("justUsedSqlQuery", query);

        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "alert_id");
        ArrayList<String> autoTestId = utils.generateNumberList(1, alertIdList.size());
        ArrayList<String> matchScoreList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "match_score");
        ArrayList<String> subjectNameList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "subject_name");
        ArrayList<String> subjectIdList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "subject_id");
        ArrayList<String> listNameList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "list_name");
        ArrayList<String> checkNameList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "check_name");
        ArrayList<String> allMatchDataList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "all_match_data");
        ArrayList<String> sourceSystemDataList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "source_system");
        ArrayList<String> watchlistIndexList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "watchlist_index");
        ArrayList<String> matchReasonList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "match_reason");

        List<AlertCheckEntry> alertCheckEntryList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertCheckEntryList.add(new AlertCheckEntry(alertIdList.get(i),
                    autoTestId.get(i),
                    matchScoreList.get(i),
                    subjectNameList.get(i),
                    subjectIdList.get(i),
                    listNameList.get(i),
                    checkNameList.get(i),
                    allMatchDataList.get(i),
                    sourceSystemDataList.get(i),
                    watchlistIndexList.get(i),
                    matchReasonList.get(i)
            ));
        }
        scenarioDataContainer.putAlertCheckEntries(alertCheckEntryList);
    }

    public void changeZurichOrgUnitFlags() {
        String query = getTestDataHandler().readLocalFile("./testFiles/sqlQueries/zic_orgunits_flags.txt");
        netRevealDatabase.loadQueryResultSet(query);
    }

    public String getDateTimeOfLastQaBuild() {
        String query = "select max(last_updated_timestamp) from applications";
        return executeSelectStatementAndGetSpecificColumnFirstValue(query, "max");
    }

    public String getCurrentlyUsedWlmModelId() {
        String query = "select id from wlm_model wm \n"
                + "where wm.status = '-4'";
        return executeSelectStatementAndGetSpecificColumnFirstValue(query, "id");
    }

    public String getLastDateTimeWorldcheckWatchlistWasPut() {
        String query = "select wlr.import_completed_timestamp \n"
                + "from wlm_list_report wlr \n"
                + "where wlr.list_name = 'WORLDCHECK'\n"
                + "order by wlr.import_completed_timestamp desc";
        return executeSelectStatementAndGetSpecificColumnFirstValue(query, "wlr.import_completed_timestamp");
    }

    public boolean isExampleZurichOrgUnitFlagSetToYes() {
        netRevealDatabase.loadQueryResultSet("select \n"
                + "SANC_FLAG from ZIC_ORGUNITS_FLAGS\n"
                + "WHERE ORGUNIT_CODE IN\n"
                + "      (\n"
                + "          SELECT ouc.ORGUNIT_CODE\n"
                + "            FROM ORGANIZATION_UNITS ouc\n"
                + "            JOIN ORGANIZATION_LINKS ol ON ol.CHILD_ID=ouc.ID\n"
                + "            JOIN ORGANIZATION_UNITS oup ON oup.ID=ol.PARENT_ID\n"
                + "           WHERE oup.ORGUNIT_CODE='ITA'\n"
                + "      )\n"
                + "limit 1; ");
        return netRevealDatabase.getSingleColumnValuesFromResultSet("SANC_FLAG").get(0).equals("Y");
    }

    public List<String> getListOfCustomersThatExistInDb(List<String> customerIdsToFindInDb) {
        StringBuilder idQueryCondition = new StringBuilder("(");
        for (String customerId : customerIdsToFindInDb) {
            idQueryCondition.append("'").append(customerId).append("',");
        }
        idQueryCondition.replace(idQueryCondition.lastIndexOf(","), idQueryCondition.lastIndexOf(",") + 1, "")
                .append(")");
        String query = "select c.CUSTOMER_SOURCE_REF_ID from CUSTOMERS c "
                + "\n where c.customer_source_ref_id in " + idQueryCondition;
        logger.info("I get CUSTOMERS ids from DB using the query:\n" + query);
        netRevealDatabase.loadQueryResultSet(query);
        List<String> customerIdsFoundInDb
                = netRevealDatabase.getSingleColumnValuesFromResultSet("customer_source_ref_id");
        if (customerIdsFoundInDb.size() == 0) {
            String message = "getListOfCustomersThatExistInDb() -> List of CUSTOMER Ids from DB is empty.";
            logger.warn(message);
            scenarioDataContainer.appendToTestFinalMessage(message);
        }
        return customerIdsFoundInDb;
    }

    public boolean doExpectedCustomersExistInDb(List<String> customerIdsToFindInDb) {
        List<String> customerIdsFoundInDb = getListOfCustomersThatExistInDb(customerIdsToFindInDb);
        boolean areListsEqual = utils.compareListsAndShowDifferences(customerIdsToFindInDb, customerIdsFoundInDb);
        int attempts = 500;
        String message = "";
        while (!areListsEqual && attempts > 0) {
            utils.waitFor("1");
            customerIdsFoundInDb = getListOfCustomersThatExistInDb(customerIdsToFindInDb);
            areListsEqual = utils.compareListsAndShowDifferences(customerIdsToFindInDb, customerIdsFoundInDb);
            if (!areListsEqual) {
                message = "Waiting to find expected CUSTOMERs entries in DB. " + --attempts
                        + " attempts left.";
                logger.info(message);
            }
        }
        if (attempts > 0) {
            message += "Expected CUSTOMER entries exist in DB.";
            logger.info(message);
        } else {
            message += "Expected CUSTOMER entries do not exist in DB.";
            logger.error(message);
        }
        scenarioDataContainer.appendToTestFinalMessage(message);
        return areListsEqual;
    }

    public void executeUpdateStatementAndCommit(String query) {
        String[] queries = new String[1];
        queries[0] = query;
        netRevealDatabase.executeSqlUpdateQuery(queries);
    }

    //AML
    public void runSmbdUsingDatabaseProvidingStartTimestampEndTimestampAndProcessName(String startTimestamp,
                                                                                      String endTimestamp,
                                                                                      String processName) {
        String updateUniqueKeysQuery = "UPDATE UNIQUE_KEYS\n"
                + "SET NEXT_ID = NEXT_ID + 1\n"
                + "WHERE TABLE_NAME='AMLORCH_JOB_RUN'";
        String insertAmlorchJobRunBaseQuery = String.format("INSERT INTO AMLORCH_JOB_RUN (ID, START_DATE, END_DATE, "
                + "BATCH_ID, BATCH_STATUS, STATUS, ORGUNIT_CODE, DOMAIN_CODE, DATASOURCE, SMBD_HOME, "
                + "EXTERNAL_CONNECTOR_NAME, SERVER_NAME, CREATED_TIMESTAMP, LAST_UPDATED_TIMESTAMP, "
                + "START_PROCESSING_TS, END_PROCESSING_TS, PROCESS_NAME, BATCH_APP_ID) values "
                + "((SELECT NEXT_ID FROM UNIQUE_KEYS WHERE TABLE_NAME = 'AMLORCH_JOB_RUN'), \n"
                + "to_timestamp('%s', 'YYYY-MM-DD HH24:MI:SS' ), \n"
                + "to_timestamp ('%s', 'YYYY-MM-DD HH24:MI:SS' ),'0',NULL,'NEW',null,"
                + "'SUSPICIOUS_ACTIVITY','N/A','/opt/netreveal/amlsmbd','AMLORCHSparkOperatorCallSmbdProcessingJob',"
                + "'Standalone',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,null,null,\n"
                + "'%s',null)", startTimestamp, endTimestamp, processName);
        executeUpdateStatementAndCommit(updateUniqueKeysQuery);
        executeUpdateStatementAndCommit(insertAmlorchJobRunBaseQuery);
    }

    //AML
    public void checkTransactionsAmountForScenarioNameAndVariant(String fileName) throws IOException {
        List<String[]> errorMessages = new ArrayList<>();
        simpleSupport = new SimpleSupport();
        List<String[]> data = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + fileName);

        for (String[] dataRow : data) {
            String scenarioName = dataRow[0].replaceAll("\"", "").trim();
            String scenarioVariant = dataRow[1].replaceAll("\"", "").trim();
            String txnId = "%" + scenarioName + "%" + scenarioVariant + "%" + "-" + scenarioDataContainer
                    .getValue("iterationNumber");
            String condition = String.format("source_txn_unique_id like '%s'", txnId);
            int numberOfTransactions = getNumberOfRowsInTable("v_sm_transactions", condition);
            String[] errorMessage = new String[] {
                    scenarioName,
                    scenarioVariant,
            };
            if (numberOfTransactions < 1) {
                errorMessages.add(errorMessage);
            }
        }
        if (!errorMessages.isEmpty()) {
            String[] headerColumns = {"scenarioName", "scenarioVariant"};
            simpleSupport = new SimpleSupport();
            Assert.fail("No transactions found (V_SM_TRANSACTIONS table): \n"
                    + simpleSupport.generateReportOfFailures(errorMessages, headerColumns));
        }
    }

    //AML
    public boolean hasTransactionForSs001ScenarioProperAmount(String ootbCustomer) {
        String condition = String.format("v.primary_customer_id='%s' and tt.instrument in ('CASH') "
                    + "and v.credit_debit_code='Credit' and TO_CHAR(tt.last_updated_timestamp, "
                    + "'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s'", ootbCustomer,
                getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries());

        int numberOfTransactions = getNumberOfRowsInTable("v_sm_transactions v join transaction_type tt "
                + "on tt.txn_type_code =v.txn_source_type_code\n"
                + "join customers c on c.customer_id = v.primary_customer_id", condition);
        int desiredAmount = (ootbCustomer.equals("CUST-UNIQ-000085")) ? 3 : 2;
        return numberOfTransactions < desiredAmount;
    }

    //AML
    public void insertRowIntoAccountMonitoringListIfItIsEmpty() throws SQLException {
        if (getNumberOfRowsInTable("ACCOUNT_MONITORING_LIST", "ACCOUNT_ID LIKE '%DS02a%'") == 0) {
            // Getting account_id after incrementation
            String accountIdBody = "%TA_AML_DS02a_P1_ACC_1%";
            String accountId = executeSelectStatementAndGetSpecificColumnFirstValue(String.format("select account_id "
                    + "from accounts where account_id like '%s'\n"
                    + "and TO_CHAR(last_updated_TIMESTAMP, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s'", accountIdBody,
                    getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries()), "account_id");
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            String dateString = sdf.format(java.sql.Date.valueOf("2028-01-01"));
            String insertQuery = "INSERT INTO ACCOUNT_MONITORING_LIST "
                    + "(ACCOUNT_ID, LIST_ID, EXPIRY_DATE, CREATION_TIMESTAMP, COMMENTS, ORGANISATIONAL_UNIT) "
                    + "VALUES (?,?,?,?,?,?)";
            Connection connection = netRevealDatabase.getConnection();
            PreparedStatement preparedStatement = connection.prepareStatement(insertQuery);
            preparedStatement.setString(1, accountId);
            preparedStatement.setInt(2, 1003);
            preparedStatement.setString(3, dateString);
            preparedStatement.setString(4, "2025-01-27 00:00:00");
            preparedStatement.setString(5, "Test DS02a P1");
            preparedStatement.setString(6, "METRO");
            preparedStatement.executeUpdate();
        }
    }

    //AML
    public void insertRowIntoAccountMonitoringList() throws SQLException {
        // Getting account_id after incrementation
        String accountIdBody = "TA_AML_DS02a_P1_ACC_1-" + scenarioDataContainer.getValue("iterationNumber");
        String accountId = executeSelectStatementAndGetSpecificColumnFirstValue(String.format("select account_id "
                        + "from accounts where account_id = '%s'\n"
                        + "and TO_CHAR(last_updated_TIMESTAMP, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s'", accountIdBody,
                getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries()), "account_id");
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        String dateString = sdf.format(java.sql.Date.valueOf("2028-01-01"));
        String insertQuery = "INSERT INTO ACCOUNT_MONITORING_LIST "
                + "(ACCOUNT_ID, LIST_ID, EXPIRY_DATE, CREATION_TIMESTAMP, COMMENTS, ORGANISATIONAL_UNIT) VALUES "
                + "(?,?,?,?,?,?)";
        Connection connection = netRevealDatabase.getConnection();
        PreparedStatement preparedStatement = connection.prepareStatement(insertQuery);
        preparedStatement.setString(1, accountId);
        preparedStatement.setInt(2, 1003);
        preparedStatement.setString(3, dateString);
        preparedStatement.setString(4, "2025-01-27 00:00:00");
        preparedStatement.setString(5, "Test DS02a P1");
        preparedStatement.setString(6, "METRO");
        preparedStatement.executeUpdate();
    }

    //AML
    public boolean isCurrentAccountInsertedIntoAccountMonitoringList() {
        return getNumberOfRowsInTable("account_monitoring_list", String.format("account_id='%s'",
                scenarioDataContainer.getValue("iterationNumber"))) == 1;
    }

    //CDD
    public String[] navigateToCorrectRowInRiskModelCsvFileBasedOnCustomersFromCddDetectionCsv(String customerId)
            throws IOException {
        simpleSupport = new SimpleSupport();
        //Queries
        String queryForOrgUnitCode = String.format("SELECT ORGUNIT_CODE FROM CUSTOMERS WHERE CUSTOMER_ID ='%s'",
                customerId);
        String queryForCustType = String.format("SELECT CUSTOMER_TYPE_CODE FROM CUSTOMERS WHERE CUSTOMER_ID ='%s'",
                customerId);
        String queryForRisk = String.format("SELECT RISK_LEVEL FROM RISK_LEVEL WHERE ID = "
                + "(SELECT CALCULATED_RISK_ID FROM CDD_CUSTOMER_SCORE WHERE CUSTOMER_ID = '%s')", customerId);

        //Getting values from queries
        try {
            String orgUnitCode = executeSelectStatementAndGetSpecificColumnFirstValue(queryForOrgUnitCode,
                    "ORGUNIT_CODE");
            String custType = executeSelectStatementAndGetSpecificColumnFirstValue(queryForCustType,
                    "CUSTOMER_TYPE_CODE");
            String actualRisk = executeSelectStatementAndGetSpecificColumnFirstValue(queryForRisk, "RISK_LEVEL");

            List<String[]> riskModel = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                    + File.separator + "RiskModel.csv");
            return simpleSupport.findRiskModelEntry(riskModel, orgUnitCode, custType, actualRisk);
        } catch (IndexOutOfBoundsException e) {
            return null;
        }
    }

    //CDD
    public void insertValuesIntoProductTableIfNotAlreadyThere(String productId, int versionId, String productName)
            throws SQLException {
        if (getNumberOfRowsInTable("product", String.format("product_id = '%s'", productId)) == 0) {
            String insertQuery = "INSERT INTO product (product_id, version_id, product_name) VALUES (?, ?, ?)";
            Connection connection = netRevealDatabase.getConnection();
            PreparedStatement preparedStatement = connection.prepareStatement(insertQuery);
            preparedStatement.setString(1, productId);
            preparedStatement.setInt(2, versionId);
            preparedStatement.setString(3, productName);
            preparedStatement.executeUpdate();
        }
    }

    //CDD
    public void insertValuesIntoProductSourceTypeTableIfNotAlreadyThere(String productSourceTypeCode, String productId,
                                                                        int versionId, String productSourceTypeDesc)
            throws SQLException {
        if (getNumberOfRowsInTable("product_source_type", String.format("product_source_type = '%s'",
                productSourceTypeCode)) == 0) {
            String insertQuery = "INSERT INTO product_source_type (product_source_type_code, product_id, version_id, "
                    + "product_source_type_desc) VALUES (?, ?, ?, ?)";
            Connection connection = netRevealDatabase.getConnection();
            PreparedStatement preparedStatement = connection.prepareStatement(insertQuery);
            preparedStatement.setString(1, productSourceTypeCode);
            preparedStatement.setString(2, productId);
            preparedStatement.setInt(3, versionId);
            preparedStatement.setString(4, productSourceTypeDesc);
            preparedStatement.executeUpdate();
        }
    }

    //AML
    public void insertValuesIntoTransactionTypeTableIfNotAlreadyThere(String txnTypeCode, String txnTypeDesc,
                                                                      String scope, String instrument, String region)
            throws SQLException {
        if (getNumberOfRowsInTable("transaction_type", String.format("txn_type_code = '%s'",
                txnTypeCode)) == 0) {
            String insertQuery = "INSERT INTO transaction_type (txn_type_code, version_id, txn_type_desc, scope, "
                    + "instrument, region) VALUES (?, ?, ?, ?, ?, ?)";
            Connection connection = netRevealDatabase.getConnection();
            PreparedStatement preparedStatement = connection.prepareStatement(insertQuery);
            preparedStatement.setString(1, txnTypeCode);
            preparedStatement.setInt(2, 0);
            preparedStatement.setString(3, txnTypeDesc);
            preparedStatement.setString(4, scope);
            preparedStatement.setString(5, instrument);
            preparedStatement.setString(6, region);
            preparedStatement.executeUpdate();
        } else {
            Log.info("Transaction type with code " + txnTypeCode + " already exists in the database.");
        }
    }

    //AML
    public boolean isMetroHrKeywordsTableNotEmpty() {
        return getNumberOfRowsInTable("METRO_HRKEYWORDS", "1=1") > 0;
    }

    //AML
    public boolean isTxnTypeCodeAddedToTransactionTypeTable(String txnTypeCode) {
        return getNumberOfRowsInTable("TRANSACTION_TYPE", String.format("txn_type_code ='%s'",
                txnTypeCode)) > 0;
    }

    //AML
    public void addEntriesToMetroHrKeywordsIfItIsEmpty() throws SQLException, IOException, CsvValidationException {
        if (getNumberOfRowsInTable("METRO_HRKEYWORDS", "1=1") == 0) {
            String insertSQL = "INSERT INTO METRO_HRKEYWORDS (metro_hr_keyword_id, metro_keyword, metro_keyword_note, "
                    + "metro_keyword_added) VALUES (?, ?, ?, ?)";
            Connection connection = netRevealDatabase.getConnection();
            PreparedStatement preparedStatement = connection.prepareStatement(insertSQL);
            CSVReader csvReader = new CSVReader(new FileReader(Config.getSqlQueriesFolderPath()
                    + File.separator + "METRO_HRKEYWORDS.csv"));
            String[] values;
            csvReader.readNext(); // Skip the header row
            while ((values = csvReader.readNext()) != null) {
                preparedStatement.setInt(1, Integer.parseInt(values[0]));
                preparedStatement.setString(2, values[1]);
                preparedStatement.setString(3, values[2]);
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                String dateString = sdf.format(java.sql.Date.valueOf(values[3]));
                preparedStatement.setString(4, dateString);

                preparedStatement.addBatch(); // Add to batch for execution
            }
            preparedStatement.executeBatch(); // Execute batch insert
            logger.info("Data inserted successfully.");
        }
    }

    //CDD
    public List<String> returnFileNameAndDomainForSpecificInputTypeForCdd(String inputType) {
        List<String> fields = new ArrayList<>();
        String fileName;
        String domainForDbValidation;
        String domainForErrorPrinting;
        switch (inputType.toLowerCase()) {
            case "batch":
                fileName = "CddDetection_batch.csv";
                domainForDbValidation = "CDD";
                domainForErrorPrinting = "CDD - Customer Acceptance";
                break;
            case "realtime":
                fileName = "CddDetection_realtime.csv";
                domainForDbValidation = "ODD";
                domainForErrorPrinting = "CDD - ODD";
                break;
            default:
                throw new IllegalArgumentException("Invalid input type. Please use 'batch' or 'realtime'");
        }
        fields.add(fileName);
        fields.add(domainForDbValidation);
        fields.add(domainForErrorPrinting);
        return fields;
    }

    //CDD
    public void checkIfRiskModelWasAssignedCorrectly(String inputType) throws IOException {
        simpleSupport = new SimpleSupport();
        List<String[]> cddData = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + returnFileNameAndDomainForSpecificInputTypeForCdd(inputType).get(0));
        List<String[]> errorMessages = new ArrayList<>();
        for (String[] dataRow : cddData) {
            String customerId = dataRow[0].replaceAll("\"", "").trim();
            String[] riskModelEntry =
                    navigateToCorrectRowInRiskModelCsvFileBasedOnCustomersFromCddDetectionCsv(customerId);

            if (riskModelEntry != null) {
                double lowScore = Double.parseDouble(riskModelEntry[3]);
                double highScore = Double.parseDouble(riskModelEntry[4]);

                int actualContribution = getCustomersCddContributions(customerId);

                if (actualContribution < lowScore || actualContribution > highScore) {
                    String riskRange = lowScore + " - " + highScore;
                    errorMessages.add(new String[]{customerId, riskModelEntry[2], Integer.toString(actualContribution),
                            riskRange});
                }
            } else {
                errorMessages.add(new String[]{customerId, "-", "-", "No customer in db"});
            }
        }
        if (!(errorMessages.isEmpty())) {
            String[] headerColumns = {"id", "risk", "contribution", "range for customer risk"};
            String report = simpleSupport.generateReportOfFailures(errorMessages, headerColumns);
            Assert.fail("Risk is not scored properly for below customers' data: \n" + report);
        }
    }

    //CDD
    public void addCustomerToListOfCustomersWithCddAlertsList() throws IOException {
        List<String> listOfCustomersWithCddAlerts = new ArrayList<>();
        simpleSupport = new SimpleSupport();

        //It's irrelevant if we give here file for batch or realtime, because those files should have the same customers
        List<String[]> cddData = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + "CddDetection_realtime.csv");
        for (String[] dataRow : cddData) {
            String customerId = dataRow[0].replaceAll("\"", "").trim();
            String cddAlertId = "CDDRT%";
            int numberOfAlerts = getNumberOfRowsInTable("ALERT_HEADER", String.format("ALERT_IDENTIFIER "
                    + "LIKE '%s' AND CUSTOMER_ID = '%s'", cddAlertId, customerId));

            if (numberOfAlerts == 1) {
                listOfCustomersWithCddAlerts.add(customerId);
            } else if (numberOfAlerts > 1) {
                Assert.fail("Customer should have maximum one CDD Alert, but has " + numberOfAlerts);
            }
        }
        if (!(listOfCustomersWithCddAlerts.isEmpty())) {
            scenarioDataContainer.putList("listOfCustomersWithCddAlerts", listOfCustomersWithCddAlerts);
        }
    }

    //CDD
    public void checkIfAlertGenerationIsConsistentWithGenerateAlertFlag(String inputType) throws IOException {
        simpleSupport = new SimpleSupport();
        List<String[]> cddData = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + returnFileNameAndDomainForSpecificInputTypeForCdd(inputType).get(0));
        List<String[]> errorMessages = new ArrayList<>();
        for (String[] dataRow : cddData) {
            String customerId = dataRow[0].replaceAll("\"", "").trim();
            String[] riskModelEntry =
                    navigateToCorrectRowInRiskModelCsvFileBasedOnCustomersFromCddDetectionCsv(customerId);
            if (riskModelEntry != null) {
                String generateAlertFlag = riskModelEntry[5];
                String cddAlertId = "CDDRT%";
                int numberOfAlerts = getNumberOfRowsInTable("ALERT_HEADER", String.format("ALERT_IDENTIFIER "
                        + "LIKE '%s' AND CUSTOMER_ID = '%s'", cddAlertId, customerId));
                String reason;
                if (generateAlertFlag.equals("Y") && numberOfAlerts == 0) {
                    reason = "Alert should have been generated but it was not";
                    errorMessages.add(new String[]{customerId, generateAlertFlag, Integer.toString(numberOfAlerts),
                            reason});
                } else if (generateAlertFlag.equals("N") && numberOfAlerts > 0) {
                    // Batch is 'second round', so alerts might be generated for realtime round. After realtime round
                    // list of customers with alerts is fulfilled
                    if (!(inputType.equalsIgnoreCase("batch") && scenarioDataContainer
                            .getList("listOfCustomersWithCddAlerts").contains(customerId))) {
                        reason = "Alert should not have been generated but it was";
                        errorMessages.add(new String[]{customerId, generateAlertFlag, Integer.toString(numberOfAlerts),
                                reason});
                    }
                } else if (!(generateAlertFlag.equals("N")) && (!(generateAlertFlag.equals("Y")))) {
                    reason = "Generate alert flag has invalid value. It should be Y/N";
                    errorMessages.add(new String[]{customerId, generateAlertFlag, Integer.toString(numberOfAlerts),
                            reason});
                } else {
                    reason = "Alert generation is consistent with generate alert flag";
                }
            } else {
                errorMessages.add(new String[]{customerId, "-", "-", "No customer in db"});
            }
        }
        if (!(errorMessages.isEmpty())) {
            String[] headerColumns = {"customerId", "generateAlertFlag", "numberOfCddAlerts", "reason"};
            String report = simpleSupport.generateReportOfFailures(errorMessages, headerColumns);
            Assert.fail("Generation of alerts was inconsistent with data in Risk Model: \n" + report);
        }
    }

    //CDD
    public int getCustomersCddContributions(String customerId) {
        String query = String.format("SELECT SUM(Contribution) FROM CDD_CUSTOMER_SCORE_CONTRIB WHERE SCORE_ID = "
                        + "(SELECT ID FROM CDD_CUSTOMER_SCORE WHERE CUSTOMER_ID = '%s')", customerId);
        return Integer.parseInt(executeSelectStatementAndGetSpecificColumnFirstValue(query, "sum"));
    }

    //CDD
    public int getCustomerCddContributionForDesiredCheckName(String customerId, String checkName) {
        String query = String.format("SELECT CONTRIBUTION FROM CDD_CUSTOMER_SCORE_CONTRIB WHERE SCORE_ID = "
                + "(SELECT ID FROM CDD_CUSTOMER_SCORE WHERE CUSTOMER_ID = '%s') AND CHECK_NAME = '%s'",
                customerId, checkName);
        try {
            return Integer.parseInt(executeSelectStatementAndGetSpecificColumnFirstValue(query, "contribution"));
        } catch (IndexOutOfBoundsException e) {
            return -1;
        }
    }

    //CDD
    public String getTextForDesiredCddCheckNameForCustomer(String customerId, String checkName) {
        String query = String.format("SELECT INFO FROM CDD_CUSTOMER_SCORE_CONTRIB WHERE SCORE_ID = "
                        + "(SELECT ID FROM CDD_CUSTOMER_SCORE WHERE CUSTOMER_ID = '%s') AND CHECK_NAME = '%s'",
                customerId, checkName);
        try {
            return executeSelectStatementAndGetSpecificColumnFirstValue(query, "info");
        } catch (IndexOutOfBoundsException e) {
            return "No customer in db";
        }
    }

    //CDD
    public void compareCustomerCddCheckTextUsingCddDetectionCsvFile(String inputType) throws IOException {
        List<String[]> errorMessages = new ArrayList<>();
        simpleSupport = new SimpleSupport();
        List<String[]> data = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + returnFileNameAndDomainForSpecificInputTypeForCdd(inputType).get(0));

        for (String[] dataRow : data) {
            String customerId = dataRow[0];
            String checkName = dataRow[1];
            String checkTextExpected = dataRow[3].replaceAll("\\s+", "");;
            String checkTextActual = getTextForDesiredCddCheckNameForCustomer(customerId, checkName)
                    .replaceAll("\\s+", "");;
            // Compare the actual result from the database with the expected contribution from CSV
            String reason = null;
            if (checkTextExpected.equals(checkTextActual)) {
                Log.info("Match for customerId: " + customerId + ", checkName: " + checkName);
            } else if (checkTextActual.equals("No customer in db")) {
                reason = "No customer in db or this check is not provided for given customer type";
            } else {
                reason = "There is a mismatch between check texts";
            }
            String[] errorMessage = new String[]{
                    customerId,
                    checkName,
                    checkTextExpected,
                    checkTextActual,
                    reason
            };
            if (!(checkTextExpected.equals(checkTextActual))) {
                errorMessages.add(errorMessage);
            }
        }

        if (!errorMessages.isEmpty()) {
            String[] headerColumns = {"customerId", "checkName", "checkTextExpected", "checkTextActual",
                    "Reason"};
            String report = simpleSupport.generateReportOfFailures(errorMessages, headerColumns);
            Assert.fail("There were mismatches found: \n" + report);
        }
    }

    //CDD
    public void checkIfCddAlertWasGeneratedWithCorrectDomain(String inputType) throws IOException {
        List<String[]> errorMessages = new ArrayList<>();
        simpleSupport = new SimpleSupport();
        List<String[]> data = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + returnFileNameAndDomainForSpecificInputTypeForCdd(inputType).get(0));

        for (String[] dataRow : data) {
            String customerId = dataRow[0];
            String cddAlertId = "CDDRT%";
            String query = String.format("SELECT ww_domain_code FROM ALERT_HEADER WHERE ALERT_IDENTIFIER LIKE '%s' "
                    + "AND CUSTOMER_ID = '%s'", cddAlertId, customerId);
            String actualDomain;
            try {
                actualDomain = executeSelectStatementAndGetSpecificColumnFirstValue(query, "ww_domain_code");
            } catch (IndexOutOfBoundsException e) {
                actualDomain = "No alert generated";
            }

            String expectedDomain = returnFileNameAndDomainForSpecificInputTypeForCdd(inputType).get(1);
            // Compare the actual result from the database with the expected contribution from CSV
            String reason = null;
            if (actualDomain == expectedDomain) {
                Log.info("CDD alert was generated with correct domain");
            } else if (actualDomain.equalsIgnoreCase("No alert generated")) {
                reason = "No alert was generated for given customer";
            } else {
                reason = "Alert was generated with wrong domain";
            }
            String actualDomainForError = (actualDomain.equalsIgnoreCase("CDD"))
                    ? "CDD - Customer Acceptance" : "CDD - ODD";
            String[] errorMessage = new String[]{
                    customerId,
                    returnFileNameAndDomainForSpecificInputTypeForCdd(inputType).get(2),
                    actualDomainForError,
                    reason
            };
            //Here we consider only domain mismatch. If alert is not generated, but it should be, it's examined in
            //alert validation method. Here we want to only catch exception for that.
            if (!(expectedDomain.equalsIgnoreCase(actualDomain))
                    && !(actualDomain.equalsIgnoreCase("No alert generated"))) {
                errorMessages.add(errorMessage);
            }
        }

        if (!errorMessages.isEmpty()) {
            String[] headerColumns = {"customerId", "expectedDomain", "actualDomain", "Reason"};
            String report = simpleSupport.generateReportOfFailures(errorMessages, headerColumns);
            Assert.fail("There were mismatches found: \n" + report);
        }
    }

    //CDD
    public void compareCustomerCddContributionUsingCddDetectionCsvFile(String inputType) throws IOException {
        List<String[]> errorMessages = new ArrayList<>();
        simpleSupport = new SimpleSupport();
        List<String[]> data = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + returnFileNameAndDomainForSpecificInputTypeForCdd(inputType).get(0));

        for (String[] dataRow : data) {
            String customerId = dataRow[0];
            String checkName = dataRow[1];
            int expectedContribution = Integer.parseInt(dataRow[2]);
            int actualContribution = getCustomerCddContributionForDesiredCheckName(customerId, checkName);
            // Compare the actual result from the database with the expected contribution from CSV
            String reason = null;
            if (actualContribution == expectedContribution) {
                Log.info("Match for customerId: " + customerId + ", checkName: " + checkName);
            } else if (actualContribution == -1) {
                reason = "No customer in db or this check is not provided for given customer type";
            } else {
                reason = "Expected and actual contributions are not equal";
            }
            String[] errorMessage = new String[]{
                    customerId,
                    checkName,
                    String.valueOf(expectedContribution),
                    String.valueOf(actualContribution),
                    reason
            };
            if (!(actualContribution == expectedContribution)) {
                errorMessages.add(errorMessage);
            }
        }

        if (!errorMessages.isEmpty()) {
            String[] headerColumns = {"customerId", "checkName", "expectedContribution", "actualContribution",
                    "Reason"};
            String report = simpleSupport.generateReportOfFailures(errorMessages, headerColumns);
            Assert.fail("There were mismatches found: \n" + report);
        }
    }

    //AML
    public boolean checkDetectionsAmountForSs001ScenariosNegative(String ootbCustomer) {
        String scenarioConcat = "%SS001%";
        String condition = String.format("VIEW_ID LIKE '%s' AND check_name LIKE '%s' "
                    + "AND TO_CHAR(DETECTION_TIMESTAMP, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s'", ootbCustomer,
                    scenarioConcat, getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries());
        return getNumberOfRowsInTable("smbd_detection sd", condition) == 0;
    }

    //AML
    public void checkDetectionsAmount(String fileName) throws IOException {
        List<String[]> errorMessages = new ArrayList<>();
        simpleSupport = new SimpleSupport();
        List<String[]> data = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + fileName);

        for (String[] dataRow : data) {
            String scenarioName = dataRow[0].replaceAll("\"", "").trim();
            String scenarioVariant = dataRow[1].replaceAll("\"", "").trim();
            String checkNameCond = "%" + scenarioName + "%";
            String viewIdCond = checkNameCond + scenarioVariant + "%";
            int numberOfDetections = getNumberOfRowsInTable("SMBD_DETECTION", String.format(""
                        + "VIEW_ID LIKE '%s'\n"
                        + "  AND check_name LIKE '%s'\n"
                        + "AND TO_CHAR(DETECTION_TIMESTAMP, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s'", viewIdCond,
                    checkNameCond, getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries()));

            String[] errorMessage = new String[] {
                    scenarioName,
                    scenarioVariant,
            };
            if ((numberOfDetections < 1 && fileName.equalsIgnoreCase("AmlDetection_positive.csv"))
                    || (numberOfDetections > 0 && fileName.equalsIgnoreCase("AmlDetection_negative.csv"))) {
                errorMessages.add(errorMessage);
            }
        }
        if (!errorMessages.isEmpty()) {
            String[] headerColumns = {"scenarioName", "scenarioVariant"};
            simpleSupport = new SimpleSupport();
            if (fileName.equalsIgnoreCase("AmlDetection_positive.csv")) {
                Assert.fail("No detections found (SMBD_DETECTION table): \n"
                        + simpleSupport.generateReportOfFailures(errorMessages, headerColumns));
            } else {
                Assert.fail("Detection found for negative cases (SMBD_DETECTION table): \n"
                        + simpleSupport.generateReportOfFailures(errorMessages, headerColumns));
            }
        }
    }

    //AML
    public int getNumberOfAlertsGeneratedAndLinkedToACustomerForScenarioNameAndVariantOnlyFromLastSmbdRun(
            String scenarioName, String scenarioVariant) {
        String firstReason = "%" + scenarioName + "%";
        String customerSourceRefId =  firstReason + scenarioVariant + "%";
        String condition = String.format("FIRST_REASON LIKE '%s' "
                    + "AND CUSTOMER_SOURCE_REF_ID LIKE '%s' "
                    + "AND TO_CHAR(WW_CREATION_TIMESTAMP, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s'",
                    firstReason, customerSourceRefId, getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries());
        return getNumberOfRowsInTable("ALERT_HEADER", condition);
    }

    //AML
    public boolean isReadyToOutputFlagSetToDForAlertTimeBaseNullRecordsInLastSmbdRun() {
        // ready_to_output flag should be D, when alert_time_base is null
        // Flag D -> alert_time_base is null
        // Expected: count: 1 record with using distinct and equals to D
        String countQueryD = String.format("select count(distinct ready_to_output) from smbd_detection where \n"
                + "TO_CHAR(detection_timestamp, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s'\n"
                + "and alert_time_base = ''", getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries());
        int countD = Integer.parseInt(executeSelectStatementAndGetSpecificColumnFirstValue(countQueryD,
                "count"));
        String queryD = String.format("select distinct ready_to_output from smbd_detection where \n"
                + "TO_CHAR(detection_timestamp, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s'\n"
                + "and alert_time_base = ''", getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries());
        String flagForNullAlertTimeBase = executeSelectStatementAndGetSpecificColumnFirstValue(queryD,
                "ready_to_output");
        if (countD != 1 || !flagForNullAlertTimeBase.equals("D")) {
            logger.error("There is no record with ready_to_output flag set to D for null alert_time_base");
            return false;
        } else {
            return true;
        }
    }

    //AML
    public boolean isReadyToOutputFlagSetToDOrNForAlertTimeBaseNotNullRecordsInLastSmbdRun() {
        // Check if there are any records where alert_time_base is not null
        if (getNumberOfRowsInTable("smbd_detection", String.format("TO_CHAR(detection_timestamp, "
                + "'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s' and alert_time_base != ''",
                getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries())) > 0) {
            // ready_to_output flag should be N or D when alert_time_base is not null
            //Flag N or D -> alert_time_base is not null
            // Expected: count: 1 or 2 record with using distinct and equals to N or D
            String countQueryDOrN = String.format("select count(distinct ready_to_output) from smbd_detection where \n"
                    + "TO_CHAR(detection_timestamp, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s'\n"
                    + "and alert_time_base != ''", getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries());
            int countDOrN = Integer.parseInt(executeSelectStatementAndGetSpecificColumnFirstValue(countQueryDOrN,
                    "count"));
            String queryDOrN = String.format("select distinct ready_to_output from smbd_detection where \n"
                    + "TO_CHAR(detection_timestamp, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s'\n"
                    + "and alert_time_base != ''", getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries());
            String flagForNotNullAlertTimeBase = executeSelectStatementAndGetSpecificColumnFirstValue(queryDOrN,
                    "ready_to_output");
            boolean isCountDOrNValid = countDOrN > 0 && countDOrN <= 2;
            boolean isFlagForNotNullAlertTimeBaseValid = flagForNotNullAlertTimeBase.equals("N")
                    || flagForNotNullAlertTimeBase.equals("D");
            if (isCountDOrNValid && isFlagForNotNullAlertTimeBaseValid) {
                return true;
            } else {
                logger.error("There is no record with ready_to_output flag set to D or N for not null alert_time_base");
                return false;
            }
        } else {
            // if there are no records, test is skipped
            return true;
        }
    }

    //AML
    public void checkNumberOfGeneratedAlertsForSmbdForNegativeScenarios() throws IOException {
        List<String[]> errorMessages = new ArrayList<>();
        simpleSupport = new SimpleSupport();
        List<String[]> data = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + "AmlDetection_negative.csv");

        for (String[] dataRow : data) {
            String scenarioName = dataRow[0].replaceAll("\"", "").trim();
            String scenarioVariant = dataRow[1].replaceAll("\"", "").trim();
            String firstReason = "%" + scenarioName + "%";
            String customerSourceRefId =  firstReason + scenarioVariant + "%";
            String alertIdentifier = "A%";
            // Check if any AML alert was generated
            //Standard situation: Alert is generated for the desired scenario
            String condition = String.format("CUSTOMER_SOURCE_REF_ID LIKE '%s' AND TO_CHAR(WW_CREATION_TIMESTAMP, "
                            + "'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s' AND SOURCE_SYSTEM = 'SM' AND ALERT_IDENTIFIER "
                            + "LIKE '%s' ", customerSourceRefId, getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries(),
                    alertIdentifier);
            int numOfAmlAlertsInGeneral = getNumberOfRowsInTable("ALERT_HEADER", condition);
            String errorReason = "";
            // If so, check if reason is hitted under this alert
            if (numOfAmlAlertsInGeneral > 0) {
                String query = String.format("select distinct alert_key from alert_reasons where reason_entity_ref_id "
                        + "LIKE '%s' AND reason_source_system = 'SMBD'", customerSourceRefId);
                int alertKey = Integer.parseInt(executeSelectStatementAndGetSpecificColumnFirstValue(query,
                        "alert_key"));
                int numOfDesiredReasons = getNumberOfRowsInTable("ALERT_REASONS",
                        String.format("ALERT_KEY = %d AND REASON_NAME LIKE '%s'", alertKey, firstReason));
                // if reason is hitted under alert -> error
                if (numOfDesiredReasons > 0) {
                    errorReason = "AML Alert is generated for desired check and it shouldn't be";
                    errorMessages.add(new String[]{scenarioName, scenarioVariant, errorReason});
                }
                // If alert is generated, but for different check, not consider it as fail
            }

        }
        if (!errorMessages.isEmpty()) {
            String[] headerColumns = {"scenarioName", "scenarioVariant", "errorReason"};
            simpleSupport = new SimpleSupport();
            Assert.fail("Alert found for negative cases (ALERT_HEADER table): \n"
                    +  simpleSupport.generateReportOfFailures(errorMessages, headerColumns));
        }
    }

    //AML
    public void checkNumberOfGeneratedAlertsForSmbdForPositiveScenarios(String fileName) throws IOException {
        List<String[]> errorMessages = new ArrayList<>();
        simpleSupport = new SimpleSupport();
        List<String[]> data = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + fileName);

        for (String[] dataRow : data) {
            String scenarioName = dataRow[0].replaceAll("\"", "").trim();
            String scenarioVariant = dataRow[1].replaceAll("\"", "").trim();
            String firstReason = "%" + scenarioName + "%";
            String customerSourceRefId = firstReason + scenarioVariant + "%";
            String alertIdentifier = "A%";
            // Check if any AML alert was generated
            //Standard situation: Alert is generated for the desired scenario
            String condition = String.format("CUSTOMER_SOURCE_REF_ID LIKE '%s' AND TO_CHAR(WW_CREATION_TIMESTAMP, "
                                + "'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s' AND SOURCE_SYSTEM = 'SM' AND ALERT_IDENTIFIER "
                                + "LIKE '%s'", customerSourceRefId,
                    getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries(), alertIdentifier);
            int numOfAmlAlertsInGeneral = getNumberOfRowsInTable("ALERT_HEADER", condition);

            String errorReason = "";
            // If so, check if reason is hitted under this alert
            if (numOfAmlAlertsInGeneral > 0) {
                String query = String.format("select distinct alert_key from alert_reasons where reason_entity_ref_id "
                        + "LIKE '%s' AND reason_source_system = 'SMBD'", customerSourceRefId);
                int alertKey = Integer.parseInt(executeSelectStatementAndGetSpecificColumnFirstValue(query,
                        "alert_key"));
                int numOfDesiredReasons = getNumberOfRowsInTable("ALERT_REASONS",
                        String.format("ALERT_KEY = %d AND REASON_NAME LIKE '%s'", alertKey, firstReason));
                // if reason is not hitted under alert -> error
                if (numOfDesiredReasons == 0) {
                    errorReason = "AML Alert is generated, but desired check is not hitted";
                    errorMessages.add(new String[]{scenarioName, scenarioVariant, errorReason});
                }
                // if alert is not generated at all -> error
            } else {
                errorReason = "AML Alert is not generated at all";
                errorMessages.add(new String[]{scenarioName, scenarioVariant, errorReason});
            }

        }
        if (!errorMessages.isEmpty()) {
            String[] headerColumns = {"scenarioName", "scenarioVariant", "errorReason"};
            simpleSupport = new SimpleSupport();
            Assert.fail("No alerts found (ALERT_HEADER table): \n"
                    + simpleSupport.generateReportOfFailures(errorMessages, headerColumns));
        }
    }

    //WLM
    public boolean isExpectedCheckHittedForAnAlert(String subjectId) throws Exception {
        //get check id in db from subject id in WLM message
        Pattern pattern = Pattern.compile("_(\\d+)-");
        Matcher matcher = pattern.matcher(subjectId);
        String checkId = matcher.find() ? matcher.group(1) : "-1";
        if (checkId.equals("-1")) {
            throw new Exception("Check ID not found in subject ID: " + subjectId);
        }
        String condition = String.format("reason_entity_id = '%s'\n"
                + "and TO_CHAR(event_timestamp, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s'\n"
                + "and reason_group_def_id = '%s'", subjectId, getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries(),
                checkId);
        return getNumberOfRowsInTable("ALERT_REASONS", condition) > 0;
    }

    //AML
    public void compareActualAlertTextWithAlertTextFromAmlDetectionPositiveFile() throws IOException {
        List<String[]> errorMessages = new ArrayList<>();
        simpleSupport = new SimpleSupport();
        List<String[]> data = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + "AmlDetection_positive.csv");

        for (String[] dataRow : data) {
            String scenarioName = dataRow[0].replaceAll("\"", "").trim();
            String scenarioVariant = dataRow[1].replaceAll("\"", "").trim();
            String alertTextExpected = dataRow[2].replaceAll("\"", "").trim();
            String firstReason = "%" + scenarioName + "%";
            String customerSourceRefId =  firstReason + scenarioVariant + "%";
            String query = String.format("SELECT DISTINCT ALERT_TEXT FROM ALERT_HEADER WHERE FIRST_REASON LIKE '%s'\n"
                    + "                AND CUSTOMER_SOURCE_REF_ID LIKE '%s'\n"
                    + "                AND WW_CREATION_TIMESTAMP BETWEEN DATE('%s')\n"
                    + "                AND CURRENT_DATE", firstReason, customerSourceRefId, getDateOfLastSmbdRun());
            String alertTextActual;
            try {
                alertTextActual  = executeSelectStatementAndGetSpecificColumnFirstValue(query, "alert_text").trim();
            } catch (IndexOutOfBoundsException e) {
                alertTextActual = "none";
            }

            String[] errorMessage = new String[] {
                    scenarioName,
                    scenarioVariant,
                    alertTextActual,
                    alertTextExpected
            };

            //Only comparision for exisiting alerts is considered. Alert presence is validated in checking for
            //validation of alerts method
            if (!(alertTextExpected.equals(alertTextActual)) && !(alertTextActual.equals("none"))) {
                errorMessages.add(errorMessage);
            }
        }
        if (!errorMessages.isEmpty()) {
            String[] headerColumns = {"scenarioName", "scenarioVariant", "alertTextActual", "alertTextExpected"};
            simpleSupport = new SimpleSupport();
            Assert.fail("Alert text is not proper for given scenarios: \n"
                    + simpleSupport.generateReportOfFailures(errorMessages, headerColumns));
        }
    }

    //AML
    public void getFirstAmlAlertNotVisibleOnUiFromAlertHeaderTable() {
        String query = "SELECT ALERT_IDENTIFIER FROM ALERT_HEADER WHERE ALERT_IDENTIFIER LIKE 'A%' AND VALID_FLAG='N'";
        scenarioDataContainer.putValue("firstNotInUiAmlAlert", executeSelectStatementAndGetSpecificColumnFirstValue(
                query, "alert_identifier"));
    }

    //AML
    public void getFirstAmlAlertVisibleOnUiFromAlertHeaderTable() {
        String alertIdentifier = "A%";
        String query = String.format("SELECT ALERT_IDENTIFIER FROM ALERT_HEADER WHERE ALERT_IDENTIFIER LIKE '%s' "
                + "AND VALID_FLAG='Y' AND source_system = 'SM' AND\n"
                + "TO_CHAR(WW_CREATION_TIMESTAMP, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s'", alertIdentifier,
                getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries());
        scenarioDataContainer.putValue("firstInUiAmlAlert", executeSelectStatementAndGetSpecificColumnFirstValue(
                query, "alert_identifier"));
    }

    public void makeAlertsVisibleOnUi() {
        String alertIdentifier = "A%";
        String query = String.format("update alert_header set valid_flag = 'Y' where TO_CHAR("
                        + " WW_CREATION_TIMESTAMP, 'yyyy-MM-dd HH:mm:ss.SSS') LIKE '%s'\n"
                        + " and alert_identifier like '%s'\n"
                        + " and source_system = 'SM'",
                getCurrentDateFromDbInFormatYyyyMmDdForLikeQueries(), alertIdentifier);
        executeUpdateStatementAndCommit(query);
    }

    public void makeChosenAlertInVisibleOnUi() {
        String query = String.format("UPDATE ALERT_HEADER SET VALID_FLAG='N' WHERE ALERT_IDENTIFIER='%s'",
                scenarioDataContainer.getValue("firstNotInUiAmlAlert"));
        executeUpdateStatementAndCommit(query);
    }

    //AML
    public String getDateOfLastSmbdRun() {
        String query = "SELECT TO_CHAR(DETECTION_TIMESTAMP, 'yyyy-MM-dd') FROM SMBD_DETECTION ORDER BY "
                + "DETECTION_TIMESTAMP DESC";
        return executeSelectStatementAndGetSpecificColumnFirstValue(query, "to_char");
    }

    //AML
    public int getNotSuccessfulSmbdRecords() {
        return getNumberOfRowsInTable("AMLORCH_JOB_RUN", String.format("STATUS != 'SUCCEEDED' "
                + "AND TO_CHAR(CREATED_TIMESTAMP, 'yyyy-MM-dd') = '%s'", getDateOfLastSmbdRun()));
    }

    //AML
    public void updateReadyToOutputFlagForLastSmbdDetection() {
        executeUpdateStatementAndCommit("update smbd_detection set ready_to_output = 'W' "
                + "where ready_to_output='Y'");
    }

    //DPA
    public void updateWwLatestActionTimestampForClosedAlert(int year) {
        String query = String.format("UPDATE ALERT_HEADER SET ww_latest_action_timestamp "
                + "= make_timestamp(%d, EXTRACT(MONTH FROM ww_latest_action_timestamp)::int, "
                + "EXTRACT(DAY FROM ww_latest_action_timestamp)::int, "
                + "EXTRACT(HOUR FROM ww_latest_action_timestamp)::int, "
                + "EXTRACT(MINUTE FROM ww_latest_action_timestamp)::int, "
                + "EXTRACT(SECOND FROM ww_latest_action_timestamp)) WHERE alert_identifier = '%s'",
                year, scenarioDataContainer.getValue("alertId"));
        executeUpdateStatementAndCommit(query);
    }

    //DPA
    public void updateLastUpdatedTimestampForDeletedAssociatedParty(int year) {
        String query = String.format("UPDATE ASSOCIATED_NAMES SET last_updated_timestamp "
                        + "= make_timestamp(%d, EXTRACT(MONTH FROM last_updated_timestamp)::int, "
                        + "EXTRACT(DAY FROM last_updated_timestamp)::int, "
                        + "EXTRACT(HOUR FROM last_updated_timestamp)::int, "
                        + "EXTRACT(MINUTE FROM last_updated_timestamp)::int, "
                        + "EXTRACT(SECOND FROM last_updated_timestamp)) WHERE associated_names = '%s'"
                        + "and deleted_flag = 'Y'", year, scenarioDataContainer.getValue("associatedPartyName"));
        executeUpdateStatementAndCommit(query);
    }

    //DPA
    public void updateClosedTimestampForClosedCase(int year) {
        String query = String.format("UPDATE CASES SET closed_timestamp "
                + "= make_timestamp(%d, EXTRACT(MONTH FROM closed_timestamp)::int, "
                + "EXTRACT(DAY FROM closed_timestamp)::int, "
                + "EXTRACT(HOUR FROM closed_timestamp)::int, "
                + "EXTRACT(MINUTE FROM closed_timestamp)::int, "
                + "EXTRACT(SECOND FROM closed_timestamp)) WHERE case_identifier = '%s'",
                year, scenarioDataContainer.getValue("caseId"));
        executeUpdateStatementAndCommit(query);
    }

    //DPA
    public void updateLatestActionTimestampForDeletedNotification(int year) {
        String queryFromNotificationTable = String.format("SELECT ID FROM NOTIFICATION WHERE DESCRIPTION = '%s'",
                scenarioDataContainer.getValue("firstNotificationText"));
        String query = String.format("UPDATE WORKFLOW_WORKITEM SET latest_action_timestamp "
                        + "= make_timestamp(%d, EXTRACT(MONTH FROM latest_action_timestamp)::int, "
                        + "EXTRACT(DAY FROM latest_action_timestamp)::int, "
                        + "EXTRACT(HOUR FROM latest_action_timestamp)::int, "
                        + "EXTRACT(MINUTE FROM latest_action_timestamp)::int, "
                        + "EXTRACT(SECOND FROM latest_action_timestamp)) WHERE entity_key = '%s'",
                year, executeSelectStatementAndGetSpecificColumnFirstValue(queryFromNotificationTable, "ID"));
        executeUpdateStatementAndCommit(query);
    }

    //DPA
    public int checkNumberOfRecordsForDpa(String table) {
        String query;
        switch (table.toLowerCase()) {
            case "customers":
                query = "SELECT\n"
                        + "count(*)\n"
                        + "FROM\n"
                        + "    CUSTOMERS cs\n"
                        + "WHERE\n"
                        + "    cs.CUSTOMER_STATUS_CODE IN ('CLOSED', 'DECEASED', 'INACTIVE', 'REJECTED')\n"
                        + "    AND cs.CANCELLED_DATE <= CURRENT_DATE - interval '3650 days'";
                break;
            case "alerts":
                query = "SELECT count(*)\n"
                        + "FROM (\n"
                        + "    SELECT\n"
                        + "        alert_key,\n"
                        + "        alert_identifier,\n"
                        + "        case\n"
                        + "            WHEN (num_cust = 0 OR ww_domain_code = 'WLM_TRA') "
                        + "THEN ww_latest_action_timestamp\n"
                        + "            ELSE max_cancelled\n"
                        + "        END AS RETENTION_VALUE,\n"
                        + "        case\n"
                        + "            WHEN (num_cust = 0 OR ww_domain_code = 'WLM_TRA') "
                        + "THEN 'LATEST_ACTION_TIMESTAMP'\n"
                        + "            ELSE 'CANCELLED DATE'\n"
                        + "        END AS RETENTION_FIELD,\n"
                        + "        ww_status_id,\n"
                        + "        ww_domain_code\n"
                        + "    FROM (\n"
                        + "        SELECT\n"
                        + "            ALERT_KEY,\n"
                        + "            ALERT_IDENTIFIER,\n"
                        + "            COUNT(*) AS number_of_rows,\n"
                        + "            COUNT(customer_id) AS num_cust,\n"
                        + "            COUNT(CANCELLED_DATE) AS num_closed_cust,\n"
                        + "            CASE\n"
                        + "                WHEN COUNT(*) = COUNT(CANCELLED_DATE) THEN MAX(CANCELLED_DATE)\n"
                        + "                ELSE NULL\n"
                        + "            END AS max_cancelled,\n"
                        + "            ww_latest_action_timestamp,\n"
                        + "            ww_status_id,\n"
                        + "            ww_domain_code\n"
                        + "        FROM (\n"
                        + "            SELECT\n"
                        + "                alh.*,\n"
                        + "                cust.cancelled_date\n"
                        + "            FROM (\n"
                        + "                SELECT\n"
                        + "                    ah.ALERT_KEY,\n"
                        + "                    ah.ALERT_IDENTIFIER,\n"
                        + "                    ah.WW_DOMAIN_CODE,\n"
                        + "                    COALESCE(wwl.linked_entity_key, NULLIF(ah.customer_id, '-1')) "
                        + "AS CUSTOMER_ID,\n"
                        + "                    ah.WW_LATEST_ACTION_TIMESTAMP,\n"
                        + "                    ah.WW_STATUS_ID,\n"
                        + "                    ah.WW_ORGUNIT_CODE,\n"
                        + "                    ah.WW_CREATION_TIMESTAMP\n"
                        + "                FROM\n"
                        + "                    ALERT_HEADER ah\n"
                        + "                    LEFT OUTER JOIN WORKFLOW_WORKITEM_LINK wwl ON wwl.ENTITY_KEY_NUM "
                        + "= ah.ALERT_KEY\n"
                        + "                        AND wwl.ENTITY_NAME "
                        + "IN ('Manual Alert', 'SM Alert', 'WL Alert', 'Ext Alert')\n"
                        + "                        AND wwl.TO_TIMESTAMP "
                        + "= TO_TIMESTAMP('31/12/9999 00:00:00', 'DD/MM/YYYY HH24:MI:SS')\n"
                        + "                        AND wwl.LINKED_ENTITY_NAME = 'Customer'\n"
                        + "                WHERE\n"
                        + "                    ah.WW_STATUS_ACTIVE_FLAG = 'N'\n"
                        + "                    AND ah.CASE_KEY IS NULL\n"
                        + "            ) alh\n"
                        + "            LEFT OUTER JOIN CUSTOMERS cust ON alh.customer_id = cust.CUSTOMER_ID\n"
                        + "        ) ahc\n"
                        + "        GROUP BY\n"
                        + "            ahc.alert_key,\n"
                        + "            ahc.alert_identifier,\n"
                        + "            ahc.ww_latest_action_timestamp,\n"
                        + "            ahc.ww_status_id,\n"
                        + "            ahc.ww_domain_code\n"
                        + "    )\n"
                        + "    WHERE\n"
                        + "        ((num_cust = num_closed_cust AND num_cust = number_of_rows AND num_cust > 0) "
                        + "OR num_cust = 0)\n"
                        + ")\n"
                        + "WHERE\n"
                        + "    RETENTION_VALUE <= CURRENT_TIMESTAMP - interval '3650 days'";
                break;
            case "associated parties":
                query = "SELECT\n"
                        + "    count(*)\n"
                        + "FROM\n"
                        + "    ASSOCIATED_NAMES an\n"
                        + "WHERE\n"
                        + "    an.DELETED_FLAG = 'Y'\n"
                        + "    AND an.LAST_UPDATED_TIMESTAMP <= CURRENT_TIMESTAMP - interval '3650 days'";
                break;
            case "cases":
                query = "SELECT count(*)\n"
                        + "FROM (\n"
                        + "    SELECT\n"
                        + "        case_key,\n"
                        + "        case_identifier,\n"
                        + "        CASE\n"
                        + "            WHEN num_cust = 0 THEN CLOSED_TIMESTAMP\n"
                        + "            ELSE max_cancelled\n"
                        + "        END AS RETENTION_VALUE,\n"
                        + "        CASE\n"
                        + "            WHEN num_cust = 0 THEN 'CLOSED TIMESTAMP'\n"
                        + "            ELSE 'CANCELLED DATE'\n"
                        + "        END AS RETENTION_FIELD\n"
                        + "    FROM (\n"
                        + "        SELECT\n"
                        + "            c.CASE_KEY,\n"
                        + "            c.CASE_IDENTIFIER,\n"
                        + "            c.CLOSED_TIMESTAMP,\n"
                        + "            COUNT(*) AS number_of_rows,\n"
                        + "            COUNT(cust.customer_id) AS num_cust,\n"
                        + "            COUNT(cust.CANCELLED_DATE) AS num_closed_cust,\n"
                        + "            CASE\n"
                        + "                WHEN COUNT(*) = COUNT(cust.CANCELLED_DATE) THEN MAX(cust.CANCELLED_DATE)\n"
                        + "                ELSE NULL\n"
                        + "            END AS max_cancelled\n"
                        + "        FROM\n"
                        + "            CASES c\n"
                        + "            LEFT JOIN WORKFLOW_WORKITEM_LINK wwl\n"
                        + "                ON wwl.ENTITY_KEY_NUM = c.case_key\n"
                        + "                AND wwl.ENTITY_NAME = 'Case'\n"
                        + "                AND wwl.TO_TIMESTAMP = TO_TIMESTAMP('31/12/9999 00:00:00', "
                        + "'DD/MM/YYYY HH24:MI:SS')\n"
                        + "            LEFT JOIN CUSTOMERS cust\n"
                        + "                ON wwl.LINKED_ENTITY_KEY = cust.CUSTOMER_ID\n"
                        + "                AND wwl.LINKED_ENTITY_NAME = 'Customer'\n"
                        + "        WHERE\n"
                        + "            c.closed_timestamp IS NOT NULL\n"
                        + "        GROUP BY\n"
                        + "            c.case_key\n"
                        + "    )\n"
                        + "    WHERE\n"
                        + "        ((num_cust = num_closed_cust AND num_cust = number_of_rows AND num_cust > 0) "
                        + "OR num_cust = 0)\n"
                        + ")\n"
                        + "WHERE\n"
                        + "RETENTION_VALUE <= CURRENT_TIMESTAMP - interval '3650 days'";
                break;
            case "tasks":
                query = "SELECT\n"
                        + "    count(*)\n"
                        + "FROM\n"
                        + "    WORKFLOW_WORKITEM ww\n"
                        + "WHERE\n"
                        + "    ww.entity_name = 'Task'\n"
                        + "    AND ww.entity_key_num NOT IN (\n"
                        + "        SELECT\n"
                        + "            ww.entity_key_num\n"
                        + "        FROM\n"
                        + "            WORKFLOW_WORKITEM ww\n"
                        + "            INNER JOIN WORKFLOW_WORKITEM_LINK wwl\n"
                        + "                ON ww.entity_key_num = wwl.LINKED_ENTITY_KEY_NUM\n"
                        + "        WHERE\n"
                        + "            wwl.LINKED_ENTITY_NAME = ww.ENTITY_NAME\n"
                        + "            AND wwl.LINKED_ENTITY_NAME = 'Task'\n"
                        + "    )\n"
                        + "    AND ww.LATEST_ACTION_TIMESTAMP <= CURRENT_TIMESTAMP - interval '3650 days'";
                break;
            case "minor groups":
                query = "SELECT\n"
                        + "    count(*)\n"
                        + "FROM\n"
                        + "    MINORGROUP mg\n"
                        + "WHERE\n"
                        + "    mg.CLOSED_TIMESTAMP <= CURRENT_TIMESTAMP - interval '3650 days'";
                break;
            case "notifications":
                query = "SELECT\n"
                        + "    count(*)\n"
                        + "FROM\n"
                        + "    WORKFLOW_WORKITEM ww\n"
                        + "WHERE\n"
                        + "    ww.entity_name = 'Notification'\n"
                        + "    AND ww.entity_key_num NOT IN (\n"
                        + "        SELECT\n"
                        + "            ww.entity_key_num\n"
                        + "        FROM\n"
                        + "            WORKFLOW_WORKITEM ww\n"
                        + "            INNER JOIN WORKFLOW_WORKITEM_LINK wwl\n"
                        + "                ON ww.entity_key_num = wwl.LINKED_ENTITY_KEY_NUM\n"
                        + "        WHERE\n"
                        + "            wwl.LINKED_ENTITY_NAME = ww.ENTITY_NAME\n"
                        + "            AND wwl.LINKED_ENTITY_NAME = 'Notification'\n"
                        + "    )\n"
                        + "    AND ww.LATEST_ACTION_TIMESTAMP <= CURRENT_TIMESTAMP - interval '3650 days'";
                break;
            default:
                throw new IllegalArgumentException("Unknown table: " + table);
        }
        return Integer.parseInt(executeSelectStatementAndGetSpecificColumnFirstValue(query, "count"));
    }

    public void updateLatestActionTimestampForDeletedTask(int year) {
        String queryFromNotificationTable = String.format("SELECT ID FROM TASK WHERE DESCRIPTION = '%s'",
                scenarioDataContainer.getValue("taskDescription"));
        String query = String.format("UPDATE WORKFLOW_WORKITEM SET latest_action_timestamp "
                        + "= make_timestamp(%d, EXTRACT(MONTH FROM latest_action_timestamp)::int, "
                        + "EXTRACT(DAY FROM latest_action_timestamp)::int, "
                        + "EXTRACT(HOUR FROM latest_action_timestamp)::int, "
                        + "EXTRACT(MINUTE FROM latest_action_timestamp)::int, "
                        + "EXTRACT(SECOND FROM latest_action_timestamp)) WHERE entity_key = '%s'",
                year, executeSelectStatementAndGetSpecificColumnFirstValue(queryFromNotificationTable, "ID"));
        executeUpdateStatementAndCommit(query);
    }

    //DPA
    public void updateClosedTimestampForClosedMinorGroup(int year) {
        String query = String.format("UPDATE MINORGROUP SET closed_timestamp "
                        + "= make_timestamp(%d, EXTRACT(MONTH FROM closed_timestamp)::int, "
                        + "EXTRACT(DAY FROM closed_timestamp)::int, "
                        + "EXTRACT(HOUR FROM closed_timestamp)::int, "
                        + "EXTRACT(MINUTE FROM closed_timestamp)::int, "
                        + "EXTRACT(SECOND FROM closed_timestamp)) WHERE minorgroup_name = '%s'",
                year, scenarioDataContainer.getValue("minorGroupName"));
        executeUpdateStatementAndCommit(query);
    }

    public HashSet<Orgunit> getOrgunits() {
        return orgunits;
    }

    public void setOrgunits(HashSet<Orgunit> orgunits) {
        this.orgunits = orgunits;
    }

    public HashSet<Group> getRolesFromResults(String orgunit) throws SQLException {
        String query = String.format(
                "select gr.name groupname, d.name domainname, org.orgunit_code orgname, rl.name rolename "
                + "from grp_org_dom_role_relations rela, "
                + "groups gr, "
                + "roles rl, "
                + "domains d, "
                + "organization_units org "
                + "where gr.id = rela.group_id "
                + "and rl.id = rela.role_id "
                + "and org.id = rela.organization_id "
                + "and gr.deleted = 'N' "
                + "and rl.deleted = 'N' "
                + "and org.orgunit_code = '%s' "
                + "and ldap_sync = 'Y' "
                + "and d.id = rela.domain_id", orgunit);
        HashSet<Group> configuredGroups = new HashSet<>();
        netRevealDatabase.loadQueryResultSet(query);
        ResultSet resultSet = netRevealDatabase.getQueryResultSet();
        resultSet.beforeFirst();
        while (resultSet.next()) {
            configuredGroups.add(new Group(resultSet.getString(1), resultSet.getString(2), resultSet.getString(3),
                    resultSet.getString(4)));
        }
        return configuredGroups;
    }
}