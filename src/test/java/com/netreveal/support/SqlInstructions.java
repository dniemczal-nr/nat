package com.netreveal.support;

import com.netreveal.pages.CommonNetRevealPage;

public class SqlInstructions extends CommonNetRevealPage<SqlInstructions> {
    public static SqlInstructions initSqlInstructions() {
        return new SqlInstructions().get();
    }

    public String getSqlIspSetNewSeq(String tableName) {
        return "UPDATE unique_keys SET next_id = ( SELECT MAX(next_id) + 1 FROM unique_keys WHERE lower(table_name) ="
                + " " + tableName + " ) WHERE table_name = " + tableName + ";";
    }

    private final String sqlIspSetNewSeqForAll =
            "DECLARE TYPE tabv_ids IS TABLE OF VARCHAR2(55); tab_tab tabv_ids; BEGIN "
                    + "tab_tab := tabv_ids('alert_header', 'alert_details_aml', 'workflow_workitem', "
                    + "'workflow_workitem_link', " + "'cases'); FOR lp "
                    + "IN 1..tab_tab.count LOOP UPDATE unique_keys SET next_id = ( SELECT MAX(next_id) + 1 FROM "
                    + "unique_keys "
                    + "WHERE lower(table_name) = tab_tab(lp) ) WHERE lower(table_name) = tab_tab(lp); END LOOP; COMMIT;"
                    + " END;";

    private final String sqlIspInsertAlertHeader =
            "INSERT INTO alert_header ( alert_key, alert_identifier, first_reason, "
                    + "reported_by_name, alert_text, priority, alert_score, risk_weighting, source_system, version_id, "
                    + "is_deleted, event_date, ww_assigned_to, ww_assigned_to_username, ww_assigned_by, "
                    + "ww_assigned_by_username, ww_assigned_timestamp, ww_created_by_userid, ww_created_by_username, "
                    + "ww_creation_timestamp, ww_domain_id, ww_domain_code, ww_entity_name, ww_latest_action_timestamp,"
                    + " " + "ww_latest_action_userid, ww_latest_action_username, ww_orgunit_id, ww_orgunit_code, "
                    + "ww_status_id, "
                    + "ww_status_timestamp, ww_status_code, ww_status_active_flag, ww_first_action_reason_id, "
                    + "ww_latest_action_reason_id, is_open, customer_id, customer_source_ref_id, customer_name, "
                    + "customer_segment, customer_orgunit_id\n"
                    + ") VALUES ( ( SELECT next_id FROM unique_keys WHERE lower(table_name) = 'alert_header' ), "
                    + "'A333333' || ( "
                    + "SELECT next_id FROM unique_keys WHERE lower(table_name) = 'alert_header' ), 'Money-laundering', "
                    + "null, "
                    + "'q', 5, 7, 0, 'MANUAL', 0, 0, to_timestamp((to_char(sysdate, 'DD/MM/YYYY HH24:MI:SS')), "
                    + "'DD/MM/YYYY "
                    + "HH24:MI:SS'), 0, 'admin lastname', '0', 'admin lastname', to_timestamp((to_char(sysdate, "
                    + "'DD/MM/YYYY " + "HH24:MI:SS')), 'DD/MM/YYYY HH24:MI:SS'), "
                    + "'0', 'admin lastname', to_timestamp((to_char(sysdate, 'DD/MM/YYYY HH24:MI:SS')), 'DD/MM/YYYY "
                    + "HH24:MI:SS'), '2', 'SUSPICIOUS_ACTIVITY', 'Manual Alert', to_timestamp((to_char(sysdate, "
                    + "'DD/MM/YYYY " + "HH24:MI:SS')), 'DD/MM/YYYY HH24:MI:SS'), '0', "
                    + "'admin lastname', '1010', '01-08685', '1006', to_timestamp((to_char(sysdate, 'DD/MM/YYYY "
                    + "HH24:MI:SS'))" + ", 'DD/MM/YYYY HH24:MI:SS'), 'S_AML_AL_001', 'Y', '1011', '1036', 'Y', "
                    + "'CUST-UNIQ-000046', 'CUST-000046', 'ALYSIA RUST', 'CORP', 1010)";

    private final String sqlIspInsertAlertDetailsAml =
            "INSERT INTO alert_details_aml (alert_key) VALUES (((SELECT next_id "
                    + "FROM unique_keys WHERE lower(table_name) = 'alert_header')))";

