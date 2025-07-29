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
        //        try {
        //            setConnection();
        //            Statement statement = connection.createStatement();
        //            for (int i = 0; i < a.length; i++) {
        //                statement.executeUpdate(a[i]);
        //            }
        //            connection.close();
        //        } catch (Exception e) {
        //            ErrHandler.handleErr(e);
        //        }
        Statement statement = null;
        try {
            setConnection();
            statement = connection.createStatement();
            for (String sql : a) {
                statement.executeUpdate(sql);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (statement != null) {
                    statement.close();
                }
                if (connection != null) {
                    connection.close();
                }
            } catch (SQLException e) {
                ErrHandler.handleErr(e);
            }
        }
    }

    public void setConnection() {
        loadDbDriver();
        try {
            if (connection == null || connection.isClosed()) {
                try {
                    connection = DriverManager.getConnection(Config.getDBConnectString(), Config.getDBUserName(),
                            Config.getDBPassword());
                } catch (SQLException e) {
                    throw new RuntimeException(e);
                }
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

    public ResultSet getQueryResultSet() {
        return resultSet;
    }

    /**
     * Returns an active database connection.
     * If the connection doesn't exist or is closed, creates a new one.
     * @return active database connection
     * @throws SQLException if connection cannot be established
     */
    public Connection getConnection() throws SQLException {
        if (connection == null || connection.isClosed()) {
            setConnection();
        }
        return connection;
    }
}