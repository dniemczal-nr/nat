package com.netreveal.support;

import com.util.Config;

import java.sql.*;
import java.util.ArrayList;

public class NetRevealDatabase implements IDatabase {

    private ResultSet resultSet;
    private Connection connection;
    private static NetRevealDatabase netRevealDatabase;

    public static NetRevealDatabase initDatabase() {
        netRevealDatabase = netRevealDatabase == null ? new NetRevealDatabase() : netRevealDatabase;
        return netRevealDatabase;
    }

    public void executeSqlUpdateQuery(String[] a) {
        try {
            setConnection();
            Statement statement = connection.createStatement();
            for (int i = 0; i < a.length; i++) {
                statement.executeUpdate(a[i]);
            }
            connection.close();
        } catch (Exception e) {
            ErrHandler.handleErr(e);
        }
    }

    public void commit() throws SQLException {
        connection.commit();
        System.out.println("Transaction committed successfully.");
    }

    public void setConnection() {
        if (connection == null) {
            try {
                connection = DriverManager.getConnection(Config.getDBConnectString(), Config.getDBUserName(),
                        Config.getDBPassword());
            } catch (SQLException e) {
                throw new RuntimeException(e);
            }
        }
    }

    public void closeConnection() {
        try {
            connection.close();
        } catch (SQLException e) {
            e.printStackTrace();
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

    public void executeUpdateQuery(String query) {
        try {
            setConnection();
            Statement statement = connection.createStatement(ResultSet.TYPE_SCROLL_SENSITIVE,
                    ResultSet.CONCUR_UPDATABLE);
            statement.executeUpdate(query);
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