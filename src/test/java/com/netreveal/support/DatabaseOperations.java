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

    public String getPolicyWithLinkedIntermediaryInstitutionAndPolicyOperations() throws SQLException {
        openConnection();
        String selectQuery = "SELECT policy_id FROM v_operation_details WHERE policy_id IN (SELECT policy_id FROM "
                + "policies WHERE intermediary_id IS NOT NULL OR intermediary_source_ref_id IS NOT NULL) "
                + "fetch first 1 rows only";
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
        String selectQuery = "select c.customer_name, c.customer_category_code, c.customer_source_ref_id, "
                + "c.customer_type_code FROM customers c where c.customer_id = ("
                + "select o.customer_id from operations o where o.operation_id = ("
                + "select (max(o.operation_id)) from operations o))";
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

    public String getCustomerIdWhoHasMostOperations() throws SQLException {
        openConnection();
        String selectQuery = "select c.customer_source_ref_id from customers c where c.customer_id = ("
                + "select o.customer_id from operations o where o.operation_id = ("
                + "SELECT (max(o.operation_id)) from operations o))";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        String customerId = "";
        while (resultSet.next()) {
            customerId = resultSet.getString(1);
        }
        closeConnection();
        return customerId;
    }

    public String getUserIdConnectedToSelectedAlertId(String alertId) throws SQLException {
        openConnection();
        String selectQuery = "select login from users where id = "
                + "(select ww_assigned_to from alert_header where alert_identifier = '" + alertId + "')";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        String login = "";
        while (resultSet.next()) {
            login = resultSet.getString(1);
        }
        closeConnection();
        return login;
    }

    public List<String> getReasonGroupFromAlertReasons(String alertId) throws SQLException {
        openConnection();
        String selectQuery = "select reason_group from alert_reasons where alert_key = "
                + "(select alert_key from v_alerts_list where alert_identifier = '" + alertId + "')";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        List<String> reasonGroup = new ArrayList<>();
        while (resultSet.next()) {
            reasonGroup.add(resultSet.getString("REASON_GROUP"));
        }
        closeConnection();
        return reasonGroup;
    }

    public String getPolicyWithAllDateFieldsFilled() throws SQLException {
        openConnection();
        String selectQuery = "select policy_id from policies"
                + " where NOT (surrender_date IS NULL OR"
                + " beneficiary_clause_last_update IS NULL OR"
                + " last_value_date IS NULL OR"
                + " subscription_date IS NULL OR"
                + " last_single_premium_date IS NULL OR"
                + " last_advance_date IS NULL OR"
                + " last_withdrawal_date IS NULL OR"
                + " effective_date IS NULL OR"
                + " last_reimbursment_date IS NULL)";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        String  policyId = "";
        while (resultSet.next()) {
            policyId = resultSet.getString(1);
        }
        closeConnection();
        return policyId;
    }
}