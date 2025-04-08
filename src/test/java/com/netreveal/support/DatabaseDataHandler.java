package com.netreveal.support;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.Alert;
import com.netreveal.support.pages.User;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class DatabaseDataHandler extends CommonNetRevealPage<DatabaseDataHandler> {

    private NetRevealDatabase netRevealDatabase = NetRevealDatabase.initDatabase();
    private AutoTestDatabase autoTestDatabase = AutoTestDatabase.initDatabase();
    private SimpleSupport simpleSupport;
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();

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

    public Boolean waitForIndexationEnd() throws InterruptedException {
        netRevealDatabase.loadQueryResultSet("select * "
                + "from server_states "
                + "where current_state != new_state");
        ArrayList<String> iDList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "ID");
        int timeout = 0;
        while (iDList.size() > 0) {
            System.out.println(iDList.size() + " : Remaining operations");
            Thread.sleep(1000 * 120);
            netRevealDatabase.loadQueryResultSet("select * "
                    + "from server_states "
                    + "where current_state != new_state");
            iDList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                    "ID");
            if (timeout >= 90) {
                return false;
            }
            timeout++;
        }
        return true;
    }

    public Boolean checkIfIndexationEnded() {
        netRevealDatabase.loadQueryResultSet("SELECT * "
                + "FROM SERVER_STATES WHERE CURRENT_STATE "
                + "!= NEW_STATE AND TOPIC LIKE '%INDEX%'");
        ArrayList<String> iDList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "ID");
        if (iDList.size() > 0) {
            return false;
        }
        return true;
    }


    public Boolean checkIfListImportEnded() {
        netRevealDatabase.loadQueryResultSet("SELECT * "
                + "FROM LIST_DEFINITION "
                + "WHERE IMPORT_STATE NOT IN ('-5')");
        ArrayList<String> iDList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "ID");
        if (iDList.size() > 0) {
            return false;
        }
        return true;
    }

    public void cleanUpMatchType() throws SQLException {
        netRevealDatabase.executeUpdateQuery("UPDATE match_type SET\n"
                + "\tDESCRIPTION = 'Free Text Match >= 85% + threshold 86%'\n"
                + "\t,DISTANCE_TYPE = 2\n"
                + "WHERE description_key = 'Free Text Match (RBI) >= 86%'\n");
        netRevealDatabase.executeUpdateQuery("UPDATE match_type SET\n"
                + "\tDESCRIPTION = 'Fuzzy Match >= 85% + threshold 86%'\n"
                + "\t,DISTANCE_TYPE = 3\n"
                + "WHERE description_key = 'Fuzzy Match (RBI) >= 86%'\n");
        netRevealDatabase.executeUpdateQuery("UPDATE match_type SET\n"
                + "\tDESCRIPTION = 'Weighted Free Text Match >= 80% + OSA Plus, + updated: extraWordPenalty, firstLetterMissmatchPenalty, missingWordPenalty, weigths'\n"
                + "WHERE description_key = 'Weighted Free Text Match (RBI) >= 80%'\n");
        netRevealDatabase.executeUpdateQuery("UPDATE match_type SET\n"
                + "\tDESCRIPTION = 'Weighted Free Text Match >= 85% + updated extraWordPenalty, firstLetterMissmatchPenalty, missingWordPenalty, weigths'\n"
                + "WHERE description_key = 'Weighted Free Text Match (RBI) >= 85%'\n");
        netRevealDatabase.executeUpdateQuery("UPDATE match_type SET\n"
                + "\tDESCRIPTION = 'Weighted Free Text Match >= 85% + threshold 86%, + updated extraWordPenalty, firstLetterMissmatchPenalty, missingWordPenalty, weigths'\n"
                + "WHERE description_key = 'Weighted Free Text Match (RBI) >= 86%'\n");
        netRevealDatabase.executeUpdateQuery("UPDATE match_type SET\n"
                + "\tDESCRIPTION = 'Weighted Free Text Match >= 90% + updated extraWordPenalty, firstLetterMissmatchPenalty, missingWordPenalty, weigths'\n"
                + "WHERE description_key = 'Weighted Free Text Match (RBI) >= 90%'\n");
        netRevealDatabase.executeUpdateQuery("UPDATE match_type SET\n"
                + "\tDESCRIPTION = 'Weighted Free Text Match >= 95% + updated extraWordPenalty, firstLetterMissmatchPenalty, missingWordPenalty, weigths'\n"
                + "WHERE description_key = 'Weighted Free Text Match (RBI) >= 95%'\n");
        netRevealDatabase.executeUpdateQuery("INSERT INTO db_scripts (dcr_no, dcr_desc, date_applied, version)\n"
                + "SELECT COALESCE(MAX(dcr_no), 0) + 1, 'IDC-35526#cleanup92_match_type_v1.sql', CURRENT_TIMESTAMP, 'R1.2.0' FROM db_scripts\n");
    }

    public void cleanUpGTfieldType() throws SQLException {
        netRevealDatabase.executeUpdateQuery("UPDATE DATA_SOURCE_FIELD\n"
                + "   SET IS_DELETED = 1\n"
                + "WHERE DATA_SOURCE_ID in (SELECT ID FROM DATA_SOURCE WHERE NAME in ('GenericTransaction', 'RBRO_GenericTransaction')\n"
                + "   AND FIELD_NAME IN\n"
                + "      ('creditor_agent_address'\n"
                + "      ,'debtor_text_test'\n"
                + "      ,'ftr_account_names_organisation_exception_'\n"
                + "      ,'ftr_valid_account_name_80_'\n"
                + "      ,'instructed_agent_address'\n"
                + "      ,'instructed_reimbursement_agent_address'\n"
                + "      ,'instructing_agent_address'\n"
                + "      ,'instructing_reimbursement_agent_address'\n"
                + "      ,'intermediary_agent_address'\n"
                + "      ,'is_payment'\n"
                + "      ,'non_eu/ewr_transaction'\n"
                + "      ,'previous_instructing_agent_address'\n"
                + "      ,'senderbic6_equal_debtor_agent_bic6'\n"
                + "      ,'senderbic6_equal_debtor_agent_name_bic6'\n"
                + "      ,'ultimate_creditor_address'\n"
                + "      ,'ultimate_debtor_address'\n"
                + "      ,'3rd_reimbursement_agent_address'\n"
                + "      ,'59_acc_exists'))\n");
        netRevealDatabase.executeUpdateQuery("INSERT INTO db_scripts (dcr_no, dcr_desc, date_applied, version)\n"
                + "SELECT COALESCE(MAX(dcr_no), 0) + 1, 'IDC-35526#cleanup92_GTfields_v3.sql', CURRENT_TIMESTAMP, 'R1.2.0' FROM db_scripts");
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
        List<Alert> alertList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertList.add(new Alert(alertIdList.get(i), statusesList.get(i), numberOfMatchesList.get(i)));
        }
        scenarioDataContainer.putAlerts(alertList);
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
        scenarioDataContainer.putValue("justUsedSqlQuery", query);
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
                + "  AH.source_system as source_system,\n"
                + "  AR.reason_raised_on_ref_id as watchlist_index\n"
                + "FROM alert_reasons AR\n"
                + "JOIN alert_reason_context ARC ON AR.alert_reason_key = ARC.alert_reason_key\n"
                + "JOIN alert_header AH on AR.alert_key=AH.alert_key\n"
                + "where AH.at_transaction_group_id in (" + inCondition + ")";
        netRevealDatabase.loadQueryResultSet(query);
        scenarioDataContainer.putValue("justUsedSqlQuery", query);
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
        ArrayList<String> watchlistIndexList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "watchlist_index");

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
                    watchlistIndexList.get(i)
            ));
        }
        scenarioDataContainer.putAlerts(alertList);
    }

    public void getFromDbAndStoreAlertsDataGeneratedInBatchProcessOnDateSpecified(List<String> subjectIdSourceList,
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
                + "  AR.reason_raised_on_ref_id as watchlist_index\n"
                + "FROM alert_reasons AR\n"
                + "JOIN alert_reason_context ARC ON AR.alert_reason_key = ARC.alert_reason_key\n"
                + "JOIN alert_header AH on AR.alert_key=AH.alert_key\n"
                + "where AH.subject_id in (" + inCondition + ")\n"
                + "and source_system = 'WLM BATCH'\n"
                + "and to_char(ww_creation_timestamp, 'YYYY-MM-DD HH24:MI:SS') >= '" + alertsGenerationDate + "'";
        netRevealDatabase.loadQueryResultSet(query);
        scenarioDataContainer.putValue("justUsedSqlQuery", query);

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
        ArrayList<String> watchlistIndexList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "watchlist_index");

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
                    watchlistIndexList.get(i)
            ));
        }
        scenarioDataContainer.putAlerts(alertList);
    }

    public void changeZurichOrgUnitFlags() {
        String query = testDataHandler.readLocalFile("./testFiles/sqlQueries/zic_orgunits_flags.txt");
        netRevealDatabase.loadQueryResultSet(query);
    }

    public String getDateTimeOfLastQaBuild() {
        String query = "select max(last_updated_timestamp) from applications";
        netRevealDatabase.loadQueryResultSet(query);
        return netRevealDatabase.getSingleColumnValuesFromResultSet("max").get(0);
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

    public String getFromQueryResultFirstValueOfColumn(String query, String columnName) {
        netRevealDatabase.loadQueryResultSet(query);
        ArrayList<String> resultList = netRevealDatabase.getSingleColumnValuesFromResultSet(columnName);
        if (resultList.size() == 0) {
            return null;
        } else {
            return netRevealDatabase.getSingleColumnValuesFromResultSet(columnName).get(0);
        }
    }

    public void updateCurrentdayInDb(String newCurrentday) {
        String query = "UPDATE CALENDAR_STATE SET currentday = '" + newCurrentday + "'\n"
                + "WHERE ROWNUM = 1";
        netRevealDatabase.loadQueryResultSet(query);
        logger.info("CURRENTDAY updated in DB to '" + newCurrentday + "'");
    }
}