package com.netreveal.support;

import java.sql.*;
import java.util.ArrayList;

import static com.util.Config.*;

public class DatabaseOperations {

    private Connection connection = null;

    private void openConnection() {
        try {
            Class.forName("oracle.jdbc.OracleDriver");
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

    public String getCbDetection(String scenarioName, String name, int columnNumber) throws SQLException {
        openConnection();
        String selectQuery =
                "select \n"
                        + "    det.id,\n"
                        + "    det.scenario_model_id,\n"
                        + "    det.check_name,\n"
                        + "    det.event_timestamp,\n"
                        + "    det.domain_code,\n"
                        + "    det.alert_weight,\n"
                        + "    det.detection_timestamp,\n"
                        + "    det.view_id,\n"
                        + "    det.datasource_name,\n"
                        + "    det.datasource_id,\n"
                        + "    det.currency_code_base,\n"
                        + "    det.amount_base,\n"
                        + "    cbt.txn_id,\n"
                        + "    cbt.orig_cparty_id,\n"
                        + "    cbt.orig_subcust_id,\n"
                        + "    cbt.bene_cparty_id,\n"
                        + "    cbt.bene_subcust_id\n"
                        + "from \n"
                        + "    smbd_detection det,\n"
                        + "    cb_transactions cbt\n"
                        + "where\n"
                        + "    det.view_id in (cbt.orig_cparty_id, cbt.orig_subcust_id, "
                        + "cbt.bene_cparty_id, cbt.bene_subcust_id)\n"
                        + "    and det.check_name like '" + scenarioName + "%'\n"
                        + "    and cbt.txn_id like '" + name + "_" + scenarioName + "%'\n";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        StringBuilder result = new StringBuilder();
        while (resultSet.next()) {
            result.append(resultSet.getString(columnNumber));
            result.append("\n");
        }
        closeConnection();
        return result.toString();
    }

    public String getDsDetection(String scenarioName, String name, int columnNumber) throws SQLException {
        openConnection();
        String selectQuery =
                "select\n"
                        + "    det.id,\n"
                        + "    det.scenario_model_id,\n"
                        + "    det.check_name,\n"
                        + "    det.event_timestamp,\n"
                        + "    det.domain_code,\n"
                        + "    det.alert_weight,\n"
                        + "    det.detection_timestamp,\n"
                        + "    det.view_name,\n"
                        + "    det.view_id,\n"
                        + "    det.datasource_name,\n"
                        + "    det.datasource_id,\n"
                        + "    det.currency_code_base,\n"
                        + "    txn.txn_id,\n"
                        + "    det.amount_base,\n"
                        + "    det.detection_timestamp,\n"
                        + "    txn.source_txn_unique_id,\n"
                        + "    txn.source_txn_num,\n"
                        + "    txn.primary_customer_id,\n"
                        + "    txn.account_id\n"
                        + "from\n"
                        + "    smbd_detection det,\n"
                        + "    transactions txn\n"
                        + "where\n"
                        + "    (\n"
                        + "    (det.view_name = 'Client'\n"
                        + "    and det.view_id = txn.primary_customer_id)\n"
                        + "    or (det.view_name = 'Account'\n"
                        + "    and det.view_id = txn.account_id)\n"
                        + "    )\n"
                        + "    and det.check_name like '" + scenarioName + "%'\n"
                        + "    and txn.txn_id like '" + name + "_" + scenarioName + "%'\n";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        StringBuilder result = new StringBuilder();
        while (resultSet.next()) {
            result.append(resultSet.getString(columnNumber));
            result.append("\n");
        }
        closeConnection();
        return result.toString();
    }

    public String getDsAlert(String transactionId, String scenarioName) throws SQLException {
        openConnection();
        String selectQuery =
                "select * from (\n"
                        + "    SELECT\n"
                        + "    a.alert_identifier\n"
                        + "from\n"
                        + "    alert_header    a\n"
                        + "    JOIN\n"
                        + "    alert_reasons   ar\n"
                        + "    ON\n"
                        + "    a.alert_key = ar.alert_key\n"
                        + "    WHERE\n"
                        + "    ar.datasource_name = 'Transaction'\n"
                        + "    AND\n"
                        + "    ar.datasource_record_id = '\n"
                        + transactionId + "'\n"
                        + "    AND\n"
                        + "    a.first_reason Like '" + scenarioName + "%'\n"
                        + "    ORDER BY last_updated_timestamp ASC\n"
                        + "    ) WHERE ROWNUM = 1\n";

        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        StringBuilder result = new StringBuilder();
        while (resultSet.next()) {
            result.append(resultSet.getString(0));
            result.append("\n");
        }
        closeConnection();
        return result.toString();
    }

    public ArrayList<String> getDsTransactionsAlert(String alertId, String scenarioName) throws SQLException {
        openConnection();
        String selectQuery =
                "select"
                        + "   ar.datasource_record_id\n"
                        + "from\n"
                        + "    alert_header    a\n"
                        + "    JOIN\n"
                        + "    alert_reasons   ar\n"
                        + "    ON\n"
                        + "    a.alert_key = ar.alert_key\n"
                        + "    WHERE\n"
                        + "    a.alert_identifier = '\n"
                        + alertId + "'\n"
                        + "    AND\n"
                        + "    a.first_reason Like '" + scenarioName + "%'\n";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        ArrayList<String> matchedTransactionsArrayList = new ArrayList<String>();
        int columnCount = resultSet.getMetaData().getColumnCount();
        while (resultSet.next()) {
            matchedTransactionsArrayList.add(resultSet.getString(columnCount));
            columnCount--;
        }
        closeConnection();
        return matchedTransactionsArrayList;
    }

    public String getDsCustomerId(String transactionId) throws SQLException {
        openConnection();
        String selectQuery =
                "select"
                        + "    primary_customer_id\n"
                        + "    FROM\n"
                        + "    transactions\n"
                        + "    WHERE\n"
                        + "    source_txn_unique_id ='\n"
                        + transactionId + "'\n";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        closeConnection();
        return resultSet.getString(0);
    }

    public String getDsAlertReasonDescription(String alertId, String transactionId) throws SQLException {
        openConnection();
        String selectQuery =
                "select"
                        + "    ar.reason_description\n"
                        + "    from\n"
                        + "    alert_header    a\n"
                        + "    JOIN\n"
                        + "    alert_reasons   ar\n"
                        + "    ON\n"
                        + "    a.alert_key = ar.alert_key\n"
                        + "    WHERE\n"
                        + "    ar.datasource_record_id = '\n"
                        + transactionId + "'\n"
                        + "    AND\n"
                        + "    a.alert_identifier = '\n"
                        + alertId + "'\n";
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(selectQuery);
        closeConnection();
        return resultSet.getString(0);
    }
}