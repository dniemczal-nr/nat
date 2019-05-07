package com.netreveal.support;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DatabaseConnection {

    private String url = "jdbc:oracle:thin:@IEDC1NKMORA03:1521:or122dv";
    private String user = "NORDEA_UPGR_04";
    private String password = "NORDEA_UPGR_04";
    private Connection connection = null;
    private String basicQuery = "from "
            + "check_definition cd, "
            + "wlm_rule_alert wra, "
            + "alerting_transaction at, "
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

    public void openConnection() {
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");

        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        try {
            connection = DriverManager.getConnection(url, user, password);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void closeConnection() throws SQLException {
        connection.close();
    }

    public List<String> getIndexNameFromDB(String transactionReference) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "select distinct li.index_name "
                + basicQuery
                + "and at.content like '%20 = "
                + transactionReference
                + "%'";
        ResultSet rset = stmt.executeQuery(strSelect);
        List<String> resultList = new ArrayList<>();
        while (rset.next()) {
            String DbIndexName = rset.getString("INDEX_NAME");
            resultList.add(DbIndexName);
        }
        closeConnection();
        return resultList;
    }

    public List<String> getDbCheckNameResultList(
            String transactionReference, String checkName) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "select cd.check_name, "
                + "at.content "
                + basicQuery
                + "and at.content like '%20 = "
                + transactionReference + "%'"
                + "and cd.check_name = '"
                + checkName + "'";
        ResultSet rset = stmt.executeQuery(strSelect);
        List<String> dbCheckNameResultList = new ArrayList<>();
        while (rset.next()) {
            String DbCheckName = rset.getString("CHECK_NAME");
            dbCheckNameResultList.add(DbCheckName);
        }
        closeConnection();
        return dbCheckNameResultList;
    }

    public List<String> getDbdbContentResultList(
            String transactionReference, String checkName) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "select cd.check_name, "
                + "at.content "
                + basicQuery
                + "and at.content like '%20 = "
                + transactionReference + "%'"
                + "and cd.check_name = '"
                + checkName + "'";
        ResultSet rset = stmt.executeQuery(strSelect);
        List<String> dbContentResultList = new ArrayList<>();
        while (rset.next()) {
            String DbContent = rset.getString("CONTENT");
            dbContentResultList.add(DbContent);
        }
        closeConnection();
        return dbContentResultList;
    }
}