package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.DatabaseConnection;
import com.netreveal.support.Queries;
import com.netreveal.support.Utils;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.remote.LocalFileDetector;
import org.testng.Assert;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.math.BigInteger;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.*;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import static com.google.common.truth.Truth.assertThat;

/**
 * <h1>Handle all generic steps in BEAST</h1>
 * The DatabaseStepDefs implements all generic Gherkin steps related to the database connection.
 *
 * <h2>List of steps </h2>
 * <table border="1">
 * <caption>
 * Implemented database generic steps
 * </caption>
 * <thead>
 * <tr>
 * <th>Area</th>
 * <th>Test Steps</th>
 * </tr>
 * </thead>
 * <tbody style="text-align: left">
 * <tr>
 * <th>
 * Database
 * </th>
 * <th>
 * <ol>
 * <li>{@link #iCheckDatabaseConnection()                               I select value: "([^"]*)" from "([^"]*)"
 * where "([^"]*)"}
 * </ol>
 * </th>
 * </tr>
 * </tbody>
 * </table>
 *
 * <p>
 * The replacement container works in the same way as on screens or workflows. It allows to store and pass values
 * between steps by variables. To refer to the variable, put its name into square brackets.
 * In all parameters where the value is used e.g alert identifier: <strong>CDD2018122400001</strong>, we can use the
 * variable name <strong>[ALERT_IDENTIFIER]</strong>. It's name is stored in the replacement container.
 * The variable must be created/stored first in any previous step
 * </p>
 *
 * @author BAE Systems (Maciej Mizgajski)
 * @version 1.0 for APPS 4.8
 * @since 2018
 */
public class DatabaseStepDefs extends BasePage<DatabaseStepDefs> {

    public Utils utils;

    public DatabaseStepDefs(Utils utils) {
        this.utils = utils;
    }

    /**
     * It checks for database connection
     *
     * @throws Throwable exception
     * @throws SQLException exception
     * @throws IOException exception
     */
    @Then("^I check database connection$")
    public void iCheckDatabaseConnection() throws Throwable, SQLException {
        assertThat(DatabaseConnection.connection.isValid(10)).isTrue();
    }

    /**
     * It executes database query based on the queryName parameter and saves result (single column value) to the
     * replacement container. Additional conditions can be added by passing parameters in curly brackets separated by
     * commas. PLEASE NOTE: Number of additional parameters must match additional parameters configured in query
     * properties file.
     * For examples step: Then I select value: "ALERT_KEY" from "SELECT_ALERT_HEADER" where
     * "{WSR181122000000001034},{Y}" will execute query called SELECT_ALERT_HEADER and put result into replacement
     * container to variable ALERT_KEY
     * Queries definitions are stored in the queries.properties file.
     *
     * @param value e.g. value="ALERT_KEY"
     * @param queryName e.g. queryName="SELECT_ALERT_HEADER"
     * @param stepCondition e.g. condition="{WSR181122000000001034},{Y}. When WHERE condition is not necessary
     * for the query use 1=1 i.e. ... WHERE 1=1"
     * @throws Throwable exception
     * @throws SQLException exception
     * @throws IOException exception
     */
    @When("^I select value: \"([^\"]*)\" from \"([^\"]*)\" where \"([^\"]*)\"$")
    public void iSelectValueFromWhere(String value, String queryName, String stepCondition)
            throws Throwable, SQLException, IOException {
        //using space in value throws Invalid column name exception
        value = value.replaceAll("\\s", "");
        String sql = "SELECT " + value + " FROM " + queryName + " WHERE " + stepCondition;
        final String count = "SELECT COUNT(*) FROM (" + sql + ")";

        //Create Statement Object
        String stmCondition = "";
        if (!stepCondition.isEmpty()) {
            stmCondition = " WHERE \n" + stepCondition;
        }

        PreparedStatement stm = DatabaseConnection.connection
                .prepareStatement(Queries.getQuery(queryName) + stmCondition);

        //Counting cells returned in query and storing value in variable cellsNum
        ResultSet rsCount = stm.executeQuery(count);
        assertThat(rsCount.next()).isTrue();
        utils.putVariable("cellsNum", rsCount.getString("COUNT(*)"));

        // Execute the SQL Query. Store results in ResultSet
        ResultSet rs = stm.executeQuery(sql);

        // Search for index of the requested column
        int columnNo;
        boolean columnFound = false;
        ResultSetMetaData rsmd = rs.getMetaData();

        // SQL Indexing starting with 1 (not 0).
        for (columnNo = 1; columnNo <= rsmd.getColumnCount(); columnNo++) {
            if (rsmd.getColumnName(columnNo).equals(value)) {
                columnFound = true;
                break;
            }
        }

        // Check if query returns any data
        assertThat(rs.next()).isTrue();

        //if there is only one cell, loop while(rs.next()) is not executing
        if (utils.getVariable("cellsNum").equals("1")) {
            utils.putVariable(value, rs.getString(value));
        } else {
            //printing results on console and putting them into variable
            int columnsNumber = rsmd.getColumnCount();
            while (rs.next()) {
                for (int i = 1; i <= columnsNumber; i++) {
                    if (i > 1) {
                        System.out.print(",  ");
                    }
                    String columnValue = rs.getString(i);
                    //workaround because it throws NullPointerException when there are nulls in the table
                    if (columnValue == null) {
                        columnValue = "null";
                    }
                    System.out.print(columnValue + " " + rsmd.getColumnName(i));
                    utils.putVariable(rsmd.getColumnName(i), columnValue);
                }
                System.out.println("");
            }
        }
    }

