package com.netreveal.support;

import com.util.Config;

import java.sql.*;
import java.util.ArrayList;

public class AutoTestDatabase implements IDatabase {

    private ResultSet resultSet;
    private static AutoTestDatabase autoTestDatabase;
    private static Connection connection;

    public static AutoTestDatabase initDatabase() {
        autoTestDatabase = autoTestDatabase == null ? new AutoTestDatabase() : autoTestDatabase;
        return autoTestDatabase;
    }

    public void setConnection() {
        try {
            connection = DriverManager.getConnection(Config.getAutoTestDBConnectString(),
                    Config.getAutoTestDBUserName(), Config.getAutoTestDBPassword());
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public void loadQueryResultSet(String query) {
        try {
            setConnection();
            Statement statement = connection.createStatement(ResultSet.TYPE_SCROLL_SENSITIVE,
                    ResultSet.CONCUR_UPDATABLE);
            resultSet = statement.executeQuery(query);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public ArrayList<String> getSingleColumnValuesFromResultSet(String columnName) {
        ArrayList<String> resultList = new ArrayList<>();
        try {
            if (resultSet.isAfterLast()) {
                resultSet.beforeFirst();
            }
            while (resultSet.next()) {
                resultList.add(resultSet.getString(columnName));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return resultList;
    }
}
