package com.netreveal.support;

import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static com.util.Config.*;

public class DatabaseOperations {

    private Connection connection = null;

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

    public String getPolicyLinkedToAnyOperation() throws SQLException {
        openConnection();
        String selectQuery = "select policy_id from operations fetch first 1 rows only";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        String policyId = "";
        while (resultSet.next()) {
            policyId = resultSet.getString(1);
        }
        closeConnection();
        return policyId;
    }

    public String getPolicyWithLinkedIntermediaryInstitution() throws SQLException {
        openConnection();
        String selectQuery = "select policy_id from policies where intermediary_id is not null fetch first 1 rows only";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        String policyId = "";
        while (resultSet.next()) {
            policyId = resultSet.getString(1);
        }
        closeConnection();
        return policyId;
    }

    public String getAlertWithLinkedOperationId() throws SQLException {
        openConnection();
        String selectQuery = "SELECT alert_identifier FROM ALERT_HEADER WHERE CUSTOMER_ID IN("
                + "SELECT DISTINCT CUSTOMER_ID FROM OPERATIONS) AND ALERT_KEY IN("
                + "SELECT DISTINCT alert_key FROM ALERT_REASONS WHERE datasource_name = 'Operation')"
                + " fetch first 1 rows only";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        String alertId = "";
        while (resultSet.next()) {
            alertId = resultSet.getString(1);
        }
        closeConnection();
        return alertId;
    }

    public List<String> getOrgUnitsAssignedToUser() throws SQLException {
        openConnection();
        String selectQuery = ""; //TODO: pass the correct query here
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        List<String> listOfOrgUnits = new ArrayList<>();
        while (resultSet.next()) {
            listOfOrgUnits.add(resultSet.getString("ORGUNIT_ID")); //TODO: enter correct orgunit name column
        }
        closeConnection();
        return listOfOrgUnits;
    }

    public Map<String, String> getNameOfCustomerAndCategoryCodeIfCustomerHasOperations() throws SQLException {
        openConnection();
        String selectQuery = "SELECT customer_name, customer_category_code, customer_source_ref_id, customer_type_code "
                + "FROM ALERT_HEADER WHERE CUSTOMER_ID IN(SELECT DISTINCT CUSTOMER_ID FROM OPERATIONS) AND "
                + "ALERT_KEY IN (SELECT DISTINCT alert_key FROM ALERT_REASONS WHERE datasource_name = 'Operation') "
                + "fetch first 1 rows only";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        Map<String, String> hashMap = new HashMap<>();
        while (resultSet.next()) {
            hashMap.put("customer_name", resultSet.getString("CUSTOMER_NAME"));
            hashMap.put("customer_category", resultSet.getString("CUSTOMER_CATEGORY_CODE"));
            hashMap.put("customer_id", resultSet.getString("CUSTOMER_SOURCE_REF_ID"));
            hashMap.put("customer_type", resultSet.getString("CUSTOMER_TYPE_CODE"));
        }
        closeConnection();
        return hashMap;
    }
}