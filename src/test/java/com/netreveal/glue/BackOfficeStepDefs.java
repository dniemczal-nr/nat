package com.netreveal.glue;

import com.netreveal.pages.menuItems.BackOffice.AccountsPage;
import com.netreveal.pages.menuItems.BackOffice.Subjects.CounterpartiesPage;
import com.netreveal.pages.menuItems.BackOffice.Subjects.CounterpartsFSGs;
import com.netreveal.pages.menuItems.BackOffice.Subjects.CustomersPage;
import com.netreveal.pages.menuItems.BackOffice.TransactionsPage;
import com.netreveal.pages.other.AccountDetailsPage;
import com.netreveal.pages.other.CustomerDetailsPage;
import com.netreveal.support.SimpleSupport;
import cucumber.api.DataTable;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class BackOfficeStepDefs {
    private AccountsPage accountsPage;
    private AccountDetailsPage accountDetailPage;
    private CounterpartiesPage counterpartiesPage;
    private CounterpartsFSGs counterpartsFSGs;
    private CustomerDetailsPage customerDetailsPage;
    private CustomersPage customersPage;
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

    @When("^I am searching for all customers$")
    public void iAmSearchingForAllCustomers() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.findCustomerById("%C%");
    }

    @When("^I select the first available Customer on Customers Page$")
    public void iSelectTheFirstAvailableCustomerOnCustomersPage() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.accessFirstAvailableCustomer();
    }

    @When("^I access Alerts Tab on Customers Page$")
    public void iAccessAlertsTabOnCustomersPage() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.openAlertsTab();
    }

    @When("^I access Open AML Alerts Tab in Alerts Tab on Customers Page$")
    public void iAccessOpenAmlAlertsTabInAlertsTabOnCustomersPage() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.accessOpenAmlAlertsTab();
    }

    @When("^I assure that in Open AML Alerts Tab has at least one record on Customer Page$")
    public void iAssureThatInOpenAMLAlertsTabHasAtLeastOneRecordOnCustomerPage() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.assureThatInOpenAMLAlertsTabHasAtLeastOneRecord();
    }

    @When("^I select alert and choose icon Assign To Me \\(Mass Action\\) on Customers Page$")
    public void iSelectAlertAndChooseIconAssignToMeMassActionOnCustomersPage() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.chooseFirstAlertCheckBox();
        customersPage.chooseAssignToMeIcon();
    }

    @When("^I select the first available alert in Open AML Alert Tab on Customers Page$")
    public void iSelectTheFirstAvailableAlertInOpenAMLAlertTabOnCustomersPage() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.selectFirstAvailableAlert();
    }

    @When("^I select the first available alert on Customer Page$")
    public void iSelectTheFirstAvailableAlertOnCustomerPage() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.selectFirstAvailableAlert();
    }

    @Then("^I assert that additional Alert Section is not displayed$")
    public void iAssertThatAdditionalAlertSectionIsNotDisplayed() {
        customersPage = CustomersPage.initCustomersPage();
        assertThat(customersPage.isAdditionalAlertSectionDisplayedt()).isFalse();
    }

    @Then("^I assert that I can not select icon Assign To Me \\(Mass Action\\) on Customers Page$")
    public void iAssertThatICanNotSelectIconAssignToMeMassActionOnCustomersPage() {
        customersPage = CustomersPage.initCustomersPage();
        assertThat(customersPage.isAssignIconPresent()).isFalse();
    }

    @Then("^I assert that I can not go to Alert Details Page by clicking Alert Identifier on Customers Page$")
    public void iAssertThatICanNotGoToAlertDetailsPageByClickingAlertIdentifierOnCustomersPage() {
        customersPage = CustomersPage.initCustomersPage();
        assertThat(customersPage.isAlesrtIdentifierHyperlinkPresent()).isFalse();
    }

    @Then("^I assert that Alert status equals \"(.*)\" and Alert is assigned to \"(.*)\" in Open AML Alerts Tab "
            + "on Customer Page$")
    public void iAssertThatAlertStatusEqualsAndAlertIsAssignedToInOpenAmlAlertsTabOnCustomerPage(String status,
                                                                                                 String assignment) {
        customersPage = CustomersPage.initCustomersPage();
        assertThat(customersPage.isCorrectStatusPresentInOpenAmlAlertsTab(status)).isTrue();
        assertThat(customersPage.isCorrectAssignmentPresentInOpenAmlAlertsTab(assignment)).isTrue();
    }

    @When("^I search a sample account on Accounts Page$")
    public void iSearchASampleAccountOnAccountsPage() {
        accountsPage = AccountsPage.initAccountsPage();
        accountsPage.fillSearchAccountNameField("A%");
        accountsPage.clickSearch();
    }

    @When("^I select the first available account on Accounts Page$")
    public void iSelectTheFirstAvailableAccountOnAccountsPage() {
        accountsPage = AccountsPage.initAccountsPage();
        accountsPage.selectFirstAvailableAccount();
    }

    @When("^I navigate to \"(.*)\" tab on Account Details Page$")
    public void iNavigateToTabOnAccountDetailsPage(String tab) {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailPage.navigateToTab(tab);
    }

    @When("^I overwrite the exemptions data$")
    public void iOverwriteTheExemptionsData() {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailPage.overwriteTheExemptionsData();
        accountDetailPage.addOrUpdateExemptionsChanges();
    }

    @Then("^I assert that Exemptions tab is updated with correct data$")
    public void iAssertThatExemptionsTabIsUpdatedWithCorrectData() {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        assertThat(accountDetailPage.isUpdatedExemptionsDataPresent()).isTrue();
    }

    @When("^I overwrite the monitors data$")
    public void iOverwriteTheMonitorsData() {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailPage.overwriteTheMonitorsData();
        accountDetailPage.addOrUpdateMonitorsChanges();
    }

    @Then("^I assert that Monitors tab is updated with correct data$")
    public void iAssertThatMonitorsTabIsUpdatedWithCorrectData() {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        assertThat(accountDetailPage.isUpdatedMonitorsDataPresent()).isTrue();
    }

    @When("^I access Associated Information tab on Customer Details Page$")
    public void iAccessAssociatedInformationTabOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.accessAssociatedInformationTab();
    }
}
