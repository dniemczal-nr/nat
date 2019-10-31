package com.netreveal.support;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import static com.util.Config.*;

public class DatabaseConnection {

    private Connection connection = null;
    private String swiftBasicQuery = "from "
            + "check_definition cd, "
            + "wlm_rule_alert wra, "
            + "alerting_transaction1 at, "
            + "alert_match am, "
            + "check_reason cr, "
            + "list_check lc, "
            + "LIST_WITH_DATA_SOURCE_CHECK lwdsc, "
            + "LIST_INDEX li "
            + "where "
            + "cd.id=wra.check_definition_id "
            + "and wra.transaction_id=at.id "
            + "and am.wlm_rule_alert_id=wra.id "
            + "and am.check_reason_id=cr.id "
            + "and cr.id=lc.check_reason_id "
            + "and lc.id=lwdsc.list_check_id "
            + "and lwdsc.list_index_id=li.id "
            + "and lc.check_definition_id=cd.id ";

    private String sepaBatchBasicQuery = "from "
            + "check_definition cd, "
            + "wlm_rule_alert wra, "
            + "alerting_transaction at, "
            + "alert_header1 ah, "
            + "alert_match am, "
            + "check_reason cr, "
            + "list_check lc, "
            + "LIST_WITH_DATA_SOURCE_CHECK lwdsc, "
            + "LIST_INDEX li "
            + "where "
            + "cd.id = wra.check_definition_id "
            + "and wra.transaction_id = at.id "
            + "and at.id = ah.at_id "
            + "and am.wlm_rule_alert_id = wra.id "
            + "and am.check_reason_id = cr.id "
            + "and cr.id = lc.check_reason_id "
            + "and lc.id = lwdsc.list_check_id "
            + "and lwdsc.list_index_id = li.id "
            + "and lc.check_definition_id = cd.id ";

    private void openConnection() {
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        try {
            connection = DriverManager.getConnection(getDBConnectString(), getDBUserName(), getDBPassword());
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    private void closeConnection() throws SQLException {
        connection.close();
    }

    public List<String> getSwiftRealTimeAlertIndexNameFromDb(String transactionReference) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "with alerting_transaction1 as (select * from alerting_transaction order by alert_date desc)"
                + "select distinct li.index_name "
                + swiftBasicQuery
                + "and at.content like '%20 = "
                + transactionReference + "%'"
                + "and rownum = 1";
        ResultSet rset = stmt.executeQuery(strSelect);
        List<String> dbIndexNameResultList = new ArrayList<>();
        while (rset.next()) {
            String dbIndexName = rset.getString("INDEX_NAME");
            dbIndexNameResultList.add(dbIndexName);
        }
        closeConnection();
        return dbIndexNameResultList;
    }

    public List<String> getSwiftAlertCheckNameFromDb(
            String transactionReference, String checkName) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "with alerting_transaction1 as (select * from alerting_transaction order by alert_date desc)"
                + "select cd.check_name "
                + swiftBasicQuery
                + "and at.content like '%20 = "
                + transactionReference + "%' "
                + "and cd.check_name = '"
                + checkName + "' "
                + "and rownum = 1";
        ResultSet rset = stmt.executeQuery(strSelect);
        List<String> dbCheckNameResultList = new ArrayList<>();
        while (rset.next()) {
            String dbCheckName = rset.getString("CHECK_NAME");
            dbCheckNameResultList.add(dbCheckName);
        }
        closeConnection();
        return dbCheckNameResultList;
    }