    @When("^I select value: \"([^\"]*)\" from \"([^\"]*)\" where \"([^\"]*)\" and store it as a variable: "
            + "\"([^\"]*)\"$")
    public void iSelectValueFromWhereAndStoreItAsAVariable(String value, String queryName, String stepCondition,
                                                           String variable)
            throws Throwable {
        //using space in value throws Invalid column name exception
        value = value.replaceAll("\\s", "");
        String sql = "SELECT " + value + " FROM " + queryName + " WHERE " + stepCondition;
        final String count = "SELECT COUNT(*) FROM (" + sql + ")";

        //Create Statement Object
        String stmCondition = "";
        if (!stepCondition.isEmpty()) {
            stmCondition = " WHERE \n" + stepCondition;
        }

        PreparedStatement stm = DatabaseConnection.connection
                .prepareStatement(Queries.getQuery(queryName) + stmCondition);

        //Counting cells returned in query and storing value in variable cellsNum
        ResultSet rsCount = stm.executeQuery(count);
        assertThat(rsCount.next()).isTrue();
        utils.putVariable("cellsNum", rsCount.getString("COUNT(*)"));

        // Execute the SQL Query. Store results in ResultSet
        ResultSet rs = stm.executeQuery(sql);

        // Search for index of the requested column
        int columnNo;
        boolean columnFound = false;
        ResultSetMetaData rsmd = rs.getMetaData();
        // SQL Indexing starting with 1 (not 0).
        for (columnNo = 1; columnNo <= rsmd.getColumnCount(); columnNo++) {
            if (rsmd.getColumnName(columnNo).equals(value)) {
                columnFound = true;
                break;
            }
        }

        // Check if query returns any data
        assertThat(rs.next()).isTrue();

        //if there is only one cell, loop while(rs.next()) is not executing
        if (utils.getVariable("cellsNum").equals("1")) {
            utils.putVariable(variable, rs.getString(value));
        } else {
            //printing results on console and putting them into variable
            int columnsNumber = rsmd.getColumnCount();
            while (rs.next()) {
                for (int i = 1; i <= columnsNumber; i++) {
                    if (i > 1) {
                        System.out.print(",  ");
                    }
                    String columnValue = rs.getString(i);
                    //workaround because it throws NullPointerException when there are nulls in the table
                    if (columnValue == null) {
                        columnValue = "null";
                    }
                    System.out.print(columnValue + " " + rsmd.getColumnName(i));
                    utils.putVariable(variable, columnValue);
                }
                System.out.println("");
            }
        }
    }

