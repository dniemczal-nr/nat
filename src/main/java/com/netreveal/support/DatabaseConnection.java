package com.netreveal.support;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.*;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;
import java.util.TimeZone;

@SuppressWarnings("ConstantConditions")
public class DatabaseConnection {

    protected static final Logger log = LoggerFactory.getLogger("DatabaseConnection");
    public static Connection connection;
    public static Connection at_connection;

    public static String getPropertyValue(String propertyName) {
        String result = "";
        InputStream inputStream = null;
        try {
            Properties prop = new Properties();
            Path workspaceProp = Paths.get(System.getProperty("workspace"));
            String propFileName;
            if (workspaceProp.endsWith("/null")) {
                workspaceProp = workspaceProp.subpath(0,6);
            }

            try {
                //for Jenkins; workaround for adding null to the path
                propFileName = new File(workspaceProp
                                + "/src/test/resources/mainParameters.properties").getCanonicalPath();
                inputStream = new FileInputStream(propFileName);
            } catch (FileNotFoundException e) {
                //for local execution
                propFileName = new File(workspaceProp
                        + "/src/test/resources/mainParameters.properties").getCanonicalPath();
                inputStream = new FileInputStream(propFileName);
            }

            //inputStream = getClass().getClassLoader().getResourceAsStream(propFileName);
            if (inputStream != null) {
                prop.load(inputStream);
            } else {
                throw new FileNotFoundException(
                        "property file '" + propFileName + "' not found in the path:" + propFileName);
            }
            result = prop.getProperty(propertyName);

        } catch (Exception e) {
            System.out.println("Exception: " + e);
        } finally {
            try {
                inputStream.close();
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
        return result;
    }

    public static void setConnection() {

        /* Database where AT results will be stored */
        String dbHost = getPropertyValue("AT_ORACLE_DB_HOST");
        String dbPort = getPropertyValue("AT_ORACLE_DB_PORT");
        String dbSid = getPropertyValue("AT_ORACLE_DB_SID");
        String dbUser = getPropertyValue("AT_ORACLE_DB_USER");
        String dbPass = getPropertyValue("AT_ORACLE_DB_PASS");

        try {
            TimeZone timeZone = TimeZone.getTimeZone("GMT");
            TimeZone.setDefault(timeZone);
            Class.forName("oracle.jdbc.driver.OracleDriver");
            DatabaseConnection.at_connection = DriverManager
                    .getConnection("jdbc:oracle:thin:@" + dbHost + ":" + dbPort + ":" + dbSid, dbUser, dbPass);
        } catch (SQLException | ClassNotFoundException throwables) {
            throwables.printStackTrace();
            System.out.println(at_connection);
            log.error("Database" + "jdbc:oracle:thin:@" + dbHost + ":" + dbPort + ":" + dbSid + " is not reachable "
                    + "Using U: " + dbUser + " And Using P: " + dbPass);
        }

        /* Database for test */
        dbHost = getPropertyValue("AT_QA_ORACLE_DB_HOST");
        dbPort = getPropertyValue("AT_QA_ORACLE_DB_PORT");
        dbSid = getPropertyValue("AT_QA_ORACLE_DB_SID");
        dbUser = getPropertyValue("AT_QA_ORACLE_DB_USER");
        dbPass = getPropertyValue("AT_QA_ORACLE_DB_PASS");
        try {
            TimeZone timeZone = TimeZone.getTimeZone("GMT");
            TimeZone.setDefault(timeZone);
            Class.forName("oracle.jdbc.driver.OracleDriver");
            DatabaseConnection.connection = DriverManager
                    .getConnection("jdbc:oracle:thin:@" + dbHost + ":" + dbPort + ":" + dbSid, dbUser, dbPass);
        } catch (Throwable e) {
            System.out.println(connection);
            log.error("Database" + "jdbc:oracle:thin:@" + dbHost + ":" + dbPort + ":" + dbSid + " is not reachable "
                    + "Using U: " + dbUser + " And Using P: " + dbPass);
        }
    }

    @SuppressWarnings("unused")
    public static void closeConnection() {
        try {
            connection.close();
        } catch (Exception e) {
            log.error("Cannot close database connection");
        }
    }

}