    public List<String> getMessageContentFromDb(
            String transactionReference, String checkName) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "with alerting_transaction1 as (select * from alerting_transaction order by alert_date desc)"
                + "select cd.check_name, "
                + "at.content "
                + swiftBasicQuery
                + "and at.content like '%20 = "
                + transactionReference + "%' "
                + "and cd.check_name = '"
                + checkName + "' "
                + "and rownum = 1";
        ResultSet rset = stmt.executeQuery(strSelect);
        List<String> dbContentResultList = new ArrayList<>();
        while (rset.next()) {
            String dbContent = rset.getString("CONTENT");
            dbContentResultList.add(dbContent);
        }
        closeConnection();
        return dbContentResultList;
    }

    public String getSwiftBatchAlertIdFromDb(String transactionReference) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "with alerting_transaction1 as (select * from alerting_transaction order by id desc)"
                + "select ah.alert_identifier "
                + "from "
                + "alert_header ah, "
                + "alerting_transaction1 at "
                + "where "
                + "at.batch_info_id = ah.AT_BATCH_INFO_ID "
                + "and at.content like '%20 = "
                + transactionReference + "%' "
                + "and rownum = 1";
        ResultSet rset = stmt.executeQuery(strSelect);
        String dbAlertIdentifier = null;
        while (rset.next()) {
            dbAlertIdentifier = rset.getString("ALERT_IDENTIFIER");
        }
        closeConnection();
        return dbAlertIdentifier;
    }

    public String getSwiftRealTimeAlertIdFromDb(String transactionReference) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "select ah.alert_identifier from alert_header ah \n"
                + "join alerting_transaction at on at.txn_id = ah.AT_MESSAGE_IDENTIFIER\n"
                + "where \n"
                + "at.content like '%20 = " + transactionReference + "%'\n"
                + "and rownum = 1\n"
                + "order by at.ALERT_DATE desc";
        ResultSet rset = stmt.executeQuery(strSelect);
        String dbAlertIdentifier = null;
        while (rset.next()) {
            dbAlertIdentifier = rset.getString("ALERT_IDENTIFIER");
        }
        closeConnection();
        return dbAlertIdentifier;
    }

    public Long getNumberOfAlertsGeneratedByOneBatchMessage(String filename) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "with alert_header1 as (select * from alert_header order by at_batch_info_id desc)"
                + "select count(*) "
                + "from  "
                + "alert_header "
                + "where "
                + "at_batch_info_id = "
                + "(select distinct at_batch_info_id "
                + "from "
                + "alert_header1 "
                + "where "
                + "batch_name like '%"
                + filename + "%' "
                + "and rownum = 1) "
                + "group by at_batch_info_id";
        ResultSet rset = stmt.executeQuery(strSelect);
        Long dbAlertCount = null;
        while (rset.next()) {
            dbAlertCount = rset.getLong("COUNT(*)");
        }
        closeConnection();
        return dbAlertCount;
    }

    public List<String> getSepaBatchAlertCheckNameFromDb(String filename) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "with alert_header1 as (select * from alert_header order by alert_identifier desc)"
                + "select distinct "
                + "cd.check_name "
                + sepaBatchBasicQuery
                + "and at_batch_info_id = (select distinct at_batch_info_id from alert_header1 "
                + "where batch_name like '%"
                + filename + "%' "
                + "and rownum = 1) "
                + "and ah.batch_name like '%"
                + filename + "%'";
        ResultSet rset = stmt.executeQuery(strSelect);
        List<String> dbCheckNameResultList = new ArrayList<>();
        while (rset.next()) {
            String dbCheckName = rset.getString("CHECK_NAME");
            dbCheckNameResultList.add(dbCheckName);
        }
        closeConnection();
        return dbCheckNameResultList;
    }

    public List<String> getSepaBatchAlertIndexNameFromDb(String filename) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "with alert_header1 as (select * from alert_header order by alert_identifier desc)"
                + "select distinct "
                + "li.index_name "
                + sepaBatchBasicQuery
                + "and at_batch_info_id = (select distinct at_batch_info_id from alert_header1 "
                + "where batch_name like '%"
                + filename + "%' "
                + "and rownum = 1) "
                + "and ah.batch_name like '%"
                + filename + "%'";
        ResultSet rset = stmt.executeQuery(strSelect);
        List<String> dbIndexNameResultList = new ArrayList<>();
        while (rset.next()) {
            String dbIndexName = rset.getString("INDEX_NAME");
            dbIndexNameResultList.add(dbIndexName);
        }
        closeConnection();
        return dbIndexNameResultList;
    }

    public String getSepaBatchNameFromDb(String filename) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "with batch_info1 as (select * from batch_info order by start_time desc) "
                + "select "
                + "batch_name "
                + "from "
                + "batch_info1 "
                + "where batch_name like '%"
                + filename + "%'"
                + "and rownum = 1";
        ResultSet rset = stmt.executeQuery(strSelect);
        String dbBatchName = null;
        while (rset.next()) {
            dbBatchName = rset.getString("BATCH_NAME");
        }
        closeConnection();
        return dbBatchName;
    }

    public int getNumberOfDesiredSmbdDetections(String checkName, String viewId, String checkTimePeriod,
                                                String valid) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "with SMBD_detection1 as (select * from SMBD_detection order by DETECTION_TIMESTAMP desc) "
                + "select count(*) "
                + "from "
                + "SMBD_detection1 "
                + "where CHECK_NAME ='"
                + checkName + "'"
                + "and VIEW_ID = '"
                + viewId + "'"
                + "and CHECK_TIME_PERIOD = '"
                + checkTimePeriod + "'"
                + "and VALID = '"
                + valid + "'"
                + "and rownum = 1";
        ResultSet rset = stmt.executeQuery(strSelect);
        int resultCount = 0;
        while (rset.next()) {
            resultCount = rset.getInt("COUNT(*)");
        }
        closeConnection();
        return resultCount;
    }

    public int getNumberOfCustomersWithSourceUniqueIdFromCustomersTable(String customerId) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "select count(*) from customers "
                + "where CUSTOMER_SOURCE_UNIQUE_ID = '"
                + customerId + "'";
        ResultSet rset = stmt.executeQuery(strSelect);
        int dbCustomersCount = 0;
        while (rset.next()) {
            dbCustomersCount = rset.getInt("COUNT(*)");
        }
        closeConnection();
        return dbCustomersCount;
    }

    public int getNumberOfAccountsWithSourceUniqueIdFromCustomersTable(String accountId) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "select count(*) from accounts "
                + "where ACCOUNT_SOURCE_UNIQUE_ID = '"
                + accountId + "'";
        ResultSet rset = stmt.executeQuery(strSelect);
        int dbAccountsCount = 0;
        while (rset.next()) {
            dbAccountsCount = rset.getInt("COUNT(*)");
        }
        closeConnection();
        return dbAccountsCount;
    }

    public void waitForCustomerWithSourceUniqueIdFromCustomersTable(String customerId) throws SQLException {
        long waitTime = 3_600_000;
        long timeout = System.currentTimeMillis() + waitTime;
        while (System.currentTimeMillis() < timeout) {
            if (getNumberOfCustomersWithSourceUniqueIdFromCustomersTable(customerId) > 0) {
                break;
            }
        }
    }

    public void waitForAccountWithSourceUniqueIdFromAccountsTable(String accountId) throws SQLException {
        long waitTime = 3_600_000;
        long timeout = System.currentTimeMillis() + waitTime;
        while (System.currentTimeMillis() < timeout) {
            if (getNumberOfAccountsWithSourceUniqueIdFromCustomersTable(accountId) > 0) {
                break;
            }
        }
    }

    public String getWLMRealTimeAlertStatusFromDb(String alertsID) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "select ws.name from alert_header ah, workflow_statuses ws "
                + "where ah.alert_identifier = '" + alertsID + "' "
                + "and ah.ww_status_id = ws.id";
        ResultSet rset = stmt.executeQuery(strSelect);
        String dbAlertStatus = null;
        while (rset.next()) {
            dbAlertStatus = rset.getString("NAME");
        }
        closeConnection();
        return dbAlertStatus;
    }
}