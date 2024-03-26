package com.netreveal.support;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.helperRecords.Role;
import com.netreveal.support.pages.Alert;
import com.netreveal.support.pages.User;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.*;

public class DatabaseDataHandler extends CommonNetRevealPage<DatabaseDataHandler> {

    private final NetRevealDatabase netRevealDatabase = NetRevealDatabase.initNetRevealDatabase();

    public static DatabaseDataHandler initDatabaseDataHandler() {
        return new DatabaseDataHandler().get();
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

        ArrayList<String> numberOfMatchesList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "wl_counts");
        ArrayList<String> statusesList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "alert_status");
        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "alert_identifier");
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
        withs = phantomAlert.getActionNotInAuditLog() != null ? withs
                + ", alerts_with_action_in_audit_log as(\n"
                + "        select ah.alert_key from alert_header ah\n"
                + "        join workflow_action_log wal on wal.entity_key = ah.alert_key\n"
                + "        join workflow_actions wa on wa.id = wal.workflow_action_id\n"
                + "        where ww_domain_code = 'WLM_PEP'\n"
                + "        and wal.entity_name = 'WL Alert'\n"
                + "        and wa.name like '%ZIC%" + phantomAlert.getActionNotInAuditLog() + "%'\n"
                + "        )\n" : withs;

        String joins = "";
        joins = phantomAlert.getActionInAuditLog() != null ? joins
                + "join workflow_action_log wal on wal.entity_key = ah.alert_key\n"
                + "join workflow_actions wa on wa.id = wal.workflow_action_id\n" : joins;

        String conditions = "";
        conditions = phantomAlert.getAlertId() != null ? conditions + " and alert_identifier = '"
                + phantomAlert.getAlertId() + "'\n" : conditions;
        conditions = phantomAlert.getStatus() != null ? conditions + " and ws.name = '"
                + phantomAlert.getStatus() + "'\n" : conditions;
        conditions = phantomAlert.getNumberOfMatches() != null ? conditions + " and wl_counts = "
                + phantomAlert.getNumberOfMatches() + "\n" : conditions;
        conditions = phantomAlert.getActionInAuditLog() != null ? conditions + "and wal.entity_name = 'WL Alert'\n"
                + "and wa.name like '%ZIC%" + phantomAlert.getActionInAuditLog() + "%'\n" : conditions;
        conditions = phantomAlert.getActionNotInAuditLog() != null ? conditions + "and ah.alert_key not in "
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

        ArrayList<String> numberOfMatchesList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "wl_counts");
        ArrayList<String> statusesList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "alert_status");
        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "alert_identifier");
        List<Alert> alertList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertList.add(new Alert(alertIdList.get(i), statusesList.get(i), numberOfMatchesList.get(i)));
        }

        String alertId = alertList.size() > 0 ? alertList.get(0).getAlertId() : "ALERT NOT FOUND";
        logger.info("--- ALERT ID THAT WAS FOUND: " + alertId + " ----");
        scenarioDataContainer.putValue("alertId", alertId);
    }

    public void getFromDbAndStoreAlertsFromAtTransactionGroupIdList(List<String> aTTransactionGroupIdList) {

        String inCondition = null;

        for (String atTransactionGroupId : aTTransactionGroupIdList) {
            inCondition = inCondition == null ? "'" + atTransactionGroupId + "'" : inCondition + ",'"
                    + atTransactionGroupId + "'";
        }

        String query = "SELECT \n"
                + "  AH.alert_identifier as alert_id,\n"
                + "  AR.reason_score as match_score,\n"
                + "  AH.subject_name as subject_name,\n"
                + "  AH.subject_id as subject_id,\n"
                + "  AR.reason_raised_on_list_name as list_name,\n"
                + "  AR.reason_group AS check_name,\n"
                + "  ARC.context as all_match_data,\n"
                + "  ARC.source_system as source_system\n"
                + "FROM alert_reasons AR\n"
                + "JOIN alert_reason_context ARC ON AR.alert_reason_key = ARC.alert_reason_key\n"
                + "JOIN alert_header AH on AR.alert_key=AH.alert_key\n"
                + "where AH.at_transaction_group_id in (" + inCondition + ")";
        netRevealDatabase.loadQueryResultSet(query);

        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "alert_id");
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

        List<Alert> alertList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertList.add(new Alert(alertIdList.get(i),
                    matchScoreList.get(i),
                    subjectNameList.get(i),
                    subjectIdList.get(i),
                    listNameList.get(i),
                    checkNameList.get(i),
                    allMatchDataList.get(i),
                    sourceSystemDataList.get(i),
                    ""
            ));
        }
        scenarioDataContainer.putAlerts(alertList);
    }

    public void getFromDbAndStoreAlertsDataGeneratedInBatchProcessOnDateSpecified(List<String> subjectIdSourceList,
                                                                                  String alertsGenerationDate) {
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
                + "  AH.source_system as source_system\n"
                + "FROM alert_reasons AR\n"
                + "JOIN alert_reason_context ARC ON AR.alert_reason_key = ARC.alert_reason_key\n"
                + "JOIN alert_header AH on AR.alert_key=AH.alert_key\n"
                + "where AH.subject_id in (" + inCondition + ")\n"
                + "and source_system = 'WLM BATCH'\n"
                + "and date(ww_creation_timestamp) = '" + alertsGenerationDate + "'";
        netRevealDatabase.loadQueryResultSet(query);

        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "alert_id");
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

        List<Alert> alertList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertList.add(new Alert(alertIdList.get(i),
                    matchScoreList.get(i),
                    subjectNameList.get(i),
                    subjectIdList.get(i),
                    listNameList.get(i),
                    checkNameList.get(i),
                    allMatchDataList.get(i),
                    sourceSystemDataList.get(i),
                    ""
            ));
        }
        scenarioDataContainer.putAlerts(alertList);
    }

    public String getDateOfLastQaBuild() {
        String query = "select max(last_updated_timestamp) from applications";
        netRevealDatabase.loadQueryResultSet(query);
        return netRevealDatabase.getSingleColumnValuesFromResultSet("max").get(0);
    }

    public String executeSelectStatementAndGetSpecificColumn(String query, String col) {
        netRevealDatabase.loadQueryResultSet(query);
        return netRevealDatabase.getSingleColumnValuesFromResultSet(col).get(0);
    }

    public ResultSet executeSelectStatementAndGetResultSet(String query) {
        netRevealDatabase.loadQueryResultSet(query);
        return netRevealDatabase.getQueryResultSet();
    }

    public void executeUpdateStatementAndCommit(String query) {
        String[] queries = new String[1];
        queries[0] = query;
        netRevealDatabase.executeSqlUpdateQuery(queries);
    }

    public int getNumberOfNewDetections() {
        String query = "SELECT COUNT(1) AS NEW_DETECTIONS FROM SMBD_DETECTION\n"
                + "WHERE DETECTION_TIMESTAMP > CURRENT_TIMESTAMP - 0.4";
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
        return Boolean.parseBoolean(executeSelectStatementAndGetSpecificColumn(queryForError, "ERROR"));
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
        return Boolean.parseBoolean(executeSelectStatementAndGetSpecificColumn(queryImported, "IS_IMPORTED"));
    }

    public LinkedHashMap<String, String> getMapOfCountryCodesAndNamesFromDb() {
        return null;
    }

    public HashSet<Role> getRolesFromResults() throws SQLException {
        String query = """
                select gr.name groupname, rl.name rolename, org.orgunit_code orgname
                from grp_org_dom_role_relations rela,
                groups gr,
                roles rl,
                organization_units org
                where gr.id = rela.group_id
                and rl.id = rela.role_id
                and org.id = rela.organization_id
                and gr.deleted = 'N'
                and rl.deleted = 'N'
                and org.deleted = 'N'
                """;
        HashSet<Role> configuredRoles = new HashSet<>();
        netRevealDatabase.loadQueryResultSet(query);
        ResultSet resultSet = netRevealDatabase.getQueryResultSet();
        resultSet.beforeFirst();
        while (resultSet.next()) {
            configuredRoles.add(new Role(resultSet.getString(1),
                    resultSet.getString(2),
                    resultSet.getString(3)));
        }
        return configuredRoles;
    }

    public HashSet<Role> getRolesFromResults(String orgunit) throws SQLException {
        String query = """
                select gr.name groupname, rl.name rolename, org.orgunit_code orgname
                from grp_org_dom_role_relations rela,
                groups gr,
                roles rl,
                organization_units org
                where gr.id = rela.group_id
                and rl.id = rela.role_id
                and org.id = rela.organization_id
                and gr.deleted = 'N'
                and rl.deleted = 'N'
                and org.deleted = 'N'
                and org.orgunit_code = '%s'
                """.formatted(orgunit);
        HashSet<Role> configuredRoles = new HashSet<>();
        netRevealDatabase.loadQueryResultSet(query);
        ResultSet resultSet = netRevealDatabase.getQueryResultSet();
        resultSet.beforeFirst();
        while (resultSet.next()) {
            configuredRoles.add(new Role(resultSet.getString(1),
                    resultSet.getString(2),
                    resultSet.getString(3)));
        }
        return configuredRoles;
    }
}