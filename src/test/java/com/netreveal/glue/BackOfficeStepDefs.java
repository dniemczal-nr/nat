package com.netreveal.glue;

import com.netreveal.pages.menuItems.BackOffice.AccountsPage;
import com.netreveal.pages.menuItems.BackOffice.Subjects.CounterpartiesPage;
import com.netreveal.pages.menuItems.BackOffice.Subjects.CounterpartsFSGs;
import com.netreveal.pages.menuItems.BackOffice.TransactionsPage;
import com.netreveal.support.SimpleSupport;
import cucumber.api.DataTable;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class BackOfficeStepDefs {
    private AccountsPage accountsPage;
    private CounterpartiesPage counterpartiesPage;
    private CounterpartsFSGs counterpartsFSGs;
    private SimpleSupport simpleSupport;
    private TransactionsPage transactionsPage;

    @When("^I search for counterpart from date: \"(.*)\"$")
    public void iSearchForCounterpartFromDate(String dateFrom) {
        counterpartiesPage = CounterpartiesPage.initCounterpartiesPage();
        counterpartiesPage.setDateFrom(dateFrom);
        counterpartiesPage.clickSearch();
    }

    @When("^I am searching for Counterpart with ID: \"(.*)\"$")
    public void iAmSearchingForCounterpartWithID(String idValue) {
        counterpartsFSGs = CounterpartsFSGs.initCounterpartsFSGs();
        counterpartsFSGs.searchForCounterpartUsingId(idValue);
    }

    @When("^I open Customer with ID: \"(.*)\" on counterparts screen$")
    public void iOpenCustomerWithIdOnCounterpartsScreen(String idValue) {
        counterpartsFSGs.openCustomerWithId(idValue);
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "Counterparts / FSGs Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListCounterpartsFSGsPage(String option) {
        counterpartsFSGs = CounterpartsFSGs.initCounterpartsFSGs();
        assertThat(counterpartsFSGs.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I verify that the account: \"(.*)\" exists$")
    public void iVerifyThatTheAccountExists(String accountName) {
        accountsPage = AccountsPage.initAccountsPage();
        assertThat(accountsPage.verifyCustomerExists(accountName));
    }

    @When("^I am providing and submitting a search criteria on Transactions:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnTransactions(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setTransactions(list);
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.fillTransactionsFields(simpleSupport.getTransactions());
        transactionsPage.clickSearch();
    }

    @When("^I check \"(.*)\" alert on Transactions and click Link selected Transactions to an existing case$")
    public void iCheckAlertOnTransactionsAndClickLinkSelectedTransactionSToAnExistingCase(String row) {
        transactionsPage.checkAlertFromListWithRow(row);
        transactionsPage.clickLinkTransactionToCase();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "Transactions Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListTransactionsPage(String option) {
        transactionsPage = TransactionsPage.initTransactionsPage();
        assertThat(transactionsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that Accounting Date from Transactions screen is in correct format$")
    public void iAssertThatAccountingDateFromTransactionsScreenIsInCorrectFormat() {
        transactionsPage = TransactionsPage.initTransactionsPage();
        assertThat(transactionsPage.utils.checkDateFormat(transactionsPage.getFirstAccountingDate())).isTrue();
    }

    @Then("^I assert that Value Date from Transactions screen is in correct format$")
    public void iAssertThatValueDateFromTransactionsScreenIsInCorrectFormat() {
        assertThat(transactionsPage.utils.checkDateFormat(transactionsPage.getValueDate())).isTrue();
    }

    @When("^I click on \"(.*)\" transaction link on Transactions")
    public void iClickOnTransactionLinkOnTransactions(String rowNumber) {
        transactionsPage.openTransactionFromListWithRow(rowNumber);
    }

    @Then("^I check on transactions screen if dropdown fields have values:$")
    public void iCheckOnTransactionsScreenIfDropdownFieldsHaveValues(DataTable dataTable) {
        transactionsPage = TransactionsPage.initTransactionsPage();
        assertThat(transactionsPage.checkIfDropdownsHaveCorrectCountryValues(dataTable)).isTrue();
    }

    @Then("^I assert that on first \"(.*)\" record pages column \"(.*)\" contains only values from list \"(.*)\"$")
    public void iAssertThatOnFirstRecordPagesColumnContainsOnlyValuesFromList(
            String numberOfPages, String columnName, String allowedList) {
        transactionsPage = TransactionsPage.initTransactionsPage();
        assertThat(transactionsPage
                .areOnlyAllowedCountriesInTheColumn(numberOfPages, columnName, allowedList)).isTrue();
    }

    @When("^I proceed to the first list view page on Transactions page$")
    public void iProceedToTheFirstListViewPageOnTransactionsPage() {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.clickFirstPageSelector();
    }
}
