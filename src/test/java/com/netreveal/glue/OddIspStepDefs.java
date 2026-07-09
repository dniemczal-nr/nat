package com.netreveal.glue;

import com.netreveal.support.CommonDataHolder;
import com.netreveal.support.DatabaseDataHandler;
import com.netreveal.support.Waits;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import static com.google.common.truth.Truth.assertThat;


public class OddIspStepDefs {

    private DatabaseDataHandler databaseDataHandler;
    private Waits waits = new Waits();

    @Given("^The \"(.*)\" is present in Customers table")
    public void theCustomerIsPresentInCustomersTable(String customer) throws Exception {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = String.format("select count(1) as customerCount from customers where customer_id like '%s%%'", customer);
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "customerCount");
        if (!result.equalsIgnoreCase("1")) {
            throw (new Exception("Customer not in db, or id not unique"));
        }
    }
    @Given("^The \"(.*)\" is present in Customers table ESCAPE")
    public void theCustomerIsPresentInCustomersTableEscape(String customer) throws Exception {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = String.format("select count(1) as customerCount from customers where customer_id like '%s\\_%%' ESCAPE '\\'", customer);
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "customerCount");
        System.out.println(query);
        if (!result.equalsIgnoreCase("1")) {
            throw (new Exception("Customer not in db, or id not unique"));
        }
    }
    @Given("^The \"(.*)\" is present in REYL_CUSTOMER_INFO table ESCAPE")
        public void theCustomerIsPresentInReylCustomerInfoTableEscape(String customer) throws Exception {
            databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
            String query = String.format("select count(1) as customerCount from REYL_CUSTOMER_INFO where customer_id like '%s\\_%%' ESCAPE '\\'", customer);
            String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "customerCount");
            System.out.println(query);
            if (!result.equalsIgnoreCase("1")) {
                throw (new Exception("Customer not in db, or id not unique"));
            }
        }

    @Given("^The \"(.*)\" is present in Accounts table")
    public void theAccountIsPresentInAccountsTable(String account) throws Exception {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = String.format("select count(1) as accountCount from accounts where account_id like '%s\\_%%' ESCAPE '\\'", account);
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "accountCount");
        System.out.println(query);
        if (!result.equalsIgnoreCase("1")) {
            throw (new Exception("Account not in db, or id not unique"));
        }
    }

    @Given("^The \"(.*)\" is not present in Customers table")
    public void theCustomerIsNotPresentInCustomersTable(String customer) throws Exception {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = String.format("select count(1) as customerCount from customers where customer_id like '%s%%'", customer);
        System.out.println(query);
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "customerCount");
        if (!result.equalsIgnoreCase("0")) {
            throw (new Exception("Customer exist in db!"));
        }
    }
    @Given("^The \"(.*)\" is not present in Customers table ESCAPE")
    public void theCustomerIsNotPresentInCustomersTableEscape(String customer) throws Exception {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = String.format("select count(1) as customerCount from customers where customer_id like '%s\\_%%' ESCAPE '\\'", customer);
        System.out.println(query);
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "customerCount");
        if (!result.equalsIgnoreCase("0")) {
            throw (new Exception("Customer exist in db!"));
        }
    }

    @Given("^The \"(.*)\" is not present in Accounts table")
    public void theAccountIsNotPresentInAccountsTable(String account) throws Exception {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = String.format("select count(1) as accountCount from accounts where account_id like '%s\\_%%' ESCAPE '\\'", account);
        System.out.println(query);
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "accountCount");
        if (!result.equalsIgnoreCase("0")) {
            throw (new Exception("Account exist in db!"));
        }
    }

    @Then("^The remembered customer is present in Customers table")
    public void theRememberedCustomerIsPresentInCustomersTable() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = String.format("select count(1) as customerCount from customers where customer_id = '%s'", CommonDataHolder.getInstance().getCustomerId());
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "customerCount");
        if (!result.equalsIgnoreCase("1")) {
            throw (new RuntimeException("Customer not in db, or id not unique"));
        }
    }

    @Then("^The remembered customer has an open alert")
    public void theRememberedCustomerHasAnOpenAlert() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String customerId = CommonDataHolder.getInstance().getCustomerId();
        String query = String.format("select count(1) as alertCount from alert_header where subject_id = '%s'", customerId);
        String results = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "alertCount");
        int alertCount = Integer.parseInt(results);
        if (alertCount < 1) {
            throw (new AssertionError("Alerts not generated for the customer %s".formatted(CommonDataHolder.getInstance().getCustomerId())));
        }
    }

    @Given("The saved customer is present in Customers table")
    public void theSavedCustomerIsPresentInCustomersTable() throws Exception {
        theCustomerIsPresentInCustomersTable(CommonDataHolder.getInstance().getCustomerId());
    }

    @Given("^The \"(.*)\"'s is not marked for rescore")
    public void theCustomerSIsNotMarkedForRescore(String customer) throws Exception {
        String result;
        int tries = 3;
        do {
            if (tries < 3) {
                waits.waitForSeconds("60");
            }
            databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
            String query = String.format("select count(1) as customerCount from V_CDD_CUSTOMER_INSCOPE where customer_id = '%s'", customer);
            result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "customerCount");
        }
        while (result.contains("1") && tries-- > 0);
        if (result.equalsIgnoreCase("1")) {
            throw (new Exception("Customer has not been rescored after three minutes. Failing test..."));
        }
    }

    @When("^I mark the \"(.*)\" for rescore by changing the flag")
    public void iMarkTheCustomerForRescoreByChangingTheFlag(String customer) {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = String.format("UPDATE CUSTOMER_DYNAMIC SET NEED_RESCORE_FLAG='Y' WHERE CUSTOMER_ID='%s'", customer);
        databaseDataHandler.executeUpdateStatementAndCommit(query);
    }

    @When("^I check for \"(.*)\"'s presence in the view V_CDD_CUSTOMER_INSCOPE")
    public void iCheckForCustomerSPresenceInTheViewVCddCustomerInscope(String customer) throws Exception {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = String.format("select count(1) as customerCount from V_CDD_CUSTOMER_INSCOPE where customer_id = '%s'", customer);
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "customerCount");
        if (!result.equalsIgnoreCase("1")) {
            throw (new Exception("Customer is awaiting scoring already"));
        }
    }

    @Then("^I wait for the \"(.*)\" to be out of the view V_CDD_CUSTOMER_INSCOPE")
    public void iWaitForTheCustomerToBeOutOfTheViewVCddCustomerInscope(String customer) throws Exception {
        if (waits == null) {
            waits = new Waits();
        }
        boolean isRescoredAlready = false;
        String query = String.format("select count(1) as customerCount from V_CDD_CUSTOMER_INSCOPE where customer_id = '%s'", customer);
        String result;
        int i = 0;
        do {
            result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "customerCount");
            if (result.equalsIgnoreCase("1")) {
                i++;
                waits.waitForSeconds("30");
            } else {
                isRescoredAlready = true;
            }
        }
        while (i < 10 && !isRescoredAlready);
        if (!isRescoredAlready) {
            throw (new Exception("Not rescored yet"));
        }
    }

    @Given("^I wait for alerts to be generated for customers with id containing: \"(.*)\"$")
    public void iWaitForAlertsToBeGeneratedForCustomersWithIdContaining(String customerIdPart) throws InterruptedException {
        String query = "select count(1) as AHC from alert_header "
                + "where customer_id like '%" + customerIdPart
                + "%' and ww_creation_timestamp > current_timestamp - 0.5";
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        waits = new Waits();
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "AHC");
        boolean alertsPresent = !result.equalsIgnoreCase("0");
        for (int i = 0; i < 10 && !alertsPresent; i++) {
            waits.waitForSeconds(String.valueOf(30));
            result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "AHC");
            alertsPresent = !result.equalsIgnoreCase("0");
        }
    }

    @Then("I wait for the saved customer to be out of the view V_CDD_CUSTOMER_INSCOPE")
    public void iWaitForTheSavedCustomerToBeOutOfTheViewVCddCustomerInscope() throws Exception {
        iWaitForTheCustomerToBeOutOfTheViewVCddCustomerInscope(CommonDataHolder.getInstance().getCustomerId());
    }

    @Then("^I assert that the \"(.*)\"'s risk value is equal to the \"(.*)\"")
    public void iAssertThatTheCustomerSRiskValueIsEqualToTheScore(String customer, String score) {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = String.format("SELECT CALCULATED_SCORE FROM CUSTOMER_DYNAMIC WHERE CUSTOMER_ID = '%s'", customer);
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "CALCULATED_SCORE");
        assertThat(result).contains(score);
    }

    @Then("^I assert that \"(.*)\" is contributing for \"(.*)\" with \"(.*)\"$")
    public void iAssertThatIsContributingForWith(String checkName, String customer, String value) {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = String.format("SELECT CONTRIB.CONTRIBUTION AS CONTRIBUTION FROM CDD_CUSTOMER_SCORE_CONTRIB CONTRIB " + "LEFT JOIN CDD_CUSTOMER_SCORE SCORE ON " + "CONTRIB.SCORE_ID = SCORE.ID " + "WHERE CUSTOMER_ID = '%s' " + "AND UPPER(CHECK_NAME) = UPPER('%s')", customer, checkName);
        System.out.println(query);
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "CONTRIBUTION");// %1$s - first string; %2$s - second string
        assertThat(result).contains(value);
    }

    @Then("^I assert that \"(.*)\" is contributing for saved customer with \"(.*)\" using database$")
    public void iAsserThatIsContributingForSavedCustomerWith(String checkName, String value) {
        iAssertThatIsContributingForWith(checkName, CommonDataHolder.getInstance().getCustomerId(), value);
    }
}
