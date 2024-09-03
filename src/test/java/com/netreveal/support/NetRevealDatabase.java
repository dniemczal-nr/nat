package com.netreveal.support;

import com.util.Config;

import java.sql.*;
import java.util.ArrayList;

public class NetRevealDatabase {

    private ResultSet resultSet;

    private static NetRevealDatabase instance;

    public static NetRevealDatabase getInstance() {
        if (instance == null) {
            instance = new NetRevealDatabase();
        }
        return instance;
    }

    public void loadDbDriver() {
        try {
            Class.forName(Config.getDBDriverName());
        } catch (Exception e) {
            System.out.println("Error loadDbDriver");
            ErrHandler.handleErr(e);
        }
    }

    public void executeSqlUpdateQuery(String[] a) {
        try {
            Connection connection = getConnection();
            Statement statement = connection.createStatement();
            for (int i = 0; i < a.length; i++) {
                statement.executeUpdate(a[i]);
            }
            connection.close();
        } catch (Exception e) {
            ErrHandler.handleErr(e);
        }
    }

    public Connection getConnection() throws SQLException {
        loadDbDriver();
        return DriverManager.getConnection(Config.getDBConnectString(), Config.getDBUserName(),
                Config.getDBPassword());
    }

    public void loadSingleQueryResultSet(String query) {
        try {
            Connection connection = getConnection();
            Statement statement = connection.createStatement(ResultSet.TYPE_SCROLL_SENSITIVE,
                    ResultSet.CONCUR_UPDATABLE);
            resultSet = statement.executeQuery(query);
            connection.close();
        } catch (Exception e) {
            ErrHandler.handleErr(e);
        }
    }

    public void executeQueriesAndLoadLastResultSet(String queriesSeparatedWithSemicolon) {
        try {
            Connection connection = getConnection();
            Statement statement = connection.createStatement(ResultSet.TYPE_SCROLL_SENSITIVE,
                    ResultSet.CONCUR_UPDATABLE);
            String[] queries = queriesSeparatedWithSemicolon.split(";");
            for (String query : queries) {
                resultSet = statement.execute(query) ? statement.getResultSet() : null;
            }
            connection.close();
        } catch (Exception e) {
            ErrHandler.handleErr(e);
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
            ErrHandler.handleErr(e);
        }
        return resultList;
    }

    public ResultSet getQueryResultSet() {
        return resultSet;
    }
}