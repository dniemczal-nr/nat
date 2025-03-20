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

    public int getNumberOfSmbdDetections() {
        netRevealDatabase.loadQueryResultSet("SELECT COUNT(*) FROM SMBD_DETECTION "
                + "WHERE DETECTION_TIMESTAMP BETWEEN (\n"
                + "                                     SELECT DATE(DETECTION_TIMESTAMP - INTERVAL '1 day')\n"
                + "                                     FROM SMBD_DETECTION\n"
                + "                                    ORDER BY DETECTION_TIMESTAMP DESC\n"
                + "                                     LIMIT 1\n"
                + "                                 ) AND CURRENT_DATE");
        return Integer.parseInt(netRevealDatabase.getSingleColumnValuesFromResultSet("count").get(0));
    }

    public int getNumberUndeletedCalendarSignals() {
        netRevealDatabase.loadQueryResultSet("SELECT COUNT(*) FROM CALENDAR_SIGNAL WHERE DELETED='N'");
        return Integer.parseInt(netRevealDatabase.getSingleColumnValuesFromResultSet("count").get(0));
    }

    public void getHighScoreForRiskAndOrgUnitRiskModelCurrentlyInProduction(String risk, String orgUnit) {
        String query = String.format("SELECT HIGH_SCORE FROM RISK_LEVEL WHERE RISK_LEVEL='%s' \n"
                + "AND ORGUNIT_ID=(\n"
                + "SELECT ID FROM ORGANIZATION_UNITS WHERE NAME='%s')\n"
                + "AND RISK_MODEL_ID=(\n"
                + "SELECT ID FROM RISK_MODEL WHERE CURRENT_PRODUCTION=1\n"
                + ")", risk, orgUnit);
        netRevealDatabase.loadQueryResultSet(query);
        scenarioDataContainer.putValue("highScore", netRevealDatabase
                .getSingleColumnValuesFromResultSet("high_score").get(0));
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
        netRevealDatabase.loadQueryResultSet("select CURRENTDAY from calendar_state");
        String currentDay = netRevealDatabase.getSingleColumnValuesFromResultSet("CURRENTDAY").get(0);
        logger.info("CURRENTDAY: " + currentDay);
        scenarioDataContainer.putValue("CURRENTDAY", currentDay);
    }

    public void  iAmGettingLogMessageArgsForRunningRuleWithNameForToday(String ruleName) {
        String queryToCurrentDate = "SELECT CURRENT_DATE FROM CURRENT_DATE";
        netRevealDatabase.loadQueryResultSet(queryToCurrentDate);
        String dateToConcat = "%" + netRevealDatabase.getSingleColumnValuesFromResultSet("current_date")
                .get(0) + "%";
        String query = "SELECT LOG_MESSAGE_ARGS FROM WF_QUEUE_RULE_AUDIT_LOG\n"
                + "WHERE TO_CHAR(LOG_TIMESTAMP, 'yyyy-MM-dd HH:mm:ss.SSS') "
                + "LIKE '" + dateToConcat + "'\n"
                + "AND OBJECT_ID=(SELECT ID FROM WF_RULE WHERE NAME = '" + ruleName + "')"
                + "ORDER BY LOG_TIMESTAMP DESC";
        netRevealDatabase.loadQueryResultSet(query);
        scenarioDataContainer.putValue("logMessageArgs", netRevealDatabase
                .getSingleColumnValuesFromResultSet("log_message_args").get(0));
    }

    public void getRiskModelCurrentlyInProduction() {
        String query = "SELECT ID FROM RISK_MODEL WHERE CURRENT_PRODUCTION = 1";
        netRevealDatabase.loadQueryResultSet(query);
        scenarioDataContainer.putValue("riskModelCurrentlyInProduction", String.valueOf(netRevealDatabase
                .getSingleColumnValuesFromResultSet("id").get(0)));
    }

    public void getCddConfigurationCurrentlyInProduction() {
        String query = "SELECT ID FROM SCENARIO_MODEL WHERE CURRENT_PRODUCTION = 1 AND APPLICATION_DOMAIN_ID = "
                + "(SELECT ID FROM apps.domains WHERE NAME = 'CDD - Customer Acceptance')\n";
        netRevealDatabase.loadQueryResultSet(query);
        scenarioDataContainer.putValue("cddConfCurrentlyInProdNum", String.valueOf(netRevealDatabase
                .getSingleColumnValuesFromResultSet("id").get(0)));
    }

    public int checkIfGivenDataSourceCheckExistInDbAndItIsActive(String checkName) {
        String query = String.format("SELECT COUNT(*) FROM CHECK_DEFINITION WHERE IS_DELETED=0 AND ACTIVE = -2 "
                + "AND CHECK_NAME = '%s'\n", checkName);
        netRevealDatabase.loadQueryResultSet(query);
        return Integer.parseInt(netRevealDatabase.getSingleColumnValuesFromResultSet("count").get(0));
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
        netRevealDatabase.loadQueryResultSet(query);
        System.out.println(Integer.parseInt(netRevealDatabase.getSingleColumnValuesFromResultSet("count")
                .get(0)));
        return Integer.parseInt(netRevealDatabase.getSingleColumnValuesFromResultSet("count").get(0));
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
        netRevealDatabase.loadQueryResultSet(query);
        return netRevealDatabase.getSingleColumnValuesFromResultSet("max").get(0);
    }

    public String getCurrentlyUsedWlmModelId() {
        String query = "select id from wlm_model wm \n"
                + "where wm.status = '-4'";
        netRevealDatabase.loadQueryResultSet(query);
        return netRevealDatabase.getSingleColumnValuesFromResultSet("id").get(0);
    }

    public String getLastDateTimeWorldcheckWatchlistWasPut() {
        String query = "select wlr.import_completed_timestamp \n"
                + "from wlm_list_report wlr \n"
                + "where wlr.list_name = 'WORLDCHECK'\n"
                + "order by wlr.import_completed_timestamp desc";
        netRevealDatabase.loadQueryResultSet(query);
        return netRevealDatabase.getSingleColumnValuesFromResultSet("import_completed_timestamp").get(0);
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

    public String executeSelectStatementAndGetSpecificColumn(String query, String col) {
        netRevealDatabase.loadQueryResultSet(query);
        return netRevealDatabase.getSingleColumnValuesFromResultSet(col).get(0);
    }

    public void executeUpdateStatementAndCommit(String query) {
        String[] queries = new String[1];
        queries[0] = query;
        netRevealDatabase.executeSqlUpdateQuery(queries);
    }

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

    public void checkTransactionsAmountForScenarioNameAndVariant(String fileName) throws IOException {
        List<String[]> errorMessages = new ArrayList<>();
        simpleSupport = new SimpleSupport();
        List<String[]> data = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + fileName);

        for (String[] dataRow : data) {
            String scenarioName = dataRow[0].replaceAll("\"", "").trim();
            String scenarioVariant = dataRow[1].replaceAll("\"", "").trim();
            String txnId = "%" + scenarioName + "%" + scenarioVariant + "%";
            String query = String.format("select count(*) from v_sm_transactions v \n"
                    + "join transaction_type tt on tt.txn_type_code =v.txn_source_type_code \n"
                    + "where v.source_txn_unique_id like '%s' and tt.last_updated_timestamp between date('%s') "
                    + "and current_date", txnId, getDateOfLastSmbdRun());
            netRevealDatabase.loadQueryResultSet(query);
            int numberOfTransactions = Integer.parseInt(netRevealDatabase
                    .getSingleColumnValuesFromResultSet("count").get(0));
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

    public boolean hasTransactionForSs001ScenarioProperAmount(String ootbCustomer) {
        String query = String.format("select count(*) from v_sm_transactions v \n"
                + "join transaction_type tt on tt.txn_type_code =v.txn_source_type_code\n"
                + "join customers c on c.customer_id = v.primary_customer_id\n"
                + "where v.primary_customer_id='%s' \n"
                + "and tt.instrument in ('CASH') and v.credit_debit_code='Credit'\n"
                + "and tt.last_updated_timestamp between date('%s') \n"
                + "and current_date", ootbCustomer, getDateOfLastSmbdRun());
        netRevealDatabase.loadQueryResultSet(query);
        int numberOfTransactions = Integer.parseInt(netRevealDatabase
                .getSingleColumnValuesFromResultSet("count").get(0));
        int desiredAmount = (ootbCustomer.equals("CUST-UNIQ-000085")) ? 3 : 2;
        return numberOfTransactions < desiredAmount;
    }

    public void insertRowIntoAccountMonitoringListIfItIsEmpty() throws SQLException {
        String validationQuery = "SELECT COUNT(*) FROM ACCOUNT_MONITORING_LIST WHERE ACCOUNT_ID LIKE '%DS02a%'";
        netRevealDatabase.loadQueryResultSet(validationQuery);
        if (Integer.parseInt(netRevealDatabase.getSingleColumnValuesFromResultSet("count").get(0)) == 0) {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            String dateString = sdf.format(java.sql.Date.valueOf("2028-01-01"));
            String insertQuery = "INSERT INTO ACCOUNT_MONITORING_LIST "
                    + "(ACCOUNT_ID, LIST_ID, EXPIRY_DATE, CREATION_TIMESTAMP, COMMENTS, ORGANISATIONAL_UNIT) "
                    + "VALUES (?,?,?,?,?,?)";
            Connection connection = netRevealDatabase.getConnection();
            PreparedStatement preparedStatement = connection.prepareStatement(insertQuery);
            preparedStatement.setString(1, "AML_DS02a_P1_ACC_001");
            preparedStatement.setInt(2, 1003);
            preparedStatement.setString(3, dateString);
            preparedStatement.setString(4, "2025-01-27 00:00:00");
            preparedStatement.setString(5, "Test DS02a P1");
            preparedStatement.setString(6, "METRO");
            preparedStatement.executeUpdate();
        }
    }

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
            netRevealDatabase.loadQueryResultSet(queryForOrgUnitCode);
            String orgUnitCode = netRevealDatabase.getSingleColumnValuesFromResultSet("ORGUNIT_CODE").get(0);
            netRevealDatabase.loadQueryResultSet(queryForCustType);
            String custType = netRevealDatabase.getSingleColumnValuesFromResultSet("CUSTOMER_TYPE_CODE").get(0);
            netRevealDatabase.loadQueryResultSet(queryForRisk);
            String actualRisk = netRevealDatabase.getSingleColumnValuesFromResultSet("RISK_LEVEL").get(0);

            List<String[]> riskModel = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                    + File.separator + "RiskModel.csv");
            return simpleSupport.findRiskModelEntry(riskModel, orgUnitCode, custType, actualRisk);
        } catch (IndexOutOfBoundsException e) {
            return null;
        }
    }

    public void addEntriesToMetroHrKeywordsIfItIsEmpty() throws SQLException, IOException, CsvValidationException {
        String query = "SELECT COUNT(*) FROM METRO_HRKEYWORDS";
        netRevealDatabase.loadQueryResultSet(query);
        if (Integer.parseInt(netRevealDatabase.getSingleColumnValuesFromResultSet("count").get(0)) == 0) {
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

    public void checkIfRiskModelWasAssignedCorrectly(String inputType) throws IOException {
        String fileName;
        switch (inputType.toLowerCase()) {
            case "batch":
                fileName = "CddDetection_batch.csv";
                break;
            case "realtime":
                fileName = "CddDetection_realtime.csv";
                break;
            default:
                throw new IllegalArgumentException("Invalid input type. Please use 'batch' or 'realtime'");
        }
        simpleSupport = new SimpleSupport();
        List<String[]> cddData = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + fileName);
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

    public void addCustomerToListOfCustomersWithCddAlertsList() throws IOException {
        List<String> listOfCustomersWithCddAlerts = new ArrayList<>();
        simpleSupport = new SimpleSupport();

        //It's irrelevant if we give here file for batch or realtime, because those files should have the same customers
        List<String[]> cddData = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + "CddDetection_realtime.csv");
        for (String[] dataRow : cddData) {
            String customerId = dataRow[0].replaceAll("\"", "").trim();
            String cddAlertId = "CDDRT%";
            String query = String.format("SELECT COUNT(*) FROM ALERT_HEADER WHERE ALERT_IDENTIFIER LIKE '%s' "
                    + "AND CUSTOMER_ID = '%s'", cddAlertId, customerId);
            netRevealDatabase.loadQueryResultSet(query);
            int numberOfAlerts = Integer.parseInt(netRevealDatabase
                    .getSingleColumnValuesFromResultSet("count").get(0));

            if (numberOfAlerts == 1) {
                listOfCustomersWithCddAlerts.add(customerId);
            } else if (numberOfAlerts > 1) {
                Assert.fail("Customer should have maximum one CDD Alert, but has " + numberOfAlerts);
            }
        }
        scenarioDataContainer.putList("listOfCustomersWithCddAlerts", listOfCustomersWithCddAlerts);
    }

    public void checkIfAlertGenerationIsConsistentWithGenerateAlertFlag(String inputType) throws IOException {
        String fileName;
        String domain;
        switch (inputType.toLowerCase()) {
            case "batch":
                fileName = "CddDetection_batch.csv";
                domain = "ODD";
                break;
            case "realtime":
                fileName = "CddDetection_realtime.csv";
                domain = "CDD";
                break;
            default:
                throw new IllegalArgumentException("Invalid input type. Please use 'batch' or 'realtime'");
        }
        simpleSupport = new SimpleSupport();
        List<String[]> cddData = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + fileName);
        List<String[]> errorMessages = new ArrayList<>();
        for (String[] dataRow : cddData) {
            String customerId = dataRow[0].replaceAll("\"", "").trim();
            String[] riskModelEntry =
                    navigateToCorrectRowInRiskModelCsvFileBasedOnCustomersFromCddDetectionCsv(customerId);
            if (riskModelEntry != null) {
                String generateAlertFlag = riskModelEntry[5];
                String cddAlertId = "CDDRT%";
                String query = String.format("SELECT COUNT(*) FROM ALERT_HEADER WHERE ALERT_IDENTIFIER LIKE '%s' "
                        + "AND CUSTOMER_ID = '%s' AND WW_DOMAIN_CODE = '%s'", cddAlertId, customerId, domain);
                netRevealDatabase.loadQueryResultSet(query);
                int numberOfAlerts = Integer.parseInt(netRevealDatabase
                        .getSingleColumnValuesFromResultSet("count").get(0));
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

    public int getCustomersCddContributions(String customerId) {
        String query = String.format("SELECT SUM(Contribution) FROM CDD_CUSTOMER_SCORE_CONTRIB WHERE SCORE_ID = "
                        + "(SELECT ID FROM CDD_CUSTOMER_SCORE WHERE CUSTOMER_ID = '%s')", customerId);
        netRevealDatabase.loadQueryResultSet(query);
        return Integer.parseInt(netRevealDatabase.getSingleColumnValuesFromResultSet("sum").get(0));
    }

    public int getCustomerCddContributionForDesiredCheckName(String customerId, String checkName) {
        String query = String.format("SELECT CONTRIBUTION FROM CDD_CUSTOMER_SCORE_CONTRIB WHERE SCORE_ID = "
                + "(SELECT ID FROM CDD_CUSTOMER_SCORE WHERE CUSTOMER_ID = '%s') AND CHECK_NAME = '%s'",
                customerId, checkName);
        netRevealDatabase.loadQueryResultSet(query);
        try {
            return Integer.parseInt(netRevealDatabase.getSingleColumnValuesFromResultSet("contribution")
                    .get(0));
        } catch (IndexOutOfBoundsException e) {
            return -1;
        }
    }

    public String getTextForDesiredCddCheckNameForCustomer(String customerId, String checkName) {
        String query = String.format("SELECT INFO FROM CDD_CUSTOMER_SCORE_CONTRIB WHERE SCORE_ID = "
                        + "(SELECT ID FROM CDD_CUSTOMER_SCORE WHERE CUSTOMER_ID = '%s') AND CHECK_NAME = '%s'",
                customerId, checkName);
        netRevealDatabase.loadQueryResultSet(query);
        try {
            return netRevealDatabase.getSingleColumnValuesFromResultSet("info").get(0);
        } catch (IndexOutOfBoundsException e) {
            return "No customer in db";
        }
    }

    public void compareCustomerCddCheckTextUsingCddDetectionCsvFile(String inputType) throws IOException {
        String fileName;
        switch (inputType.toLowerCase()) {
            case "batch":
                fileName = "CddDetection_batch.csv";
                break;
            case "realtime":
                fileName = "CddDetection_realtime.csv";
                break;
            default:
                throw new IllegalArgumentException("Invalid input type. Please use 'batch' or 'realtime'");
        }
        List<String[]> errorMessages = new ArrayList<>();
        simpleSupport = new SimpleSupport();
        List<String[]> data = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + fileName);

        for (String[] dataRow : data) {
            String customerId = dataRow[0];
            String checkName = dataRow[1];
            String checkTextExpected = dataRow[3].trim();
            String checkTextActual = getTextForDesiredCddCheckNameForCustomer(customerId, checkName).trim();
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

    public void compareCustomerCddContributionUsingCddDetectionCsvFile(String inputType) throws IOException {
        String fileName;
        switch (inputType.toLowerCase()) {
            case "batch":
                fileName = "CddDetection_batch.csv";
                break;
            case "realtime":
                fileName = "CddDetection_realtime.csv";
                break;
            default:
                throw new IllegalArgumentException("Invalid input type. Please use 'batch' or 'realtime'");
        }
        List<String[]> errorMessages = new ArrayList<>();
        simpleSupport = new SimpleSupport();
        List<String[]> data = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + fileName);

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

    public boolean checkDetectionsAmountForSs001ScenariosNegative(String ootbCustomer) {
        String scenarioConcat = "%SS001%";
        String query = String.format("  SELECT COUNT(*)\n"
                + "FROM smbd_detection sd\n"
                + "WHERE VIEW_ID LIKE '%s'\n"
                + "  AND check_name NOT LIKE '%s'\n"
                + "AND DETECTION_TIMESTAMP BETWEEN DATE('%s')\n"
                + "              AND CURRENT_DATE", ootbCustomer, scenarioConcat, getDateOfLastSmbdRun());
        netRevealDatabase.loadQueryResultSet(query);
        return Integer.parseInt(netRevealDatabase
                .getSingleColumnValuesFromResultSet("count").get(0)) == 0;
    }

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
            String query = String.format("  SELECT COUNT(*)\n"
                    + "FROM smbd_detection sd\n"
                    + "WHERE VIEW_ID LIKE '%s'\n"
                    + "  AND check_name LIKE '%s'\n"
                    + "AND DETECTION_TIMESTAMP BETWEEN DATE('%s')\n"
                    + "              AND CURRENT_DATE", viewIdCond, checkNameCond, getDateOfLastSmbdRun());
            netRevealDatabase.loadQueryResultSet(query);
            int numberOfDetections = Integer.parseInt(netRevealDatabase
                    .getSingleColumnValuesFromResultSet("count").get(0));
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

    public int getNumberOfAlertsGeneratedAndLinkedToACustomerForScenarioNameAndVariantOnlyFromLastSmbdRun(String scenarioName,
                                                                                       String scenarioVariant) {
        String firstReason = "%" + scenarioName + "%";
        String customerSourceRefId =  firstReason + scenarioVariant + "%";
        String query = String.format("SELECT COUNT(*) FROM ALERT_HEADER WHERE FIRST_REASON LIKE '%s' "
                + "AND CUSTOMER_SOURCE_REF_ID LIKE '%s'"
                + "AND WW_CREATION_TIMESTAMP BETWEEN (\n"
                + "                     SELECT DATE(LAST_UPDATED_TIMESTAMP - INTERVAL '1 day')\n"
                + "                     FROM AMLORCH_JOB_RUN\n"
                + "                     ORDER BY LAST_UPDATED_TIMESTAMP DESC\n"
                + "                     LIMIT 1\n"
                + "                 ) AND CURRENT_DATE", firstReason, customerSourceRefId);
        netRevealDatabase.loadQueryResultSet(query);
        return Integer.parseInt(netRevealDatabase.getSingleColumnValuesFromResultSet("count").get(0));
    }

    public boolean isReadyToOutputFlagSetToDForAllRecordsInLastSmbdRun() {
        String queryForAllDetection = String.format("SELECT COUNT(*) FROM smbd_detection sd WHERE DETECTION_TIMESTAMP "
                + "BETWEEN DATE('%s') AND CURRENT_DATE", getDateOfLastSmbdRun());
        netRevealDatabase.loadQueryResultSet(queryForAllDetection);
        int numOfAllDetections = Integer.parseInt(netRevealDatabase
                .getSingleColumnValuesFromResultSet("count").get(0));
        String queryForAllRecordWithDFlag = String.format("SELECT COUNT(*) FROM smbd_detection sd WHERE "
                + "READY_TO_OUTPUT = 'D' AND DETECTION_TIMESTAMP BETWEEN DATE('%s') AND CURRENT_DATE",
                getDateOfLastSmbdRun());
        netRevealDatabase.loadQueryResultSet(queryForAllRecordWithDFlag);
        int numOfAllDetectionsWithD = Integer.parseInt(netRevealDatabase
                .getSingleColumnValuesFromResultSet("count").get(0));
        return numOfAllDetections == numOfAllDetectionsWithD;
    }

    public void checkNumberOfGeneratedAlertsForSmbd(String fileName) throws IOException {
        List<String[]> errorMessages = new ArrayList<>();
        simpleSupport = new SimpleSupport();
        List<String[]> data = simpleSupport.readCsv(Config.getDetectionTestFilesPath()
                + File.separator + fileName);

        for (String[] dataRow : data) {
            String scenarioName = dataRow[0].replaceAll("\"", "").trim();
            String scenarioVariant = dataRow[1].replaceAll("\"", "").trim();
            String firstReason = "%" + scenarioName + "%";
            String customerSourceRefId =  firstReason + scenarioVariant + "%";
            String alertIdentifier = "A%";

            //Standard situation: Alert is generated for the desired scenario
            String query = String.format("SELECT COUNT(*) FROM ALERT_HEADER WHERE CUSTOMER_SOURCE_REF_ID LIKE '%s'"
                    + "AND WW_CREATION_TIMESTAMP BETWEEN DATE('%s') AND CURRENT_DATE\n"
                    + "                AND SOURCE_SYSTEM = 'SM' AND ALERT_IDENTIFIER LIKE '%s'",
                    customerSourceRefId, getDateOfLastSmbdRun(), alertIdentifier);
            netRevealDatabase.loadQueryResultSet(query);
            int numOfAlerts = Integer.parseInt(netRevealDatabase.getSingleColumnValuesFromResultSet("count")
                    .get(0));
            String[] errorMessage = new String[] {
                    scenarioName,
                    scenarioVariant,
            };
            //Alert is generated for negative scenario
            if (numOfAlerts >= 1 && scenarioVariant.contains("N")) {
                String queryForDifferentFirstReason = String.format("SELECT COUNT(*) FROM ALERT_HEADER WHERE "
                                + "CUSTOMER_SOURCE_REF_ID LIKE '%s' AND WW_CREATION_TIMESTAMP BETWEEN DATE('%s') "
                                + "AND CURRENT_DATE AND SOURCE_SYSTEM = 'SM' AND FIRST_REASON NOT LIKE '%s'",
                        customerSourceRefId, getDateOfLastSmbdRun(), firstReason);
                netRevealDatabase.loadQueryResultSet(queryForDifferentFirstReason);
                // if alert is generated for the same scenario i.e. SSOO1 cust with SS001 scenario,
                // we add it to error table
                if (Integer.parseInt(netRevealDatabase.getSingleColumnValuesFromResultSet("count")
                        .get(0)) < 1) {
                    errorMessages.add(errorMessage);
                }
            //Alert is not generated for positive scenario, we add it to error table
            } else if (numOfAlerts < 1 && scenarioVariant.contains("P")) {
                errorMessages.add(errorMessage);
            }
        }
        if (!errorMessages.isEmpty()) {
            String[] headerColumns = {"scenarioName", "scenarioVariant"};
            simpleSupport = new SimpleSupport();
            if (fileName.equalsIgnoreCase("AmlDetection_positive.csv")) {
                Assert.fail("No alerts found (ALERT_HEADER table): \n"
                        + simpleSupport.generateReportOfFailures(errorMessages, headerColumns));
            } else {
                Assert.fail("Alert found for negative cases (ALERT_HEADER table): \n"
                        +  simpleSupport.generateReportOfFailures(errorMessages, headerColumns));
            }
        }
    }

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
            netRevealDatabase.loadQueryResultSet(query);
            String alertTextActual;
            try {
                alertTextActual  = netRevealDatabase.getSingleColumnValuesFromResultSet("alert_text")
                        .get(0).trim();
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

    public void getFirstAmlAlertNotVisibleOnUiFromAlertHeaderTable() {
        String query = "SELECT ALERT_IDENTIFIER FROM ALERT_HEADER WHERE ALERT_IDENTIFIER LIKE 'A%' AND VALID_FLAG='N'";
        netRevealDatabase.loadQueryResultSet(query);
        scenarioDataContainer.putValue("firstNotInUiAmlAlert", netRevealDatabase
                .getSingleColumnValuesFromResultSet("alert_identifier").get(0));
    }

    public void makeChosenAlertVisibleOnUi() {
        String query = String.format("UPDATE ALERT_HEADER SET VALID_FLAG='Y' WHERE ALERT_IDENTIFIER='%s'",
                scenarioDataContainer.getValue("firstNotInUiAmlAlert"));
        executeUpdateStatementAndCommit(query);
    }

    public void makeChosenAlertInVisibleOnUi() {
        String query = String.format("UPDATE ALERT_HEADER SET VALID_FLAG='N' WHERE ALERT_IDENTIFIER='%s'",
                scenarioDataContainer.getValue("firstNotInUiAmlAlert"));
        executeUpdateStatementAndCommit(query);
    }

    public String getDateOfLastSmbdRun() {
        String query = "SELECT TO_CHAR(DETECTION_TIMESTAMP, 'yyyy-MM-dd') FROM SMBD_DETECTION ORDER BY "
                + "DETECTION_TIMESTAMP DESC";
        netRevealDatabase.loadQueryResultSet(query);
        return netRevealDatabase.getSingleColumnValuesFromResultSet("to_char").get(0);
    }

    public int getNotSuccessfulSmbdRecords() {
        String query = String.format("SELECT COUNT(*) FROM AMLORCH_JOB_RUN WHERE STATUS != 'SUCCEEDED' \n"
                + "AND TO_CHAR(CREATED_TIMESTAMP, 'yyyy-MM-dd') = '%s'", getDateOfLastSmbdRun());
        netRevealDatabase.loadQueryResultSet(query);
        return Integer.parseInt(netRevealDatabase.getSingleColumnValuesFromResultSet("COUNT").get(0));
    }

    public void updateReadyToOutputFlagForLastSmbdDetection() {
        String updateQuery = String.format("update smbd_detection set ready_to_output = 'W' where ready_to_output='Y' "
                + "and to_char(detection_timestamp, 'yyyy-MM-dd') = '%s'", getDateOfLastSmbdRun());
        executeUpdateStatementAndCommit(updateQuery);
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