    /**
     * It executes database query based on the queryName parameter and saves result (single column value)
     * to the replacement container.
     * Additional conditions can be added by passing parameters in curly brackets separated by commas.
     * NOTE: Number of additional parameters must match additional parameters configured in query properties file.
     * <p>
     * For examples step:
     * Then I select value: "ALERT_KEY" from "SELECT_ALERT_HEADER" where "{WSR181122000000001034},{Y}"
     * will execute query called SELECT_ALERT_HEADER and put result into replacement container to variable ALERT_KEY
     * <p>
     * Queries definitions are stored in the queries.properties file.
     *
     * @param value     e.g. value="ALERT_KEY"
     * @param queryName e.g. queryName="SELECT_ALERT_HEADER"
     * @param stepCondition e.g. condition="{WSR181122000000001034},{Y}"
     *
     * @throws Throwable exception
     * @throws SQLException exception
     * @throws IOException  exception
     */
    @Given("^I select value: \"([^\"]*)\" from \"([^\"]*)\" having \"([^\"]*)\"$")
    public void iSelectValueFromHaving(String value, String queryName, String stepCondition) throws Throwable,
            SQLException, IOException {
        //Create Statement Object
        String stmCondition = "";
        if (!stepCondition.isEmpty()) {
            stmCondition = " HAVING \n" + stepCondition;
        }

        PreparedStatement stm = DatabaseConnection.connection
                .prepareStatement(Queries.getQuery(queryName) + stmCondition);

        // Execute the SQL Query. Store results in ResultSet
        ResultSet rs = stm.executeQuery();
        // Check if query returns any data
        assertThat(rs.next()).isTrue();

        // Search for index of the requested column
        int columnNo;
        boolean columnFound = false;
        ResultSetMetaData rsmd = rs.getMetaData();
        // SQL Indexing starting with 1 (not 0).
        for (columnNo = 1; columnNo <= rsmd.getColumnCount(); columnNo++) {
            if (rsmd.getColumnName(columnNo).equals(value)) {
                columnFound = true;
                break;
            }
        }
        assertThat(columnFound).isTrue();

        String searchedValue = rs.getString(columnNo);
        utils.putVariable(value, searchedValue);
    }

    /**
     * It executes database query based on the queryName parameter and saves result
     * (single column value) to the replacement container.
     * Additional conditions can be added by passing parameters in curly brackets separated by commas.
     * PLEASE NOTE: Number of additional parameters must
     * match additional parameters configured in query properties file.
     * <p>
     * For examples step:
     * Then I select value: "CUSTOMER_ID" from "SELECT_FIRST_CUSTOMER_NAME_WITH_ACCOUNTS" having "COUNT(account_id) > 1"
     * will execute query called SELECT_FIRST_CUSTOMER_NAME_WITH_ACCOUNTS and put result into replacement container
     * to variable CUSTOMER_ID
     * <p>
     * Queries definitions are stored in the queries.properties file.
     *
     * @param value     e.g. value="CUSTOMER_ID"
     * @param queryName e.g. queryName="SELECT_FIRST_CUSTOMER_NAME_WITH_ACCOUNTS"
     * @param stepCondition e.g. condition="COUNT(account_id) > 1"
     *
     * @throws Throwable exception
     * @throws SQLException exception
     * @throws IOException  exception
     */
    @Given("^I select value: \"([^\"]*)\" from \"([^\"]*)\" having condition \"([^\"]*)\"$")
    public void iSelectValueFromHavingCondition(String value, String queryName, String stepCondition) throws Throwable,
            SQLException, IOException {
        //Create Statement Object
        String stmCondition = "";
        if (!stepCondition.isEmpty()) {
            stmCondition = " HAVING \n" + stepCondition;
        }

        PreparedStatement stm =
                DatabaseConnection.connection.prepareStatement(Queries.getQuery(queryName) + stmCondition);

        // Execute the SQL Query. Store results in ResultSet
        ResultSet rs = stm.executeQuery();
        // Check if query returns any data
        assertThat(rs.next()).isTrue();

        // Search for index of the requested column
        int columnNo;
        boolean columnFound = false;
        ResultSetMetaData rsmd = rs.getMetaData();
        // SQL Indexing starting with 1 (not 0).
        for (columnNo = 1; columnNo <= rsmd.getColumnCount(); columnNo++) {
            if (rsmd.getColumnName(columnNo).equals(value)) {
                columnFound = true;
                break;
            }
        }
        assertThat(columnFound).isTrue();

        String searchedValue = rs.getString(columnNo);
        utils.putVariable(value, searchedValue);
    }

