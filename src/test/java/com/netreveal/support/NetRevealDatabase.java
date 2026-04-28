package com.netreveal.support;

import com.util.Config;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.sql.*;
import java.util.ArrayList;

public class NetRevealDatabase {

    private ResultSet resultSet;
    private Connection connection;
    private static final Logger logger = LogManager.getLogger();

    private static NetRevealDatabase instance;

    public static NetRevealDatabase getInstance() {
        if (instance == null) {
            instance = new NetRevealDatabase();
        }
        return instance;
    }
    
    public static NetRevealDatabase initNetRevealDatabase() {
        return getInstance();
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
            statement.setMaxRows(10000);
            statement.setFetchSize(10000);
            resultSet = statement.executeQuery(query);
            logger.info("loadQueryResultSet() -> LOADED QUERY: \n" + query);
        } catch (Exception e) {
            e.printStackTrace();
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

    public void loadQueryResultSetOnExistingConnection(String query) {
        try {
            try {
                resultSet.close();
            } catch (NullPointerException ignored) {

            }
            Statement statement = connection.createStatement(ResultSet.TYPE_SCROLL_SENSITIVE,
                    ResultSet.CONCUR_UPDATABLE);
            statement.closeOnCompletion();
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
            ErrHandler.handleErr(e);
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

    public String loadQueryAndGetColumn(String query, String s) {
        Statement statement = null;
        try {
            statement = connection.createStatement(ResultSet.TYPE_SCROLL_SENSITIVE,
                    ResultSet.CONCUR_UPDATABLE);
            resultSet = statement.executeQuery(query);
            ArrayList<String> resultList = new ArrayList<>();
            if (resultSet.isAfterLast()) {
                resultSet.beforeFirst();
            }
            while (resultSet.next()) {
                resultList.add(resultSet.getString(s));
            }
            return resultList.get(0);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        } finally {
            try {
                if (resultSet != null && !resultSet.isClosed()) {
                    resultSet.close();
                }
                if (statement != null && !statement.isClosed()) {
                    statement.close();
                }
            } catch (SQLException e) {
                ErrHandler.handleErr(e);
            }
        }
    }
}