package com.netreveal.support;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

import static com.util.Config.*;

public class DatabaseOperations {

    private Connection connection = null;

    public void openConnection() {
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

    public void closeConnection() throws SQLException {
        connection.close();
    }
}