package com.netreveal.support;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import static com.util.Config.*;

public class DatabaseConnection {

    private Connection connection = null;
    private String basicQuery = "from "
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

    public List<String> getAlertIndexNameFromDB(String transactionReference) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "with alerting_transaction1 as (select * from alerting_transaction order by alert_date desc)"
                + "select distinct li.index_name "
                + basicQuery
                + "and at.content like '%20 = "
                + transactionReference + "%'"
                + "and rownum = 1";
        ResultSet rset = stmt.executeQuery(strSelect);
        List<String> resultList = new ArrayList<>();
        while (rset.next()) {
            String DbIndexName = rset.getString("INDEX_NAME");
            resultList.add(DbIndexName);
        }
        closeConnection();
        return resultList;
    }

    public List<String> getCheckNameFromDb(
            String transactionReference, String checkName) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "with alerting_transaction1 as (select * from alerting_transaction order by alert_date desc)"
                + "select cd.check_name, "
                + "at.content "
                + basicQuery
                + "and at.content like '%20 = "
                + transactionReference + "%' "
                + "and cd.check_name = '"
                + checkName + "' "
                + "and rownum = 1";
        ResultSet rset = stmt.executeQuery(strSelect);
        List<String> dbCheckNameResultList = new ArrayList<>();
        while (rset.next()) {
            String DbCheckName = rset.getString("CHECK_NAME");
            dbCheckNameResultList.add(DbCheckName);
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
                + basicQuery
                + "and at.content like '%20 = "
                + transactionReference + "%' "
                + "and cd.check_name = '"
                + checkName + "' "
                + "and rownum = 1";
        ResultSet rset = stmt.executeQuery(strSelect);
        List<String> dbContentResultList = new ArrayList<>();
        while (rset.next()) {
            String DbContent = rset.getString("CONTENT");
            dbContentResultList.add(DbContent);
        }
        closeConnection();
        return dbContentResultList;
    }

    public String getBatchAlertIdFromDb(String transactionReference) throws SQLException {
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
        String DbAlertIdentifier = null;
        while (rset.next()) {
            DbAlertIdentifier = rset.getString("ALERT_IDENTIFIER");
        }
        closeConnection();
        return DbAlertIdentifier;
    }

    public String getRealTimeAlertIdFromDb(String transactionReference) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "with alerting_transaction1 as (select * from alerting_transaction order by id desc)"
                + "select ah.alert_identifier "
                + "from "
                + "alerting_transaction at, "
                + "alert_header1 ah "
                + "where "
                + "at.txn_id = ah.at_message_identifier "
                + "and at.content like '%20 = "
                + transactionReference + "%' "
                + "and rownum = 1";
        ResultSet rset = stmt.executeQuery(strSelect);
        String DbAlertIdentifier = null;
        while (rset.next()) {
            DbAlertIdentifier = rset.getString("ALERT_IDENTIFIER");
        }
        closeConnection();
        return DbAlertIdentifier;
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
        Long DbAlertCount = null;
        while (rset.next()) {
            DbAlertCount = rset.getLong("COUNT(*)");
        }
        closeConnection();
        return DbAlertCount;
    }

    public void waitForAlertsToBeGenerated(Long desiredNumberOfAlerts, String filename) throws SQLException {
        long waitTime = 3600000;
        long timeout = System.currentTimeMillis() + waitTime;
        while (System.currentTimeMillis() < timeout) {
            if (desiredNumberOfAlerts <= getNumberOfAlertsGeneratedByOneBatchMessage(filename)) {
                break;
            }
        }
    }
}