package com.netreveal.support;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.helperRecords.Group;
import com.netreveal.support.helperRecords.Orgunit;
import com.netreveal.support.pages.Alert;
import com.netreveal.support.pages.User;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;

@SuppressWarnings("StringBufferReplaceableByString")
public class DatabaseDataHandler extends CommonNetRevealPage<DatabaseDataHandler> {

    private final NetRevealDatabase netRevealDatabase = NetRevealDatabase.initNetRevealDatabase();

    public static DatabaseDataHandler initDatabaseDataHandler() {
        return new DatabaseDataHandler().get();
    }

    public void storeAllUsersData() {
        netRevealDatabase.loadQueryResultSet("select * from USERS");

        ArrayList<String> loginList = netRevealDatabase.getSingleColumnValuesFromResultSet("login");
        ArrayList<String> userDbIdList = netRevealDatabase.getSingleColumnValuesFromResultSet("id");
        ArrayList<String> userFirstNameList = netRevealDatabase.getSingleColumnValuesFromResultSet("first_name");
        ArrayList<String> userLastNameList = netRevealDatabase.getSingleColumnValuesFromResultSet("last_name");
        List<User> usersList = new ArrayList<>();
        for (int i = 0; i < userDbIdList.size(); i++) {
            usersList.add(new User(loginList.get(i), userFirstNameList.get(i), userLastNameList.get(i),
                    userDbIdList.get(i)));
        }
        scenarioDataContainer.putUsers(usersList);
    }

