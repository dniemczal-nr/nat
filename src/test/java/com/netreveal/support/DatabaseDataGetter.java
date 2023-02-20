package com.netreveal.support;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.Alert;
import com.netreveal.support.pages.User;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
//FORBEASTCORE

public class DatabaseDataGetter extends CommonNetRevealPage<DatabaseDataGetter> {

    private NetRevealDatabase netRevealDatabase = NetRevealDatabase.initNetRevealDatabase();
    private SimpleSupport simpleSupport;

    public static DatabaseDataGetter initDatabaseDataGetter() {
        return new DatabaseDataGetter().get();
    }

    public void storeAllUsersData() {
        netRevealDatabase.loadQueryResultSet("select * from USERS");

        ArrayList<String> loginList = netRevealDatabase.getSingleColumnValuesExecutingSelectQuery(
                "login");
        ArrayList<String> userDbIdList = netRevealDatabase.getSingleColumnValuesExecutingSelectQuery(
                "id");
        ArrayList<String> userFirstNameList = netRevealDatabase.getSingleColumnValuesExecutingSelectQuery(
                "first_name");
        ArrayList<String> userLastNameList = netRevealDatabase.getSingleColumnValuesExecutingSelectQuery(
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

        ArrayList<String> numberOfMatchesList = netRevealDatabase.getSingleColumnValuesExecutingSelectQuery(
                "wl_counts");
        ArrayList<String> statusesList = netRevealDatabase.getSingleColumnValuesExecutingSelectQuery(
                "alert_status");
        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesExecutingSelectQuery(
                "alert_identifier");
        List<Alert> alertList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertList.add(new Alert(alertIdList.get(i), statusesList.get(i), numberOfMatchesList.get(i)));
        }
        scenarioDataContainer.putAlerts(alertList);
    }

    //FORBEASTCORE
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
        conditions = phantomAlert.getId() != null ? conditions + " and alert_identifier = '"
                + phantomAlert.getId() + "'\n" : conditions;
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
        System.out.println(query);
        netRevealDatabase.loadQueryResultSet(query);

        ArrayList<String> numberOfMatchesList = netRevealDatabase.getSingleColumnValuesExecutingSelectQuery(
                "wl_counts");
        ArrayList<String> statusesList = netRevealDatabase.getSingleColumnValuesExecutingSelectQuery(
                "alert_status");
        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesExecutingSelectQuery(
                "alert_identifier");
        List<Alert> alertList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertList.add(new Alert(alertIdList.get(i), statusesList.get(i), numberOfMatchesList.get(i)));
        }

        String alertId = alertList.size() > 0 ? alertList.get(0).getId() : "ALERT NOT FOUND";
        logger.info("--- ALERT ID THAT WAS FOUND: " + alertId + " ----");
        scenarioDataContainer.putValue("alertId", alertId);
    }
}


