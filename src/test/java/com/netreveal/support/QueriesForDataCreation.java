package com.netreveal.support;

import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;

public class QueriesForDataCreation {

    /**
     * This method will update statuses of alerts generated via messages. Currently only L3 alerts supported.
     *
     * <p>The messages you send has to have alert status name in the value of at_txn_identifier provided in the message.
     * Example: <TxId>EBE000320-XXX#L3InformationReceived</TxId>.</p>
     *
     * @param atTxnIdentifier - value of at_txn_identifier fields that alerts we want to change contain,
     *                        usually you want to put it in a form like "%value" or "value" if no characters are before;
     */
    public static void updateQueriesToChangeAlertStatuses(String atTxnIdentifier) throws SQLException {
        try (Connection connection = DatabaseConnection.getConnection()) {
            Statement stmt = connection.createStatement();
            connection.setAutoCommit(false);

            //update alerts to L1 New status (From Auto Cancelled)
            String query = "UPDATE alert_header\n"
                    + "SET ww_status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_001' and deleted = 'N'),\n"
                    + "ww_status_code = 'S_WLM_NORD_001',\n"
                    + "ww_latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='SRV001'),\n"
                    + "WW_STATUS_ACTIVE_FLAG='Y'\n"
                    + "where alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L1New%')";
            stmt.executeUpdate(query);

            query = "UPDATE WORKFLOW_WORKITEM\n"
                    + "SET status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_001' and deleted = 'N'),\n"
                    + "status_code = 'S_WLM_NORD_001',\n"
                    + "latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='SRV001')\n"
                    + "where entity_key_num in\n"
                    + "(select w.entity_key_num from workflow_workitem w\n"
                    + "join alert_header ah on w.entity_key_num=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L1New%'))\n"
                    + "and entity_name = 'WL Alert'";
            stmt.executeUpdate(query);

            query = "update alert_reasons\n"
                    + "SET\n"
                    + "reason_outcome_id = 'R_WLM_NORD_904'\n"
                    + "where alert_key in\n"
                    + "(select ar.alert_key from alert_reasons ar\n"
                    + "join alert_header ah on ar.alert_key=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L1New%'))";
            stmt.executeUpdate(query);

            //update alerts to L1 Review Requested
            query = "UPDATE alert_header\n"
                    + "SET \n ww_status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_002' and deleted = 'N'),\n"
                    + "ww_status_code = 'S_WLM_NORD_002',\n"
                    + "ww_latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_002'),\n"
                    + "WW_STATUS_ACTIVE_FLAG='Y'\n"
                    + "where alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L1ReviewRequested%')";
            stmt.executeUpdate(query);

            query = "UPDATE WORKFLOW_WORKITEM\n"
                    + "SET status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_002' and deleted = 'N'),\n"
                    + "status_code = 'S_WLM_NORD_002',\n"
                    + "latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_002')\n"
                    + "where entity_key_num in\n"
                    + "(select w.entity_key_num from workflow_workitem w\n"
                    + "join alert_header ah on w.entity_key_num=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L1ReviewRequested%'))\n"
                    + "and entity_name = 'WL Alert'";
            stmt.executeUpdate(query);

            query = "update alert_reasons\n"
                    + "SET\n"
                    + "reason_outcome_id = 'R_WLM_NORD_925'\n"
                    + "where alert_key in\n"
                    + "(select ar.alert_key from alert_reasons ar\n"
                    + "join alert_header ah on ar.alert_key=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L1ReviewRequested%'))";
            stmt.executeUpdate(query);

            query = "update alert_details_wlm\n"
                    + "SET\n"
                    + "REVIEW_REQ_USER_ID = '0'\n"
                    + "where alert_key in\n"
                    + "(select ar.alert_key from alert_reasons ar\n"
                    + "join alert_header ah on ar.alert_key=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L1ReviewRequested%'))";
            stmt.executeUpdate(query);

            //update alerts to L2 Pending status
            query = "UPDATE alert_header\n"
                    + "SET ww_status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_005' and deleted = 'N'),\n"
                    + "ww_status_code = 'S_WLM_NORD_005',\n"
                    + "ww_latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_005'),\n"
                    + "WW_STATUS_ACTIVE_FLAG='Y'\n"
                    + "where alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L2Pending%')";
            stmt.executeUpdate(query);

            query = "UPDATE WORKFLOW_WORKITEM\n"
                    + "SET status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_005' and deleted = 'N'),\n"
                    + "status_code = 'S_WLM_NORD_005',\n"
                    + "latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_005')\n"
                    + "where entity_key_num in\n"
                    + "(select w.entity_key_num from workflow_workitem w\n"
                    + "join alert_header ah on w.entity_key_num=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L2Pending%'))\n"
                    + "and entity_name = 'WL Alert'";
            stmt.executeUpdate(query);

            query = "update alert_reasons\n"
                    + "SET\n"
                    + "reason_outcome_id = 'R_WLM_NORD_904'\n"
                    + "where alert_key in\n"
                    + "(select ar.alert_key from alert_reasons ar\n"
                    + "join alert_header ah on ar.alert_key=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L2Pending%'))";
            stmt.executeUpdate(query);

            //update alerts to L2 Awaiting Information status
            query = "UPDATE alert_header\n"
                    + "SET ww_status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_006' and deleted = 'N'),\n"
                    + "ww_status_code = 'S_WLM_NORD_006',\n"
                    + "ww_latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_003'),\n"
                    + "WW_STATUS_ACTIVE_FLAG='Y'\n"
                    + "where alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L2AwaitingInformation%')";
            stmt.executeUpdate(query);

            query = "UPDATE WORKFLOW_WORKITEM\n"
                    + "SET status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_006' and deleted = 'N'),\n"
                    + "status_code = 'S_WLM_NORD_006',\n"
                    + "latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_003')\n"
                    + "where entity_key_num in\n"
                    + "(select w.entity_key_num from workflow_workitem w\n"
                    + "join alert_header ah on w.entity_key_num=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L2AwaitingInformation%'))\n"
                    + "and entity_name = 'WL Alert'";
            stmt.executeUpdate(query);

            query = "update alert_reasons\n"
                    + "SET\n"
                    + "reason_outcome_id = 'R_WLM_NORD_999'\n"
                    + "where alert_key in\n"
                    + "(select ar.alert_key from alert_reasons ar\n"
                    + "join alert_header ah on ar.alert_key=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L2AwaitingInformation%'))";
            stmt.executeUpdate(query);

            //update alerts to L2 Information Received status
            query = "UPDATE alert_header\n"
                    + "SET ww_status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_007' and deleted = 'N'),\n"
                    + "ww_status_code = 'S_WLM_NORD_007',\n"
                    + "ww_latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_WL_014'),\n"
                    + "WW_STATUS_ACTIVE_FLAG='Y'\n"
                    + "where alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L2InformationReceived%')";
            stmt.executeUpdate(query);

            query = "UPDATE WORKFLOW_WORKITEM\n"
                    + "SET status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_007' and deleted = 'N'),\n"
                    + "status_code = 'S_WLM_NORD_007',\n"
                    + "latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_WL_014')\n"
                    + "where entity_key_num in\n"
                    + "(select w.entity_key_num from workflow_workitem w\n"
                    + "join alert_header ah on w.entity_key_num=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L2InformationReceived%'))\n"
                    + "and entity_name = 'WL Alert'";
            stmt.executeUpdate(query);

            query = "update alert_reasons\n"
                    + "SET\n"
                    + "reason_outcome_id = 'R_WLM_NORD_902'\n"
                    + "where alert_key in\n"
                    + "(select ar.alert_key from alert_reasons ar\n"
                    + "join alert_header ah on ar.alert_key=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L2InformationReceived%'))";
            stmt.executeUpdate(query);

            //update alerts to L2 Review Requested status
            query = "UPDATE alert_header\n"
                    + "SET ww_status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_008' and deleted = 'N'),\n"
                    + "ww_status_code = 'S_WLM_NORD_008',\n"
                    + "ww_latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_002'),\n"
                    + "WW_STATUS_ACTIVE_FLAG='Y'\n"
                    + "where alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L2ReviewRequested%')";
            stmt.executeUpdate(query);

            query = "UPDATE WORKFLOW_WORKITEM\n"
                    + "SET status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_008' and deleted = 'N'),\n"
                    + "status_code = 'S_WLM_NORD_008',\n"
                    + "latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_002')\n"
                    + "where entity_key_num in\n"
                    + "(select w.entity_key_num from workflow_workitem w\n"
                    + "join alert_header ah on w.entity_key_num=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L2ReviewRequested%'))\n"
                    + "and entity_name = 'WL Alert'";
            stmt.executeUpdate(query);

            query = "update alert_reasons\n"
                    + "SET\n"
                    + "reason_outcome_id = 'R_WLM_NORD_902'\n"
                    + "where alert_key in\n"
                    + "(select ar.alert_key from alert_reasons ar\n"
                    + "join alert_header ah on ar.alert_key=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L2ReviewRequested%'))";
            stmt.executeUpdate(query);

            query = "update alert_details_wlm\n"
                    + "SET\n"
                    + "REVIEW_REQ_USER_ID = '0'\n"
                    + "where alert_key in\n"
                    + "(select ar.alert_key from alert_reasons ar\n"
                    + "join alert_header ah on ar.alert_key=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L2ReviewRequested%'))";
            stmt.executeUpdate(query);

            //update alerts to L3 Pending status
            query = "UPDATE alert_header SET ww_status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_011' and deleted = 'N'),\n"
                    + "ww_status_code = 'S_WLM_NORD_011',\n"
                    + "ww_latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS\n"
                    + "where CODE ='R_WLM_NORD_005'),\n"
                    + "WW_STATUS_ACTIVE_FLAG='Y'\n"
                    + "where alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3Pending%')";
            stmt.executeUpdate(query);

            query = "UPDATE WORKFLOW_WORKITEM\n"
                    + "SET status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_011' and deleted = 'N'),\n"
                    + "status_code = 'S_WLM_NORD_011',\n"
                    + "latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_005')\n"
                    + "where entity_key_num in\n"
                    + "(select w.entity_key_num from workflow_workitem w\n"
                    + "join alert_header ah on w.entity_key_num=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3Pending%'))\n"
                    + "and entity_name = 'WL Alert'";
            stmt.executeUpdate(query);

            query = "update alert_reasons\n"
                    + "SET\n"
                    + "reason_outcome_id = 'R_WLM_NORD_903'\n"
                    + "where alert_key in\n"
                    + "(select ar.alert_key from alert_reasons ar\n"
                    + "join alert_header ah on ar.alert_key=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3Pending%'))";
            stmt.executeUpdate(query);

            //update alerts to L3 Awaiting Advice status
            query = "UPDATE alert_header\n"
                    + "SET ww_status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_015' and deleted = 'N'),\n"
                    + "ww_status_code = 'S_WLM_NORD_015',\n"
                    + "ww_latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_006'),\n"
                    + "WW_STATUS_ACTIVE_FLAG='Y'\n"
                    + "where alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3AwaitingAdvice%')";
            stmt.executeUpdate(query);

            query = "UPDATE WORKFLOW_WORKITEM\n"
                    + "SET status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_015' and deleted = 'N'),\n"
                    + "status_code = 'S_WLM_NORD_015',\n"
                    + "latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_006')\n"
                    + "where entity_key_num in\n"
                    + "(select w.entity_key_num from workflow_workitem w\n"
                    + "join alert_header ah on w.entity_key_num=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3AwaitingAdvice%'))\n"
                    + "and entity_name = 'WL Alert'";
            stmt.executeUpdate(query);

            query = "update alert_reasons\n"
                    + "SET\n"
                    + "reason_outcome_id = 'R_WLM_NORD_998'\n"
                    + "where alert_key in\n"
                    + "(select ar.alert_key from alert_reasons ar\n"
                    + "join alert_header ah on ar.alert_key=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3AwaitingAdvice%'))";
            stmt.executeUpdate(query);

            //update alerts to L3 Advice Received status
            query = "UPDATE alert_header\n"
                    + "SET ww_status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_016' and deleted = 'N'),\n"
                    + "ww_status_code = 'S_WLM_NORD_016',\n"
                    + "ww_latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_007'),\n"
                    + "WW_STATUS_ACTIVE_FLAG='Y'\n"
                    + "where alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3AdviceReceived%')";
            stmt.executeUpdate(query);

            query = "UPDATE WORKFLOW_WORKITEM\n"
                    + "SET status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_016' and deleted = 'N'),\n"
                    + "status_code = 'S_WLM_NORD_016',\n"
                    + "latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_007')\n"
                    + "where entity_key_num in\n"
                    + "(select w.entity_key_num from workflow_workitem w\n"
                    + "join alert_header ah on w.entity_key_num=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3AdviceReceived%'))\n"
                    + "and entity_name = 'WL Alert'";
            stmt.executeUpdate(query);

            query = "update alert_reasons\n"
                    + "SET\n"
                    + "reason_outcome_id = 'R_WLM_NORD_998'\n"
                    + "where alert_key in\n"
                    + "(select ar.alert_key from alert_reasons ar\n"
                    + "join alert_header ah on ar.alert_key=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3AdviceReceived%'))";
            stmt.executeUpdate(query);

            //update alerts to L3 Awaiting Information status
            query = "UPDATE alert_header\n"
                    + "SET ww_status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_013' and deleted = 'N'),\n"
                    + "ww_status_code = 'S_WLM_NORD_013',\n"
                    + "ww_latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_003'),\n"
                    + "WW_STATUS_ACTIVE_FLAG='Y'\n"
                    + "where alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3AwaitingInformation%')";
            stmt.executeUpdate(query);

            query = "UPDATE WORKFLOW_WORKITEM\n"
                    + "SET status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_013' and deleted = 'N'),\n"
                    + "status_code = 'S_WLM_NORD_013',\n"
                    + "latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_003')\n"
                    + "where entity_key_num in\n"
                    + "(select w.entity_key_num from workflow_workitem w\n"
                    + "join alert_header ah on w.entity_key_num=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3AwaitingInformation%'))\n"
                    + "and entity_name = 'WL Alert'";
            stmt.executeUpdate(query);

            query = "update alert_reasons\n"
                    + "SET\n"
                    + "reason_outcome_id = 'R_WLM_NORD_999'\n"
                    + "where alert_key in\n"
                    + "(select ar.alert_key from alert_reasons ar\n"
                    + "join alert_header ah on ar.alert_key=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3AwaitingInformation%'))";
            stmt.executeUpdate(query);

            //update alerts to L3 Information Received status
            query = "UPDATE alert_header\n"
                    + "SET ww_status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_014' and deleted = 'N'),\n"
                    + "ww_status_code = 'S_WLM_NORD_014',\n"
                    + "ww_latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_004'),\n"
                    + "WW_STATUS_ACTIVE_FLAG='Y'\n"
                    + "where alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3InformationReceived%')";
            stmt.executeUpdate(query);

            query = "UPDATE WORKFLOW_WORKITEM\n"
                    + "SET status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_014' and deleted = 'N'),\n"
                    + "status_code = 'S_WLM_NORD_014',\n"
                    + "latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_004')\n"
                    + "where entity_key_num in\n"
                    + "(select w.entity_key_num from workflow_workitem w\n"
                    + "join alert_header ah on w.entity_key_num=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3InformationReceived%'))\n"
                    + "and entity_name = 'WL Alert'";
            stmt.executeUpdate(query);

            query = "update alert_reasons\n"
                    + "SET\n"
                    + "reason_outcome_id = 'R_WLM_NORD_999'\n"
                    + "where alert_key in\n"
                    + "(select ar.alert_key from alert_reasons ar\n"
                    + "join alert_header ah on ar.alert_key=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3InformationReceived%'))";
            stmt.executeUpdate(query);

            //update alerts to L3 Review Requested status
            query = "UPDATE alert_header\n"
                    + "SET ww_status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_012' and deleted = 'N'),\n"
                    + "ww_status_code = 'S_WLM_NORD_012',\n"
                    + "ww_latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_002'),\n"
                    + "WW_STATUS_ACTIVE_FLAG='Y'\n"
                    + "where alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3ReviewRequested%')";
            stmt.executeUpdate(query);

            query = "UPDATE WORKFLOW_WORKITEM\n"
                    + "SET status_id =\n"
                    + "(select ID from WORKFLOW_STATUSES where code = 'S_WLM_NORD_012' and deleted = 'N'),\n"
                    + "status_code = 'S_WLM_NORD_012',\n"
                    + "latest_action_reason_id = (select ID from WORKFLOW_ACTION_REASONS \n"
                    + "where CODE ='R_WLM_NORD_002')\n"
                    + "where entity_key_num in\n"
                    + "(select w.entity_key_num from workflow_workitem w\n"
                    + "join alert_header ah on w.entity_key_num=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3ReviewRequested%'))\n"
                    + "and entity_name = 'WL Alert'";
            stmt.executeUpdate(query);

            query = "update alert_reasons\n"
                    + "SET\n"
                    + "reason_outcome_id = 'R_WLM_NORD_902'\n"
                    + "where alert_key in\n"
                    + "(select ar.alert_key from alert_reasons ar\n"
                    + "join alert_header ah on ar.alert_key=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3ReviewRequested%'))";
            stmt.executeUpdate(query);

            query = "update alert_details_wlm\n"
                    + "SET\n"
                    + "REVIEW_REQ_USER_ID = '0'\n"
                    + "where alert_key in\n"
                    + "(select ar.alert_key from alert_reasons ar\n"
                    + "join alert_header ah on ar.alert_key=ah.alert_key\n"
                    + "where ah.alert_key in (select alert_key from alert_header\n"
                    + "where at_txn_identifier like '" + atTxnIdentifier + "%L3ReviewRequested%'))";
            stmt.executeUpdate(query);

            connection.commit();
        }
    }
}