    @Given("^I select all values from \"([^\"]*)\" where \"([^\"]*)\"$")
    public void iSelectAllValuesFromWhere(String queryName, String condition) throws Throwable {
        //Create Statement Object
        String sql = "SELECT * FROM " + queryName + " WHERE " + condition;

        //Create Statement Object
        String stmCondition = "";
        if (!condition.isEmpty()) {
            stmCondition = " WHERE \n" + condition;
        }

        PreparedStatement stm = DatabaseConnection.connection
                .prepareStatement(Queries.getQuery(queryName) + stmCondition);

        // Execute the SQL Query. Store results in ResultSet
        ResultSet rs = stm.executeQuery(sql);
        // Check if query returns any data
        assertThat(rs.next()).isTrue();

        // Search for index of the requested column
        int columnNo;
        boolean columnFound = false;
        ResultSetMetaData rsmd = rs.getMetaData();
        // SQL Indexing starting with 1 (not 0).
        for (columnNo = 1; columnNo <= rsmd.getColumnCount(); columnNo++) {
            if (rs.getString(columnNo) != null) {
                utils.putVariable(rsmd.getColumnName(columnNo), rs.getString(columnNo));
            }
        }
        //printing results on console and putting them into variable
        int columnsNumber = rsmd.getColumnCount();
        while (rs.next()) {
            for (int i = 1; i <= columnsNumber; i++) {
                if (i > 1) {
                    System.out.print(",  ");
                }
                String columnValue = rs.getString(i);
                //workaround because it throws NullPointerException when there are nulls in the table
                if (columnValue == null) {
                    columnValue = "null";
                }
                System.out.print(columnValue + " " + rsmd.getColumnName(i));
                utils.putVariable(rsmd.getColumnName(i), columnValue);
            }
            System.out.println("");
        }
    }

    @Then("^I select all values from \"([^\"]*)\" where \"([^\"]*)\" and expect empty table$")
    public void iSelectAllValuesFromWhereAndExpectEmptyTable(String queryName, String condition) throws Throwable {
        //Create Statement Object
        String sql = "SELECT * FROM " + queryName + " WHERE " + condition;

        //Create Statement Object
        String stmCondition = "";
        if (!condition.isEmpty()) {
            stmCondition = " WHERE \n" + condition;
        }

        PreparedStatement stm = DatabaseConnection.connection
                .prepareStatement(Queries.getQuery(queryName) + stmCondition);

        // Execute the SQL Query. Store results in ResultSet
        ResultSet rs = stm.executeQuery(sql);
        // Check if query returns any data
        assertThat(rs.next()).isFalse();
    }

    @Then("^I select value: \"([^\"]*)\" from \"([^\"]*)\" where \"([^\"]*)\" and expect empty table$")
    public void iSelecValueFromWhereAndExpectEmptyTable(String value, String queryName, String condition)
            throws Throwable {
        //Create Statement Object
        String sql = "SELECT " + value + " FROM " + queryName + " WHERE " + condition;

        //Create Statement Object
        String stmCondition = "";
        if (!condition.isEmpty()) {
            stmCondition = " WHERE \n" + condition;
        }

        PreparedStatement stm = DatabaseConnection.connection
                .prepareStatement(Queries.getQuery(queryName) + stmCondition);

        // Execute the SQL Query. Store results in ResultSet
        ResultSet rs = stm.executeQuery(sql);
        // Check if query returns any data
        assertThat(rs.next()).isFalse();
    }

