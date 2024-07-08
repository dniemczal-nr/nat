package com.netreveal.support;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.Alert;
import com.netreveal.support.pages.User;
import org.openqa.selenium.By;

import java.text.ParseException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.text.SimpleDateFormat;
import java.util.Date;

import static com.google.common.truth.Truth.assertThat;

public class DatabaseDataHandler extends CommonNetRevealPage<DatabaseDataHandler> {

    private NetRevealDatabase netRevealDatabase = NetRevealDatabase.initNetRevealDatabase();
    private SimpleSupport simpleSupport;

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

    public boolean checkTimestampsForId() {
        netRevealDatabase.loadQueryResultSet("SELECT \n"
                + "latest_open_timestamp, ww_creation_timestamp\n"
                + "FROM\n"
                + "ALERT_HEADER\n"
                + "WHERE\n"
                + "alert_identifier = '" + scenarioDataContainer.getValue("alertId") + "';");

        ArrayList<String> latestOpenTimestamp = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "latest_open_timestamp");
        ArrayList<String> wwCreationTimestamp = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "ww_creation_timestamp");
        if (latestOpenTimestamp.toString().equals(wwCreationTimestamp.toString())) {
            return true;
        } else {
            return false;
        }
    }

    public boolean checkPrescreenFlag() {
        netRevealDatabase.loadQueryResultSet("select prescreen_flag"
                + "from bhfs_customers_ext"
                + "where customer_id = '" + scenarioDataContainer.getValue("customerId") + "';");

        ArrayList<String> prescreenFlag = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "prescreen_flag");
        if (prescreenFlag.toString().equals("PR")) {
            return true;
        } else {
            return false;
        }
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

    public String checkValuesOnLookupTable(String queue) {
        netRevealDatabase.loadQueryResultSet("SELECT * FROM lookup WHERE lookup_type = '" + queue + "' "
                + "and lookup_code = 'CA-NonSanctions';");
        ArrayList<String> lookupDesc = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "lookup_desc");
        return lookupDesc.get(0);
    }

    public void checkCustomerOnTable() throws InterruptedException {
        boolean querySuccess = false;
        int timeout = 0;
        while (!querySuccess) {
            netRevealDatabase.loadQueryResultSet("select"
                    + " ww_creation_timestamp, customer_id, customer_category_code, customer_type_code,"
                    + " alert_identifier, alert_tag"
                    + " from alert_header"
                    + " where customer_id like "
                    + "'" + scenarioDataContainer.getValue("customerId") + "'"
                    + " order by ww_creation_timestamp limit 20;");
            ArrayList<String> customerCategoryCode = netRevealDatabase.getSingleColumnValuesFromResultSet(
                    "customer_category_code");
            if (!customerCategoryCode.isEmpty() || timeout == 15) {
                querySuccess = true;
            } else {
                timeout++;
                Thread.sleep(1000 * 5);
            }
        }
    }

    public void checkCustomerOnTableExpectFailure() throws InterruptedException {
        boolean querySuccess = false;
        int timeout = 0;
        while (!querySuccess) {
            netRevealDatabase.loadQueryResultSet("select"
                    + " ww_creation_timestamp, customer_id, customer_category_code, customer_type_code,"
                    + " alert_identifier, alert_tag"
                    + " from alert_header"
                    + " where customer_id like "
                    + "'" + scenarioDataContainer.getValue("customerId") + "'"
                    + " order by ww_creation_timestamp limit 20;");
            ArrayList<String> customerCategoryCode = netRevealDatabase.getSingleColumnValuesFromResultSet(
                    "customer_category_code");
            Thread.sleep(1000 * 10);
            if (customerCategoryCode.isEmpty()) {
                querySuccess = true;
            } else {
                timeout++;
                Thread.sleep(1000 * 5);
                if (timeout >= 10) {
                    return;
                }
            }
        }
    }

    public boolean checkValuesOnAlertTable(String customerCategoryCodeSource, String flag) throws InterruptedException {
        boolean querySuccess = false;
        int timeout = 0;
        while (!querySuccess) {
            if (flag.equals("null")) {
                netRevealDatabase.loadQueryResultSet("select"
                        + " ww_creation_timestamp, customer_id, customer_category_code, customer_type_code,"
                        + " alert_identifier, alert_tag"
                        + " from alert_header"
                        + " where customer_id like "
                        + "'" + scenarioDataContainer.getValue("customerId") + "'"
                        + "and alert_tag is Null"
                        + " order by ww_creation_timestamp limit 20;");
            } else {
                netRevealDatabase.loadQueryResultSet("select"
                        + " ww_creation_timestamp, customer_id, customer_category_code, customer_type_code,"
                        + " alert_identifier, alert_tag"
                        + " from alert_header"
                        + " where customer_id like "
                        + "'" + scenarioDataContainer.getValue("customerId") + "'"
                        + "and alert_tag like '" + flag + "'"
                        + " order by ww_creation_timestamp limit 20;");
            }
            ArrayList<String> customerCategoryCode = netRevealDatabase.getSingleColumnValuesFromResultSet(
                    "customer_category_code");
            if (!customerCategoryCode.isEmpty() || timeout == 15) {
                querySuccess = true;
            } else {
                timeout++;
                Thread.sleep(1000 * 5);
            }
        }
        ArrayList<String> customerCategoryCode = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "customer_category_code");
        ArrayList<String> alertIdentifier = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "alert_identifier");
        ArrayList<String> alertTag = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "alert_tag");
        System.out.println(scenarioDataContainer.getValue("customerId"));
        if (customerCategoryCode.get(0) != null) {
            assertThat(customerCategoryCode.get(0).equals(customerCategoryCodeSource)).isTrue();
            assertThat(alertIdentifier.get(0).equals(scenarioDataContainer.getValue("alertId"))).isTrue();
            if (flag.equals("null")) {

                assertThat(alertTag.get(0)).isNull();
            } else {
                assertThat(alertTag.get(0).equals(flag)).isTrue();
            }
            return true;
        } else {
            return false;
        }
    }


    public boolean checkAssignTimestampOnAlertTable() throws
            InterruptedException, ParseException {
        boolean querySuccess = false;
        int timeout = 0;
        netRevealDatabase.loadQueryResultSet("SELECT\n"
                + "    ah.alert_identifier AS ALERT_IDENTIFIER,\n"
                + "    ah.ww_domain_code AS DOMAIN_CODE,\n"
                + "    ah.customer_id AS CUSTOMER_ID,\n"
                + "    ah.ww_creation_timestamp AS CREATION_TS,\n"
                + "    wal.logtimestamp AS FIRST_ASSIGN_TS,\n"
                + "    wal2.logtimestamp AS CLOSURE_TS,\n"
                + "    GREATEST(ah.ww_creation_timestamp, wal.logtimestamp\n"
                + "    , wal2.logtimestamp) AS LATEST_CHANGE_TS\n"
                + "FROM\n"
                + "    alert_header ah\n"
                + "LEFT JOIN (\n"
                + "    SELECT DISTINCT ON (t1.entity_key_num, t1.entity_name)\n"
                + "        t1.entity_key_num,\n"
                + "        t1.logtimestamp\n"
                + "    FROM\n"
                + "        workflow_action_log t1\n"
                + "    JOIN workflow_actions t2\n"
                + "    ON t1.workflow_action_id = t2.id\n"
                + "    WHERE\n"
                + "         t2.code IN ('A_BHFSIDV_AL_001','A_BHFSIDV_AL_003'\n"
                + "         ,'A_BHFSKYB_AL_001','A_BHFSKYB_AL_002','A_EIM_AL_309','A_EIM_AL_363')\n"
                + "    ORDER BY\n"
                + "        t1.entity_key_num, t1.entity_name, t1.logtimestamp\n"
                + ") wal ON ah.alert_key = wal.entity_key_num\n"
                + "LEFT JOIN (\n"
                + "    SELECT DISTINCT ON (t3.entity_key_num, t3.entity_name)\n"
                + "        t3.entity_key_num,\n"
                + "        t3.logtimestamp\n"
                + "    FROM\n"
                + "        workflow_action_log t3\n"
                + "    JOIN workflow_actions t4\n"
                + "    ON t3.workflow_action_id = t4.id\n"
                + "    WHERE\n"
                + "        t4.code IN ('A_BHFSIDV_AL_012','A_BHFSIDV_AL_013'\n"
                + "        ,'A_BHFSKYB_AL_008','A_BHFSKYB_AL_009')\n"
                + "    ORDER BY\n"
                + "        t3.entity_key_num, t3.entity_name, t3.logtimestamp\n"
                + ") wal2 ON ah.alert_key = wal2.entity_key_num\n"
                + "WHERE\n"
                + "ah.alert_identifier like '" + scenarioDataContainer.getValue("alertId") + "' \n"
                + "AND ah.ww_domain_code IN ('CDD_KYB', 'CDD_IDV');");
        ArrayList<String> firstAssignTs = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "first_assign_ts");
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS");

        Date date = dateFormat.parse(firstAssignTs.get(0));
        SimpleDateFormat dateFormatOutput = new SimpleDateFormat("dd/MM/yyyy, HH:mm:ss");
        String formattedDate = dateFormatOutput.format(date);
        String auditDate = driver.findElement(By.xpath("//td[contains(@class,'ACTION_DATE')]"
                        + "[(following-sibling::td[contains(text(),'Assigned to user test cddinvestigator')])]"))
                .getText();
        System.out.println("Audit date: " + auditDate);
        System.out.println("First Assign TS: " + firstAssignTs.get(0).toString());
        if (formattedDate.equals(auditDate)) {
            return true;
        } else {
            return false;
        }
    }

    public boolean checkCreateTimestampOnAlertTable() throws
            InterruptedException, ParseException {
        boolean querySuccess = false;
        int timeout = 0;
        netRevealDatabase.loadQueryResultSet("SELECT\n"
                + "    ah.alert_identifier AS ALERT_IDENTIFIER,\n"
                + "    ah.ww_domain_code AS DOMAIN_CODE,\n"
                + "    ah.customer_id AS CUSTOMER_ID,\n"
                + "    ah.ww_creation_timestamp AS CREATION_TS,\n"
                + "    wal.logtimestamp AS FIRST_ASSIGN_TS,\n"
                + "    wal2.logtimestamp AS CLOSURE_TS,\n"
                + "    GREATEST(ah.ww_creation_timestamp, wal.logtimestamp\n"
                + "    , wal2.logtimestamp) AS LATEST_CHANGE_TS\n"
                + "FROM\n"
                + "    alert_header ah\n"
                + "LEFT JOIN (\n"
                + "    SELECT DISTINCT ON (t1.entity_key_num, t1.entity_name)\n"
                + "        t1.entity_key_num,\n"
                + "        t1.logtimestamp\n"
                + "    FROM\n"
                + "        workflow_action_log t1\n"
                + "    JOIN workflow_actions t2\n"
                + "    ON t1.workflow_action_id = t2.id\n"
                + "    WHERE\n"
                + "         t2.code IN ('A_BHFSIDV_AL_001','A_BHFSIDV_AL_003'\n"
                + "         ,'A_BHFSKYB_AL_001','A_BHFSKYB_AL_002','A_EIM_AL_309','A_EIM_AL_363')\n"
                + "    ORDER BY\n"
                + "        t1.entity_key_num, t1.entity_name, t1.logtimestamp\n"
                + ") wal ON ah.alert_key = wal.entity_key_num\n"
                + "LEFT JOIN (\n"
                + "    SELECT DISTINCT ON (t3.entity_key_num, t3.entity_name)\n"
                + "        t3.entity_key_num,\n"
                + "        t3.logtimestamp\n"
                + "    FROM\n"
                + "        workflow_action_log t3\n"
                + "    JOIN workflow_actions t4\n"
                + "    ON t3.workflow_action_id = t4.id\n"
                + "    WHERE\n"
                + "        t4.code IN ('A_BHFSIDV_AL_012','A_BHFSIDV_AL_013'\n"
                + "        ,'A_BHFSKYB_AL_008','A_BHFSKYB_AL_009')\n"
                + "    ORDER BY\n"
                + "        t3.entity_key_num, t3.entity_name, t3.logtimestamp\n"
                + ") wal2 ON ah.alert_key = wal2.entity_key_num\n"
                + "WHERE\n"
                + "ah.alert_identifier like '" + scenarioDataContainer.getValue("alertId") + "' \n"
                + "AND ah.ww_domain_code IN ('CDD_KYB', 'CDD_IDV');");
        ArrayList<String> creationTs = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "creation_ts");
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

        Date date = dateFormat.parse(creationTs.get(0));
        SimpleDateFormat dateFormatOutput = new SimpleDateFormat("dd/MM/yyyy, HH:mm:ss");
        String formattedDate = dateFormatOutput.format(date);
        String auditDate = driver.findElement(By.xpath("//td[contains(@class,'ACTION_DATE')]"
                        + "[(following-sibling::td[contains(text(),'Created Alert')])]"))
                .getText();
        if (formattedDate.equals(auditDate)) {
            return true;
        } else {
            return false;
        }
    }

    public boolean checkCloseTimestampOnAlertTable() throws
            InterruptedException, ParseException {
        boolean querySuccess = false;
        int timeout = 0;
        netRevealDatabase.loadQueryResultSet("SELECT\n"
                + "    ah.alert_identifier AS ALERT_IDENTIFIER,\n"
                + "    ah.ww_domain_code AS DOMAIN_CODE,\n"
                + "    ah.customer_id AS CUSTOMER_ID,\n"
                + "    ah.ww_creation_timestamp AS CREATION_TS,\n"
                + "    wal.logtimestamp AS FIRST_ASSIGN_TS,\n"
                + "    wal2.logtimestamp AS CLOSURE_TS,\n"
                + "    GREATEST(ah.ww_creation_timestamp, wal.logtimestamp\n"
                + "    , wal2.logtimestamp) AS LATEST_CHANGE_TS\n"
                + "FROM\n"
                + "    alert_header ah\n"
                + "LEFT JOIN (\n"
                + "    SELECT DISTINCT ON (t1.entity_key_num, t1.entity_name)\n"
                + "        t1.entity_key_num,\n"
                + "        t1.logtimestamp\n"
                + "    FROM\n"
                + "        workflow_action_log t1\n"
                + "    JOIN workflow_actions t2\n"
                + "    ON t1.workflow_action_id = t2.id\n"
                + "    WHERE\n"
                + "         t2.code IN ('A_BHFSIDV_AL_001','A_BHFSIDV_AL_003'\n"
                + "         ,'A_BHFSKYB_AL_001','A_BHFSKYB_AL_002','A_EIM_AL_309','A_EIM_AL_363')\n"
                + "    ORDER BY\n"
                + "        t1.entity_key_num, t1.entity_name, t1.logtimestamp\n"
                + ") wal ON ah.alert_key = wal.entity_key_num\n"
                + "LEFT JOIN (\n"
                + "    SELECT DISTINCT ON (t3.entity_key_num, t3.entity_name)\n"
                + "        t3.entity_key_num,\n"
                + "        t3.logtimestamp\n"
                + "    FROM\n"
                + "        workflow_action_log t3\n"
                + "    JOIN workflow_actions t4\n"
                + "    ON t3.workflow_action_id = t4.id\n"
                + "    WHERE\n"
                + "        t4.code IN ('A_BHFSIDV_AL_012','A_BHFSIDV_AL_013'\n"
                + "        ,'A_BHFSKYB_AL_008','A_BHFSKYB_AL_009')\n"
                + "    ORDER BY\n"
                + "        t3.entity_key_num, t3.entity_name, t3.logtimestamp\n"
                + ") wal2 ON ah.alert_key = wal2.entity_key_num\n"
                + "WHERE\n"
                + "ah.alert_identifier like '" + scenarioDataContainer.getValue("alertId") + "' \n"
                + "AND ah.ww_domain_code IN ('CDD_KYB', 'CDD_IDV');");
        ArrayList<String> closureTs = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "closure_ts");
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS");

        Date date = dateFormat.parse(closureTs.get(0));
        SimpleDateFormat dateFormatOutput = new SimpleDateFormat("dd/MM/yyyy, HH:mm:ss");
        String formattedDate = dateFormatOutput.format(date);
        String auditDate = driver.findElement(By.xpath("//td[contains(@class,'ACTION_DATE')]"
                        + "[(following-sibling::td[contains(text(),'Close - Accept')])]"))
                .getText();
        if (formattedDate.equals(auditDate)) {
            return true;
        } else {
            return false;
        }
    }

    public boolean checkKYBFieldsCustomers() throws ParseException {
        netRevealDatabase.loadQueryResultSet("SELECT "
                + "ORBIS_ID,"
                + "KYP_ADMIN_URL,"
                + "BVD_SEARCH_RESULT,"
                + "BR_RESULT,"
                + "BVD_SOURCE,"
                + "BVD_SOURCE_DATE "
                + "FROM"
                + " BHFS_CUSTOMERS_EXT "
                + "WHERE CUSTOMER_ID = '" + scenarioDataContainer.getValue("customerId") + "'");

        ArrayList<String> orbisId = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "ORBIS_ID");
        ArrayList<String> kypAdminUrl = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "KYP_ADMIN_URL");
        ArrayList<String> bvdSearchResult = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "BVD_SEARCH_RESULT");
        ArrayList<String> brResult = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "BR_RESULT");
        ArrayList<String> bvdSource = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "BVD_SOURCE");
        ArrayList<String> bvdSourceDate = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "BVD_SOURCE_DATE");
        if (orbisId.get(0) != null) {
            SimpleDateFormat inputDateFormat = new SimpleDateFormat("dd/MM/yyyy, HH:mm:ss");
            SimpleDateFormat outputDateFormat = new SimpleDateFormat("yyyy-MM-dd");
            Date date = inputDateFormat.parse(scenarioDataContainer.getValue("sourceDate"));
            String inputString = scenarioDataContainer.getValue("adminUrl");
            String last7Chars = inputString.substring(inputString.length() - 7);

            assertThat(orbisId.get(0).equals(scenarioDataContainer.getValue("orbisId"))).isTrue();
            assertThat(kypAdminUrl.get(0).equals(last7Chars)).isTrue();
            assertThat(bvdSearchResult.get(0).equals(scenarioDataContainer.getValue("searchResult"))).isTrue();
            assertThat(brResult.get(0).equals(scenarioDataContainer.getValue("businessEntityReviewResult"))).isTrue();
            assertThat(bvdSource.get(0).equals(scenarioDataContainer.getValue("source"))).isTrue();
            assertThat(bvdSourceDate.get(0).equals(outputDateFormat.format(date))).isTrue();
            return true;
        } else {

            return false;
        }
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
                    sourceSystemDataList.get(i)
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
                    sourceSystemDataList.get(i)
            ));
        }
        scenarioDataContainer.putAlerts(alertList);
    }

    public String getDateOfLastQaBuild() {
        String query = "select max(last_updated_timestamp) from applications";
        netRevealDatabase.loadQueryResultSet(query);
        return netRevealDatabase.getSingleColumnValuesFromResultSet("max").get(0);
    }
}