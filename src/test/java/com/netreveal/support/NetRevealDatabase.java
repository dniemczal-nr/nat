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
        } finally {
            // Close ResultSet
            if (resultSet != null) {
                try {
                    resultSet.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            // Close Connection
            if (connection != null) {
                try {
                    connection.close();
                    System.out.println("Database connection has been closed."); // <-- Added line
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }
        return resultList;
    }

    public ResultSet getQueryResultSet() {
        return resultSet;
    }
}