    /**
     * Update query is case sensitive (in opposite to general sql query, so use capital letters in the feature file
     * i.e. When I run DB update: "UPDATE CUSTOMERS SET DNB_MAIN_ADDR_COUNTRY=null, DNB_CONT_ADDR_COUNTRY=null WHERE
     * CUSTOMER_ID='<custID>'"
     */
    @When("^I run DB update: \"([^\"]*)\"$")
    public void iRunUpdateQuery(String updateQuery) throws Throwable {
        //Regex management to make possible using variables in update queries
        //Variables should be place between '[]' i.e. [ALERT_IDENTIFIER]
        Pattern pattern = Pattern.compile("\\[(.*?)]");
        Matcher matcher = pattern.matcher(updateQuery);
        String key;
        if (matcher.find()) {
            key = utils.getOrConvertValue("[" + matcher.group(1) + "]");
            updateQuery = updateQuery.replaceAll("\\[(.*?)]", key);
        }

        //Create Statement Object
        PreparedStatement stm = DatabaseConnection.connection.prepareStatement(updateQuery);

        // Execute the SQL Query. Store results in ResultSet
        int count = stm.executeUpdate();

        if (count == 0) {
            Assert.fail("No rows were updated by statement: \n" + updateQuery);
        }
    }

    @When("^I insert new entry into accounts and customer account link tables with values: accountName: \"([^\"]*)\", "
            + "customerId: \"([^\"]*)\", orgUnitCode: \"([^\"]*)\"$")
    public void iInsertNewEntryIntoAccountsAndCustomerAccountLinkTablesWithValues(String accountName, String customerId,
                                                                        String orgUnitCode) throws Throwable {
        iSelectValueFromWhere("TO_CHAR(MAX(TO_NUMBER(REPLACE(REGEXP_SUBSTR(ACCOUNT_ID, '-\\d{1,3}-'), '-')))+1)",
                "ACCOUNTS", "1=1");
        iSelectValueFromWhere("ID", "ORGANIZATION_UNITS",
                String.format("ORGUNIT_CODE = '%s'", orgUnitCode));

        String orgUnitId = utils.getOrConvertValue("[ID]");
        String id = utils.getOrConvertValue("[TO_CHAR(MAX(TO_NUMBER(REPLACE(REGEXP_SUBSTR(ACCOUNT_ID, "
                + "'-\\d{1,3}-'), '-')))+1)]");
        String accountId = "ACCTEST-" + id + "-20090105";
        String accountSourceRefId = "REFACCTEST" + id + "20090105";
        String cardNo = "CARD-" + id + "20090105";

        String updateAccountsTable = String.format("INSERT INTO ACCOUNTS (ACCOUNT_ID, ACCOUNT_SOURCE_UNIQUE_ID, "
                + "ACCOUNT_SOURCE_REF_ID, ACCOUNT_NAME, PRIMARY_CUSTOMER_ID, ACCOUNT_STATUS_CODE, CURRENCY_CODE, "
                + "BRANCH_ID, RELATIONSHIP_MGR_ID, PRODUCT_SOURCE_TYPE_CODE, ORG_UNIT_CODE, ORG_UNIT_ID, DATE_OPENED, "
                + "ACCOUNT_BALANCE, CREDIT_DEBIT_CODE, OVERDRAFT_LIMIT, PRIMARY_CARD_ID, FULL_ADDRESS, CITY, "
                + "COUNTRY_CODE, HOLDING_BANK_NAME, CURRENCY_CODE_BASE, ACCOUNT_BALANCE_BASE) VALUES "
                + "('%s', '%s', '%s', '%s', '%s', 'ACTIVE', 'USD', '11', '4', '13', '%s', '%s', TO_DATE('17-JUL-05'), "
                + "'26516.51', 'D', '19208.11', '%s' , 'City, TL', 'City', 'TL', 'Southwestern National Bank', 'EUR', "
                + "'106066.04')", accountId, accountId, accountSourceRefId, accountName, customerId, orgUnitCode,
                orgUnitId, cardNo);

        String updateCustomerAccountLinkTable = String.format("INSERT INTO CUSTOMER_ACCOUNT_LINK (ACCOUNT_ID, "
                + "CUSTOMER_ID, CUSTOMER_ROLE, FROM_DATE, TO_DATE) VALUES ('%s', '%s', 'MAIN', TO_DATE('01-JAN-09'), "
                + "TO_DATE('31-DEC-99'))", accountId, customerId);

        PreparedStatement stm = DatabaseConnection.connection.prepareStatement(updateAccountsTable);
        stm.executeUpdate();
        stm = DatabaseConnection.connection.prepareStatement(updateCustomerAccountLinkTable);
        stm.executeUpdate();
    }

