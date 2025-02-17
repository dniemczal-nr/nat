package com.netreveal.support;

import java.sql.*;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.sql.SQLException;
import java.util.*;
import java.util.concurrent.TimeUnit;

import static com.util.Config.getCurrentIterationNumber;
import static com.util.Config.getIsCurrentIterationDelta;
import static org.awaitility.Awaitility.await;

public class Queries {

    private static final String messagePrefix = getCurrentIterationNumber() + "_";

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

    public static String getElementWithAttentionToPrefix(String entityId) {
        if (getIsCurrentIterationDelta()) {
            entityId = messagePrefix + entityId;
        }
        return entityId;
    }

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

    public int getNumberOfDesiredSmbdDetections(String checkName,
                                                String datasourceId, String eventTimestamp,
                                                String viewId, String checkGroup, String checkTimePeriod,
                                                String valid) throws SQLException {
        int resultCount = 0;
        viewId = getElementWithAttentionToPrefix(viewId);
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
                + valid + "'";
        if (!datasourceId.isEmpty()) {
            strSelect = strSelect + "and DATASOURCE_ID = '"
                    + getElementWithAttentionToPrefix(datasourceId) + "'";
        }
        if (!checkGroup.isEmpty()) {
            strSelect = strSelect + "and CHECK_GROUP = '"
                    + checkGroup + "'";
        }
        if (!eventTimestamp.isEmpty()) {
            strSelect = strSelect + "and EVENT_TIMESTAMP = TO_DATE('" + eventTimestamp + "','YYYY-MM-DD HH24:MI:SS')";
        }
        strSelect = strSelect + "and rownum = 1";

        System.out.println(strSelect);
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            ResultSet rset = stmt.executeQuery(strSelect);
            while (rset.next()) {
                resultCount = rset.getInt("COUNT(*)");
            }
        }
        return resultCount;
    }

    public int getNumberOfDesiredSmbdDetections(String checkName, String viewId, String checkTimePeriod,
                                                String valid) throws SQLException {
        int resultCount = 0;
        viewId = getElementWithAttentionToPrefix(viewId);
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

    public int getNumberOfCheckNameSmbdDetections(String checkName) throws SQLException {
        int resultCount = 0;
        String strSelect = "select * from SMBD_DETECTION "
                + "where check_name like '" + checkName + "' "
                + "order by detection_timestamp desc";
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            ResultSet rset = stmt.executeQuery(strSelect);
            while (rset.next()) {
                resultCount = rset.getInt("COUNT(*)");
            }
        }
        return resultCount;
    }

    public void waitForCustomerWithSourceUniqueIdFromCustomersTable(String customerId) {
        await()
                .atMost(2, TimeUnit.MINUTES)
                .pollDelay(100, TimeUnit.MILLISECONDS)
                .pollInterval(1, TimeUnit.SECONDS)
                .until(() -> getNumberOfCustomersWithSourceUniqueIdFromCustomersTable(customerId) > 0);
    }

    private int getNumberOfCustomersWithSourceUniqueIdFromCustomersTable(String customerId) throws SQLException {
        int dbCustomersCount = 0;
        customerId = getElementWithAttentionToPrefix(customerId);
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
                .atMost(2, TimeUnit.MINUTES)
                .pollDelay(100, TimeUnit.MILLISECONDS)
                .pollInterval(5, TimeUnit.MINUTES)
                .until(() -> getNumberOfAccountsWithSourceUniqueIdFromCustomersTable(accountId) > 0);
    }

    private int getNumberOfAccountsWithSourceUniqueIdFromCustomersTable(String accountId) throws SQLException {
        int dbAccountsCount = 0;
        accountId = getElementWithAttentionToPrefix(accountId);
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
        await().atMost(5, TimeUnit.MINUTES)
                .pollDelay(100, TimeUnit.MILLISECONDS)
                .pollInterval(1, TimeUnit.SECONDS)
                .until(() -> getNumberOfAlertsOfCustomer(customerId, parameters) > 0);
    }

    private int getNumberOfAlertsOfCustomer(String customerId, Map<String, String> parameters) throws SQLException {
        customerId = getElementWithAttentionToPrefix(customerId);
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

    public String getAlertsStatusByAlertIdentifier(String alertIdentifier) throws SQLException {
        String strSelect = "select name from workflow_statuses ws "
                + "join ALERT_HEADER ah on ah.ww_status_code = ws.code "
                + "where ah.alert_identifier ='" + alertIdentifier + "'";
        String alertStatus = "";
        try (Connection connection = DatabaseConnection.getConnection()) {
            PreparedStatement stmt = connection.prepareStatement(strSelect);
            ResultSet rset = stmt.executeQuery();
            while (rset.next()) {
                alertStatus = rset.getString("NAME");
            }
        }
        return alertStatus;
    }

    public static boolean isAlertWithGivenIdAndStatusPresent(String alertIdentifier, String status)
            throws SQLException {
        String strSelect = "select count(*) from ALERT_HEADER ah \n"
                + "where ah.alert_identifier = '" + alertIdentifier + "' \n"
                + "and ah.ww_status_code = (select code from workflow_statuses where name = '" + status + "' )";
        int count = 0;
        try (Connection connection = DatabaseConnection.getConnection()) {
            PreparedStatement stmt = connection.prepareStatement(strSelect);
            ResultSet rset = stmt.executeQuery();
            while (rset.next()) {
                count = rset.getInt("COUNT(*)");
            }
        }
        return count > 0;
    }

    public static boolean isAlertWithGivenStatusPresent(String status) throws SQLException {
        String strSelect = "select count(*) from ALERT_HEADER ah \n"
                + "where ah.ww_status_code = (select code from workflow_statuses where name = '" + status + "' )";
        int count = 0;
        try (Connection connection = DatabaseConnection.getConnection()) {
            PreparedStatement stmt = connection.prepareStatement(strSelect);
            ResultSet rset = stmt.executeQuery();
            while (rset.next()) {
                count = rset.getInt("COUNT(*)");
            }
        }
        return count > 0;
    }

    private void updateAlertStatusInWorkflowWorkitemTableByAlertIdentifier(String status, String alertIdentifier)
            throws SQLException {
        String strUpdate = "update WORKFLOW_WORKITEM set "
                + "LATEST_ACTION_TIMESTAMP=CURRENT_TIMESTAMP, "
                + "STATUS_ID=(select ID from WORKFLOW_STATUSES "
                + "where CODE=(select CODE from WORKFLOW_STATUSES where NAME = '" + status + "')), "
                + "STATUS_TIMESTAMP=CURRENT_TIMESTAMP, "
                + "STATUS_CODE=(select CODE from WORKFLOW_STATUSES where NAME = '" + status + "'), "
                + "LATEST_ACTION_REASON_ID = (select ID from WORKFLOW_ACTION_REASONS "
                + "where CODE=(select CODE from WORKFLOW_STATUSES where NAME = '" + status + "')) "
                + "where ENTITY_KEY = (SELECT cast (alert_key as varchar(10)) "
                + "FROM ALERT_HEADER where alert_identifier ='" + alertIdentifier + "')";
        try (Connection connection = DatabaseConnection.getConnection()) {
            PreparedStatement stmt = connection.prepareStatement(strUpdate);
            stmt.executeUpdate(strUpdate);
        }
    }

    private void updateAlertStatusInAlertHeaderTableByAlertIdentifier(String status, String alertIdentifier)
            throws SQLException {
        String strUpdate = "update ALERT_HEADER set "
                + "WW_ASSIGNED_BY_USERNAME = '', "
                + "WW_ASSIGNED_TO_USERNAME = '', "
                + "WW_CREATED_BY_USERID = 0, "
                + "WW_CREATED_BY_USERNAME = 'admin lastname', "
                + "WW_LATEST_ACTION_TIMESTAMP = CURRENT_TIMESTAMP, "
                + "WW_LATEST_ACTION_USERID = 0, "
                + "WW_LATEST_ACTION_USERNAME = 'admin lastname', "
                + "WW_STATUS_ACTIVE_FLAG = (SELECT ACTIVE_FLAG from WORKFLOW_STATUSES where NAME = '" + status + "'), "
                + "WW_STATUS_ID = (select ID from WORKFLOW_STATUSES where NAME = '" + status + "'), "
                + "WW_EXECUTION_TIMESTAMP = null, "
                + "WW_STATUS_CODE = (select CODE from WORKFLOW_STATUSES where NAME = '" + status + "'), "
                + "WW_LATEST_ACTION_REASON_ID = (select ID from WORKFLOW_ACTION_REASONS "
                + "where CODE = (select CODE from WORKFLOW_STATUSES where NAME = '" + status + "')) "
                + "where ALERT_KEY = (SELECT alert_key FROM ALERT_HEADER "
                + "where alert_identifier = '" + alertIdentifier + "')";
        try (Connection connection = DatabaseConnection.getConnection()) {
            PreparedStatement stmt = connection.prepareStatement(strUpdate);
            stmt.executeUpdate(strUpdate);
        }
    }

    public void updateAlertStatusByAlertIdentifier(String status, String alertIdentifier) throws SQLException {
        while (!getAlertsStatusByAlertIdentifier(alertIdentifier).equals(status)) {
            updateAlertStatusInAlertHeaderTableByAlertIdentifier(status, alertIdentifier);
            updateAlertStatusInWorkflowWorkitemTableByAlertIdentifier(status, alertIdentifier);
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
                + "AND (GROUPS like '%" + role + "%'"
                + "OR GROUPS like '%AML Sup%')";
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

    public static void rebuildFactivaIndexes() throws SQLException {
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String query = "UPDATE SERVER_STATES\n"
                    + " SET NEW_STATE = NEW_STATE+1\n"
                    + " WHERE TOPIC =\n"
                    + " (SELECT 'WLM_CUSTOMLIST_INDEXES.' ||\n"
                    + " ld.ID ||\n"
                    + " '.' ||\n"
                    + " li.ID\n"
                    + " FROM LIST_DEFINITION ld,\n"
                    + " LIST_INDEX li\n"
                    + " WHERE ld.LIST_DEFINITION_NAME = 'FACTIVA PFA'\n"
                    + " AND ld.IS_DELETED = 0\n"
                    + " AND li.LIST_DEFINITION_ID = ld.ID\n"
                    + " AND li.INDEX_NAME = 'name'\n"
                    + " AND li.IS_DELETED = 0\n"
                    + " )";
            stmt.executeUpdate(query);
        }
    }

    public static void updateWlmCache() throws SQLException {
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String query = "UPDATE SERVER_STATES\n"
                    + " SET NEW_STATE = NEW_STATE+1\n"
                    + " WHERE TOPIC = 'WLM_PROCESSING_CACHE'";
            stmt.executeUpdate(query);
        }
    }

    /**
     * @param watchlist
     * @param date
     * @param matchedName
     * @throws SQLException
     */
    public static void executeMassCloseLowQualityTss(String watchlist, String date,
                                                     String matchedName) throws SQLException {
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();

            DateTimeFormatter dateTimeFormatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss");
            LocalDate dateTime = LocalDate.parse(date,dateTimeFormatter);

            LocalDateTime startTime = dateTime.atTime(LocalTime.MIDNIGHT).minusDays(1);

            String alertStart = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss").format(startTime);

            LocalDateTime endTime = dateTime.atTime(LocalTime.MIDNIGHT).plusDays(1);
            String alertEnd = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss").format(endTime);

            String query = "DECLARE\n"
                    + "    -- \"Parameters\"\n"
                    + "    -- Change these two to specify alert creation timeframe\n"
                    + "    v_alert_ts_start  TIMESTAMP := TO_TIMESTAMP('" + alertStart
                    + "', 'yyyy-mm-dd hh24:mi:ss');\n"
                    + "    v_alert_ts_end    TIMESTAMP := TO_TIMESTAMP('" + alertEnd
                    + "', 'yyyy-mm-dd hh24:mi:ss');    \n"
                    + "    -- Change this one to include a reference to the incident in the audit log comment\n"
                    + "    -- Audit log comment: Not presented for review - matches on UID ___ and "
                    + "name \"___\" are risk accepted (incident ___)\n"
                    + "    v_incident_ref    VARCHAR2(50) := 'INCxxxxxxx';\n"
                    + "\t\n"
                    + "    -- Change the cursor query to target a list of specific matches "
                    + "(Dow Jones UID and matched text),\n"
                    + "    -- Each match to suppress should be represented as a query: SELECT "
                    + "<uid> AS dj_uid, '<matched text>' AS matched_name FROM DUAL\n"
                    + "    -- The queries should be UNION-ed together (i.e., all but the last "
                    + "query should be followed by UNION ALL)\n"
                    + "    CURSOR low_quality_matches IS\n"
                    + "    SELECT " + watchlist + " AS dj_uid, '" + matchedName + "' AS matched_name FROM DUAL\n"
                    + "    ;\n"
                    + "\n"
                    + "    -- Program variables\n"
                    + "    v_wal_key                workflow_action_log.audit_sequence%TYPE;\n"
                    + "    v_reason_matches_closed  INTEGER;\n"
                    + "    v_reasons_closed         INTEGER;\n"
                    + "    v_lqmatch_matches_closed INTEGER;\n"
                    + "    v_lqmatch_reasons_closed INTEGER;\n"
                    + "    lq_match                 low_quality_matches%ROWTYPE;\n"
                    + "BEGIN\n"
                    + "    -- Lock key generator\n"
                    + "    UPDATE unique_keys\n"
                    + "    SET next_id = next_id + 0\n"
                    + "    WHERE  table_name = 'WORKFLOW_ACTION_LOG'\n"
                    + "    RETURNING next_id INTO v_wal_key\n"
                    + "    ;\n"
                    + " \n"
                    + "    OPEN low_quality_matches;\n"
                    + "    LOOP\n"
                    + "        FETCH low_quality_matches INTO lq_match;\n"
                    + "        EXIT WHEN low_quality_matches%NOTFOUND;\n"
                    + "\n"
                    + "        v_lqmatch_matches_closed := 0;\n"
                    + "        v_lqmatch_reasons_closed := 0;\n"
                    + "    \n"
                    + "        -- Iterate over all reasons generated for the specified DJ UID\n"
                    + "        FOR rsn IN ( SELECT ah.alert_identifier\n"
                    + "                          , ah.alert_key\n"
                    + "                          , ar.alert_reason_key\n"
                    + "                     FROM   alert_header ah\n"
                    + "                            INNER JOIN alert_reasons ar\n"
                    + "                                    ON ah.alert_key = ar.alert_key\n"
                    + "                     WHERE  ah.ww_status_code = 'S_WLM_NORD_001' -- L1 New (TSS)\n"
                    + "                       AND  ah.ww_creation_timestamp BETWEEN v_alert_ts_start AND "
                    + "v_alert_ts_end\n"
                    + "                       AND  ar.reason_raised_on_ref_id = TO_CHAR(lq_match.dj_uid)\n"
                    + "                       AND  ar.reason_raised_on_list_id = ( SELECT id\n"
                    + "                                                            FROM   list_definition\n"
                    + "                                                            WHERE  list_definition_name "
                    + "= 'FACTIVA PFA'\n"
                    + "                                                              AND  is_deleted = 0\n"
                    + "                                                          )\n"
                    + "                     ORDER BY ah.alert_identifier\n"
                    + "                            , ar.alert_reason_key\n"
                    + "                   )\n"
                    + "        LOOP\n"
                    + "            -- Temporarily set exclusion flag to X so subsequent statements can identify them\n"
                    + "            UPDATE alert_reason_data_wlm ardw\n"
                    + "            SET    exclusion_flag = 'X'\n"
                    + "            WHERE  ardw.alert_reason_key = rsn.alert_reason_key\n"
                    + "              AND  ardw.exclusion_flag = 'N'                                "
                    + "-- Skip anything already excluded (i.e., deduplicated)\n"
                    + "              AND  UPPER(ardw.match_data) = UPPER(lq_match.matched_name)\n"
                    + "            ;\n"
                    + "    \n"
                    + "            INSERT INTO workflow_action_log ( workflow_workitem_id, entity_name,"
                    + " entity_key, entity_key_num, audit_sequence, workflow_action_id\n"
                    + "                                            , workflow_reason_id, fromstatus_id, "
                    + "tostatus_id, userid, logtimestamp, comment_text, assigned_to_id\n"
                    + "                                            , assigned_to_groupid, assigned_by_id, "
                    + "from_status_timestamp )\n"
                    + "            SELECT ( SELECT id\n"
                    + "                     FROM   workflow_workitem\n"
                    + "                     WHERE  entity_name = ah.ww_entity_name\n"
                    + "                       AND  entity_key_num = ah.alert_key\n"
                    + "                   ) ww_id\n"
                    + "                 , ah.ww_entity_name\n"
                    + "                 , TO_CHAR(ah.alert_key)\n"
                    + "                 , ah.alert_key\n"
                    + "                 , v_wal_key + ROWNUM - 1\n"
                    + "                 , ( SELECT id FROM workflow_actions wa WHERE code = 'A_WLM_NORD_700' )\n"
                    + "                 , ( SELECT id FROM workflow_action_reasons WHERE code = 'R_WLM_NORD_997' )\n"
                    + "                 , ah.ww_status_id\n"
                    + "                 , ah.ww_status_id\n"
                    + "                 , 0\n"
                    + "                 , CURRENT_TIMESTAMP\n"
                    + "                 , 'Not presented for review - matches on UID ' || lq_match.dj_uid || "
                    + "' and name \"' || lq_match.matched_name || '\" are risk accepted "
                    + "(incident ' || v_incident_ref || ')' \n"
                    + "                 , ah.ww_assigned_to\n"
                    + "                 , NULL\n"
                    + "                 , ah.ww_assigned_by\n"
                    + "                 , CURRENT_TIMESTAMP\n"
                    + "            FROM   alert_reasons ar\n"
                    + "                   INNER JOIN alert_reason_data_wlm ardw\n"
                    + "                           ON ardw.alert_reason_key = ar.alert_reason_key\n"
                    + "                   INNER JOIN alert_header ah\n"
                    + "                           ON ah.alert_key = ar.alert_key\n"
                    + "            WHERE  ardw.exclusion_flag = 'X'\n"
                    + "              AND  ardw.alert_reason_key = rsn.alert_reason_key\n"
                    + "            ;\n"
                    + "    \n"
                    + "            v_reason_matches_closed := SQL%ROWCOUNT;\n"
                    + "            v_wal_key := v_wal_key + v_reason_matches_closed;\n"
                    + "            v_lqmatch_matches_closed := v_lqmatch_matches_closed + v_reason_matches_closed;\n"
                    + "    \n"
                    + "            -- Update exclusion flag to correct value\n"
                    + "            UPDATE alert_reason_data_wlm ardw\n"
                    + "            SET    exclusion_flag = 'Y'\n"
                    + "            WHERE  ardw.alert_reason_key = rsn.alert_reason_key\n"
                    + "              AND  ardw.exclusion_flag = 'X'\n"
                    + "            ;\n"
                    + "    \n"
                    + "            -- Set outcome for reason if all matches closed\n"
                    + "            UPDATE alert_reasons ar\n"
                    + "            SET    reason_excluded_flag = 'Y'\n"
                    + "                 , reason_outcome_id = 'R_WLM_NORD_997'\n"
                    + "                 , reason_outcome_desc = 'Not presented for review'\n"
                    + "            WHERE  ar.reason_excluded_flag = 'N'\n"
                    + "              AND  ar.alert_reason_key = rsn.alert_reason_key\n"
                    + "              AND  NOT EXISTS ( SELECT 1\n"
                    + "                                FROM   alert_reason_data_wlm ardw\n"
                    + "                                WHERE  ardw.alert_reason_key = ar.alert_reason_key\n"
                    + "                                  AND  ardw.exclusion_flag = 'N'\n"
                    + "                              )\n"
                    + "            ;\n"
                    + "            v_reasons_closed := SQL%ROWCOUNT;\n"
                    + "--            IF v_reasons_closed THEN\n"
                    + "--                DBMS_OUTPUT.PUT_LINE('Alert ' || rsn.alert_identifier || ', reason ' |"
                    + "| rsn.alert_reason_key || ': closed ' || v_reason_matches_closed |"
                    + "| ' matches, but more matches remain => not suppressing reason.');\n"
                    + "--            ELSE\n"
                    + "--                DBMS_OUTPUT.PUT_LINE('Alert ' || rsn.alert_identifier || ', reason ' |"
                    + "| rsn.alert_reason_key || ': closed ' || v_reason_matches_closed |"
                    + "| ' matches, no more matches remain => suppressing reason.');\n"
                    + "--            END IF;\n"
                    + "            v_lqmatch_reasons_closed := v_lqmatch_reasons_closed + v_reasons_closed;\n"
                    + "        END LOOP;\n"
                    + "\n"
                    + "        DBMS_OUTPUT.PUT_LINE('Match on UID  ' || lq_match.dj_uid || ' and name \"' |"
                    + "| lq_match.matched_name || '\": closed ' || v_lqmatch_matches_closed || ' matches and ' |"
                    + "| v_lqmatch_reasons_closed || ' reasons.');\n"
                    + "    END LOOP;\n"
                    + "\n"
                    + "    CLOSE low_quality_matches;\n"
                    + "    \n"
                    + "    -- Update key generator\n"
                    + "    UPDATE unique_keys\n"
                    + "    SET next_id = v_wal_key\n"
                    + "    WHERE  table_name = 'WORKFLOW_ACTION_LOG'\n"
                    + "    ;\n"
                    + "                  \n"
                    + "END;\n";
            stmt.executeUpdate(query);
        }
    }

    /**
     * @param watchlist
     * @param date
     * @param matchedName
     * @throws SQLException
     */
    public static void executeMassCloseLowQualityCss(String watchlist, String date,
                                                     String matchedName) throws SQLException {
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();

            DateTimeFormatter dateTimeFormatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
            LocalDate dateTime = LocalDate.parse(date,dateTimeFormatter);

            LocalDateTime startTime = dateTime.atTime(LocalTime.MIDNIGHT).minusDays(1);

            String alertStart = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss").format(startTime);

            LocalDateTime endTime = dateTime.atTime(LocalTime.MIDNIGHT).plusDays(1);
            String alertEnd = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss").format(endTime);

            String query =
                    "DECLARE\n"
                            +  "    -- \"Parameters\"\n"
                            +  "    -- Change these two to specify alert creation timeframe\n"
                            +  "    v_alert_ts_start  TIMESTAMP := TO_TIMESTAMP('" + alertStart
                            + "', 'yyyy-mm-dd hh24:mi:ss');\n"
                            +  "    v_alert_ts_end    TIMESTAMP := TO_TIMESTAMP('" + alertEnd
                            + "', 'yyyy-mm-dd hh24:mi:ss');    \n"
                            +  "    -- Change this one to include a reference to the incident in "
                            + "the audit log comment\n"
                            +  "    -- Audit log comment: Not presented for review - matches on UID ___ and "
                            + "name \"___\" are risk accepted (incident ___)\n"
                            +  "    v_incident_ref    VARCHAR2(50) := 'INCxxxxxxx';\n"
                            +  "\t\n"
                            +  "    -- Change the cursor query to target a list of specific matches "
                            + "(Dow Jones UID and matched text),\n"
                            +  "    -- Each match to suppress should be represented as a query: SELECT <uid> "
                            + "AS dj_uid, '<matched text>' AS matched_name FROM DUAL\n"
                            +  "    -- The queries should be UNION-ed together (i.e., all but the last query "
                            + "should be followed by UNION ALL)\n"
                            +  "    CURSOR low_quality_matches IS\n"
                            +  "    SELECT " + watchlist + " AS dj_uid, '" + matchedName
                            + "' AS matched_name FROM DUAL\n"
                            +  "    ;\n"
                            +  "\n"
                            +  "    -- Program variables\n"
                            +  "    v_wal_key                workflow_action_log.audit_sequence%TYPE;\n"
                            +  "    v_reason_matches_closed  INTEGER;\n"
                            +  "    v_reasons_closed         INTEGER;\n"
                            +  "    v_lqmatch_matches_closed INTEGER;\n"
                            +  "    v_lqmatch_reasons_closed INTEGER;\n"
                            +  "    lq_match                 low_quality_matches%ROWTYPE;\n"
                            +  "BEGIN\n"
                            +  "    -- Lock key generator\n"
                            +  "    UPDATE unique_keys\n"
                            +  "    SET next_id = next_id + 0\n"
                            +  "    WHERE  table_name = 'WORKFLOW_ACTION_LOG'\n"
                            +  "    RETURNING next_id INTO v_wal_key\n"
                            +  "    ;\n"
                            +  " \n"
                            +  "    OPEN low_quality_matches;\n"
                            +  "    LOOP\n"
                            +  "        FETCH low_quality_matches INTO lq_match;\n"
                            +  "        EXIT WHEN low_quality_matches%NOTFOUND;\n"
                            +  "\n"
                            +  "        v_lqmatch_matches_closed := 0;\n"
                            +  "        v_lqmatch_reasons_closed := 0;\n"
                            +  "    \n"
                            +  "        -- Iterate over all reasons generated for the specified DJ UID\n"
                            +  "        FOR rsn IN ( SELECT ah.alert_identifier\n"
                            +  "                          , ah.alert_key\n"
                            +  "                          , ar.alert_reason_key\n"
                            +  "                     FROM   alert_header ah\n"
                            +  "                            INNER JOIN alert_reasons ar\n"
                            +  "                                    ON ah.alert_key = ar.alert_key\n"
                            +  "                     WHERE  ah.ww_status_code = 'S_WLM_NORD_026' -- L1 New (CSS)\n"
                            +  "                       AND  ah.ww_creation_timestamp BETWEEN v_alert_ts_start AND "
                            + "v_alert_ts_end\n"
                            +  "                       AND  ar.reason_raised_on_ref_id = TO_CHAR(lq_match.dj_uid)\n"
                            +  "                       AND  ar.reason_raised_on_list_id = ( SELECT id\n"
                            +  "                                                            FROM   list_definition\n"
                            +  "                                                            WHERE  "
                            + "list_definition_name = 'FACTIVA PFA'\n"
                            +  "                                                              AND  is_deleted = 0\n"
                            +  "                                                          )\n"
                            +  "                     ORDER BY ah.alert_identifier\n"
                            +  "                            , ar.alert_reason_key\n"
                            +  "                   )\n"
                            +  "        LOOP\n"
                            +  "            -- Temporarily set exclusion flag to X so subsequent statements "
                            +  "can identify them\n"
                            +  "            UPDATE alert_reason_data_wlm ardw\n"
                            +  "            SET    exclusion_flag = 'X'\n"
                            +  "            WHERE  ardw.alert_reason_key = rsn.alert_reason_key\n"
                            +  "              AND  ardw.exclusion_flag = 'N'                                "
                            +  "-- Skip anything already excluded (i.e., deduplicated)\n"
                            +  "              AND  UPPER(ardw.match_data) = UPPER(lq_match.matched_name)\n"
                            +  "            ;\n"
                            +  "    \n"
                            +  "            INSERT INTO workflow_action_log ( workflow_workitem_id, entity_name, "
                            +  "entity_key, entity_key_num, audit_sequence, workflow_action_id\n"
                            +  "                                            , workflow_reason_id, fromstatus_id, "
                            + "tostatus_id, userid, logtimestamp, comment_text, assigned_to_id\n"
                            +  "                                            , assigned_to_groupid, assigned_by_id, "
                            +  "from_status_timestamp )\n"
                            +  "            SELECT ( SELECT id\n"
                            +  "                     FROM   workflow_workitem\n"
                            +  "                     WHERE  entity_name = ah.ww_entity_name\n"
                            +  "                       AND  entity_key_num = ah.alert_key\n"
                            +  "                   ) ww_id\n"
                            +  "                 , ah.ww_entity_name\n"
                            +  "                 , TO_CHAR(ah.alert_key)\n"
                            +  "                 , ah.alert_key\n"
                            +  "                 , v_wal_key + ROWNUM - 1\n"
                            +  "                 , ( SELECT id FROM workflow_actions wa WHERE code "
                            + "= 'A_WLM_NORD_703' )\n"
                            +  "                 , ( SELECT id FROM workflow_action_reasons WHERE code "
                            + "= 'R_WLM_NORD_997' )\n"
                            +  "                 , ah.ww_status_id\n"
                            +  "                 , ah.ww_status_id\n"
                            +  "                 , 0\n"
                            +  "                 , CURRENT_TIMESTAMP\n"
                            +  "                 , 'Not presented for review - matches on UID ' || lq_match.dj_uid |"
                            + "| ' and name \"' || lq_match.matched_name || '\" are risk accepted (incident ' |"
                            + "| v_incident_ref || ')' \n"
                            +  "                 , ah.ww_assigned_to\n"
                            +  "                 , NULL\n"
                            +  "                 , ah.ww_assigned_by\n"
                            +  "                 , CURRENT_TIMESTAMP\n"
                            +  "            FROM   alert_reasons ar\n"
                            +  "                   INNER JOIN alert_reason_data_wlm ardw\n"
                            +  "                           ON ardw.alert_reason_key = ar.alert_reason_key\n"
                            +  "                   INNER JOIN alert_header ah\n"
                            +  "                           ON ah.alert_key = ar.alert_key\n"
                            +  "            WHERE  ardw.exclusion_flag = 'X'\n"
                            +  "              AND  ardw.alert_reason_key = rsn.alert_reason_key\n"
                            +  "            ;\n"
                            +  "    \n"
                            +  "            v_reason_matches_closed := SQL%ROWCOUNT;\n"
                            +  "            v_wal_key := v_wal_key + v_reason_matches_closed;\n"
                            +  "            v_lqmatch_matches_closed := v_lqmatch_matches_closed + "
                            + "v_reason_matches_closed;\n"
                            +  "    \n"
                            +  "            -- Update exclusion flag to correct value\n"
                            +  "            UPDATE alert_reason_data_wlm ardw\n"
                            +  "            SET    exclusion_flag = 'Y'\n"
                            +  "            WHERE  ardw.alert_reason_key = rsn.alert_reason_key\n"
                            +  "              AND  ardw.exclusion_flag = 'X'\n"
                            +  "            ;\n"
                            +  "    \n"
                            +  "            -- Set outcome for reason if all matches closed\n"
                            +  "            UPDATE alert_reasons ar\n"
                            +  "            SET    reason_excluded_flag = 'Y'\n"
                            +  "                 , reason_outcome_id = 'R_WLM_NORD_997'\n"
                            +  "                 , reason_outcome_desc = 'Not presented for review'\n"
                            +  "            WHERE  ar.reason_excluded_flag = 'N'\n"
                            +  "              AND  ar.alert_reason_key = rsn.alert_reason_key\n"
                            +  "              AND  NOT EXISTS ( SELECT 1\n"
                            +  "                                FROM   alert_reason_data_wlm ardw\n"
                            +  "                                WHERE  ardw.alert_reason_key = ar.alert_reason_key\n"
                            +  "                                  AND  ardw.exclusion_flag = 'N'\n"
                            +  "                              )\n"
                            +  "            ;\n"
                            +  "            v_reasons_closed := SQL%ROWCOUNT;\n"
                            +  "--            IF v_reasons_closed THEN\n"
                            +  "--                DBMS_OUTPUT.PUT_LINE('Alert ' || rsn.alert_identifier |"
                            + "| ', reason ' || rsn.alert_reason_key || ': closed ' || v_reason_matches_closed |"
                            + "| ' matches, but more matches remain => not suppressing reason.');\n"
                            +  "--            ELSE\n"
                            +  "--                DBMS_OUTPUT.PUT_LINE('Alert ' || rsn.alert_identifier |"
                            + "| ', reason ' || rsn.alert_reason_key || ': closed ' || v_reason_matches_closed |"
                            + "| ' matches, no more matches remain => suppressing reason.');\n"
                            +  "--            END IF;\n"
                            +  "            v_lqmatch_reasons_closed := v_lqmatch_reasons_closed + v_reasons_closed;\n"
                            +  "        END LOOP;\n"
                            +  "\n"
                            +  "        DBMS_OUTPUT.PUT_LINE('Match on UID  ' || lq_match.dj_uid || ' and name \"' |"
                            + "| lq_match.matched_name || '\": closed ' || v_lqmatch_matches_closed |"
                            + "| ' matches and ' |"
                            + "| v_lqmatch_reasons_closed || ' reasons.');\n"
                            +  "    END LOOP;\n"
                            +  "\n"
                            +  "    CLOSE low_quality_matches;\n"
                            +  "    \n"
                            +  "    -- Update key generator\n"
                            +  "    UPDATE unique_keys\n"
                            +  "    SET next_id = v_wal_key\n"
                            +  "    WHERE  table_name = 'WORKFLOW_ACTION_LOG'\n"
                            +  "    ;\n"
                            +  "\n"
                            +  "END;\n";
            stmt.executeUpdate(query);
        }
    }

    public static List<String> getChecksDefinitionsByCheckNames(List<String> checkNames) throws SQLException {
        List<String> dbCheckNames = new LinkedList<>();
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String strSelect = "SELECT * FROM CHECK_DEFINITION "
                    + "WHERE CHECK_NAME in "
                    + Utils.prepareListToSqlInStatement(checkNames);
            ResultSet resultSet = stmt.executeQuery(strSelect);
            while (resultSet.next()) {
                dbCheckNames.add(resultSet.getString("CHECK_NAME"));
            }
        }
        return dbCheckNames;
    }

    public static void createCheck(String checkName, String descriptionKey, String field) throws SQLException {
        insertCheckDefinition(checkName);
        insertListCheck(checkName);
        insertListWithDataSourceCheck(checkName, descriptionKey, field);
        updateUniqueKeys();
    }

    private static void insertCheckDefinition(String checkName) throws SQLException {
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String strInsertCheckDefiniion = "insert into CHECK_DEFINITION (ID, CHECK_NAME, CHECK_TYPE, ACTIVE,"
                    + " DESCRIPTION, DATA_SOURCE_ID, IS_DELETED) values ((select NEXT_ID from UNIQUE_KEYS where "
                    + "upper(TABLE_NAME)='CHECK_DEFINITION'), '" + checkName + "', 'alert', -2,"
                    + " null, (select ID from DATA_SOURCE where NAME='SWIFT' and IS_DELETED=0), 0)";
            stmt.executeUpdate(strInsertCheckDefiniion);
        }
    }

    private static void insertListCheck(String checkName) throws SQLException {
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String strInsertListCheck = "insert into LIST_CHECK (ID, CHECK_DEFINITION_ID, LIST_ID, "
                    + "LIST_CHECK_CONDITION_ID, CHECK_REASON_ID) values ((select NEXT_ID from UNIQUE_KEYS "
                    + "where upper(TABLE_NAME)='LIST_CHECK'), (select ID from CHECK_DEFINITION "
                    + "where CHECK_NAME='" + checkName + "' and IS_DELETED=0 and DATA_SOURCE_ID=(select ID from"
                    + " DATA_SOURCE where NAME='SWIFT' and IS_DELETED=0)), (select ID from LIST_DEFINITION "
                    + "where LIST_DEFINITION_NAME='FACTIVA PFA' and IS_DELETED=0), 1, 0)";
            stmt.executeUpdate(strInsertListCheck);
        }
    }

    private static void insertListWithDataSourceCheck(String checkName, String descriptionKey, String field)
            throws SQLException {
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String strInsertListWithDataSourceCheck = "insert into LIST_WITH_DATA_SOURCE_CHECK "
                    + "(ID, LIST_CHECK_ID, DATA_SOURCE_FIELD_ID, MATCH_TYPE_ID, LIST_INDEX_ID, IS_PRIMARY, "
                    + "IS_DELETED, SEARCH_LEVEL) values ((select NEXT_ID from UNIQUE_KEYS "
                    + "where upper(TABLE_NAME)='LIST_WITH_DATA_SOURCE_CHECK'), (select ID from LIST_CHECK "
                    + "where CHECK_DEFINITION_ID=(select ID from CHECK_DEFINITION where "
                    + "CHECK_NAME='" + checkName + "' and IS_DELETED=0 and DATA_SOURCE_ID="
                    + "(select ID from DATA_SOURCE where NAME='SWIFT' and IS_DELETED=0)) and LIST_ID="
                    + "(select ID from LIST_DEFINITION where LIST_DEFINITION_NAME='FACTIVA PFA' and IS_DELETED=0) and "
                    + "LIST_CHECK_CONDITION_ID=1), (select ID from DATA_SOURCE_FIELD where FIELD_NAME='" + field + "' "
                    + "and IS_DELETED=0 and DATA_SOURCE_ID=(select ID from DATA_SOURCE where NAME='SWIFT' "
                    + "and IS_DELETED=0)), (select ID from MATCH_TYPE where DESCRIPTION_KEY='" + descriptionKey + "' "
                    + "and DATA_TYPE_ID=-2), (select ID from LIST_INDEX where INDEX_NAME='name' "
                    + "and IS_DELETED=0 and LIST_DEFINITION_ID=(select ID from LIST_DEFINITION where "
                    + "LIST_DEFINITION_NAME='FACTIVA PFA' and IS_DELETED=0)), 'N', 0, 0)";
            stmt.executeUpdate(strInsertListWithDataSourceCheck);
        }
    }

    private static void updateUniqueKeys() throws SQLException {
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String strUpdateCheckDefinition = "update UNIQUE_KEYS set NEXT_ID=1+("
                    + "select NEXT_ID from UNIQUE_KEYS where upper(TABLE_NAME)='CHECK_DEFINITION') "
                    + "where upper(TABLE_NAME)='CHECK_DEFINITION'";
            String strUpdateListCheck = "update UNIQUE_KEYS set NEXT_ID=1+"
                    + "(select NEXT_ID from UNIQUE_KEYS where upper(TABLE_NAME)='LIST_CHECK') "
                    + "where upper(TABLE_NAME)='LIST_CHECK'";
            String strUpdateListWithDataSourceCheck = "update UNIQUE_KEYS set NEXT_ID=1+"
                    + "(select NEXT_ID from UNIQUE_KEYS where upper(TABLE_NAME)='LIST_WITH_DATA_SOURCE_CHECK') "
                    + "where upper(TABLE_NAME)='LIST_WITH_DATA_SOURCE_CHECK'";
            stmt.executeUpdate(strUpdateCheckDefinition);
            stmt.executeUpdate(strUpdateListCheck);
            stmt.executeUpdate(strUpdateListWithDataSourceCheck);
        }
    }

    public static double getWlmAlertMatchScore(String txnId, String checkName, String matchData) throws SQLException {
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            double score = 0.0;
            String selectStr = "SELECT amd.SCORE, amd.INPUT as AMD_INPUT, cd.CHECK_NAME FROM ALERTING_TRANSACTION at\n"
                    + " join WLM_RULE_ALERT wra on wra.transaction_id = at.id\n"
                    + " join alert_match am on am.WLM_RULE_ALERT_ID = wra.id\n"
                    + " join ALERT_MATCH_DATA amd on amd.ALERT_MATCH_ID = am.ID\n"
                    + " join check_definition cd on cd.ID = wra.CHECK_DEFINITION_ID\n"
                    + " WHERE at.TXN_ID like ('" + txnId + "')\n"
                    + " AND cd.CHECK_NAME = '" + checkName + "'\n"
                    + " AND Replace(Replace(amd.INPUT, '</cm>', ''), '<cm>', '') like ('%" + matchData + "%')\n"
                    + " order by amd.INPUT";
            ResultSet rset = stmt.executeQuery(selectStr);
            if (rset.next()) {
                score = rset.getDouble("SCORE");
            }
            return score;
        }
    }

    public static String getTransactionContentByTxnId(String txnId) throws SQLException {
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String content = "";
            String selectStr = "SELECT CONTENT FROM ALERTING_TRANSACTION\n"
                    + "WHERE TXN_ID = '" + txnId + "'\n"
                    + "order by ALERT_DATE DESC\n"
                    + "FETCH FIRST 1 ROWS ONLY";
            ResultSet resultSet = stmt.executeQuery(selectStr);
            if (resultSet.next()) {
                content = resultSet.getString("CONTENT");
            }
            return content;
        }
    }

    public static String getTransactionContentByTxnIdAndQueue(String txnId, String queue) throws SQLException {
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String content = "";
            txnId = getElementWithAttentionToPrefix(txnId);
            String selectStr = "SELECT * FROM alerted_transaction_data_wlm atdw \n"
                    + "JOIN ALERTING_TRANSACTION at \n"
                    + "ON at.id=atdw.at_id \n"
                    + "WHERE txn_id='" + txnId + "'\n"
                    + "AND TYPE LIKE '%SWIFT-MX%'\n"
                    + "ORDER BY ALERT_DATE DESC\n"
                    + "FETCH FIRST 1 ROWS ONLY";
            ResultSet resultSet = stmt.executeQuery(selectStr);
            if (resultSet.next()) {
                content = resultSet.getString("AT_CONTENT");
                content = content.substring(1, content.length() - 1).replace('\u001D', ' ')
                        .replace('\u001E', '=').replace("<cm>", "");
            }
            return content;
        }
    }

    private static String getContentFromLargeString(int contentLargestringId) throws SQLException {
        try (Connection connection = DatabaseConnection.getConnection()) {
            String selectStr = "SELECT * FROM LARGESTRING_PART \n"
                    + "WHERE LARGESTRING_PART.LARGESTRING_ID = " + contentLargestringId + "\n"
                    + "ORDER BY LARGESTRING_PART.PART_NUMBER";
            Statement stmt = connection.createStatement();
            ResultSet resultSet = stmt.executeQuery(selectStr);
            StringBuilder largeString = new StringBuilder();
            while (resultSet.next()) {
                largeString.append(resultSet.getString("PART_VALUE"));
            }
            return largeString.toString();
        }
    }

    public static List<Map<String, String>> getChecksWithIndexesByTxnId(String txnId, String prefixSensitive)
            throws SQLException {
        try (Connection connection = DatabaseConnection.getConnection()) {
            if (prefixSensitive.equals("ON")) {
                txnId = getElementWithAttentionToPrefix(txnId);
            }
            Statement stmt = connection.createStatement();
            String selectStr = "SELECT DISTINCT cd.CHECK_NAME, cr.NAME as INDEX_NAME FROM \n"
                    + "             check_definition cd, \n"
                    + "             wlm_rule_alert wra, \n"
                    + "             alerting_transaction at, \n"
                    + "             alert_header ah, \n"
                    + "             alert_match am, \n"
                    + "             check_reason cr, \n"
                    + "             list_check lc, \n"
                    + "             LIST_WITH_DATA_SOURCE_CHECK lwdsc, \n"
                    + "             LIST_INDEX li \n"
                    + "             where \n"
                    + "             cd.id = wra.check_definition_id \n"
                    + "             and wra.transaction_id = at.id \n"
                    + "             and at.id = ah.at_id \n"
                    + "             and am.wlm_rule_alert_id = wra.id \n"
                    + "             and am.check_reason_id = cr.id \n"
                    + "             and cr.id = lc.check_reason_id \n"
                    + "             and lc.id = lwdsc.list_check_id \n"
                    + "             and lwdsc.list_index_id = li.id \n"
                    + "             and lc.check_definition_id = cd.id\n"
                    + "             and at.ID = (      SELECT ID FROM ALERTING_TRANSACTION \n"
                    + "                                WHERE TXN_ID like '" + txnId + "'\n"
                    + "                                ORDER BY ALERT_DATE DESC \n"
                    + "                                FETCH FIRST 1 ROWS ONLY \n"
                    + "             )";
            ResultSet resultSet = stmt.executeQuery(selectStr);
            return resultSetToMaps(resultSet);
        }
    }

    public static List<Map<String, String>> getChecksWithIndexesByBatchMsgAlertContent(String transactionIdentification)
            throws SQLException {
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String selectStr = "SELECT DISTINCT \n"
                    + "    cd.CHECK_NAME, \n"
                    + "    cr.NAME as INDEX_NAME \n"
                    + "FROM \n"
                    + "    check_definition cd\n"
                    + "JOIN \n"
                    + "    wlm_rule_alert wra ON cd.id = wra.check_definition_id \n"
                    + "JOIN \n"
                    + "    alerting_transaction at ON wra.transaction_id = at.id\n"
                    + "JOIN \n"
                    + "    alert_header ah ON at.id = ah.at_id \n"
                    + "JOIN \n"
                    + "    alert_match am ON am.wlm_rule_alert_id = wra.id \n"
                    + "JOIN \n"
                    + "    check_reason cr ON am.check_reason_id = cr.id \n"
                    + "JOIN \n"
                    + "    list_check lc ON cr.id = lc.check_reason_id AND lc.check_definition_id = cd.id \n"
                    + "JOIN \n"
                    + "    LIST_WITH_DATA_SOURCE_CHECK lwdsc ON lc.id = lwdsc.list_check_id \n"
                    + "JOIN \n"
                    + "    LIST_INDEX li ON lwdsc.list_index_id = li.id \n"
                    + "LEFT JOIN \n"
                    + "    largestring_part lp ON at.CONTENT_LARGESTRING_ID = lp.largestring_id\n"
                    + "WHERE \n"
                    + "    COALESCE(lp.part_value, at.content) LIKE '%transaction_identification = "
                    + transactionIdentification + "%'\n"
                    + "ORDER BY \n"
                    + "    cd.CHECK_NAME, cr.NAME";
            ResultSet resultSet = stmt.executeQuery(selectStr);
            return resultSetToMaps(resultSet);
        }
    }

    private static List<Map<String, String>> resultSetToMaps(ResultSet resultSet) throws SQLException {
        ResultSetMetaData metaData = resultSet.getMetaData();
        int columns = metaData.getColumnCount();
        ArrayList<Map<String, String>> list = new ArrayList<>();
        while (resultSet.next()) {
            Map<String, String> row = new HashMap<>();
            for (int i = 1; i <= columns; ++i) {
                row.put(metaData.getColumnLabel(i), resultSet.getString(i));
            }
            list.add(row);
        }
        return list;
    }

    public static boolean hasTheTransactionGeneratedAnAlert(String txnId) throws SQLException {
        txnId = getElementWithAttentionToPrefix(txnId);
        String strSelect = "SELECT Count(*) FROM ALERT_HEADER ah \n"
                + "JOIN ALERTING_TRANSACTION at on at.TXN_ID = ah.AT_TXN_IDENTIFIER \n"
                + "WHERE ah.AT_TXN_IDENTIFIER = '" + txnId + "'\n";
        int alerts = 0;
        try (Connection connection = DatabaseConnection.getConnection()) {
            PreparedStatement stmt = connection.prepareStatement(strSelect);
            ResultSet resultSet = stmt.executeQuery();
            while (resultSet.next()) {
                alerts = resultSet.getInt("COUNT(*)");
            }
        }
        return alerts > 0;
    }

    public static boolean hasTheTransactionGeneratedAnAlert(String txnId, String prefixSensitive) throws SQLException {
        if (prefixSensitive.equals("ON")) {
            txnId = getElementWithAttentionToPrefix(txnId);
        }
        String strSelect = "SELECT Count(*) FROM ALERT_HEADER ah \n"
                + "JOIN ALERTING_TRANSACTION at on at.TXN_ID = ah.AT_TXN_IDENTIFIER \n"
                + "WHERE ah.AT_TXN_IDENTIFIER = '" + txnId + "'\n";
        int alerts = 0;
        try (Connection connection = DatabaseConnection.getConnection()) {
            PreparedStatement stmt = connection.prepareStatement(strSelect);
            ResultSet resultSet = stmt.executeQuery();
            while (resultSet.next()) {
                alerts = resultSet.getInt("COUNT(*)");
            }
        }
        return alerts > 0;
    }

    public static String getBatchContentByMsgId(String msgId) throws SQLException {
        String content = "";
        String strSelect = "select * from alerting_transaction at \n"
                + "where at.content like '%message_identification = " + msgId + "%' \n"
                + "and at.type = 'SWIFT-MX|InputQueue|' \n"
                + "order by alert_date desc \n"
                + "FETCH FIRST 1 ROWS ONLY";
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            ResultSet resultSet = stmt.executeQuery(strSelect);
            if (resultSet.next()) {
                if (resultSet.getObject("CONTENT_LARGESTRING_ID") != null) {
                    content = getContentFromLargeString(resultSet.getInt("CONTENT_LARGESTRING_ID"));
                } else {
                    content = resultSet.getString("CONTENT");
                }
            }
            return content;
        }
    }

    public static boolean hasTheBatchTransactionGeneratedAnAlert(String txnId) throws SQLException {
        String strSelect = "SELECT Count(*) \n"
                + "from \n"
                + "(SELECT nvl(GET_LARGESTRING(at.CONTENT_LARGESTRING_ID),at.content) as content \n"
                + "FROM ALERT_HEADER ah  \n"
                + "join alerting_transaction at on ah.at_id=at.id) \n"
                + "WHERE content like '%transaction_identification = " + txnId + "%'\n";
        int alerts = 0;
        try (Connection connection = DatabaseConnection.getConnection()) {
            PreparedStatement stmt = connection.prepareStatement(strSelect);
            ResultSet resultSet = stmt.executeQuery();
            while (resultSet.next()) {
                alerts = resultSet.getInt("COUNT(*)");
            }
            return alerts > 0;
        }
    }

    public static Map<String, String> getSwiftMxMessageMap(String messageId) throws SQLException {
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String strSelect = "SELECT * FROM DATA_SOURCE_SWIFT_MX\n"
                    + "WHERE MESSAGE_ID like '" + messageId + "'\n"
                    + "ORDER BY DATA_SOURCE_SWIFT_MX.UPDATE_DATE desc\n"
                    + "FETCH FIRST 1 ROWS ONLY";
            ResultSet resultSet = stmt.executeQuery(strSelect);
            return resultSetToMaps(resultSet).get(0);
        }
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

    public static boolean isAlertWithGivenIdPresent(String alertId) throws SQLException {
        int dbAlertCount = 0;
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String selectStr = "select count(*) from alert_header where alert_identifier = '" + alertId + "'";
            ResultSet rset = stmt.executeQuery(selectStr);
            if (rset.next()) {
                dbAlertCount = rset.getInt("COUNT(*)");
            }
            return dbAlertCount == 1;
        }
    }

    public int getNumberOfAlertsWithGivenMessageIdFromAlertHeaderTable(String messageId) throws SQLException {
        int resultCount = 0;
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String strSelect = "SELECT COUNT(*) FROM alert_header ah, alerting_transaction at "
                    + "where at.id = ah.at_id and at.header = '" + messageId + "'";
            ResultSet rset = stmt.executeQuery(strSelect);
            while (rset.next()) {
                resultCount = rset.getInt("COUNT(*)");
            }
        }
        return resultCount;
    }

    public int getNumberOfAlertsWithGivenUnitWithoutL3Status(String cityOrCountry) {
        int resultCount = 0;
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String strSelect = "SELECT COUNT(*) FROM alert_header "
                    + " where ww_orgunit_code in (select orgunit_code from organization_units "
                    + " where lower(name) like ('%" + cityOrCountry + "%')) and WW_status_id in "
                    + "(select id from WORKFLOW_STATUSES where lower(name) like ('l1%') or lower(name) like ('l2%'))";
            ResultSet rset = stmt.executeQuery(strSelect);
            while (rset.next()) {
                resultCount = rset.getInt("COUNT(*)");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return resultCount;
    }

    public static List<Map<String, String>> getChecksWithIndexesAndMatchDataByTxnId(String txnId) throws SQLException {
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            String selectStr = "SELECT distinct cd.CHECK_NAME, cr.NAME as INDEX_NAME, amd.MATCH_DATA as Match_data \n"
                    + "                   FROM \n"
                    + "                   check_definition cd, \n"
                    + "                   wlm_rule_alert wra,\n"
                    + "                   alerting_transaction at, \n"
                    + "                   alert_header ah, \n"
                    + "                   alert_match am, \n"
                    + "                   ALERT_MATCH_DATA amd,\n"
                    + "                   check_reason cr, \n"
                    + "                   list_check lc, \n"
                    + "                   LIST_WITH_DATA_SOURCE_CHECK lwdsc,\n"
                    + "                   LIST_INDEX li \n"
                    + "                   where \n"
                    + "                   cd.id = wra.check_definition_id \n"
                    + "                   and wra.transaction_id = at.id \n"
                    + "                   and at.id = ah.at_id \n"
                    + "                   and am.wlm_rule_alert_id = wra.id \n"
                    + "                   and am.check_reason_id = cr.id\n"
                    + "                   and cr.id = lc.check_reason_id \n"
                    + "                   and lc.id = lwdsc.list_check_id \n"
                    + "                   and lwdsc.list_index_id = li.id \n"
                    + "                   and lc.check_definition_id = cd.id\n"
                    + "                   and at.ID = (        SELECT ID FROM ALERTING_TRANSACTION \n"
                    + "                                        WHERE TXN_ID  = '" + txnId + "'\n"
                    + "                                        ORDER BY ALERT_DATE DESC \n"
                    + "                                        FETCH FIRST 1 ROWS ONLY \n"
                    + "                    )\n"
                    + "                   and amd.alert_match_id=am.id";
            ResultSet resultSet = stmt.executeQuery(selectStr);
            return resultSetToMaps(resultSet);
        }
    }
}