    private final String sqlIspInsertWorkflowWorkitemAlert = "INSERT INTO workflow_workitem ( id, assigned_by, "
            + "assigned_timestamp, "
            + "assigned_to, created_by_userid, creation_timestamp, domain_id, entity_key, entity_key_num, "
            + "entity_name, "
            + "latest_action_timestamp, latest_action_userid, orgunit_id, status_id, status_timestamp, "
            + "status_code, " + "first_action_reason_id, latest_action_reason_id\n"
            + ") VALUES ( ( SELECT next_id FROM unique_keys WHERE lower(table_name) = 'workflow_workitem' ), " + "'0', "
            + "to_timestamp((to_char(sysdate, 'DD/MM/YYYY HH24:MI:SS')), 'DD/MM/YYYY HH24:MI:SS'), '1007', '0'," + " "
            + "to_timestamp((to_char(sysdate, 'DD/MM/YYYY HH24:MI:SS')), 'DD/MM/YYYY HH24:MI:SS'), '2', ( " + "SELECT "
            + "next_id FROM unique_keys WHERE lower(table_name) "
            + "= 'alert_header' ), ( SELECT next_id FROM unique_keys WHERE lower(table_name) = 'alert_header' )" + ", "
            + "'Manual Alert', to_timestamp((to_char(sysdate, 'DD/MM/YYYY HH24:MI:SS')), 'DD/MM/YYYY "
            + "HH24:MI:SS'), "
            + "'0', '1010', '1006', to_timestamp((to_char(sysdate, 'DD/MM/YYYY HH24:MI:SS')), 'DD/MM/YYYY "
            + "HH24:MI:SS')," + " 'S_AML_AL_001', '1011', '1136')";

    private final String sqlIspInsertWorkflowWorkitemLinkAlert =
            "INSERT INTO workflow_workitem_link ( id, entity_name, " + "entity_key, "
                    + "entity_key_num, linked_entity_name, linked_entity_key, from_timestamp, to_timestamp, "
                    + "entity_link_code, " + "link_time_status\n"
                    + ") VALUES ( ( SELECT next_id FROM unique_keys WHERE lower(table_name) = 'workflow_workitem_link' "
                    + "), "
                    + "'Manual Alert', ( SELECT next_id FROM unique_keys WHERE lower(table_name) = 'alert_header' ), ( "
                    + "SELECT " + "next_id FROM unique_keys WHERE lower(table_name) = 'alert_header' ), 'Customer', "
                    + "'CUST-UNIQ-000046', "
                    + "to_timestamp((to_char(sysdate, 'DD/MM/YYYY HH24:MI:SS')), 'DD/MM/YYYY HH24:MI:SS'), to_timestamp"
                    + "('31/12/9999 00:00:00', 'DD/MM/YYYY HH24:MI:SS'), 'AC0006', 'C')";

    private final String sqlIspInsertCase =
            "INSERT INTO cases ( case_key, case_identifier, case_description, version_id, "
                    + "priority, case_name, reasons_for_suspicions, case_risk, first_reason_id, "
                    + "outstanding_balance_amount) "
                    + "VALUES ( ( SELECT next_id FROM unique_keys WHERE lower(table_name) = 'cases' ), 'C33333' || ( "
                    + "SELECT "
                    + "next_id FROM unique_keys WHERE lower(table_name) = 'cases' ), 'BEAST::' || TO_CHAR(SYSDATE, "
                    + "'YY-MM-DD::HH:MI:SS'), '0', '5', 'BEAST::' || TO_CHAR(SYSDATE, 'YY-MM-DD::HH:MI:SS'), "
                    + "'R_EIM_CA_055', " + "'84', '1102', '0')";

    private final String sqlIspInsertWorkflowWorkitemCase = "INSERT INTO workflow_workitem ( id, assigned_by, "
            + "assigned_timestamp, assigned_to, created_by_userid, creation_timestamp, domain_id, entity_key, "
            + "entity_key_num, entity_name, latest_action_timestamp, latest_action_userid, orgunit_id, status_id, "
            + "status_timestamp, due_timestamp, status_code, first_action_reason_id, latest_action_reason_id) VALUES ( "
            + "( SELECT next_id FROM unique_keys WHERE lower(table_name) = 'workflow_workitem' ), '0', to_timestamp("
            + "(TO_CHAR(SYSDATE, 'DD/MM/YYYY HH24:MI:SS')), 'DD/MM/YYYY HH24:MI:SS'), '0', '0', to_timestamp((TO_CHAR"
            + "(SYSDATE, 'DD/MM/YYYY HH24:MI:SS')), 'DD/MM/YYYY HH24:MI:SS'), '2', ( SELECT next_id FROM unique_keys "
            + "WHERE lower(table_name) = 'cases' ), ( SELECT next_id FROM unique_keys WHERE lower(table_name) = 'cases'"
            + " ), 'Case', to_timestamp((TO_CHAR(SYSDATE, 'DD/MM/YYYY HH24:MI:SS')), 'DD/MM/YYYY HH24:MI:SS'), '0', "
            + "'1010', '1016', to_timestamp((TO_CHAR(SYSDATE, 'DD/MM/YYYY HH24:MI:SS')), 'DD/MM/YYYY HH24:MI:SS'), "
            + "to_timestamp((TO_CHAR(SYSDATE, 'DD/MM/YYYY HH24:MI:SS')), 'DD/MM/YYYY HH24:MI:SS'), 'S_EIM_CA_001', "
            + "'1102', '1094')";

