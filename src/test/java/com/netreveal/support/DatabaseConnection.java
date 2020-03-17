package com.netreveal.support;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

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

    public List<String> getBranchList() throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "select distinct BRANCH_ID , BRANCH_NAME from branch";
        ResultSet rset = stmt.executeQuery(strSelect);
        ArrayList<String> dbBranchResultList = new ArrayList<>();
        while (rset.next()) {
            String dbBranchName = rset.getString("BRANCH_ID") + " " + rset.getString("BRANCH_NAME");
            dbBranchResultList.add(dbBranchName);
        }
        closeConnection();
        return dbBranchResultList;
    }

    public List<String> getMarketList() throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "SELECT DISTINCT BGL_MARKET_NAME FROM BRANCH WHERE BGL_MARKET_NAME IS NOT NULL";
        ResultSet rset = stmt.executeQuery(strSelect);
        ArrayList<String> dbMarketNameResultList = new ArrayList<>();
        while (rset.next()) {
            String dbMarketName = rset.getString("BGL_MARKET_NAME");
            dbMarketNameResultList.add(dbMarketName);
        }
        closeConnection();
        return dbMarketNameResultList;
    }

    public boolean listIsEmpty(ArrayList<String> list) {
        return list.isEmpty();
    }

    public List<String> getBusinessLineList() throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "select distinct BGL_BUSINESS_LINE_NAME from branch "
                + "WHERE BGL_BUSINESS_LINE_NAME IS NOT NULL";
        ResultSet rset = stmt.executeQuery(strSelect);
        ArrayList<String> dbBusinessLineResultList = new ArrayList<>();
        while (rset.next()) {
            String dbBusinessLine = rset.getString("BGL_BUSINESS_LINE_NAME");
            dbBusinessLineResultList.add(dbBusinessLine);
        }
        closeConnection();
        return dbBusinessLineResultList;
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
        String strSelect = "select alert_id "
                + "from(select alert_identifier as alert_id "
                + "from v_alerts_list "
                + "where source_system = 'EXTERNAL' "
                + "and alert_identifier like 'A99%' "
                + "order by alert_identifier desc) "
                + "where rownum=1";
        ResultSet rset = stmt.executeQuery(strSelect);
        String id = null;
        while (rset.next()) {
            id = rset.getString("alert_id");
        }
        closeConnection();
        if (id == null || id.isEmpty()) {
            id = "NULL";
        }
        return id;
    }

    public ArrayList<String> getAlertIdListFromAlertsListViewWithConditions(
            Map<String, String> conditions) throws SQLException {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "SELECT ALERT_IDENTIFIER FROM V_ALERTS_LIST WHERE";
        try {
            for (String key : conditions.keySet()) {
                switch (key.toLowerCase()) {
                    case "alert source":
                        strSelect = addToQueryAlertSourceCondition(strSelect, conditions.get(key).toLowerCase());
                        break;
                    case "type/sub-type":
                        strSelect = addToQueryDomainNameCondition(strSelect, conditions.get(key).toLowerCase());
                        break;
                    case "fs flag":
                        strSelect = addToQueryFsFlagCondition(strSelect, conditions.get(key).toLowerCase());
                        break;
                    case "employee of bank":
                        strSelect = addToQueryIsCustomerEmployeeOfBankCondition(
                                strSelect, conditions.get(key).toLowerCase());
                        break;
                    case "customer has any ongoing case":
                        strSelect = addToQueryIsCustomerHasAnyOngoingCaseCondition(
                                strSelect, conditions.get(key).toLowerCase());
                        break;
                    case "status":
                        strSelect = addToQueryStatusCondition(strSelect, conditions.get(key).toLowerCase());
                        break;
                    default:
                        break;
                }
            }
            ResultSet rset = stmt.executeQuery(strSelect + ";");
            ArrayList<String> dbAlertIdList = new ArrayList<>();
            while (rset.next()) {
                String dbAlertId = rset.getString("ALERT_IDENTIFIER");
                dbAlertIdList.add(dbAlertId);
            }
            closeConnection();
            return dbAlertIdList;

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public String getAlertIdFromAlertsListViewWithConditions(Map<String, String> conditions) throws Exception {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "SELECT ALERT_IDENTIFIER FROM V_ALERTS_LIST_FORTIS WHERE";
        try {
            for (String key : conditions.keySet()) {
                switch (key.toLowerCase()) {
                    case "source":
                        strSelect = addToQueryAlertSourceCondition(strSelect, conditions.get(key).toLowerCase());
                        break;
                    case "type/sub-type":
                        strSelect = addToQueryDomainNameCondition(strSelect, conditions.get(key).toLowerCase());
                        break;
                    case "fs flag":
                    case "fs incident flag":
                        strSelect = addToQueryFsFlagCondition(strSelect, conditions.get(key).toLowerCase());
                        break;
                    case "employee of bank":
                        strSelect = addToQueryIsCustomerEmployeeOfBankCondition(
                                strSelect, conditions.get(key).toLowerCase());
                        break;
                    case "customer has any ongoing case":
                        strSelect = addToQueryIsCustomerHasAnyOngoingCaseCondition(
                                strSelect, conditions.get(key).toLowerCase());
                        break;
                    case "status":
                        strSelect = addToQueryStatusCondition(strSelect, conditions.get(key).toLowerCase());
                        break;
                    case "org unit":
                    case "organization unit":
                        strSelect = addToQueryOrgunitCondition(strSelect, conditions.get(key).toLowerCase());
                        break;
                    case "assigned to":
                    case "assignedto":
                        strSelect = addToQueryAssignedToCondition(strSelect, conditions.get(key).toLowerCase());
                        break;
                    case "if user has made any actions on alert":
                        strSelect = addToQueryAnyChangesOnAlertCondition(strSelect, conditions.get(key).toLowerCase());
                        break;
                    case "last created":
                        strSelect = addToQueryLastCreatedAlertCondition(strSelect, conditions.get(key).toLowerCase());
                        break;
                    case "branch is not null":
                        strSelect = addToQueryBranchIsNotNullCondition(strSelect, conditions.get(key).toLowerCase());
                        break;
                    default:
                        break;
                }
            }
            ResultSet rset = stmt.executeQuery(strSelect + " AND ROWNUM = 1");
            String dbAlertId = null;
            while (rset.next()) {
                dbAlertId = rset.getString("ALERT_IDENTIFIER");
            }
            closeConnection();
            return dbAlertId;

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    private String addToQueryIsCustomerHasAnyOngoingCaseCondition(String strSelect, String condition) throws Exception {
        String anyOngoingCase;
        switch (condition.toLowerCase()) {
            case "no":
                anyOngoingCase = "customer_source_ref_id  NOT IN  (SELECT DISTINCT a.customer_source_ref_id FROM "
                        + "V_ALERTS_LIST_Fortis a "
                        + "JOIN "
                        + "(SELECT a.customer_source_ref_id as customer_source_ref_id, MIN(c.created_on) as first_case "
                        + "FROM V_ALERTS_LIST_Fortis a INNER JOIN v_case_entity_fortis c "
                        + "ON a.case_identifier = c.IDENTIFIER "
                        + "GROUP BY a.customer_source_ref_id) sub2 "
                        + "ON a.customer_source_ref_id = sub2.customer_source_ref_id "
                        + "WHERE a.creation_timestamp > sub2.first_case) ";
                break;
            case "yes":
                anyOngoingCase = "customer_source_ref_id  IN  (SELECT DISTINCT a.customer_source_ref_id FROM "
                        + "V_ALERTS_LIST_Fortis a "
                        + "JOIN "
                        + "(SELECT a.customer_source_ref_id as customer_source_ref_id, MIN(c.created_on) as first_case "
                        + "FROM V_ALERTS_LIST_Fortis a INNER JOIN v_case_entity_fortis c "
                        + "ON a.case_identifier = c.IDENTIFIER "
                        + "GROUP BY a.customer_source_ref_id) sub2 "
                        + "ON a.customer_source_ref_id = sub2.customer_source_ref_id "
                        + "WHERE a.creation_timestamp > sub2.first_case) ";
                break;
            default:
                throw new Exception("Exception: Ongoing case param not recognised!");
        }
        if (strSelect.substring(strSelect.lastIndexOf(" ") + 1).toLowerCase().equals("where")) {
            strSelect = strSelect + " " + anyOngoingCase;
        } else {
            strSelect = strSelect + " AND " + anyOngoingCase;
        }
        return strSelect;
    }

    private String addToQueryFsFlagCondition(String strSelect, String condition) throws Exception {
        String fsFlag;
        switch (condition.toLowerCase()) {
            case "no":
                fsFlag = "(FS_INCIDENT_FLAG != 'Y' or FS_INCIDENT_FLAG IS NULL)";
                break;
            case "yes":
                fsFlag = "FS_INCIDENT_FLAG = 'Y'";
                break;
            default:
                throw new Exception("Exception: Fs Incident flag not recognised!");
        }
        if (strSelect.substring(strSelect.lastIndexOf(" ") + 1).toLowerCase().equals("where")) {
            strSelect = strSelect + " " + fsFlag;
        } else {
            strSelect = strSelect + " AND " + fsFlag;
        }
        return strSelect;
    }

    private String addToQueryIsCustomerEmployeeOfBankCondition(String strSelect, String condition) throws Exception {
        String employeeOfBank;
        switch (condition.toLowerCase()) {
            case "no":
                employeeOfBank = "customer_source_ref_id IN  "
                        + "(Select customer_source_ref_id from customers where orgunit_code != 'FRTSLUSTF')";
                break;
            case "yes":
                employeeOfBank = "customer_source_ref_id IN  "
                        + "(Select customer_source_ref_id from customers where orgunit_code = 'FRTSLUSTF')";
                break;
            default:
                throw new Exception("Exception: Employee of Bank parameter not recognised!");
        }
        if (strSelect.substring(strSelect.lastIndexOf(" ") + 1).toLowerCase().equals("where")) {
            strSelect = strSelect + " " + employeeOfBank;
        } else {
            strSelect = strSelect + " AND " + employeeOfBank;
        }
        return strSelect;
    }

    private String addToQueryAlertSourceCondition(String strSelect, String condition) throws Exception {
        String alertSource;
        switch (condition.toLowerCase()) {
            case "manual":
                alertSource = "SOURCE_SYSTEM = 'MANUAL'";
                break;
            case "external":
                alertSource = "SOURCE_SYSTEM = 'EXTERNAL'";
                break;
            case "sm":
                alertSource = "SOURCE_SYSTEM = 'SM'";
                break;
            default:
                throw new Exception("Exception: Alert Source not recognised!");
        }
        if (strSelect.substring(strSelect.lastIndexOf(" ") + 1).toLowerCase().equals("where")) {
            strSelect = strSelect + " " + alertSource;
        } else {
            strSelect = strSelect + " AND " + alertSource;
        }
        return strSelect;
    }

    private String addToQueryDomainNameCondition(String strSelect, String condition) throws Exception {
        String domainName;
        switch (condition.toLowerCase()) {
            case "ca - non sensitive":
                domainName = "DOMAIN_NAME ='CA - Non Sensitive'";
                break;
            case "ca - sensitive":
                domainName = "DOMAIN_NAME ='CA - Sensitive'";
                break;
            case "uar – escalated bh":
                domainName = "DOMAIN_NAME ='UAR – Escalated BH'";
                break;
            case "external trigger":
                domainName = "DOMAIN_NAME ='External Trigger'";
                break;
            default:
                throw new Exception("Exception: Type/sub-type not recognised!");
        }
        if (strSelect.substring(strSelect.lastIndexOf(" ") + 1).toLowerCase().equals("where")) {
            strSelect = strSelect + " " + domainName;
        } else {
            strSelect = strSelect + " AND " + domainName;
        }
        return strSelect;
    }

    private String addToQueryStatusCondition(String strSelect, String condition) throws Exception {
        String statusName;
        switch (condition.toLowerCase()) {
            case "new":
                statusName = "STATUS_NAME ='New'";
                break;
            case "linked":
                statusName = "STATUS_NAME ='Linked'";
                break;
            case "escalated":
                statusName = "STATUS_NAME ='Escalated'";
                break;
            default:
                throw new Exception("Exception: Status not recognised!");
        }
        if (strSelect.substring(strSelect.lastIndexOf(" ") + 1).toLowerCase().equals("where")) {
            strSelect = strSelect + " " + statusName;
        } else {
            strSelect = strSelect + " AND " + statusName;
        }
        return strSelect;
    }

    private String addToQueryOrgunitCondition(String strSelect, String condition) throws Exception {
        String domainName;
        switch (condition.toLowerCase()) {
            case "merchant":
                domainName = "ORGUNIT ='Merchant'";
                break;
            case "commercial":
                domainName = "ORGUNIT ='Commercial'";
                break;
            case "employee":
            case "employees":
                domainName = "ORGUNIT ='Employees'";
                break;
            case "retail banking":
                domainName = "ORGUNIT ='Retail Banking'";
                break;
            case "private banking":
                domainName = "ORGUNIT ='Private Banking'";
                break;
            default:
                throw new Exception("Exception: Orgunit not recognised!");
        }
        if (strSelect.substring(strSelect.lastIndexOf(" ") + 1).toLowerCase().equals("where")) {
            strSelect = strSelect + " " + domainName;
        } else {
            strSelect = strSelect + " AND " + domainName;
        }
        return strSelect;
    }

    private String addToQueryAssignedToCondition(String strSelect, String condition) throws Exception {
        String domainName;
        switch (condition.toLowerCase()) {
            case "tech l2 investigator":
                domainName = "ASSIGNED_TO ='Tech L2 Investigator'";
                break;
            case "tech l1 analyst":
                domainName = "ASSIGNED_TO ='Tech L1 Analyst'";
                break;
            default:
                throw new Exception("Exception: Owner not recognised!");
        }
        if (strSelect.substring(strSelect.lastIndexOf(" ") + 1).toLowerCase().equals("where")) {
            strSelect = strSelect + " " + domainName;
        } else {
            strSelect = strSelect + " AND " + domainName;
        }
        return strSelect;
    }

    private String addToQueryAnyChangesOnAlertCondition(String strSelect, String condition) throws Exception {
        String domainName;
        switch (condition.toLowerCase()) {
            case "yes":
                domainName = "CREATION_TIMESTAMP !=STATUS_TIMESTAMP";
                break;
            case "no":
                domainName = "CREATION_TIMESTAMP =STATUS_TIMESTAMP";
                break;
            default:
                throw new Exception("Exception: Owner not recognised!");
        }
        if (strSelect.substring(strSelect.lastIndexOf(" ") + 1).toLowerCase().equals("where")) {
            strSelect = strSelect + " " + domainName;
        } else {
            strSelect = strSelect + " AND " + domainName;
        }
        return strSelect;
    }

    private String addToQueryLastCreatedAlertCondition(String strSelect, String condition) throws Exception {
        String domainName;
        switch (condition.toLowerCase()) {
            case "yes":
                domainName = "CREATION_TIMESTAMP !=STATUS_TIMESTAMP";
                break;

            default:
                throw new Exception("Exception: Owner not recognised!");
        }
        if (strSelect.substring(strSelect.lastIndexOf(" ") + 1).toLowerCase().equals("where")) {
            strSelect = strSelect + " " + domainName;
        } else {
            strSelect = strSelect + " AND " + domainName;
        }
        return strSelect;
    }

    private String addToQueryBranchIsNotNullCondition(String strSelect, String condition) throws Exception {
        String domainName;
        switch (condition.toLowerCase()) {
            case "yes":
                domainName = "BRANCH_NAME IS NOT NULL";
                break;

            default:
                throw new Exception("Exception: There is no alert with filled branch parameter!");
        }
        if (strSelect.substring(strSelect.lastIndexOf(" ") + 1).toLowerCase().equals("where")) {
            strSelect = strSelect + " " + domainName;
        } else {
            strSelect = strSelect + " AND " + domainName;
        }
        return strSelect;
    }

    public String getAlertCategory(String alertId) throws Exception {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "SELECT DISTINCT ALERT_CATEGORY_DESC FROM V_ALERT_DETAILS_AML_FORTIS"
                + " WHERE ALERT_IDENTIFIER='" + alertId + "'";
        ResultSet rset = stmt.executeQuery(strSelect);
        String dbAlertCategory = null;
        while (rset.next()) {
            dbAlertCategory = rset.getString("ALERT_CATEGORY_DESC");
        }
        closeConnection();
        return dbAlertCategory;
    }

    public String getAlertFromTheDatabase(String alertId) throws Exception {
        openConnection();
        Statement stmt = connection.createStatement();
        String strSelect = "SELECT ALERT_IDENTIFIER FROM V_ALERT_DETAILS_AML_FORTIS"
                + " WHERE ALERT_IDENTIFIER ='" + alertId + "'";
        ResultSet rset = stmt.executeQuery(strSelect);
        String dbAlertIdentifier = null;
        while (rset.next()) {
            dbAlertIdentifier = rset.getString("ALERT_IDENTIFIER");
        }
        closeConnection();
        return dbAlertIdentifier;
    }
}

