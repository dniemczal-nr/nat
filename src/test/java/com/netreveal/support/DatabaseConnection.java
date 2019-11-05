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

    public String getCustomerWithSourceUniqueIdFromCustomersTable(String customerId) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "select CUSTOMER_ID from customers "
                + "where CUSTOMER_SOURCE_UNIQUE_ID = '"
                + customerId + "'";
        ResultSet rset = stmt.executeQuery(strSelect);
        String dbCustomer = null;
        while (rset.next()) {
            dbCustomer = rset.getString("CUSTOMER_ID");
        }
        closeConnection();
        return dbCustomer;
    }

    public String getCustomerWithPepFlagFromCustomersTable() throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "SELECT CUSTOMER_SOURCE_REF_ID FROM CUSTOMERS WHERE PEP_FLAG_INGESTED='Y' AND ROWNUM = 1";
        ResultSet rset = stmt.executeQuery(strSelect);
        String dbCustomer = null;
        while (rset.next()) {
            dbCustomer = rset.getString("CUSTOMER_SOURCE_REF_ID");
        }
        closeConnection();
        return dbCustomer;
    }

    public String getCustomerWithNoPepFlagAndNoEobFlagFromCustomersTable() throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "SELECT CUSTOMER_SOURCE_REF_ID FROM CUSTOMERS"
                + " WHERE PEP_FLAG_INGESTED != 'Y' AND EMPLOYEE_OF_THE_BANK IS NULL AND ROWNUM = 1";
        ResultSet rset = stmt.executeQuery(strSelect);
        String dbCustomer = null;
        while (rset.next()) {
            dbCustomer = rset.getString("CUSTOMER_SOURCE_REF_ID");
        }
        closeConnection();
        return dbCustomer;
    }

    public String getTheHighestExternalAlertId() throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "select alert_id"
                + " from(select alert_identifier as alert_id"
                + " from v_alerts_list"
                + " where source_system = 'EXTERNAL'"
                + " order by alert_identifier desc)"
                + " where rownum=1";
        ResultSet rset = stmt.executeQuery(strSelect);
        String id = null;
        while (rset.next()) {
            id = rset.getString("alert_id");
        }
        closeConnection();
        if (id == null || id.isEmpty()) {
            id = "A2000000001";
        }
        return id;
    }
}