    public void storeExampleWlmAlertsData() {
        netRevealDatabase.loadQueryResultSet("""
                with mrcte as(
                select * from (
                select count(distinct ar.REASON_RAISED_ON_REF_ID) as wl_counts
                ,ar.ALERT_KEY
                from alert_reasons ar
                group by ar.alert_key)arcte
                where arcte.wl_counts > 0
                )
                select mrcte.*
                ,ah.alert_identifier
                ,ws.name as alert_status
                from mrcte
                join alert_header ah on mrcte.alert_key = ah.alerT_key
                join workflow_statuses ws on ws.id = ah.ww_status_id
                where ww_domain_code = 'WLM_PEP' limit 5000""");

        ArrayList<String> numberOfMatchesList = netRevealDatabase.getSingleColumnValuesFromResultSet("wl_counts");
        ArrayList<String> statusesList = netRevealDatabase.getSingleColumnValuesFromResultSet("alert_status");
        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet("alert_identifier");
        List<Alert> alertList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertList.add(new Alert(alertIdList.get(i), statusesList.get(i), numberOfMatchesList.get(i)));
        }
        scenarioDataContainer.putAlerts(alertList);
    }

    public void getAndStoreWlmAlertIdThatMeetsConditions(List<Map<String, String>> listOfFieldMaps) {
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.setPhantomAlert(listOfFieldMaps);
        Alert phantomAlert = simpleSupport.getPhantomAlert();

        String withs = "";
        withs = phantomAlert.getActionNotInAuditLog() != null ?
                new StringBuilder().append(withs).append(", ").append("alerts_with_action_in_audit_log as(\n").append("        select ah.alert_key from alert_header "
                                                                                                                      + "ah\n").append("        join workflow_action_log wal on wal").append(".entity_key = ah.alert_key\n").append("        join workflow_actions wa on wa.id = wal").append(".workflow_action_id\n").append("        where ww_domain_code = 'WLM_PEP'\n").append("        and wal.entity_name").append(" = 'WL Alert'\n").append("        and wa.name like '%ZIC%").append(phantomAlert.getActionNotInAuditLog()).append("%'\n").append("        )\n").toString() : withs;

        String joins = "";
        joins = phantomAlert.getActionInAuditLog() != null ? joins + "join workflow_action_log wal on wal.entity_key "
                                                             + "= ah.alert_key\n" + "join workflow_actions wa on wa" +
                                                             ".id = wal.workflow_action_id\n" : joins;

        String conditions = "";
        if (phantomAlert.getAlertId() != null) {
            conditions = conditions + " and alert_identifier = '" + phantomAlert.getAlertId() + "'\n";
        }
        conditions = phantomAlert.getStatus() != null ? new StringBuilder().append(conditions).append(" and ws.name " +
                                                                                                      "=").append(" '").append(phantomAlert.getStatus()).append("'\n").toString() : conditions;
        if (phantomAlert.getNumberOfMatches() != null) {
            conditions = conditions + " and wl_counts = " + phantomAlert.getNumberOfMatches() + "\n";
        }
        if (phantomAlert.getActionInAuditLog() != null) {
            conditions =
                    conditions + "and wal.entity_name = 'WL Alert'\n" + "and wa.name like '%ZIC%" + phantomAlert.getActionInAuditLog() + "%'\n";
        }
        conditions = phantomAlert.getActionNotInAuditLog() != null ? new StringBuilder().append(conditions).append(
                "and ah.alert_key not in ").append("(select alert_key from alerts_with_action_in_audit_log)\n").toString() : conditions;


        String query = "with mrcte as(\n" + "select * from (\n" + "select count(distinct ar.REASON_RAISED_ON_REF_ID) "
                       + "as wl_counts\n" + ",ar.ALERT_KEY\n" + "from alert_reasons ar\n" + "group by ar.alert_key)" +
                       "arcte\n" + "where arcte.wl_counts > 0\n" + ")\n" + withs + "select " + "mrcte.*\n" + ",ah" +
                       ".alert_identifier\n" + ",ws.name as alert_status\n" + "from mrcte\n" + "join alert_header ah " +
                       "on mrcte.alert_key = ah" + ".alert_key\n" + "join workflow_statuses ws on ws.id = ah" +
                       ".ww_status_id\n" + joins + "where " + "ww_domain_code = 'WLM_PEP'\n" + conditions + "limit 1\n";
        netRevealDatabase.loadQueryResultSet(query);

        ArrayList<String> numberOfMatchesList = netRevealDatabase.getSingleColumnValuesFromResultSet("wl_counts");
        ArrayList<String> statusesList = netRevealDatabase.getSingleColumnValuesFromResultSet("alert_status");
        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet("alert_identifier");
        List<Alert> alertList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertList.add(new Alert(alertIdList.get(i), statusesList.get(i), numberOfMatchesList.get(i)));
        }

        String alertId = !alertList.isEmpty() ? alertList.get(0).getAlertId() : "ALERT NOT FOUND";
        logger.info("--- ALERT ID THAT WAS FOUND: " + alertId + " ----");
        scenarioDataContainer.putValue("alertId", alertId);
    }

    public void getFromDbAndStoreAlertsFromAtTransactionGroupIdList(List<String> aTTransactionGroupIdList) {

        String inCondition = null;

        for (String atTransactionGroupId : aTTransactionGroupIdList) {
            inCondition = inCondition == null ? "'" + atTransactionGroupId + "'" :
                    inCondition + ",'" + atTransactionGroupId + "'";
        }

        String query =
                "SELECT \n" + "  AH.alert_identifier as alert_id,\n" + "  AR.reason_score as match_score,\n" + "  AH" + ".subject_name as subject_name,\n" + "  AH.subject_id as subject_id,\n" + "  AR" + ".reason_raised_on_list_name as list_name,\n" + "  AR.reason_group AS check_name,\n" + "  ARC" + ".context as all_match_data,\n" + "  ARC.source_system as source_system\n" + "FROM " + "alert_reasons AR\n" + "JOIN alert_reason_context ARC ON AR.alert_reason_key = ARC" + ".alert_reason_key\n" + "JOIN alert_header AH on AR.alert_key=AH.alert_key\n" + "where AH" + ".at_transaction_group_id in (" + inCondition + ")";
        netRevealDatabase.loadQueryResultSet(query);

        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet("alert_id");
        ArrayList<String> matchScoreList = netRevealDatabase.getSingleColumnValuesFromResultSet("match_score");
        ArrayList<String> subjectNameList = netRevealDatabase.getSingleColumnValuesFromResultSet("subject_name");
        ArrayList<String> subjectIdList = netRevealDatabase.getSingleColumnValuesFromResultSet("subject_id");
        ArrayList<String> listNameList = netRevealDatabase.getSingleColumnValuesFromResultSet("list_name");
        ArrayList<String> checkNameList = netRevealDatabase.getSingleColumnValuesFromResultSet("check_name");
        ArrayList<String> allMatchDataList = netRevealDatabase.getSingleColumnValuesFromResultSet("all_match_data");
        ArrayList<String> sourceSystemDataList = netRevealDatabase.getSingleColumnValuesFromResultSet("source_system");

        List<Alert> alertList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertList.add(new Alert(alertIdList.get(i), matchScoreList.get(i), subjectNameList.get(i),
                    subjectIdList.get(i), listNameList.get(i), checkNameList.get(i), allMatchDataList.get(i),
                    sourceSystemDataList.get(i), ""));
        }
        scenarioDataContainer.putAlerts(alertList);
    }

    public void getFromDbAndStoreAlertsDataGeneratedInBatchProcessOnDateSpecified(List<String> subjectIdSourceList,
                                                                                  String alertsGenerationDate) {
        String inCondition = null;

        for (String subjectId : subjectIdSourceList) {
            inCondition = inCondition == null ? "'" + subjectId + "'" : inCondition + ",'" + subjectId + "'";
        }

        String query =
                "SELECT \n" + "  AH.alert_identifier as alert_id,\n" + "  AR.reason_score as match_score,\n" + "  AH" + ".subject_name as subject_name,\n" + "  AH.subject_id as subject_id,\n" + "  AR" + ".reason_raised_on_list_name as list_name,\n" + "  AR.reason_group AS check_name,\n" + "  ARC" + ".context as all_match_data,\n" + "  AH.source_system as source_system\n" + "FROM " + "alert_reasons AR\n" + "JOIN alert_reason_context ARC ON AR.alert_reason_key = ARC" + ".alert_reason_key\n" + "JOIN alert_header AH on AR.alert_key=AH.alert_key\n" + "where AH" + ".subject_id in (" + inCondition + ")\n" + "and source_system = 'WLM BATCH'\n" + "and date" + "(ww_creation_timestamp) = '" + alertsGenerationDate + "'";
        netRevealDatabase.loadQueryResultSet(query);

        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet("alert_id");
        ArrayList<String> matchScoreList = netRevealDatabase.getSingleColumnValuesFromResultSet("match_score");
        ArrayList<String> subjectNameList = netRevealDatabase.getSingleColumnValuesFromResultSet("subject_name");
        ArrayList<String> subjectIdList = netRevealDatabase.getSingleColumnValuesFromResultSet("subject_id");
        ArrayList<String> listNameList = netRevealDatabase.getSingleColumnValuesFromResultSet("list_name");
        ArrayList<String> checkNameList = netRevealDatabase.getSingleColumnValuesFromResultSet("check_name");
        ArrayList<String> allMatchDataList = netRevealDatabase.getSingleColumnValuesFromResultSet("all_match_data");
        ArrayList<String> sourceSystemDataList = netRevealDatabase.getSingleColumnValuesFromResultSet("source_system");

        List<Alert> alertList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertList.add(new Alert(alertIdList.get(i), matchScoreList.get(i), subjectNameList.get(i),
                    subjectIdList.get(i), listNameList.get(i), checkNameList.get(i), allMatchDataList.get(i),
                    sourceSystemDataList.get(i), ""));
        }
        scenarioDataContainer.putAlerts(alertList);
    }

    public String getDateOfLastQaBuild() {
        String query = "select max(last_updated_timestamp) from applications";
        netRevealDatabase.loadQueryResultSet(query);
        return netRevealDatabase.getSingleColumnValuesFromResultSet("max").get(0);
    }

    public String executeSelectStatementAndGetSpecificColumn(String query, String col) {
        String result = "0";
        ResultSet rs = null;
        Statement stmt = null;

        try {
            netRevealDatabase.setConnection();
            stmt = netRevealDatabase.getConnection().createStatement();
            rs = stmt.executeQuery(query);

            if (rs.next()) {
                result = rs.getString(col);
                if (result == null) {
                    result = "0";
                }
            }
        } catch (SQLException e) {
            logger.error("Error executing query: {}", e.getMessage());
        } finally {
            try {
                if (rs != null) {
                    rs.close();
                }
                if (stmt != null) {
                    stmt.close();
                }
                netRevealDatabase.closeConnection();
            } catch (SQLException e) {
                logger.error("Error closing database resources: {}", e.getMessage());
            }
        }

        return result;
    }

    /**
     * Checks the number of completed batches for Subjects Full Screening after the last WorldCheck import.
     * Only counts batches that:
     * - Were started today
     * - Started after the last successful WorldCheck import
     * - Have completed successfully (END_TIME is not null and BATCH_STATE = -5)
     *
     * @return number of completed batches
     */
    public int getCompletedFullScreeningBatches() {
        String query = """
                SELECT COUNT(1) as batch_count
                FROM BATCH_INFO
                WHERE BUSINESS_AREA_NAME = 'Subjects Full Screening'
                AND TO_CHAR(START_TIME, 'YYYYMMDD') = TO_CHAR(CURRENT_DATE, 'YYYYMMDD')
                AND START_TIME > (
                    SELECT max(IMPORT_COMPLETED_TIMESTAMP)
                    FROM LIST_DEFINITION
                    WHERE LIST_DEFINITION_NAME = 'WORLDCHECK'
                    AND IMPORT_STATE = -5
                    AND IS_DELETED = 0)
                AND END_TIME IS NOT NULL
                AND BATCH_STATE = -5""";

        return Integer.parseInt(executeSelectStatementAndGetSpecificColumn(query, "batch_count"));
    }

    public void executeUpdateStatementAndCommit(String query) {
        String[] queries = new String[1];
        queries[0] = query;
        netRevealDatabase.executeSqlUpdateQuery(queries);
    }

    public int getNumberOfNewDetections() {
        String query = new StringBuilder().append("SELECT COUNT(1) AS NEW_DETECTIONS FROM SMBD_DETECTION\n").append(
                "WHERE DETECTION_TIMESTAMP > ").append("CURRENT_TIMESTAMP - 0.4").toString();
        String result = executeSelectStatementAndGetSpecificColumn(query, "NEW_DETECTIONS");
        return Integer.parseInt(result);
    }

    public boolean isListImportedWithErrors(String listName) {
        String queryForError = """
                select
                case when count(1) <> '0' then 'True' else 'False' end as ERROR
                from list_definition
                where list_definition_name = '%s'
                and import_state <> '-5'
                """.formatted(listName);
        boolean isImportedWithErrors = Boolean.parseBoolean(executeSelectStatementAndGetSpecificColumn(queryForError,
                "ERROR"));
        logger.info("is imported with errors: " + isImportedWithErrors);
        return isImportedWithErrors;
    }

    public boolean isListImportedLately(String listName) {
        String queryImported = """
                select
                case when count(1) <> '0' then 'True' else 'False' end as IS_IMPORTED
                from list_definition
                where list_definition_name = '%s'
                and import_start_timestamp > current_timestamp - 0.15
                and import_completed_timestamp > import_start_timestamp
                """.formatted(listName);
        boolean isImportedLately = Boolean.parseBoolean(executeSelectStatementAndGetSpecificColumn(queryImported,
                "IS_IMPORTED"));
        logger.info("is imported lately: " + isImportedLately);
        return isImportedLately;
    }

    public HashSet<Group> getRolesFromResults(String orgunit) throws SQLException {
        String query = """
                select gr.name groupname, d.name domainname, org.orgunit_code orgname, rl.name rolename
                                from grp_org_dom_role_relations rela,
                                groups gr,
                                roles rl,
                                domains d,
                                organization_units org
                                where gr.id = rela.group_id
                                and rl.id = rela.role_id
                                and org.id = rela.organization_id
                                and gr.deleted = 'N'
                                and rl.deleted = 'N'
                                and org.orgunit_code = '%s'
                                and ldap_sync = 'Y'
                                and d.id = rela.domain_id
                """.formatted(orgunit);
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

    public HashSet<Orgunit> getOrgunits() {
        String query = """
                select orgunit_code, name, description
                from organization_units""";
        HashSet<Orgunit> orgunits = new HashSet<>();
        netRevealDatabase.loadQueryResultSet(query);
        ResultSet resultSet = netRevealDatabase.getQueryResultSet();
        try {
            resultSet.beforeFirst();
            while (resultSet.next()) {
                orgunits.add(new Orgunit(resultSet.getString(1), resultSet.getString(2), resultSet.getString(3)));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orgunits;
    }

    public ArrayList<String> getAlertIdentifierForResponseTxnId(String transactionId) throws InterruptedException {
        String query = """
                select alert_identifier from alert_header
                where alert_key in (
                select alert_key from alert_reasons
                where DATASOURCE_RECORD_ID in
                (select at_id from transaction_worklist
                where at_transaction_group_id = '%s'
                ))
                """.formatted(transactionId);
        ArrayList<String> results = new ArrayList<>();

        for (int i = 0; i < 50; i++) {
            try {
                netRevealDatabase.setConnection();
                netRevealDatabase.loadQueryResultSet(query);
                results = netRevealDatabase.getSingleColumnValuesFromResultSet("alert_identifier");
                if (!results.isEmpty()) {
                    return results;
                }
                waits.waitForSeconds("2");
            } catch (Exception e) {
                System.out.println("Exception: " + e);
                waits.waitForSeconds("2");
            } finally {
                netRevealDatabase.closeConnection();
            }
        }
        return results;
    }

    public ArrayList<String> getCheckListForAlertIdentifier(String alertIdentifier) {
        String query = """
                SELECT DISTINCT reason_group
                FROM alert_reasons
                WHERE alert_key IN (
                    SELECT alert_key
                    FROM alert_header
                    WHERE alert_identifier = '%s'
                )
                """.formatted(alertIdentifier);
        netRevealDatabase.loadQueryResultSet(query);
        return netRevealDatabase.getSingleColumnValuesFromResultSet("reason_group");
    }

    public boolean isMatchFoundForTransactionIdAndCheckName(String transactionId, String expectedMatch) {
        if (transactionId == null || transactionId.isEmpty()) {
            return false;
        }
        String query = """
                SELECT count(1) FROM
                alert_reasons
                WHERE DATASOURCE_RECORD_ID
                IN (SELECT at_id
                FROM TRANSACTION_WORKLIST tw
                WHERE
                tw.AT_TRANSACTION_GROUP_ID ='%s')
                AND reason_group = '%s'
                """.formatted(transactionId, expectedMatch);
        try {
            netRevealDatabase.setConnection();
            netRevealDatabase.loadQueryResultSet(query);
            return Integer.parseInt(
                    netRevealDatabase.getSingleColumnValuesFromResultSet("count(1)").get(0)) > 0;
        } finally {
            netRevealDatabase.closeConnection();
        }
    }

    public void connectionResourcesAllocation() {
        netRevealDatabase.setConnection();
    }

    public boolean isMatchFoundNoRsrcReallocation(String transactionId, String expectedMatch) {
        if (transactionId == null || transactionId.isEmpty()) {
            return false;
        }
        String query = """
                SELECT count(1) FROM
                alert_reasons
                WHERE DATASOURCE_RECORD_ID
                IN (SELECT at_id
                FROM TRANSACTION_WORKLIST tw
                WHERE
                tw.AT_TRANSACTION_GROUP_ID ='%s')
                AND reason_group = '%s'
                """.formatted(transactionId, expectedMatch);
        logger.debug(query);
        return Integer.parseInt(netRevealDatabase.loadQueryAndGetColumn(query, "count(1)")) > 0;
    }
    
    public boolean isMatchFoundNoRsrcReallocationId(String entityRefId, String expectedMatch) {
        if (entityRefId == null || entityRefId.isEmpty()) {
            return false;
        }
        String query = """
                SELECT count(1) FROM
                alert_reasons
                WHERE reason_entity_ref_id = '%s'
                AND reason_group = '%s'
                """.formatted(entityRefId, expectedMatch);
        logger.debug(query);
        return Integer.parseInt(netRevealDatabase.loadQueryAndGetColumn(query, "count(1)")) > 0;
    }

    public void closeConnectionResources() {
        netRevealDatabase.closeConnection();
    }



    public ArrayList<String> getTwoEntityKeyNumForSpecificStatusCode() {
        String query = """
            SELECT c.CASE_IDENTIFIER
            FROM CASES c
            JOIN WORKFLOW_WORKITEM w ON w.ENTITY_KEY_NUM = c.CASE_KEY
            JOIN WORKFLOW_STATUSES ws ON w.STATUS_ID = ws.ID AND w.STATUS_CODE = 'S_WLM_CA_059'
            LEFT JOIN WORKFLOW_WORKITEM_FLAG f ON f.WORKFLOW_WORKITEM_ID = w.ID
            WHERE f.WORKFLOW_WORKITEM_ID IS NULL
              AND ROWNUM <= 3
            """;
        netRevealDatabase.loadQueryResultSet(query);
        return netRevealDatabase.getSingleColumnValuesFromResultSet("CASE_IDENTIFIER");
    }


    public ArrayList<String> getLatestCaseIdentifierWithFlag() {
        String query = """
        SELECT c.CASE_IDENTIFIER
        FROM CASES c
        JOIN WORKFLOW_WORKITEM w ON w.ENTITY_KEY_NUM = c.CASE_KEY
        JOIN WORKFLOW_STATUSES ws ON w.STATUS_ID = ws.ID
        LEFT JOIN WORKFLOW_WORKITEM_FLAG f ON f.WORKFLOW_WORKITEM_ID = w.ID
        WHERE f.WORKFLOW_WORKITEM_ID IS NOT NULL
        ORDER BY w.STATUS_TIMESTAMP DESC
        FETCH FIRST ROW ONLY
        """;
        netRevealDatabase.loadQueryResultSet(query);
        ArrayList<String> CaseIdResult = netRevealDatabase.getSingleColumnValuesFromResultSet("CASE_IDENTIFIER");
        return CaseIdResult.isEmpty() ? null : CaseIdResult;
    }

    public boolean isLatestAlertNotFlagged() {
        String sql =
                "SELECT COUNT(f.WORKFLOW_WORKITEM_ID) AS FLAG_CNT " +
                        "FROM ( " +
                        "  SELECT DISTINCT w.ID " +
                        "  FROM ALERT_HEADER a " +
                        "  JOIN WORKFLOW_WORKITEM w ON w.ENTITY_KEY_NUM = a.ALERT_KEY " +
                        "  ORDER BY w.STATUS_TIMESTAMP DESC " +
                        "  FETCH FIRST 1 ROW ONLY " +
                        ") lw " +
                        "LEFT JOIN WORKFLOW_WORKITEM_FLAG f ON f.WORKFLOW_WORKITEM_ID = lw.ID";

        String cntStr = netRevealDatabase.loadQueryAndGetColumn(sql, "FLAG_CNT");
        int cnt;
        try {
            cnt = (cntStr == null || cntStr.isBlank()) ? 0 : Integer.parseInt(cntStr.trim());
        } catch (NumberFormatException e) {
            // Treat unexpected values as flagged (or replace with logging and rethrow if you prefer)
            cnt = Integer.MAX_VALUE;
        }
        return cnt == 0; // true => latest alert has no flag
    }
}






