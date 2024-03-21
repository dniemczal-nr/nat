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

    public void executeSqlInsertQuery(String a) {
        try {
            setConnection();
            Statement statement = connection.createStatement();
            statement.executeUpdate(a);
            connection.close();
        } catch (Exception e) {
            ErrHandler.handleErr(e);
        }
    }

    public void setConnection() {
        loadDbDriver();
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
}