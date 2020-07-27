package com.netreveal.generic.support;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.util.Properties;

public class DatabaseConnection {

    public static Connection connection;
    public static Connection at_connection;
    protected static final Logger log = LoggerFactory.getLogger("DatabaseConnection");

    public static String getPropertyValue(String propertyName) throws Throwable {
        String result = "";
        InputStream inputStream = null;
        try {
            Properties prop = new Properties();
            String propFileName = new File(System.getProperty("workspace") + "/"
                    + System.getProperty("projectName")
                    + "/properties/mainParameters.properties").getCanonicalPath();

            //inputStream = getClass().getClassLoader().getResourceAsStream(propFileName);
            inputStream = new FileInputStream(propFileName);
            if (inputStream != null) {
                prop.load(inputStream);
            } else {
                throw new FileNotFoundException("property file '"
                        + propFileName
                        + "' not found in the path:"
                        + propFileName);
            }
            result = prop.getProperty(propertyName);

        } catch (Exception e) {
            System.out.println("Exception: " + e);
        } finally {
            inputStream.close();
        }
        return result;
    }

    public static void setConnection()  {
        try {
            /* Database for test */
            String dbHost = getPropertyValue("QA_ORACLE_DB_HOST");
            String dbPort = getPropertyValue("QA_ORACLE_DB_PORT");
            String dbSid = getPropertyValue("QA_ORACLE_DB_SID");
            String dbUser = getPropertyValue("QA_ORACLE_DB_USER");
            String dbPass = getPropertyValue("QA_ORACLE_DB_PASS");

            Class.forName("oracle.jdbc.driver.OracleDriver");
            DatabaseConnection.connection = DriverManager.getConnection(
                    "jdbc:oracle:thin:@" + dbHost + ":" + dbPort + ":" + dbSid, dbUser, dbPass);

            /* Database where AT results will be stored */
            dbHost = getPropertyValue("AT_ORACLE_DB_HOST");
            dbPort = getPropertyValue("AT_ORACLE_DB_PORT");
            dbSid = getPropertyValue("AT_ORACLE_DB_SID");
            dbUser = getPropertyValue("AT_ORACLE_DB_USER");
            dbPass = getPropertyValue("AT_ORACLE_DB_PASS");
            DatabaseConnection.at_connection = DriverManager.getConnection(
                    "jdbc:oracle:thin:@" + dbHost + ":" + dbPort + ":" + dbSid, dbUser, dbPass);

        } catch (Throwable e) {
            log.error("Database is not reachable");
        }
    }

    public static void closeConnection() {
        try {
            connection.close();
        } catch (Exception e) {
            log.error("Cannot close database connection");
        }
    }

}