    /**
     * Used when in the test case there is a requirement that the query should fail
     * @param updateQuery - whole query to execute
     * @throws Throwable
     */
    @Then("^I run DB update: \"([^\"]*)\" and expect failure$")
    public void iRunUpdateQueryAndExpectFailure(String updateQuery) throws Throwable {
        try {
            //Create Statement Object
            PreparedStatement stm = DatabaseConnection.connection.prepareStatement(updateQuery);

            // Execute the SQL Query. Store results in ResultSet
            int count = stm.executeUpdate();

            if (count == 0) {
                Assert.fail("No rows were updated by statement: \n" + updateQuery);
            }
        } catch (SQLIntegrityConstraintViolationException e) {
            assertThat(e.getMessage().contains("ORA-00001: unique constraint")).isTrue();
        }
    }

    @When("^I run DB update from file: \"([^\"]*)\"$")
    public void iRunDbUpdateFromFile(String fileName) throws IOException {
        LocalFileDetector localFileDetector = new LocalFileDetector();
        String path = "TestFiles/sqlQueries/" + fileName;
        File localFile = localFileDetector.getLocalFile(new File(path).getCanonicalPath());
        String content = new String(Files.readAllBytes(Paths.get(localFile.getCanonicalPath())));
        try {
            PreparedStatement stm = DatabaseConnection.connection.prepareStatement(content);
            stm.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @When("^I refresh materialized view with name: \"([^\"]*)\"$")
    public void iRefreshMaterializedViewWithName(String name) {
        String procedure = "{call DBMS_SNAPSHOT.REFRESH('DNB_UPGRADE_LOT3_AT." + name + "', 'C')}";
        try {
            PreparedStatement stm = DatabaseConnection.connection.prepareCall(procedure);
            stm.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    /**
     * This method is used when there is an error while standard method for refreshing materialized view.
     * First it drops MV_DNB_EXT_AGG_TRX materialized view, and then creates it from scratch.
     */
    @When("^I refresh materialized view MV_DNB_EXT_AGG_TRX using workaround$")
    public void iRefreshMaterializedViewMvDnbExtAggTrxUsingWorkaround() throws IOException {
        String query = "drop materialized view \"DNB_UPGRADE_LOT3_AT\".\"MV_DNB_EXT_AGG_TRX\"";
        try {
            PreparedStatement stm = DatabaseConnection.connection.prepareStatement(query);
            stm.executeUpdate();
            iRunDbUpdateFromFile("CreatingMaterializedViewMV_DNB_EXT_AGG_TRX_1.sql");
            iRunDbUpdateFromFile("CreatingMaterializedViewMV_DNB_EXT_AGG_TRX_2.sql");
            iRunDbUpdateFromFile("CreatingMaterializedViewMV_DNB_EXT_AGG_TRX_3.sql");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public static String getMd5(String input) {
        try {
            // Static getInstance method is called with hashing MD5
            MessageDigest md = MessageDigest.getInstance("MD5");

            // digest() method is called to calculate message digest
            //  of an input digest() return array of byte
            byte[] messageDigest = md.digest(input.getBytes());

            // Convert byte array into signum representation
            BigInteger no = new BigInteger(1, messageDigest);

            // Convert message digest into hex value
            String hashtext = no.toString(16);
            while (hashtext.length() < 32) {
                hashtext = "0" + hashtext;
            }
            return hashtext;
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException(e);
        }
    }

    class GroupList {
        private final String groupName;
        private final String listName;

        public GroupList(String groupName, String listName) {
            this.groupName = groupName;
            this.listName = listName;
        }

        public String getGroupName() {
            return this.groupName;
        }

        public String getListName() {
            return this.listName;
        }
    }

    private String getStringValue(String value) {
        if (value == null) {
            return "";
        }
        return value;
    }

    @Given("^I check assignment of the lists to the groups$")
    public void iCheckListsToGroupAssignment() throws Throwable {

        String csvFile = "../template_files/menu_item_access.csv";
        String line = "";
        String cvsSplitBy = ",";
        Hashtable<String, GroupList> templateConf = new Hashtable<>();
        Hashtable<String, GroupList> dbConf = new Hashtable<>();

        try (BufferedReader br = new BufferedReader(new FileReader(csvFile))) {
            while ((line = br.readLine()) != null) {
                // use comma as separator
                String[] listGroupRecord = line.split(cvsSplitBy);
                templateConf.put(getMd5(listGroupRecord[0] + listGroupRecord[1]),
                        new GroupList(listGroupRecord[0], listGroupRecord[1]));
            }

        } catch (IOException e) {
            e.printStackTrace();
        }

        PreparedStatement stm = DatabaseConnection.connection
                .prepareStatement(Queries.getQuery("SELECT_LIST_GROUP_ASSIGNMENT"));
        ResultSet rs = stm.executeQuery();
        String missingTemplateConf = "Missing Template Configuration: \n";
        String redundantDbConf = "\nRedundant DB Configuration: \n";
        boolean testPassed = true;
        while (rs.next()) {
            String rowHash = getMd5(rs.getString(1) + rs.getString(2));
            if (templateConf.containsKey(rowHash)) {
                templateConf.remove(rowHash);
            } else {
                dbConf.put(getMd5(rs.getString(1) + rs.getString(2)), new GroupList(rs.getString(1), rs.getString(2)));
                redundantDbConf += String.format("List group: %s, List: %s\n", rs.getString(1), rs.getString(2));
                testPassed = false;
            }
        }

        for (GroupList list : templateConf.values()) {
            missingTemplateConf += String.format("List group: %s, List: %s\n", list.getGroupName(), list.getListName());
            testPassed = false;
        }

        Assert.assertTrue(testPassed, missingTemplateConf + redundantDbConf);

    }

    class ListIndex {
        private final String listName;
        private final String indexName;
        private final String filterName;

        public ListIndex(String listName, String indexName, String filterName) {
            this.listName = listName;
            this.indexName = indexName;
            this.filterName = filterName;
        }

        public String getListName() {
            return this.listName;
        }

        public String getIndexName() {
            return this.indexName;
        }

        public String getFilterName() {
            return this.filterName;
        }
    }

    @Given("^I check list indexes$")
    public void iCheckListIndexes() throws Throwable {
        String csvFile = "../template_files/menu_item_access.csv";
        String line = "";
        String cvsSplitBy = ",";
        Hashtable<String, ListIndex> templateConf = new Hashtable<>();
        Hashtable<String, ListIndex> dbConf = new Hashtable<>();

        try (BufferedReader br = new BufferedReader(new FileReader(csvFile))) {
            while ((line = br.readLine()) != null) {
                // use comma as separator
                String[] listIndexRecord = line.split(cvsSplitBy, -1);
                templateConf.put(getMd5(listIndexRecord[0] + listIndexRecord[1] + listIndexRecord[2]),
                        new ListIndex(listIndexRecord[0], listIndexRecord[1], listIndexRecord[2]));
            }

        } catch (IOException e) {
            e.printStackTrace();
        }

        PreparedStatement stm = DatabaseConnection.connection.prepareStatement(Queries.getQuery("SELECT_LIST_INDEX"));
        ResultSet rs = stm.executeQuery();
        String missingTemplateConf = "Missing Template Configuration: \n";
        String redundantDbConf = "\nRedundant DB Configuration: \n";
        boolean testPassed = true;
        while (rs.next()) {
            String listName = getStringValue(rs.getString(1));
            String listIndexName = getStringValue(rs.getString(2));
            String filterName = getStringValue(rs.getString(3));
            String rowHash = getMd5(listName + listIndexName + filterName);
            if (templateConf.containsKey(rowHash)) {
                templateConf.remove(rowHash);
            } else {
                redundantDbConf += String
                        .format("List group: %s, List: %s, Filter: %s\n", listName, listIndexName, filterName);
                testPassed = false;
            }
        }

        for (ListIndex list : templateConf.values()) {
            missingTemplateConf += String
                    .format("List name: %s, Index name: %s, Filter: %s\n", list.getListName(), list.getIndexName(),
                            list.getFilterName());
            testPassed = false;
        }

        Assert.assertTrue(testPassed, missingTemplateConf + redundantDbConf);

    }

    @Given("^I compare \"([^\"]*)\" file configuration with \"([^\"]*)\" SQL query results$")
    public void iCompareCSVWithQueryResults(String fileName, String queryName) throws Throwable {
        String csvFile = "../template_files/" + fileName;
        String line = "";
        String cvsSplitBy = ",";
        Hashtable<String, List<String>> templateConf = new Hashtable<>();
        try (BufferedReader br = new BufferedReader(new FileReader(csvFile))) {
            int optionalCounter = 0;
            // Check number of optional column - columns with optional prefix will be removed from comparision
            if ((line = br.readLine()) != null) {
                for (String column : line.split(cvsSplitBy, -1)) {
                    if (column.startsWith("#OPTIONAL")) {
                        optionalCounter++;
                    }
                }
            }

            while ((line = br.readLine()) != null) {
                // use comma as separator
                String[] listIndexRecord = line.split(cvsSplitBy, -1);
                listIndexRecord = Arrays.copyOfRange(listIndexRecord, 0, listIndexRecord.length - optionalCounter);
                String hash = "";
                List<String> values = new ArrayList<>();

                for (String col : listIndexRecord) {
                    hash = hash.concat(col);
                    values.add(col);
                }
                //                while (templateConf.containsKey(getMd5(hash))) {
                //                    hash += "X";
                //                }
                templateConf.put(getMd5(hash), values);
            }

        } catch (IOException e) {
            e.printStackTrace();
        }

        PreparedStatement stm = DatabaseConnection.connection.prepareStatement(Queries.getQuery(queryName));
        ResultSet rs = stm.executeQuery();
        String missingTemplateConf = "Missing Template Configuration: \n";
        String redundantDbConf = "\nRedundant DB Configuration: \n";
        boolean testPassed = true;
        //        HashSet<String> existingHashes = new HashSet<>();

        while (rs.next()) {
            String hash = "";
            List<String> values = new ArrayList<>();

            for (int i = 1; i <= rs.getMetaData().getColumnCount(); i++) {
                hash = hash.concat(getStringValue(rs.getString(i)));
                values.add(getStringValue(rs.getString(i)));
            }

            //            while (existingHashes.contains(getMd5(hash))) {
            //                hash += "X";
            //            }
            //            existingHashes.add(getMd5(hash));
            String rowHash = getMd5(hash);
            if (templateConf.containsKey(rowHash)) {
                templateConf.remove(rowHash);
            } else {
                String row = "";
                for (String col : values) {
                    row = row.concat(col.concat("|"));
                }
                missingTemplateConf += row.concat("\n");
                testPassed = false;
            }
        }

        for (List<String> list : templateConf.values()) {
            String row = "";
            for (String col : list) {
                row = row.concat(col.concat("|"));
            }
            missingTemplateConf += row.concat("\n");
            testPassed = false;
        }

        Assert.assertTrue(testPassed, missingTemplateConf + redundantDbConf);

    }

    @Then("^I assert that SELECT query returned proper values: columnName: \"(.*)\" and value: \"(.*)\"$")
    public void iAssertThatSelectQueryReturnedProperValuesColumnNameAndValue(String columnName, String value) {
        assertThat(value.equals(utils.getVariable(columnName))).isTrue();
    }

    @Then("^I assert that SELECT query returned following values$")
    public void iAssertThatSelectQueryReturnedFollowingValues(List<Map<String, String>> valueList) {
        for (Map<String, String> valueRow : valueList) {
            iAssertThatSelectQueryReturnedProperValuesColumnNameAndValue(valueRow.get("COLUMN NAME"), valueRow
                    .get("VALUE"));
        }
    }
}