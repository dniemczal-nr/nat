package com.netreveal.support;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.Config;

import java.sql.*;
import java.util.ArrayList;

public class NetRevealDatabase extends CommonNetRevealPage<NetRevealDatabase> {

    private ResultSet resultSet;
    private Connection connection;

    public static NetRevealDatabase initNetRevealDatabase() {
        return new NetRevealDatabase().get();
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
        Statement statement = null;
        try {
            setConnection();
            statement = connection.createStatement();
            for (String sql : a) {
                statement.executeUpdate(sql);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void setConnection() {
        loadDbDriver();
        try {
            if (connection == null || connection.isClosed()) {
                connection = DriverManager.getConnection(Config.getDBConnectString(), Config.getDBUserName(),
                        Config.getDBPassword());
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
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
            statement.setMaxRows(10000);
            statement.setFetchSize(10000);
            resultSet = statement.executeQuery(query);
            logger.info("loadQueryResultSet() -> LOADED QUERY: \n" + query);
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
        if (resultList.size() == 0) {
            throw new RuntimeException("RESULT LIST FOR THIS QUERY IS EMPTY.");
        }
        return resultList;
    }

    public ResultSet getQueryResultSet() {
        return resultSet;
    }
}