package com.netreveal.glue;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.EimCounterpartPage;
import com.netreveal.pages.menuItems.backOffice.AccountsPage;
import com.netreveal.pages.menuItems.backOffice.OperationsPage;
import com.netreveal.pages.menuItems.backOffice.TransactionsPage;
import com.netreveal.pages.menuItems.backOffice.subjects.AssociatedPartiesPage;
import com.netreveal.pages.menuItems.backOffice.subjects.CounterpartiesPage;
import com.netreveal.pages.menuItems.backOffice.subjects.CounterpartsFSGs;
import com.netreveal.pages.menuItems.backOffice.subjects.CustomersPage;
import com.netreveal.pages.other.*;
import com.netreveal.support.DatabaseOperations;
import com.netreveal.support.SimpleSupport;
import cucumber.api.DataTable;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class BackOfficeStepDefs {

    private AccountDetailsPage accountDetailsPage;
    private AccountsPage accountsPage;
    private AlertDetailsManualPage alertDetailsManualPage;
    private AssociatedPartiesDetailsPage associatedPartiesDetailsPage;
    private AssociatedPartiesPage associatedPartiesPage;
    private CommonNetRevealPage commonNetRevealPage;
    private CounterpartiesPage counterpartiesPage;
    private CounterpartsFSGs counterpartsFSGs;
    private CounterpartsFSGsDetailPage counterpartsFSGsDetailPage;
    private CustomerOperationsPersonalPage customerOperationsPersonalPage;
    private CustomersPage customersPage;
    private DatabaseOperations databaseOperations;
    private EimCounterpartPage eimCounterpartPage;
    private OperationsPage operationsPage;
    private PersonalCustomerSummaryPage personalCustomerSummaryPage;
    private PolicySearchPage policySearchPage;
    private PolicyDetailsPage policyDetailsPage;
    private SimpleSupport simpleSupport;
    private TransactionSummaryDetailsPage transactionSummaryDetailsPage;
    private TransactionsPage transactionsPage;

    @When("^I am providing and submitting a search criteria on Transactions:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnTransactions(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setTransactions(list);
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.fillTransactionFields(simpleSupport.getTransactions(), list);
        transactionsPage.clickSearch();
    }

    @Then("^I verify that the account: \"(.*)\" exists$")
    public void iVerifyThatTheAccountExists(String accountName) {
        accountsPage = AccountsPage.initAccountsPage();
        assertThat(accountsPage.verifyCustomerExists(accountName));
    }

    @When("^I am providing and submitting a search criteria on Accounts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnAccounts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAccounts(list);
        accountsPage = AccountsPage.initAccountsPage();
        accountsPage.fillAccountsFields(simpleSupport.getAccounts(), list);
        accountsPage.clickSearch();
    }

    @When("^I click on \"(.*)\" account id link on Accounts")
    public void iClickOnFirstAlertLinkOnAccounts(String row) {
        accountsPage.openAccountFromListWithRow(row);
    }

    @Then("^I assert that the page Accociated Party Search contains following elements:$")
    public void iAssertThatThePageAccociatedPartySearchContainsFollowingElements(DataTable dataTable) {
        List<Map<String, String>> associatedPartiesElementList = dataTable.asMaps(String.class, String.class);
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        for (Map<String, String> aList : associatedPartiesElementList) {
            String element = aList.get("element");
            assertThat(associatedPartiesPage.isElementPresent(element)).isTrue();
        }
    }

    @When("^I search for connected party using ID \"(.*)\" on connected party page$")
    public void iSearchForConnectedPartyUsingIdOnConnectedPartyPage(String id) {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.searchForConnectedPartyUsingId(id);
    }

    @When("^I open connected party with ID \"(.*)\" on connected party page$")
    public void iOpenConnectedPartyWithIdOnConnectedPartyPage(String id) {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.openConnectedPartyWithId(id);
    }

    @Then("^I assert that Country/Place of birth is equal to: \"(.*)\" on connected party details page$")
    public void iAssertThatCountryPlaceOfBirthIsEqualToOnConnectedPartyDetailsPage(String country) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        assertThat(associatedPartiesDetailsPage.verifyCountryPlaceOfBirth(country)).isTrue();
    }

    @Then("^I assert that native country is equal to: \"(.*)\" on connected party details page$")
    public void iAssertThatNativeCountryIsEqualToOnConnectedPartyDetailsPage(String country) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        assertThat(associatedPartiesDetailsPage.verifyNativeCountry(country)).isTrue();
    }

    @When("^I search for counterpart from date: \"(.*)\"$")
    public void iSearchForCounterpartFromDate(String dateFrom) {
        counterpartiesPage = CounterpartiesPage.initCounterpartiesPage();
        counterpartiesPage.setDateFrom(dateFrom);
        counterpartiesPage.clickSearch();
    }

    @When("^I click on Alerts Tab on CounterpartiesPage$")
    public void iClickOnAlertsTabOnCounterpartiesPage() {
        eimCounterpartPage = EimCounterpartPage.initEimCounterpartPage();
        eimCounterpartPage.clickAlertsTab();
    }

    @Then("^In the All Alerts table there should be a column \"(.*)\"$")
    public void inTheAllAlertsTableThereShouldBeAColumn(String name) {
        eimCounterpartPage = EimCounterpartPage.initEimCounterpartPage();
        assertThat(eimCounterpartPage.checkOpenForColumn(name)).isTrue();
    }

    @When("^I am searching for Counterpart with ID: \"(.*)\"$")
    public void iAmSearchingForCounterpartWithId(String idValue) {
        counterpartsFSGs = CounterpartsFSGs.initCounterpartsFSGs();
        counterpartsFSGs.searchForCounterpartUsingId(idValue);
    }

    @When("^I open Customer with ID: \"(.*)\" on counterparts screen$")
    public void iOpenCustomerWithIdOnCounterpartsScreen(String idValue) {
        counterpartsFSGs.openCustomerWithId(idValue);
    }

    @Then("^I assert that Customer status is: \"(.*)\"$")
    public void iAssertThatCustomerStatusIs(String status) {
        counterpartsFSGsDetailPage = CounterpartsFSGsDetailPage.initCounterpartsFSGsDetailPage();
        assertThat(counterpartsFSGsDetailPage.getCustomerStatus().equals(status)).isTrue();
    }

    @When("^I select view full details on counterparts screen$")
    public void iSelectViewFullDetailsOnCounterpartscreen() {
        counterpartsFSGsDetailPage.viewFullDetails();
    }

    @Then("^I assert that Activites constatees is displayed$")
    public void iAssertThatActivitesConstateesIsDisplayed() {
        counterpartsFSGsDetailPage = CounterpartsFSGsDetailPage.initCounterpartsFSGsDetailPage();
        assertThat(counterpartsFSGsDetailPage.isActivitesConstateesDisplayed()).isTrue();
    }

    @Then("^I assert that Activites constatees is displayed on list table$")
    public void iAssertThatActivitesConstateesIsDisplayedOnListTable() {
        counterpartsFSGsDetailPage = CounterpartsFSGsDetailPage.initCounterpartsFSGsDetailPage();
        assertThat(counterpartsFSGsDetailPage.isActivitesConstateesDisplayedOnListTable()).isTrue();
    }

    @When("^I select \"(.*)\" tab on Counterparts screen$")
    public void iSelectTabOnCounterpartsScreen(String tab) {
        counterpartsFSGsDetailPage = CounterpartsFSGsDetailPage.initCounterpartsFSGsDetailPage();
        counterpartsFSGsDetailPage.selectTab(tab);
    }

    @Then("^I assert that Search for Transactions section on counterparts screen is maximized$")
    public void iAssertThatSearchForTransactionsSectionOnCounterpartsScreenIsMaximized() {
        assertThat(counterpartsFSGsDetailPage.isSearchForTransactionsMaximized()).isTrue();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "Counterparts / FSGs Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListCounterpartsFSGsPage(String option) {
        counterpartsFSGs = CounterpartsFSGs.initCounterpartsFSGs();
        assertThat(counterpartsFSGs.isOrgUnitOptionPresent(option)).isFalse();
    }

    @When("^I am providing and submitting a search criteria on Customers:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnCustomers(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCustomers(list);
        customersPage = CustomersPage.initCustomersPage();
        customersPage.fillAccountsFields(simpleSupport.getCustomers(), list);
        customersPage.clickSearch();
    }

    @When("^I click on \"(.*)\" account id link on Customers")
    public void iClickOnFirstAlertLinkOnCustomers(String row) {
        customersPage.openCustomerFromListWithRow(row);
    }

    @When("^I open first available Customer$")
    public void iOpenFirstAvailableCustomer() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.openFirstAvailableCustomer();
    }

    @When("^I select \"(.*)\" tab on Customer Search screen$")
    public void iSelectTabOnCustomerSearchScreen(String tab) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.selectTab(tab);
    }

    @Then("^I assert that following tabs are available on Customer Search screen:$")
    public void iAssertThatFollowingTabsAreAvailableOnCustomerSearchScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        customersPage = CustomersPage.initCustomersPage();
        for (Map<String, String> aList : list) {
            String nameOfTab = aList.get("name of tab");
            customersPage.selectTab(nameOfTab);
            String screenID = aList.get("screen ID");
            assertThat(commonNetRevealPage.getPageFooter()).isEqualTo(screenID);
        }
    }

    @When("^I search for Customer using ID \"(.*)\" on customer page$")
    public void iSearchForCustomerUsingIdOnCustomerPage(String id) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.searchForCustomerUsingId(id);
    }

    @When("^I open customer with ID \"(.*)\" on customer page$")
    public void iOpenCustomerWithIdOnCustomerPage(String id) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.openCustomerWithId(id);
    }

    @When("^I search for customer that has highest number of operations on Customer Search page$")
    public void iSearchForCustomerThatHasHighestNumberOfOperationsOnCustomerSearchPage() throws SQLException {
        customersPage = CustomersPage.initCustomersPage();
        databaseOperations = new DatabaseOperations();
        customersPage.searchCustomerIdField(databaseOperations.getCustomerIdWhoHasMostOperations());
    }

    @When("^I click on first customer name link on Customer Search page$")
    public void iClickOnFirstCustomerNameLinkOnCustomerSearchPage() {
        customersPage.iOpenDetailsOfCustomerFromFirstRow();
    }

    @When("^I check \"(.*)\" alert on Transactions and click Link selected Transactions to an existing case$")
    public void iCheckAlertOnTransactionsAndClickLinkSelectedTransactionSToAnExistingCase(String row) {
        transactionsPage.checkAlertFromListWithRow(row);
        transactionsPage.clickLinkTransactionToCase();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "Transactions Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListTransactionsPage(String option) {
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

    @Then("^I assert that following fields are displayed on transaction page Plus Minus dropdown$")
    public void iAssertThatFollowingFieldsAreDisplayedOnTransactionPagePlusMinusDropdown(DataTable dataTable) {
        List<String> fieldsList = dataTable.asList(String.class);
        transactionsPage = TransactionsPage.initTransactionsPage();
        for (String field : fieldsList) {
            assertThat(transactionsPage.isOptionOnPlusMinusDropdownPresent(field)).isTrue();
        }
        assertThat(fieldsList.size() == transactionsPage.getPlusMinusDropdownOptionsCount()).isTrue();
        transactionsPage.closePlusMinusSection();
    }

    @When("^I select button with Plus Minus label on Transactions page$")
    public void iSelectButtonWithPlusMinusLabelOnTransactionsPage() {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.clickButtonWithPlusMinusLabel();
    }

    @When("^I click on \"(.*)\" account link on Transactions")
    public void iClickOnAccountLinkOnTransactions(String rowNumber) {
        transactionsPage.openAccountFromListWithRow(rowNumber);
    }

    @Then("^I assert that the following fields are displayed on Transaction summary details section$")
    public void iAssertThatTheFollowingFieldsAreDisplayedOnTransactionSummaryDetailsSection(DataTable dataTable) {
        List<Map<String, String>> listOfFieldNames = dataTable.asMaps(String.class, String.class);
        transactionsPage = TransactionsPage.initTransactionsPage();
        for (Map<String, String> aList : listOfFieldNames) {
            String field = aList.get("field");
            assertThat(transactionsPage.isFieldVisible(field)).isTrue();
        }
    }

    @When("^I click on \"(.*)\" transaction id link on Transactions$")
    public void iClickOnTransactionIdLinkOnTransactions(String rowNumber) {
        transactionsPage.openTransactionFromListWithRow(rowNumber);
    }

    @When("^I select view full details on Account Details")
    public void iSelectViewFullDetailsOnAccountDetailsScreen() {
        accountDetailsPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailsPage.viewFullDetails();
    }

    @Then("^I assert that the page Subject Account Details contains following tabs:$")
    public void iAssertThatThePageSubjectAccountDetailsContainsFollowingTabs(DataTable dataTable) {
        List<Map<String, String>> personalCustomerSummaryTabList = dataTable.asMaps(String.class, String.class);
        accountDetailsPage = AccountDetailsPage.initAccountDetailsPage();
        for (Map<String, String> aList : personalCustomerSummaryTabList) {
            String tab = aList.get("tab");
            assertThat(accountDetailsPage.isTabPresent(tab)).isTrue();
        }
    }

    @Then("^I assert that following tabs are available on Account Details screen:$")
    public void iAssertThatFollowingTabsAreAvailableOnAccountDetailsScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        accountDetailsPage = AccountDetailsPage.initAccountDetailsPage();
        for (Map<String, String> aList : list) {
            String nameOfTab = aList.get("name of tab");
            accountDetailsPage.selectTab(nameOfTab);
            String screenID = aList.get("screen ID");
            assertThat(commonNetRevealPage.getPageFooter()).isEqualTo(screenID);
        }
    }

    @Then("^I assert that following tabs are available on Transaction Summary Details screen:$")
    public void iAssertThatFollowingTabsAreAvailableOnTransactionSummaryDetailsScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        transactionSummaryDetailsPage = TransactionSummaryDetailsPage.initTransactionSummaryDetailsPage();
        for (Map<String, String> aList : list) {
            String nameOfTab = aList.get("name of tab");
            accountDetailsPage.selectTab(nameOfTab);
            String screenID = aList.get("screen ID");
            assertThat(commonNetRevealPage.getPageFooter()).isEqualTo(screenID);
        }
    }

    @Then("^I see successfully created Manual Alert with alert ID, status and description$")
    public void iSeeSuccessfullyCreatedManualAlertWithAlertIDStatusAndDescription() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.verifyAlertCreatedSuccessfully());
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "Alert Details Manual Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListAlertDetailsManualPage(String option) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @When("^I am searching for Transaction \"(.*)\" on Personal Customer Summary$")
    public void iAmSearchingForTransactionOnPersonalCustomerSummary(String transactionId) {
        personalCustomerSummaryPage = PersonalCustomerSummaryPage.initPersonalCustomerSummaryPage();
        personalCustomerSummaryPage.searchTransaction(transactionId);
    }

    @When("^I click on \"(.*)\" transaction link on Transaction Personal Customer Summary$")
    public void iClickOnTransactionLinkOnTransactionPersonalCustomerSummary(String rowNumber) {
        personalCustomerSummaryPage.openTransactionFromListWithRow(rowNumber);
    }

    @Then("^I assert that saved values of Amount, Currency and Amount in operation Currency on Counterpart / FSG "
            + "screen are correct$")
    public void iAssertThatSavedValuesOfAmountCurrencyAndAmountInOperationCurrencyOnCounterpartFSGScreenAreCorrect() {
        assertThat(simpleSupport.getTransactionSummaryDetails().getAmount())
                .isEqualTo(personalCustomerSummaryPage.getAmountValue());
        assertThat(simpleSupport.getTransactionSummaryDetails().getCurrency())
                .isEqualTo(personalCustomerSummaryPage.getCurrencyValue());
        assertThat(simpleSupport.getTransactionSummaryDetails().getAmountInOperationCurrency().replaceAll("\\s", ""))
                .isEqualTo(personalCustomerSummaryPage.getAmountInOperationCurrencyValue());
    }

    @When("^I select \"(.*)\" tab on Personal Customer Summary screen$")
    public void iSelectTabOnPersonalCustomerSummaryScreen(String tab) {
        personalCustomerSummaryPage = PersonalCustomerSummaryPage.initPersonalCustomerSummaryPage();
        personalCustomerSummaryPage.selectTab(tab);
    }

    @Then("^I assert that the \"(.*)\" option is visible on the Customer Exemptions Exempt List")
    public void iAssertThatTheOptionIsVisibleOnCustomerExemptionsExemptList(String option) {
        personalCustomerSummaryPage = PersonalCustomerSummaryPage.initPersonalCustomerSummaryPage();
        assertThat(personalCustomerSummaryPage.isOrgUnitOptionPresentAndSelect(option)).isTrue();
    }

    @Then("^I assert that the Country field on the Customer Exemptions screen is visible$")
    public void iAssertThatTheCountryFieldOnTheCustomerExemptionsScreenIsVisible() {
        assertThat(personalCustomerSummaryPage.isCountryFieldVisible()).isTrue();
    }

    @When("^I select view full details on Customers$")
    public void iSelectViewFullDetailsOnCustomers() {
        personalCustomerSummaryPage = PersonalCustomerSummaryPage.initPersonalCustomerSummaryPage();
        personalCustomerSummaryPage.openFullDetailsView();
    }

    @Then("^I assert that the page Personal Customer Summary contains following tabs:$")
    public void iAssertThatThePagePersonalCustomerSummaryContainsFollowingTabs(DataTable dataTable) {
        List<Map<String, String>> personalCustomerSummaryTabList = dataTable.asMaps(String.class, String.class);
        personalCustomerSummaryPage = PersonalCustomerSummaryPage.initPersonalCustomerSummaryPage();
        for (Map<String, String> aList : personalCustomerSummaryTabList) {
            String tab = aList.get("tab");
            assertThat(personalCustomerSummaryPage.isTabPresent(tab)).isTrue();
        }
    }

    @Then("^I assert that the following fields are displayed on Full Customer Record section$")
    public void iAssertThatTheFollowingFieldsAreDisplayedOnFullCustomerRecordSection(DataTable dataTable) {
        List<Map<String, String>> listOfFieldNames = dataTable.asMaps(String.class, String.class);
        personalCustomerSummaryPage = PersonalCustomerSummaryPage.initPersonalCustomerSummaryPage();
        for (Map<String, String> aList : listOfFieldNames) {
            String field = aList.get("field");
            assertThat(personalCustomerSummaryPage.isFieldVisible(field)).isTrue();
        }
    }

    @Then("^I assert that date of Operation Date is set to \"(.*)\" days from today's date on "
            + "Customer Operations Personal page$")
    public void iAssertThatDateOfOperationDateIsSetToDaysFromTodaysDateOnCustomerOperationsPersonalPage(int days) {
        customerOperationsPersonalPage = CustomerOperationsPersonalPage.initCustomerOperationsPersonalPage();
        assertThat(customerOperationsPersonalPage.isPreSetDateCorrect(days)).isTrue();
    }

    @Then("^I assert that section Customer Operations contains following fields or table titles on Customer Operations "
            + "Personal page:$")
    public void iAssertThatSectionCustomerOperationsContainsFollowingFieldsOrTableTitlesOnCustomerOpsPersonalPage(
            DataTable dataTable) {
        List<String> fields = dataTable.asList(String.class);
        for (String field : fields) {
            assertThat(customerOperationsPersonalPage.isFieldPresent(field)).isTrue();
        }
    }

    @Then("^I assert that listed operations have hyperlinks on Customer Operations Personal page$")
    public void iAssertThatListedOperationsHaveHyperlinksOnCustomerOperationsPersonalPage() {
        assertThat(customerOperationsPersonalPage.isOperationHyperlinkPresent()).isTrue();
    }

    @Then("^I assert that button to export to CSV is present on Customer Operations Personal page$")
    public void iAssertThatButtonToExportToCsvIsPresentOnCustomerOperationsPersonalPage() {
        assertThat(customerOperationsPersonalPage.isButtonExportToCsvPresent()).isTrue();
    }

    @When("^I am providing and submitting a search criteria on Customer Operations Personal page:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnCustomerOperationsPersonalPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        customerOperationsPersonalPage.fillSearchForOperationsFields(list);
        customerOperationsPersonalPage.clickSearch();
    }

    @Then("^I assert that following tabs are present on Customer Operations Personal page:$")
    public void iAssertThatFollowingTabsArePresentOnCustomerOperationsPersonalPage(DataTable dataTable) {
        List<String> listOfTabs = dataTable.asList(String.class);
        customerOperationsPersonalPage = CustomerOperationsPersonalPage.initCustomerOperationsPersonalPage();
        for (String element : listOfTabs) {
            assertThat(customerOperationsPersonalPage.isTabPresent(element)).isTrue();
        }
    }

    @Then("^I assert that following tabs are not present on Customer Operations Personal page:$")
    public void iAssertThatFollowingTabsAreNotPresentOnCustomerOperationsPersonalPage(DataTable dataTable) {
        List<String> listOfTabs = dataTable.asList(String.class);
        customerOperationsPersonalPage = CustomerOperationsPersonalPage.initCustomerOperationsPersonalPage();
        for (String element : listOfTabs) {
            assertThat(customerOperationsPersonalPage.isTabPresent(element)).isFalse();
        }
    }

    @Then("^I assert that values of fields Operations For and Customer Category are in correct format on "
            + "Customer Operations Personal page$")
    public void iAssertThatValuesOfFieldsOperationsForAndCustomerCategoryAreInCorrectFormatOnCustomerOpsPersonalPage()
            throws SQLException {
        databaseOperations = new DatabaseOperations();
        assertThat(customerOperationsPersonalPage.areValuesForOperationsForAndCustomerCategoryCorrect(
                databaseOperations.getNameOfCustomerAndCategoryCodeIfCustomerHasOperations())).isTrue();
    }

    @Then("^I assert that following sections are present on Customer Operations Personal page:$")
    public void iAssertThatFollowingSectionsArePresentOnCustomerOperationsPersonalPage(DataTable dataTable) {
        List<String> sectionsList = dataTable.asList(String.class);
        for (String section : sectionsList) {
            assertThat(customerOperationsPersonalPage.isSectionPresent(section)).isTrue();
        }
    }

    @When("^I go to details of policy from first row on Policy Search page$")
    public void iGoToDetailsOfPolicyFromFirstRowOnPolicySearchPage() {
        policySearchPage = PolicySearchPage.initPolicySearchPage();
        policySearchPage.iOpenPolicyDetailsOfFirstPolicyFromList();
    }

    @When("^I go to details of policy that is linked to operation on Policy Search Page$")
    public void iGoToDetailsOfPolicyThatIsLinkedToOperationOnPolicySearchPage() throws SQLException {
        databaseOperations = new DatabaseOperations();
        policySearchPage = PolicySearchPage.initPolicySearchPage();
        policySearchPage.iOpenDetailsOfPolicyFetchedFromDatabase(databaseOperations.getPolicyLinkedToAnyOperation());
    }

    @When("^I go to details of policy that has also intermediary institution linked on Policy Search page$")
    public void iGoToDetailsOfPolicyThatHasAlsoIntermediaryInstitutionLinkedOnPolicySearchPage() throws SQLException {
        databaseOperations = new DatabaseOperations();
        policySearchPage = PolicySearchPage.initPolicySearchPage();
        policySearchPage.iOpenDetailsOfPolicyFetchedFromDatabase(
                databaseOperations.getPolicyWithLinkedIntermediaryInstitutionAndPolicyOperations());
    }

    @Then("^I assert that the Policy Details page contains tabs:$")
    public void iAssertThatThePolicyDetailsPageContainsTabs(DataTable dataTable) {
        List<String> listOfTabs = dataTable.asList(String.class);
        policyDetailsPage = PolicyDetailsPage.initPolicyDetailsPage();
        assertThat(policyDetailsPage.checkIfPageContainsTabs(listOfTabs)).isTrue();
    }

    @Then("^I assert that dropdown contains option with text on Policy Details page$")
    public void iAssertThatDropdownContainsOptionWithTextOnPolicyDetailsPage(DataTable dataTable) {
        List<Map<String, String>> mapList = dataTable.asMaps(String.class, String.class);
        assertThat(policyDetailsPage.checkIfDropdownContainsOption(mapList)).isTrue();
    }

    @Then("^I assert that dropdown does not contain option with text on Policy Details page$")
    public void iAssertThatDropdownDoesNotContainOptionWithTextOnPolicyDetailsPage(DataTable dataTable) {
        List<Map<String, String>> mapList = dataTable.asMaps(String.class, String.class);
        assertThat(policyDetailsPage.checkIfDropdownContainsOption(mapList)).isFalse();
    }

    @Then("^I assert that field Primary Customer ID has a hyperlink as value on Policy Details page$")
    public void iAssertThatFieldPrimaryCustomerIdHasAHyperlinkAsValueOnPolicyDetailsPage() {
        assertThat(policyDetailsPage.checkIfFieldPrimaryCustomerIdHasHyperlinkAsValue()).isTrue();
    }

    @Then("^I assert that for below fields dates are in format DD/MM/YYYY:$")
    public void iAssertThatForBelowFieldsDatesAreInFormatDdMmYyyy(DataTable dataTable) {
        List<String> listOfFields = dataTable.asList(String.class);
        assertThat(policyDetailsPage.utils.checkDateFormat(policyDetailsPage.getDates(listOfFields))).isTrue();
    }

    @When("^I click on tab Policy Intermediary Details on Policy Details page$")
    public void iClickOnTabPolicyIntermediaryDetailsOnPolicyDetailsPage() {
        policyDetailsPage = PolicyDetailsPage.initPolicyDetailsPage();
        policyDetailsPage.clickOnPolicyIntermediaryDetailsTab();
    }

    @Then("^I assert that Policy Intermediary Details tab is a second tab in that section on Policy Details page$")
    public void iAssertThatPolicyIntermediaryDetailsTabIsASecondTabInThatSectionOnPolicyDetailsPage() {
        assertThat(policyDetailsPage.getNameOfSecondTabFromPolicyIntermediaryDetails())
                .isEqualTo("Policy Intermediary Details");
    }

    @Then("^I assert that field \"(.*)\" has a hyperlink as value on Policy Details page$")
    public void iAssertThatFieldHasAHyperlinkAsValueOnPolicyDetailsPage(String fieldName) {
        assertThat(policyDetailsPage.checkIfFieldHasHyperlinkAsValue(fieldName)).isTrue();
    }

    @When("^I go to tab with label \"(.*)\" on Policy Details page$")
    public void iGoToTabWithLabelOnPolicyDetailsPage(String tabName) {
        policyDetailsPage = PolicyDetailsPage.initPolicyDetailsPage();
        policyDetailsPage.goToTab(tabName);
    }

    @Then("^I assert that section Monitor Policy is placed at the bottom of Policy Details page$")
    public void iAssertThatSectionMonitorPolicyIsPlacedAtTheBottomOfPolicyDetailsPage() {
        assertThat(policyDetailsPage.checkIfPolicyMonitorSectionIsPlacedLast()).isTrue();
    }

    @Then("^I assert that field Hint contains following text on Policy Details page:$")
    public void iAssertThatFieldHintContainsFollowingTextOnPolicyDetailsPage(DataTable dataTable) {
        assertThat(policyDetailsPage.checkContentOfHintField(dataTable)).isTrue();
    }

    @Then("^I assert that placement order of tab for section is equal to on Policy Details page$")
    public void iAssertThatPlacementOrderOfTabForSectionIsEqualToOnPolicyDetailsPage(DataTable dataTable) {
        assertThat(policyDetailsPage.checkOrderOfTabForSection(dataTable)).isTrue();
    }

    @Then("^I assert that Policy Operations section is present on Policy Details page$")
    public void iAssertThatPolicyOperationsSectionIsPresentOnPolicyDetailsPage() {
        assertThat(policyDetailsPage.isPolicyOperationsSectionPresent()).isTrue();
    }

    @Then("^I assert that value in column Operation ID inside Policy Operations section has link on Policy "
            + "Details Page$")
    public void iAssertThatValueInColumnOperationIdInsidePolicyOperationsSectionHasLinkOnPolicyDetailsPage()
            throws NoSuchFieldException {
        assertThat(policyDetailsPage.doesValueInColumnOperationIdHasHyperlink()).isTrue();
    }

    @Then("^I assert that contributors Native country score equals to: \"(.*)\"$")
    public void iAssertThatContributorsNativeCountryScoreEqualsTo(String score) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        assertThat(associatedPartiesDetailsPage.isNativeCountryScoreCorrect(score)).isTrue();
    }

    @Then("^I assert that contributors Country of Address score equals to: \"(.*)\"$")
    public void iAssertThatContributorsCountryOfAddressScoreEqualsTo(String score) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        assertThat(associatedPartiesDetailsPage.isCountryOfAddressScoreCorrect(score)).isTrue();
    }

    @Then("^I assert that contributors Country of Address not exists")
    public void iAssertThatContributorsCountryOfAddressNotExists() {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        assertThat(associatedPartiesDetailsPage.isCountryOfAddressExists()).isFalse();
    }

    @When("^I save \"(.*)\" value in data container on connected party details page$")
    public void iSaveValueInDataContainerOnConnectedPartyDetailsPage(String valueName) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        associatedPartiesDetailsPage.saveValueInDataContainer(valueName);
    }

    @When("^I save \"(.*)\" value in data container on Quotation RSF tab on connected party details page$")
    public void iSaveValueInDataContainerOnQuotationRsfTabOnConnectedPartyDetailsPage(String valueName) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        associatedPartiesDetailsPage.saveScoreInDataContainer(valueName);
    }

    @Then("^I assert that \"(.*)\" is not displayed on connected party details page$")
    public void iAssertThatIsNotDisplayedOnConnectedPartyDetailsPage(String variable) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        assertThat(associatedPartiesDetailsPage.isVariableExist(variable)).isFalse();
    }

    @Then("^I assert that \"(.*)\" is displayed on connected party details page$")
    public void iAssertThatIsDisplayedOnConnectedPartyDetailsPage(String variable) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        assertThat(associatedPartiesDetailsPage.isVariableExist(variable)).isTrue();
    }

    @When("^I save \"(.*)\" values in data container on Quotation RSF tab on connected party details page$")
    public void iSaveValuesInDataContainerOnQuotationRsfTabOnConnectedPartyDetailsPage(String valueName)
            throws Exception {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        associatedPartiesDetailsPage.saveScoreAndCountryListInDataContainer(valueName);
    }

    @When("^I open \"(.*)\" tab on connected party details page$")
    public void iOpenTabOnConnectedPartyDetailsPage(String tabName) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        associatedPartiesDetailsPage.openTab(tabName);
    }

    @When("^I save all addresses values in data container on connected party details page$")
    public void iSaveAllAddressesValuesInDataContainerOnConnectedPartyDetailsPage() throws Throwable {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        associatedPartiesDetailsPage.saveAddressCountryListInDataContainer();
    }

    @Then("^I assert that \"(.*)\" field is not present on connected party details page$")
    public void iAssertThatFieldIsNotPresentOnConnectedPartyDetailsPage(String fieldName) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        assertThat(associatedPartiesDetailsPage.isScoreFieldPresent(fieldName)).isFalse();
    }

    @When("^I save sanction \"(.*)\" value in data container on Quotation RSF tab on connected party details page$")
    public void iSaveSanctionValueInDataContainerOnQuotationRsfTabOnConnectedPartyDetailsPage(String valueName) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        associatedPartiesDetailsPage.saveScoreInDataContainer(valueName);
        associatedPartiesDetailsPage.saveSanctionedStatusInDataContainer();
    }

    @When("^I save surveillance \"(.*)\" value in data container "
            + "on Quotation RSF tab on connected party details page$")
    public void iSaveSurveillanceValueInDataContainerOnQuotationRsfTabOnConnectedPartyDetailsPage(String valueName) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        associatedPartiesDetailsPage.saveScoreInDataContainer(valueName);
        associatedPartiesDetailsPage.saveSurveillanceStatusInDataContainer();
    }

    @Then("^I assert that \"(.*)\" is present on Quotation Rsf tab on connected party details page$")
    public void iAssertThatFieldIsPresentOnQuotationRsfTabOnConnectedPartyDetailsPage(String fieldName) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        assertThat(associatedPartiesDetailsPage.isFieldPresentOnQuotationRsf(fieldName)).isTrue();
    }

    @Then("^I assert that \"(.*)\" is not present on Quotation Rsf tab on connected party details page$")
    public void iAssertThatFieldIsNotPresentOnQuotationRsfTabOnConnectedPartyDetailsPage(String fieldName) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        assertThat(associatedPartiesDetailsPage.isFieldPresentOnQuotationRsf(fieldName)).isFalse();
    }

    @When("^I save Tracfin \"(.*)\" value in data container on Quotation RSF tab on connected party details page$")
    public void iSaveTracfinValueInDataContainerOnQuotationRSFTabOnConnectedPartyDetailsPage(String valueName) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        associatedPartiesDetailsPage.saveScoreInDataContainer(valueName);
        associatedPartiesDetailsPage.saveTracfinStatusInDataContainer();
    }

    @When("^I go to details of policy that has all date fields filled on Policy Search page$")
    public void iGoToDetailsOfPolicyThatHasAllDateFieldsFilledOnPolicySearchPage() throws SQLException {
        databaseOperations = new DatabaseOperations();
        policySearchPage = PolicySearchPage.initPolicySearchPage();
        policySearchPage.iOpenDetailsOfPolicyFetchedFromDatabase(
                databaseOperations.getPolicyWithAllDateFieldsFilled());
    }

    @When("^I select \"(.*)\" customer from Customer Type dropdown on Customers Page$")
    public void iSelectCustomerFromCustomerTypeDropdownOnCustomersPage(String customerType) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.selectCustomerType(customerType);
    }

    @When("^I search for customer that has operations using ref_id on Customers page$")
    public void iSearchForCustomerThatHasOperationsUsingRefIdOnCustomersPage() throws SQLException {
        databaseOperations = new DatabaseOperations();
        String customerRefId = databaseOperations.getCustomerRefIdWhichHasOperations();
        String customerName =
                databaseOperations.getCustomerNameUsingRefId(databaseOperations.getCustomerRefIdWhichHasOperations());
        customersPage = CustomersPage.initCustomersPage();
        customersPage.searchForCustomerUsingRefIdAndName(customerRefId, customerName);
    }

    @Then("^I assert that in Search Results section there is at least one record found on Customers page$")
    public void iAssertThatInSearchResultsSectionThereIsAtLeastOneRecordFoundOnCustomersPage() {
        assertThat(customersPage.getNumberOfRecordsFound()).isGreaterThan(0);
    }

    @When("^I click on first not locked account id link on Customers$")
    public void iClickOnFirstNotLockedAccountIdLinkOnCustomers() {
        customersPage.openDetailsOfFirstNotLockedCustomer();
    }

    @When("^I provide and submit a search criteria on Policy Search page:$")
    public void iProvideAndSubmitASearchCriteriaOnPolicySearchPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setPolicySearch(list);
        policySearchPage = PolicySearchPage.initPolicySearchPage();
        policySearchPage.fillPolicySearchFields(simpleSupport.getPolicySearch(), list);
        policySearchPage.clickSearch();
    }

    @When("^I provide and submit a search criteria on Operation Search page:$")
    public void iProvideAndSubmitASearchCriteriaOnOperationSearchPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setOperationSearch(list);
        operationsPage = OperationsPage.initOperationsPage();
        operationsPage.fillOperationSearchFields(simpleSupport.getOperationSearch(), list);
        operationsPage.clickSearch();
    }


    @When("^I click on first operation id link on Operation Search page$")
    public void iClickOnFirstOperationIdLinkOnOperationSearchPage() {
        operationsPage = OperationsPage.initOperationsPage();
        operationsPage.openFirstOperationFromList();
    }

    @Then("^I assert that there is no error message on Operation Search page$")
    public void iAssertThatThereIsNoErrorMessageOnOperationSearchPage() {
        assertThat(operationsPage.getCountOfErrorMessages()).isEqualTo(0);
    }
}