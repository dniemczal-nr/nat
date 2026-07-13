package com.netreveal.support;

import com.netreveal.support.pages.AlertCheckEntry;
import com.netreveal.support.pages.User;
import com.netreveal.support.helperRecords.*;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.sql.ResultSet;
import java.sql.SQLException;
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

    public void takeValueFromDbForStoredAlertId() {
        String storedAlertIdentifier = scenarioDataContainer.getValue("alertId");
        String query = "select \n"
                + "SNB_INFORMATION_REQUESTED_FLAG from ALERT_HEADER \n"
                + "where ALERT_IDENTIFIER = '{storedAlertIdentifier}'\n";
        query = query.replace("{storedAlertIdentifier}", storedAlertIdentifier);
        netRevealDatabase.loadQueryResultSet(query);

        ArrayList<String> snbInformationRequestedFlag = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "SNB_INFORMATION_REQUESTED_FLAG");
        List<AlertCheckEntry> alertCheckEntryList = new ArrayList<>();
        scenarioDataContainer.putValue("snbInformationRequestedFlag", snbInformationRequestedFlag.get(0));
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

    private static final int ORACLE_IN_CLAUSE_LIMIT = 1000;

    public LinkedHashMap<String, String> getAlertIdentifiersByAtTransactionGroupIds(List<String> atTransactionGroupIds) {
        LinkedHashMap<String, String> foundAlertsByGroupId = new LinkedHashMap<>();
        if (atTransactionGroupIds == null || atTransactionGroupIds.isEmpty()) {
            return foundAlertsByGroupId;
        }

        for (int start = 0; start < atTransactionGroupIds.size(); start += ORACLE_IN_CLAUSE_LIMIT) {
            int end = Math.min(start + ORACLE_IN_CLAUSE_LIMIT, atTransactionGroupIds.size());
            List<String> batch = atTransactionGroupIds.subList(start, end);

            StringBuilder inCondition = new StringBuilder();
            for (String groupId : batch) {
                String safeGroupId = (groupId == null || groupId.isEmpty()) ? "0" : groupId.replace("'", "''");
                if (inCondition.length() > 0) {
                    inCondition.append(",");
                }
                inCondition.append("'").append(safeGroupId).append("'");
            }

            String query = "SELECT ALERT_IDENTIFIER, AT_TRANSACTION_GROUP_ID\n"
                    + "FROM ALERT_HEADER\n"
                    + "WHERE AT_TRANSACTION_GROUP_ID IN (" + inCondition + ")";
            netRevealDatabase.loadQueryResultSet(query);
            scenarioDataContainer.putValue("justUsedSqlQuery", query);

            System.out.println("DEBUG: [DB] Executing ALERT_HEADER lookup for batch of " + batch.size()
                    + " AT_TRANSACTION_GROUP_ID(s):\n" + query);

            ArrayList<String> alertIdentifierList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                    "ALERT_IDENTIFIER");
            ArrayList<String> groupIdList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                    "AT_TRANSACTION_GROUP_ID");

            System.out.println("DEBUG: [DB] Query returned " + groupIdList.size() + " ALERT_HEADER row(s).");
            for (int i = 0; i < groupIdList.size(); i++) {
                foundAlertsByGroupId.put(groupIdList.get(i), alertIdentifierList.get(i));
                System.out.println("DEBUG: [DB]   AT_TRANSACTION_GROUP_ID = " + groupIdList.get(i)
                        + "  ->  ALERT_IDENTIFIER = " + alertIdentifierList.get(i));
            }
        }
        return foundAlertsByGroupId;
    }

    /**
     * Verifies that an alert exists in ALERT_HEADER for every provided AT_TRANSACTION_GROUP_ID.
     *
     * <p>The AT_TRANSACTION_GROUP_ID values are the {@code trxId} values taken from the response. Because
     * alerts are persisted asynchronously after the WLM/SOAP response is produced, the DB is polled until
     * every expected Id is found or the attempts are exhausted. Works both for a single message and for very
     * large batches (thousands of Ids).
     *
     * @param atTransactionGroupIds AT_TRANSACTION_GROUP_ID values to confirm (i.e. the {@code trxId} values)
     * @param maxAttempts           maximum number of polling attempts
     * @param delaySeconds          delay between attempts, in seconds
     * @return the list of AT_TRANSACTION_GROUP_ID values for which NO alert was found (empty when all confirmed)
     */
    public List<String> verifyAlertsExistForAtTransactionGroupIds(List<String> atTransactionGroupIds,
                                                                  int maxAttempts, int delaySeconds) {
        return verifyAlertsExistForAtTransactionGroupIds(atTransactionGroupIds, maxAttempts, delaySeconds,
                delaySeconds);
    }

    /**
     * Same as {@link #verifyAlertsExistForAtTransactionGroupIds(List, int, int)} but with a distinct initial
     * settle time before the very first ALERT_HEADER lookup.
     *
     * <p>Alerts are written to ALERT_HEADER asynchronously after the SOAP/WLM response is returned, so the
     * first query is delayed by {@code initialWaitSeconds} to give the platform time to persist them. This
     * keeps the number of executed queries low (equal to {@code maxAttempts}) while still allowing enough
     * total waiting time.
     *
     * @param atTransactionGroupIds AT_TRANSACTION_GROUP_ID values to confirm (i.e. the {@code trxId} values)
     * @param maxAttempts           maximum number of executed queries
     * @param initialWaitSeconds    time to wait before the first query, in seconds
     * @param delaySeconds          delay between subsequent queries, in seconds
     * @return the list of AT_TRANSACTION_GROUP_ID values for which NO alert was found (empty when all confirmed)
     */
    public List<String> verifyAlertsExistForAtTransactionGroupIds(List<String> atTransactionGroupIds,
                                                                  int maxAttempts, int initialWaitSeconds,
                                                                  int delaySeconds) {
        List<String> outstanding = new ArrayList<>(new LinkedHashSet<>(atTransactionGroupIds));
        LinkedHashMap<String, String> confirmedAlerts = new LinkedHashMap<>();

        if (!outstanding.isEmpty() && initialWaitSeconds > 0) {
            System.out.println("DEBUG: [DB] Waiting " + initialWaitSeconds + "s for asynchronous alert generation "
                    + "before the first ALERT_HEADER lookup...");
            utils.waitFor(String.valueOf(initialWaitSeconds));
        }

        for (int attempt = 1; attempt <= maxAttempts && !outstanding.isEmpty(); attempt++) {
            LinkedHashMap<String, String> found = getAlertIdentifiersByAtTransactionGroupIds(outstanding);
            confirmedAlerts.putAll(found);
            outstanding.removeAll(found.keySet());

            System.out.println("DEBUG: [DB] Attempt " + attempt + "/" + maxAttempts + " -> confirmed "
                    + confirmedAlerts.size() + " alert(s), still missing " + outstanding.size() + ".");

            if (!outstanding.isEmpty() && attempt < maxAttempts) {
                logger.info("verifyAlertsExistForAtTransactionGroupIds() -> attempt {}/{}, still missing {} "
                        + "alert(s) in ALERT_HEADER, retrying in {}s...", attempt, maxAttempts, outstanding.size(),
                        delaySeconds);
                utils.waitFor(String.valueOf(delaySeconds));
            }
        }

        System.out.println("DEBUG: [DB] ===== ALERT GENERATION VERIFICATION RESULTS =====");
        System.out.println("DEBUG: [DB] Confirmed alerts (" + confirmedAlerts.size() + "):");
        for (Map.Entry<String, String> entry : confirmedAlerts.entrySet()) {
            logger.info("DB HIT confirmed -> AT_TRANSACTION_GROUP_ID = {} , ALERT_IDENTIFIER = {}",
                    entry.getKey(), entry.getValue());
            System.out.println("DEBUG: [DB]   AT_TRANSACTION_GROUP_ID = " + entry.getKey()
                    + "  ->  ALERT_IDENTIFIER = " + entry.getValue());
        }
        if (!outstanding.isEmpty()) {
            logger.error("verifyAlertsExistForAtTransactionGroupIds() -> no alert found in ALERT_HEADER for {} "
                    + "AT_TRANSACTION_GROUP_ID value(s): {}", outstanding.size(), outstanding);
            System.out.println("DEBUG: [DB] Missing alerts (" + outstanding.size()
                    + ") for AT_TRANSACTION_GROUP_ID(s): " + outstanding);
        }
        System.out.println("DEBUG: [DB] =================================================");
        return outstanding;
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

    public void getCountryList() {
        netRevealDatabase.loadQueryResultSet("select * from COUNTRY");
        ArrayList<String> countryCode = netRevealDatabase.getSingleColumnValuesFromResultSet("COUNTRY_CODE");
        ArrayList<String> countryName = netRevealDatabase.getSingleColumnValuesFromResultSet("COUNTRY_NAME");

        for (int i = 0; i < countryCode.size(); i++) {
            System.out.println(countryCode.get(i) + "," + countryName.get(i));
        }

        try (BufferedReader reader = new BufferedReader(new FileReader("testFiles/templates/countrylist.txt"))) {
            String line;
            while ((line = reader.readLine()) != null) {
                List<String> fileData = Arrays.asList(line.split(","));

                boolean matchFound = false;
                for (int i = 0; i < countryCode.size(); i++) {
                    if (countryCode.get(i).equals(fileData.get(0)) && countryName.get(i).equals(fileData.get(1))) {
                        System.out.println("Match found: " + countryCode.get(i) + " " + countryName.get(i));
                        matchFound = true;
                        break;
                    }
                }
                if (!matchFound) {
                    System.out.println("No match found for this condition");
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public ArrayList<String> getAlertHeaderSNBM() {
        netRevealDatabase.loadQueryResultSet("select * from ALERT_HEADER");
        ArrayList<String> orgUnitIds = netRevealDatabase.getSingleColumnValuesFromResultSet("WW_ORGUNIT_ID");
        System.out.println("Number of records gathered by the query: " + orgUnitIds.size());
        return orgUnitIds;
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

    public void waitForIndexingFinished(String listDefinitionName, int maxAttempts, int delayMs) {
        String queryInProgress = buildServerStatesQuery(listDefinitionName, "<>");
        String queryDone      = buildServerStatesQuery(listDefinitionName, "=");

        if (!pollUntilRowReturned(queryInProgress, maxAttempts, delayMs, listDefinitionName)) {
            throw new AssertionError(
                    "Indexing of list '" + listDefinitionName + "' did not start within " + maxAttempts + " attempts "
                            + "(CURRENT_STATE never differed from NEW_STATE)."
            );
        }

        if (!pollUntilRowReturned(queryDone, maxAttempts, delayMs, listDefinitionName)) {
            throw new AssertionError(
                    "Indexing of list '" + listDefinitionName + "' did not finish within " + maxAttempts + " attempts "
                            + "(CURRENT_STATE never equalled NEW_STATE after indexing started)."
            );
        }

        assertLastSuccessfulBuildDateIsToday(listDefinitionName, maxAttempts, delayMs);
    }

    private void assertLastSuccessfulBuildDateIsToday(String listDefinitionName, int maxAttempts, int delayMs) {
        String query = "SELECT 'Y' FROM LIST_INDEX li "
                + "JOIN LIST_DEFINITION ld ON ld.ID = li.LIST_DEFINITION_ID "
                + "WHERE ld.LIST_DEFINITION_NAME = '" + listDefinitionName + "' "
                + "AND TRUNC(li.LAST_SUCCESSFUL_BUILD_DATE) = TRUNC(SYSDATE) "
                + "AND ROWNUM = 1";

        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                String result = executeSelectStatementAndGetSpecificColumn(query, "'Y'");
                if ("Y".equalsIgnoreCase(result)) {
                    return;
                }
            } catch (Exception e) {
                // no row yet — keep polling
            }
            if (attempt < maxAttempts) {
                logger.info("assertLastSuccessfulBuildDateIsToday() -> attempt {}/{}, LAST_SUCCESSFUL_BUILD_DATE "
                        + "not yet today for '{}', retrying in {}ms...", attempt, maxAttempts, listDefinitionName, delayMs);
                sleep(delayMs, listDefinitionName);
            }
        }

        throw new AssertionError(
                "Indexing of list '" + listDefinitionName + "' finished, but LAST_SUCCESSFUL_BUILD_DATE "
                        + "in LIST_INDEX was not updated to today's date within " + maxAttempts + " attempts."
        );
    }

    private String buildServerStatesQuery(String listDefinitionName, String operator) {
        return "SELECT 'Y' FROM SERVER_STATES "
                + "WHERE CURRENT_STATE " + operator + " NEW_STATE "
                + "AND TOPIC = 'WLM_CUSTOMLIST_INDEXES.' || "
                + "(SELECT ID FROM LIST_DEFINITION WHERE LIST_DEFINITION_NAME = '" + listDefinitionName + "')";
    }

    private boolean pollUntilRowReturned(String query, int maxAttempts, int delayMs, String listDefinitionName) {
        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                String result = executeSelectStatementAndGetSpecificColumn(query, "'Y'");
                if ("Y".equalsIgnoreCase(result)) {
                    return true;
                }
            } catch (Exception e) {
                // no row returned — keep polling
            }
            if (attempt < maxAttempts) {
                sleep(delayMs, listDefinitionName);
            }
        }
        return false;
    }

    private void sleep(int millis, String context) {
        try {
            Thread.sleep(millis);
        } catch (InterruptedException ie) {
            Thread.currentThread().interrupt();
            throw new RuntimeException("Interrupted while waiting for: " + context, ie);
        }
    }

    public void executeUpdateStatementAndCommit(String query) {
        String[] queries = new String[1];
        queries[0] = query;
        netRevealDatabase.executeSqlUpdateQuery(queries);
    }

    public HashSet<Orgunit> getOrgunits() {
        return orgunits;
    }

    public HashSet<Orgunit> setOrgunits() throws SQLException {
        String query = "select ORGUNIT_CODE,NAME,DESCRIPTION,DELETED from organization_units";
        netRevealDatabase.loadQueryResultSet(query);
        ResultSet resultSet = netRevealDatabase.getQueryResultSet();
        resultSet.beforeFirst();
        HashSet<Orgunit> orgunits = new HashSet<Orgunit>();
        while (resultSet.next()) {
            orgunits.add(new Orgunit(
                            resultSet.getString("ORGUNIT_CODE"),
                            resultSet.getString("NAME"),
                            resultSet.getString("DESCRIPTION"),
                            resultSet.getString("DELETED")
                    )
            );
        }
        return orgunits;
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