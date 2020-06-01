package com.netreveal.support;

import org.openqa.selenium.InvalidArgumentException;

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
        String selectQuery =
                "SELECT policy_id FROM("
                        + "SELECT"
                        + "(select trunc(op.RUN_TIMESTAMP) from dual) as RUN_DATE,"
                        + " op.OPERATION_ID,"
                        + " op.OPERATION_SOURCE_REF_ID AS OPERATION_REF,"
                        + " op.POLICY_ID,"
                        + " pol.POLICY_SOURCE_REF_ID AS POLICY_REF,"
                        + " op.TXN_TYPE_CODE,"
                        + " tt.TXN_TYPE_DESC,"
                        + " op.TXN_CHANNEL_CODE,"
                        + " tc.TXN_CHANNEL_DESC,"
                        + " op.PAYMENT_METHOD,"
                        + " CASE op.IBAN"
                        + " WHEN null THEN 'NONE'"
                        + " END AS IBAN,"
                        + " op.BIC,"
                        + " op.ACCOUNT_NUMBER,"
                        + " CASE op.FOREIGN_FLAG"
                        + " WHEN 'Y' THEN 'YES'"
                        + " WHEN 'N' THEN 'NO'"
                        + " ELSE 'UNKNOWN'"
                        + " END AS FOREIGN_FLAG,"
                        + " op.SOURCE_OF_FUNDS_FLAG,"
                        + " op.UNUSUAL_PAYMENT_METHOD_FLAG,"
                        + " op.REIMBURSEMENT_FLAG,"
                        + " CASE op.PROGRAMMED_FLAG"
                        + " WHEN 'M' THEN 'MONTHLY'"
                        + " WHEN 'S' THEN 'BIANNUAL'"
                        + " WHEN 'T' THEN 'QUATERLY'"
                        + " ELSE 'AD-HOC'"
                        + " END AS PROGRAMMED_FLAG,"
                        + " op.REJECTED_FLAG,"
                        + " op.TXN_AMOUNT_BASE,"
                        + " op.CURRENCY_CODE_BASE,"
                        + " CASE op.CREDIT_DEBIT_CODE"
                        + " WHEN 'D' THEN 'DEBIT'"
                        + " WHEN 'C' THEN 'CREDIT'"
                        + " ELSE 'NON FINANCIAL EVENT'"
                        + " END AS CREDIT_DEBIT_DESC"
                        + " FROM OPERATIONS op"
                        + " JOIN POLICIES pol on op.POLICY_ID = pol.POLICY_ID"
                        + " JOIN TRANSACTION_TYPE tt ON  op.TXN_TYPE_CODE = tt.TXN_TYPE_CODE"
                        + " JOIN TRANSACTION_CHANNEL tc ON op.TXN_CHANNEL_CODE = tc.TXN_CHANNEL_CODE"
                        + ")";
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

    public String getAlertFromQaDecisions() throws SQLException {
        openConnection();
        String selectQuery = "SELECT alert_identifier FROM ALERT_HEADER "
                + "WHERE alert_key IN (SELECT DISTINCT alert_key FROM QA_DECISIONS) "
                + "fetch first 1 rows only";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        String alertId = "";
        while (resultSet.next()) {
            alertId = resultSet.getString(1);
        }
        closeConnection();
        return alertId;
    }

    public String getCommentForAlertIdFromQaDecisions(String alertId) throws SQLException {
        openConnection();
        String selectQuery = "SELECT comment_text FROM qa_decisions "
                + "WHERE alert_key = (SELECT alert_key FROM ALERT_HEADER WHERE alert_identifier = '" + alertId + "') "
                + "fetch first 1 rows only";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        String comment = "";
        while (resultSet.next()) {
            comment = resultSet.getString(1);
        }
        closeConnection();
        return comment;
    }

    public String getDecisionForAlertIdFromQaDecisions(String alertId) throws SQLException {
        openConnection();
        String selectQuery = "SELECT decision FROM qa_decisions "
                + "WHERE alert_key = (SELECT alert_key FROM ALERT_HEADER WHERE alert_identifier = '" + alertId + "') "
                + "fetch first 1 rows only";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        String decision = "";
        while (resultSet.next()) {
            decision = resultSet.getString(1);
        }
        closeConnection();
        return decision;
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

    public String getFirstAndLastNameOfUserAssignedToAlert(String alertId) throws SQLException {
        openConnection();
        String selectQuery =
                "select IS_ASSIGNED_TO_USERNAME from ALERT_HEADER where ALERT_IDENTIFIER = '" + alertId + "'";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        String firstAndLastNameOfUser = "";
        while (resultSet.next()) {
            firstAndLastNameOfUser = resultSet.getString(1);
        }
        closeConnection();
        return firstAndLastNameOfUser;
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

    public String getAlertIdFromAlertHeaderWithSelectedOrgUnit() throws SQLException {
        openConnection();
        String selectQuery = "select alert_identifier from alert_header where "
                + "(alert_identifier like 'WSS%' or alert_identifier like 'WSB%') and "
                + "(ww_orgunit_code = 'ES' or ww_orgunit_code = 'IT' or ww_orgunit_code = 'FR' "
                + "or ww_orgunit_code = 'ID') and is_assigned_to_username = 'unassigned' order by alert_identifier, "
                + "wlm_alert_type desc";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        String firstAlertId = "";
        while (resultSet.next()) {
            firstAlertId = resultSet.getString(1);
        }
        closeConnection();
        return firstAlertId;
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
                + " last_reimbursment_date IS NULL) fetch first 1 rows only";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        String policyId = "";
        while (resultSet.next()) {
            policyId = resultSet.getString(1);
        }
        closeConnection();
        return policyId;
    }

    public List<String> getAlertsFromQueue(String queueName) throws SQLException {
        openConnection();
        String selectQuery = "";
        switch (queueName) {
            case "WLM Alert Analyst L1 Indonesia":
                selectQuery = "select alert_identifier from alert_header where ww_orgunit_code = 'ID'"
                        + "and is_assigned_to_username= 'unassigned' and ww_domain_code = 'WLM_PEP'"
                        + "and ww_status_code = 'S_EIM_AL_004'";
                break;
            case "WLM Investigator L2 Indonesia":
                selectQuery = "select alert_identifier from alert_header where ww_orgunit_code = 'ID'"
                        + "and is_assigned_to_username= 'unassigned' and ww_domain_code = 'WLM_PEP'"
                        + "and ww_status_code = 'S_AXA_GC_AL_002'";
                break;
            default:
                throw new InvalidArgumentException("Incorrect queue name.");
        }
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        List<String> alertsList = new ArrayList<>();
        while (resultSet.next()) {
            alertsList.add(resultSet.getString("ALERT_IDENTIFIER"));
        }
        closeConnection();
        return alertsList;
    }

    /**
     * returning customer_source_ref_ID which is different than customer_source_unique_ID and has any operations
     */
    public String getCustomerRefIdWhichHasOperations() throws SQLException {
        openConnection();
        String selectQuery = "select customer_source_ref_id from customers where customer_id in (select unique"
                + "(customer_id) from operations where customer_id in (select customer_id from customers where "
                + "customer_source_ref_id != customer_source_unique_id)) fetch first 1 rows only";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        String customerId = "";
        while (resultSet.next()) {
            customerId = resultSet.getString(1);
        }
        closeConnection();
        return customerId;
    }

    public String getCustomerNameUsingRefId(String customerRefId) throws SQLException {
        openConnection();
        String selectQuery = "select customer_name from customers where customer_source_ref_id = "
                + "'" + customerRefId + "'";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        String customerName = "";
        while (resultSet.next()) {
            customerName = resultSet.getString(1);
        }
        closeConnection();
        return customerName;
    }

    public String getBatchProcessingStatus() throws SQLException {
        openConnection();
        String selectQuery = "select bi.batch_name, bi.batch_state, ba.name "
                + "from batch_info bi left outer join business_areas ba on ba.id=bi.business_area_id "
                + "where batch_state not in (-5,-10)";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        String status = "";
        while (resultSet.next()) {
            status = resultSet.getString(1);
        }
        closeConnection();
        return status;
    }

    public String waitUntilProcessingIsOver(String batchName) throws SQLException {
        openConnection();
        String selectQuery = "select bi.batch_name "
                + "from batch_info bi left outer join business_areas ba on ba.id=bi.business_area_id "
                + "where batch_state not in (-5,-10) and batch_name = '%" + batchName + "%'";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        String status = "";
        while (resultSet.next()) {
            status = resultSet.getString(1);
        }
        closeConnection();
        return status;
    }

    public int generateOddAlerts() throws SQLException {
        openConnection();

        String updateQuery = "update customer_dynamic set need_rescore_flag = 'Y' where customer_ID in "
                + "(select customer_id from alert_header where ww_domain_id = '11' and ww_orgunit_code = "
                + "'ES' and ww_status_code = 'S_CDDODD_AL_02')";
        String commitQuery = "commit";
        String countOfCustomerInScope = "select count(customer_id) from V_CDD_CUSTOMER_INSCOPE";
        int countOfProcessingCustomers;

        Statement statement = connection.createStatement();
        statement.executeQuery(updateQuery);
        statement.executeQuery(commitQuery);

        ResultSet resultSet = statement.executeQuery(countOfCustomerInScope);
        countOfProcessingCustomers = Integer.parseInt(resultSet.getString(0));

        closeConnection();

        return countOfProcessingCustomers;
    }
}