    private final String sqlIspInsertWorkflowWorkitemLinkCase = "INSERT INTO workflow_workitem_link ( id, entity_name, "
            + "entity_key, entity_key_num, linked_entity_name, linked_entity_key, from_timestamp, to_timestamp," + " "
            + "entity_link_code, link_time_status) VALUES ( ( SELECT next_id FROM unique_keys WHERE lower"
            + "(table_name) ="
            + " 'workflow_workitem_link' ), 'Case', ( SELECT next_id FROM unique_keys WHERE lower(table_name) ="
            + " 'cases'" + " ), ( SELECT next_id FROM unique_keys WHERE lower(table_name) = 'cases' ), 'Customer', "
            + "'CUST-UNIQ-000046', to_timestamp((TO_CHAR(SYSDATE, 'DD/MM/YYYY HH24:MI:SS')), 'DD/MM/YYYY "
            + "HH24:MI:SS'), " + "to_timestamp('31/12/9999 00:00:00', 'DD/MM/YYYY HH24:MI:SS'), 'AC0007', 'C')";

    private final String sqlIspInsertAlertsLinkedToCase =
            "DECLARE sqlInst varchar2(2000) := ''; BEGIN FOR i IN 0..2 LOOP "
                    + "UPDATE unique_keys SET next_id = ( SELECT MAX(next_id) + 1 FROM unique_keys WHERE lower"
                    + "(table_name) = "
                    + "'workflow_workitem_link' ) WHERE lower(table_name) = 'workflow_workitem_link'; commit;   sqlInst"
                    + " := " + "'INSERT INTO workflow_workitem_link ( id, entity_name, entity_key, entity_key_num, "
                    + "linked_entity_name, "
                    + "linked_entity_key, linked_entity_key_num, from_timestamp, to_timestamp, entity_link_code, "
                    + "link_time_status ) VALUES ( ( SELECT next_id FROM unique_keys WHERE lower(table_name) = "
                    + "''workflow_workitem_link'' ), ''Case'', ( SELECT next_id FROM unique_keys WHERE lower"
                    + "(table_name) = "
                    + "''cases'' ), ( SELECT next_id FROM unique_keys WHERE lower(table_name) = ''cases'' ), ''Manual "
                    + "Alert'', "
                    + "( select max(alert_key) - ' || i || ' from alert_header where lower(source_system) = ''manual'' "
                    + "and " + "ww_domain_id = 2 ), ( select max(alert_key) - ' || i || ' from alert_header where lower"
                    + "(source_system) ="
                    + " ''manual'' and ww_domain_id = 2 ), to_timestamp((TO_CHAR(SYSDATE, ''DD/MM/YYYY HH24:MI:SS'')), "
                    + "''DD/MM/YYYY HH24:MI:SS''), to_timestamp(''31/12/9999 00:00:00'', ''DD/MM/YYYY HH24:MI:SS''), "
                    + "''AL0001'', ''C'' )'; execute immediate sqlInst; /*dbms_output.put_line('i: ' || i || ' ' || "
                    + "sqlInst);*/" + " COMMIT; END LOOP; END;";

    public String getSqlIspSetNewSeqForAll() {
        return sqlIspSetNewSeqForAll;
    }

    public String getSqlIspInsertAlertHeader() {
        return sqlIspInsertAlertHeader;
    }

    public String getSqlIspInsertAlertDetailsAml() {
        return sqlIspInsertAlertDetailsAml;
    }

    public String getSqlIspInsertWorkflowWorkitemAlert() {
        return sqlIspInsertWorkflowWorkitemAlert;
    }

    public String getSqlIspInsertWorkflowWorkitemLinkAlert() {
        return sqlIspInsertWorkflowWorkitemLinkAlert;
    }

    public String getSqlIspInsertCase() {
        return sqlIspInsertCase;
    }

    public String getSqlIspInsertWorkflowWorkitemCase() {
        return sqlIspInsertWorkflowWorkitemCase;
    }

    public String getSqlIspInsertWorkflowWorkitemLinkCase() {
        return sqlIspInsertWorkflowWorkitemLinkCase;
    }

    public String getSqlIspInsertAlertsLinkedToCase() {
        return sqlIspInsertAlertsLinkedToCase;
    }
}
