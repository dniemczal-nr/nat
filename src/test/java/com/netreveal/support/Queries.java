package com.netreveal.support;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

import static org.awaitility.Awaitility.await;

public class Queries {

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

    public List<String> getSwiftRealTimeAlertIndexNameFromDb(String transactionReference) throws SQLException {
        List<String> dbIndexNameResultList = new ArrayList<>();
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String strSelect = "with alerting_transaction1 as"
                    + " (select * from alerting_transaction order by alert_date desc)"
                    + "select distinct li.index_name "
                    + swiftBasicQuery
                    + "and at.content like '%20 = "
                    + transactionReference + "%'"
                    + "and rownum = 1";
            ResultSet rset = stmt.executeQuery(strSelect);
            while (rset.next()) {
                String dbIndexName = rset.getString("INDEX_NAME");
                dbIndexNameResultList.add(dbIndexName);
            }
        }
        return dbIndexNameResultList;
    }

    public List<String> getSwiftAlertCheckNameFromDb(
            String transactionReference, String checkName) throws SQLException {
        List<String> dbCheckNameResultList = new ArrayList<>();
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String strSelect = "with alerting_transaction1 as "
                    + "(select * from alerting_transaction order by alert_date desc)"
                    + "select cd.check_name "
                    + swiftBasicQuery
                    + "and at.content like '%20 = "
                    + transactionReference + "%' "
                    + "and cd.check_name = '"
                    + checkName + "' "
                    + "and rownum = 1";
            ResultSet rset = stmt.executeQuery(strSelect);
            while (rset.next()) {
                String dbCheckName = rset.getString("CHECK_NAME");
                dbCheckNameResultList.add(dbCheckName);
            }
        }
        return dbCheckNameResultList;
    }

    public List<String> getMessageContentFromDb(
            String transactionReference, String checkName) throws SQLException {
        List<String> dbContentResultList = new ArrayList<>();
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String strSelect = "with alerting_transaction1 as "
                    + "(select * from alerting_transaction order by alert_date desc)"
                    + "select cd.check_name, "
                    + "at.content "
                    + swiftBasicQuery
                    + "and at.content like '%20 = "
                    + transactionReference + "%' "
                    + "and cd.check_name = '"
                    + checkName + "' "
                    + "and rownum = 1";
            ResultSet rset = stmt.executeQuery(strSelect);
            while (rset.next()) {
                String dbContent = rset.getString("CONTENT");
                dbContentResultList.add(dbContent);
            }
        }
        return dbContentResultList;
    }

    public String getSwiftBatchAlertIdFromDb(String transactionReference) throws SQLException {
        String dbAlertIdentifier = "";
        try (Connection connection = DatabaseConnection.getConnection()) {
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
            while (rset.next()) {
                dbAlertIdentifier = rset.getString("ALERT_IDENTIFIER");
            }
        }
        return dbAlertIdentifier;
    }

    public String getSwiftRealTimeAlertIdFromDb(String transactionReference) throws SQLException {
        String dbAlertIdentifier = "";
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String strSelect = "select ah.alert_identifier from alert_header ah \n"
                    + "join alerting_transaction at on at.txn_id = ah.AT_MESSAGE_IDENTIFIER\n"
                    + "where \n"
                    + "at.content like '%20 = " + transactionReference + "%'\n"
                    + "and rownum = 1\n"
                    + "order by at.ALERT_DATE desc";
            ResultSet rset = stmt.executeQuery(strSelect);
            while (rset.next()) {
                dbAlertIdentifier = rset.getString("ALERT_IDENTIFIER");
            }
        }
        return dbAlertIdentifier;
    }

    public long getNumberOfAlertsGeneratedByOneBatchMessage(String filename) throws SQLException {
        long dbAlertCount = 0;
        try (Connection connection = DatabaseConnection.getConnection()) {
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
            while (rset.next()) {
                dbAlertCount = rset.getLong("COUNT(*)");
            }
        }
        return dbAlertCount;
    }

    public List<String> getSepaBatchAlertCheckNameFromDb(String filename) throws SQLException {
        List<String> dbCheckNameResultList = new ArrayList<>();
        try (Connection connection = DatabaseConnection.getConnection()) {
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
            while (rset.next()) {
                String dbCheckName = rset.getString("CHECK_NAME");
                dbCheckNameResultList.add(dbCheckName);
            }
        }
        return dbCheckNameResultList;
    }

    public List<String> getSepaBatchAlertIndexNameFromDb(String filename) throws SQLException {
        List<String> dbIndexNameResultList = new ArrayList<>();
        try (Connection connection = DatabaseConnection.getConnection()) {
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
            while (rset.next()) {
                String dbIndexName = rset.getString("INDEX_NAME");
                dbIndexNameResultList.add(dbIndexName);
            }
        } catch (NoClassDefFoundError error) {
            return dbIndexNameResultList;
        }
        return dbIndexNameResultList;
    }

    public String getSepaBatchNameFromDb(String filename) throws SQLException {
        String dbBatchName = "";
        try (Connection connection = DatabaseConnection.getConnection()) {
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
            while (rset.next()) {
                dbBatchName = rset.getString("BATCH_NAME");
            }
        }
        return dbBatchName;
    }

    public int getNumberOfDesiredSmbdDetections(String checkName, String viewId, String checkTimePeriod,
                                                String valid) throws SQLException {
        int resultCount = 0;
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String strSelect = "with SMBD_detection1 "
                    + "as (select * from SMBD_detection order by DETECTION_TIMESTAMP desc) "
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
            while (rset.next()) {
                resultCount = rset.getInt("COUNT(*)");
            }
        }
        return resultCount;
    }

    public void waitForCustomerWithSourceUniqueIdFromCustomersTable(String customerId) {
        await()
                .atMost(1, TimeUnit.HOURS)
                .pollDelay(100, TimeUnit.MILLISECONDS)
                .pollInterval(5, TimeUnit.MINUTES)
                .until(() -> getNumberOfCustomersWithSourceUniqueIdFromCustomersTable(customerId) > 0);
    }

    private int getNumberOfCustomersWithSourceUniqueIdFromCustomersTable(String customerId) throws SQLException {
        int dbCustomersCount = 0;
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String strSelect = "select count(*) from customers "
                    + "where CUSTOMER_SOURCE_UNIQUE_ID = '"
                    + customerId + "'";
            ResultSet rset = stmt.executeQuery(strSelect);
            while (rset.next()) {
                dbCustomersCount = rset.getInt("COUNT(*)");
            }
        } catch (NoClassDefFoundError error) {
            return dbCustomersCount;
        }
        return dbCustomersCount;
    }

    public void waitForAccountWithSourceUniqueIdFromAccountsTable(String accountId) {
        await()
                .atMost(1, TimeUnit.HOURS)
                .pollDelay(100, TimeUnit.MILLISECONDS)
                .pollInterval(5, TimeUnit.MINUTES)
                .until(() -> getNumberOfAccountsWithSourceUniqueIdFromCustomersTable(accountId) > 0);
    }

    private int getNumberOfAccountsWithSourceUniqueIdFromCustomersTable(String accountId) throws SQLException {
        int dbAccountsCount = 0;
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String strSelect = "select count(*) from accounts "
                    + "where ACCOUNT_SOURCE_UNIQUE_ID = '"
                    + accountId + "'";
            ResultSet rset = stmt.executeQuery(strSelect);
            while (rset.next()) {
                dbAccountsCount = rset.getInt("COUNT(*)");
            }
        } catch (NoClassDefFoundError error) {
            return dbAccountsCount;
        }
        return dbAccountsCount;
    }

    public String getWlmRealTimeAlertStatusFromDb(String alertsID) throws SQLException {
        String dbAlertStatus = "";
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String strSelect = "select ws.name from alert_header ah, workflow_statuses ws "
                    + "where ah.alert_identifier = '" + alertsID + "' "
                    + "and ah.ww_status_id = ws.id";
            ResultSet rset = stmt.executeQuery(strSelect);
            while (rset.next()) {
                dbAlertStatus = rset.getString("NAME");
            }
        }
        return dbAlertStatus;
    }

    public void waitForAlertGenerationForCustomer(String customerId, Map<String, String> parameters) {
        await().atMost(1, TimeUnit.HOURS)
                .pollDelay(100, TimeUnit.MILLISECONDS)
                .pollInterval(2, TimeUnit.MINUTES)
                .until(() -> getNumberOfAlertsOfCustomer(customerId, parameters) > 0);
    }

    private int getNumberOfAlertsOfCustomer(String customerId, Map<String, String> parameters) throws SQLException {
        String strSelect = "SELECT COUNT(*) FROM ALERT_HEADER ah \n"
                + "join alert_reasons ar on ar.ALERT_KEY = ah.ALERT_KEY \n"
                + "WHERE ah.customer_id = ? \n"
                + "AND ah.source_system = ? \n"
                + "AND REASON_NAME = ?";
        int alertCount = 0;
        try (Connection connection = DatabaseConnection.getConnection()) {
            PreparedStatement stmt = connection.prepareStatement(strSelect);
            stmt.setString(1, customerId);
            stmt.setString(2, parameters.get("Source system"));
            stmt.setString(3, parameters.get("Alert Reason"));
            ResultSet rset = stmt.executeQuery();
            while (rset.next()) {
                alertCount = rset.getInt("COUNT(*)");
            }
        }
        return alertCount;
    }

    public int getNumberOfAlerts(String domain, String source, String status) throws SQLException {
        String strSelect = "SELECT COUNT(*) FROM ALERT_HEADER "
                + "WHERE WW_DOMAIN_CODE = '" + domain + "' "
                + "AND SOURCE_SYSTEM = '" + source + "' "
                + "AND WW_STATUS_CODE = (SELECT CODE from WORKFLOW_STATUSES "
                + "WHERE NAME = '" + status + "')";
        int alertCount = 0;
        try (Connection connection = DatabaseConnection.getConnection()) {
            PreparedStatement stmt = connection.prepareStatement(strSelect);
            ResultSet rset = stmt.executeQuery();
            while (rset.next()) {
                alertCount = rset.getInt("COUNT(*)");
                System.out.println("Alerts in desired status:" + alertCount);
            }
        }
        return alertCount;
    }

    private void updateAlertStatusInWorkflowWorkitemTable(String domain, String source, String statusBefore,
                                                          String desiredStatus) throws SQLException {
        String strUpdate = "update WORKFLOW_WORKITEM set "
                + "LATEST_ACTION_TIMESTAMP=CURRENT_TIMESTAMP,"
                + "STATUS_ID=(select ID from WORKFLOW_STATUSES "
                + "where CODE=(select CODE from WORKFLOW_STATUSES where NAME = '" + desiredStatus + "')),"
                + "STATUS_TIMESTAMP=CURRENT_TIMESTAMP,"
                + "STATUS_CODE=(select CODE from WORKFLOW_STATUSES where NAME = '" + desiredStatus + "'),"
                + "LATEST_ACTION_REASON_ID = (select ID from WORKFLOW_ACTION_REASONS "
                + "where CODE='" + desiredStatus + "') "
                + "where ENTITY_KEY in (select * from (select ALERT_KEY from ALERT_HEADER "
                + "where WW_DOMAIN_CODE = '" + domain + "' and SOURCE_SYSTEM='" + source + "' "
                + "and WW_STATUS_CODE=(select CODE from WORKFLOW_STATUSES where NAME = '" + statusBefore + "')"
                + "order by EVENT_DATE desc) where ROWNUM = 1)";
        try (Connection connection = DatabaseConnection.getConnection()) {
            PreparedStatement stmt = connection.prepareStatement(strUpdate);
            stmt.executeUpdate(strUpdate);
        }
    }

    private void updateAlertStatusInAlertHeaderTable(String domain, String source, String statusBefore,
                                                     String desiredStatus) throws SQLException {
        String strUpdate = "update ALERT_HEADER set "
                + "WW_ASSIGNED_BY_USERNAME = '',"
                + "WW_ASSIGNED_TO_USERNAME = '',"
                + "WW_CREATED_BY_USERID = 0,"
                + "WW_CREATED_BY_USERNAME = 'admin lastname',"
                + "WW_LATEST_ACTION_TIMESTAMP = CURRENT_TIMESTAMP,"
                + "WW_LATEST_ACTION_USERID = 0,"
                + "WW_LATEST_ACTION_USERNAME = 'admin lastname',"
                + "WW_STATUS_ACTIVE_FLAG = (SELECT ACTIVE_FLAG from WORKFLOW_STATUSES "
                + "where NAME = '" + desiredStatus + "'), "
                + "WW_STATUS_ID = (select ID from WORKFLOW_STATUSES where NAME = '" + desiredStatus + "'),"
                + "WW_EXECUTION_TIMESTAMP = null,"
                + "WW_STATUS_CODE=(select CODE from WORKFLOW_STATUSES where NAME = '" + desiredStatus + "'),"
                + "WW_LATEST_ACTION_REASON_ID = (select ID from WORKFLOW_ACTION_REASONS "
                + "where CODE =(select CODE from WORKFLOW_STATUSES where NAME = '" + desiredStatus + "')) "
                + "where ALERT_KEY in (select * from (select ALERT_KEY from ALERT_HEADER "
                + "where WW_DOMAIN_CODE = '" + domain + "' and SOURCE_SYSTEM = '" + source + "' "
                + "and WW_STATUS_CODE = (select CODE from WORKFLOW_STATUSES where NAME = '" + statusBefore + "') "
                + "order by EVENT_DATE desc) where ROWNUM = 1)";
        try (Connection connection = DatabaseConnection.getConnection()) {
            PreparedStatement stmt = connection.prepareStatement(strUpdate);
            stmt.executeUpdate(strUpdate);
        }
    }

    private void updateAlertStatus(String domain, String source, String statusBefore, String desiredStatus)
            throws SQLException {
        updateAlertStatusInAlertHeaderTable(domain, source, statusBefore, desiredStatus);
        updateAlertStatusInWorkflowWorkitemTable(domain, source, statusBefore, desiredStatus);
    }

    public void updateAlertsStatusIfThereAreNoAlertsInDesiredStatus(String domain, String source, String statusBefore,
                                                                    String desiredStatus) throws SQLException {
        if (getNumberOfAlerts(domain, source, desiredStatus) == 0) {
            updateAlertStatus(domain, source, statusBefore, desiredStatus);
        }
    }

    public String getCaseNameById(String caseId) throws SQLException {
        String strSelect = "SELECT CASE_NAME FROM CASES\n"
                + "WHERE CASE_IDENTIFIER = ?";
        String caseName = "";
        try (Connection connection = DatabaseConnection.getConnection()) {
            PreparedStatement stmt = connection.prepareStatement(strSelect);
            stmt.setString(1, caseId);
            ResultSet resultSet = stmt.executeQuery();
            while (resultSet.next()) {
                caseName = resultSet.getString("CASE_NAME");
            }
        }
        return caseName;
    }

    public String getDisclosureStatusById(String id) throws SQLException {
        String strSelect = "SELECT STATUS FROM V_DFRM_CASES_DISCLOSURE_LIST \n"
                + "WHERE DISCLOSURE_ID = '" + id + "'";
        String status = "";
        try (Connection connection = DatabaseConnection.getConnection()) {
            PreparedStatement stmt = connection.prepareStatement(strSelect);
            ResultSet resultSet = stmt.executeQuery();
            while (resultSet.next()) {
                status = resultSet.getString("STATUS");
            }
        }
        return status;
    }

    public boolean isUserInGroup(String userName, String role) throws SQLException {
        String strSelect = "SELECT COUNT(*) FROM V_USERS_LIST\n"
                + "WHERE USER_NAME like '%" + userName.trim() + "%'\n"
                + "AND GROUPS like '%" + role + "%'";
        System.out.println(strSelect);
        int roles = 0;
        try (Connection connection = DatabaseConnection.getConnection()) {
            PreparedStatement stmt = connection.prepareStatement(strSelect);
            ResultSet resultSet = stmt.executeQuery();
            while (resultSet.next()) {
                roles = resultSet.getInt("COUNT(*)");
            }
        }
        return roles > 0;
    }

    public boolean isDisclosureFilledByUser(String disclosureId, String username) throws SQLException {
        String strSelect = "SELECT COUNT(*) FROM WORKFLOW_ACTION_LOG wal\n"
                + "JOIN WORKFLOW_STATUSES ws on wal.TOSTATUS_ID = ws.id\n"
                + "JOIN V_USERS_LIST ul on ul.USER_ID = wal.USERID\n"
                + "WHERE wal.ENTITY_NAME = 'Disclosure_NORD'\n"
                + "AND ws.NAME = 'Disclosed'\n"
                + "AND ul.USER_NAME like '" + username + " '\n"
                + "AND wal.ENTITY_KEY = '" + disclosureId + "'";
        int rows = 0;
        try (Connection connection = DatabaseConnection.getConnection()) {
            PreparedStatement stmt = connection.prepareStatement(strSelect);
            ResultSet resultSet = stmt.executeQuery();
            while (resultSet.next()) {
                rows = resultSet.getInt("COUNT(*)");
            }
        }
        return rows > 0;
    }
}