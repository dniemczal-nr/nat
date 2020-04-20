package com.netreveal.glue;

import com.netreveal.pages.menuItems.BackOffice.AccountsPage;
import com.netreveal.pages.menuItems.BackOffice.CardsPage;
import com.netreveal.pages.menuItems.BackOffice.Subjects.AssociatedPartiesPage;
import com.netreveal.pages.menuItems.BackOffice.Subjects.CounterpartiesPage;
import com.netreveal.pages.menuItems.BackOffice.Subjects.CounterpartsFSGs;
import com.netreveal.pages.menuItems.BackOffice.Subjects.CustomersPage;
import com.netreveal.pages.menuItems.BackOffice.TransactionsPage;
import com.netreveal.pages.other.AccountDetailsPage;
import com.netreveal.pages.other.AssociatedPartyDetailsPage;
import com.netreveal.pages.other.CustomerDetailsPage;
import com.netreveal.support.SimpleSupport;
import cucumber.api.DataTable;
import cucumber.api.java.en.And;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class BackOfficeStepDefs {
    private AccountsPage accountsPage;
    private AccountDetailsPage accountDetailPage;
    private AssociatedPartyDetailsPage associatedPartyDetailsPage;
    private AssociatedPartiesPage associatedPartiesPage;
    private CardsPage cardsPage;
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
        accountsPage.fillSearchAccountNameField("%A%");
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
        accountDetailPage.addOrUpdateChanges();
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
        accountDetailPage.addOrUpdateChanges();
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

    @When("^I Add Associated Information about Arrest Details on Customer Details Page$")
    public void iAddAssociatedInformationAboutArrestDetailsOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickAddItemButton();
        customerDetailsPage.selectArrestDetailsOption();
        customerDetailsPage.fillRequiredFields();
        customerDetailsPage.clickSaveInformationButton();
    }

    @When("^I navigate to Arrest Details editing section on Customer Details Page$")
    public void iNavigateToArrestDetailsEditingSectionOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.navigateToArrestDetailsEditingSection();
    }

    @When("^I navigate to \"(.*)\" Arrest Details editing section on Customer Details Page$")
    public void iNavigateToArrestDetailsEditingSectionOnCustomerDetailsPage(Integer number) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.navigateToArrestDetailsEditingSection(number);
    }

    @When("^I update Associated Information about Arrest Details on Customer Details Page$")
    public void iUpdateAssociatedInformationAboutArrestDetailsOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.updateRequiredFields();
        customerDetailsPage.clickSaveInformationButton();
    }

    @Then("^I assert that correct Associated Information about Arrest Details is present on Customer Details Page$")
    public void iAssertThatCorrectAssociatedInformationAboutArrestDetailsIsPresentOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isCorrectAssociatedInformationAboutArrestDetailsPresent()).isTrue();
    }

    @When("^I delete Associated Information about Arrest Details on Customer Details Page$")
    public void iDeleteAssociatedInformationAboutArrestDetailsOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickDeleteButton();
    }

    @Then("^I assert that Associated Information about Arrest Details is deleted on Customer Details Page$")
    public void iAssertThatAssociatedInformationAboutArrestDetailsIsDeletedOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isRememberedAssociatedInformationAboutArrestDetailsPresent()).isFalse();
    }

    @When("^I navigate to first available editing section on Customer Details Page$")
    public void iNavigateToFirstAvailableEditingSectionOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.navigateToFirstAvailableEditingSection();
    }

    @When("^I get data from Charged Offence Field on Customer Details Page$")
    public void iGetDataFromChargedOffenceFieldOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.getDataFromChargedOffenceField();
    }

    @When("^I copy Arrest Details Associated Information on Customer Details Page$")
    public void iCopyArrestDetailsAssociatedInformationOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.copyArrestDetailsAssociatedInformation();
    }

    @Then("^I assert that copied Arrest Details Associated Information are correct$")
    public void iAssertThatCopiedArrestDetailsAssociatedInformationAreCorrect() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isRememberedAssociatedInformationAboutArrestDetailsPresent()).isTrue();
    }

    @When("^I navigate to \"(.*)\" tab on Customer Details Page$")
    public void iNavigateToTabOnCustomerDetailsPage(String tabName) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.navigateToTab(tabName);
    }

    @When("^I navigate to \"(.*)\" tab in Subject tab on Customer Details Page$")
    public void iNavigateToTabInSubjectTabOnCustomerDetailsPage(String tabName) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.navigateToTab(tabName);
    }

    @When("^I create new Personal Associated Party in Subject tab on Customer Details Page$")
    public void iCreateNewPersonalAssociatedPartyInSubjectTabOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickCreateNewAssociatedPartyArrow();
        customerDetailsPage.choosePersonalOptionOfNewAssociatedParty();
    }

    @When("^I fill required fields and save to create a new Personal Associated Party on Customer Details Page$")
    public void iFillRequiredFieldsAndSaveToCreateANewPersonalAssociatedPartyOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.fillRequiredField();
        customerDetailsPage.clickSave();
    }

    @Then("^I assert that Associated Party is created and contains data entered during creation "
            + "on Customer Details Page$")
    public void iAssertThatAssociatedPartyIsCreatedAndContainsDataEnteredDuringCreationOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(customerDetailsPage.isAssociatedPartyContainsDataEnteredDuringCreating()).isTrue();
    }

    @When("^I change first relationship type in Subject Customers tab on Customer Details Page$")
    public void iChangeFirstRelationshipTypeOfCustomerToCustomerInSubjectCustomersTabOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickOnFirstRelatedAsIcon();
        customerDetailsPage.changeRelationshipType();
        customerDetailsPage.clickSave();
    }

    @When("^I change first relationship type in Subject Associated Parties tab on Customer Details Page$")
    public void iChangeFirstRelationshipTypeOfCustomerToCustomerInSubjectAssociatedPartiesTabOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickOnFirstRelatedAsIconInAssociatedPartyTab();
        customerDetailsPage.changeRelationshipType();
        customerDetailsPage.clickSave();
    }

    @Then("^I assert that first relationship type of customer to customer is changed on Customer Details Page$")
    public void iAssertThatFirstRelationshipTypeOfCustomerToCustomerIsChangedOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(customerDetailsPage.isFirstRelationshipTypeOfCustomerToCustomerChanged()).isTrue();
    }

    @Then("^I assert that first relationship type of customer to associated party is changed on Customer Details Page$")
    public void iAssertThatFirstRelationshipTypeOfCustomerToAssociatedPartyIsChangedOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(customerDetailsPage.isFirstRelationshipTypeOfCustomerToAssociatedPartyChanged()).isTrue();
    }

    @When("^I navigate to \"(.*)\" tab in Content tab on Customer Details Page$")
    public void iNavigateToTabInContentTabOnCustomerDetailsPage(String tabName) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.navigateToTab(tabName);
    }

    @When("^I add a note on Customer Details Page$")
    public void iAddANoteOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.addNote();
    }

    @Then("^I assert that note is added and contains appropriate information$")
    public void iAssertThatNoteIsAddedAndContainsAppropriateInformation() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(customerDetailsPage.isNoteContainsAppropriateInformation()).isTrue();
    }

    @When("^I link another \"(.*)\" Customer on Customer Details Page$")
    public void iLinkAnotherCustomerOnCustomerDetailsPage(String customerType) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickLinkAnotherCustomerButton();
        customerDetailsPage.searchCustomerUsingCustomerType(customerType);
        customerDetailsPage.getCustomerIdFromFirstAvailableCustomer();
        customerDetailsPage.selectFirstAvailableCustomer();
    }

    @Then("^I assert that selected Customer is linked to Customer on Customer Details Page$")
    public void iAssertThatSelectedCustomerIsLinkedToCustomerOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(customerDetailsPage.isSelectedCustomerLinked()).isTrue();
    }

    @When("^I link Associated Party to Customer on Customer Details Page$")
    public void iLinkAssociatedPartyToCustomerOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickLinkAnotherAssociatedPartyButton();
        customerDetailsPage.searchAssociatedPartyByName("%A%");
        customerDetailsPage.getAssociatedPartyNameFromFirstAvailableRecordWhileSearching();
        customerDetailsPage.selectFirstAvailableAssociatedParty();
    }

    @Then("^I assert that selected Associated Party is linked to Customer on Customer Details Page$")
    public void iAssertThatSelectedAssociatedPartyIsLinkedToCustomerOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(customerDetailsPage.isSelectedAssociatedPartyLinked()).isTrue();
    }

    @When("^I get first available Customer ID on Customer Details Page$")
    public void iGetFirstAvailableCustomerIDOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.getCustomerIdFromFirstAvailableCustomer();
    }

    @When("^I unlink first available record on Customer Details Page$")
    public void iUnlinkFirstAvailableRecordOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickUnlinkButton();
    }

    @Then("^I assert that selected Customer is unlinked on Customer Details Page$")
    public void iAssertThatSelectedCustomerIsUnlinkedOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(customerDetailsPage.isSelectedCustomerLinked()).isFalse();
    }

    @When("^I get first available Associated Party Name on Customer Details Page$")
    public void iGetFirstAvailableAssociatedPartyNameOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.getAssociatedPartyNameFromFirstAvailableRecord();
    }

    @Then("^I assert that selected Associated Party is unlinked on Customer Details Page$")
    public void iAssertThatSelectedAssociatedPartyIsUnlinkedOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(customerDetailsPage.isSelectedAssociatedPartyLinked()).isFalse();
    }

    @When("^I fill required fields and save to update Customer Exemption status on Customer Details Page$")
    public void iFillRequiredFieldsAndSaveToUpdateCustomerExemptionStatusOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.fillRequiredFieldsToUpdateCustomerExemptionStatus();
        customerDetailsPage.clickAddOrUpdateButton();
    }

    @Then("^I assert that Customer Exemption status contains text entered during adding or updating "
            + "on Customer Details Page$")
    public void iAssertThatCustomerExemptionStatusContainsTextEnteredDuringAddingOrUpdatingOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(customerDetailsPage.isCustomerExemptionStatusContainsTextEnteredDuringAddingOrUpdating()).isTrue();
    }

    @When("^I fill required fields and save to update Customer Monitoring status on Customer Details Page$")
    public void iFillRequiredFieldsAndSaveToUpdateCustomerMonitoringStatusOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.fillRequiredFieldsToUpdateCustomerMonitoringStatus();
        customerDetailsPage.clickAddOrUpdateButton();
    }

    @Then("^I assert that Customer Monitoring status contains text entered during adding or updating "
            + "on Customer Details Page$")
    public void iAssertThatCustomerMonitoringStatusContainsTextEnteredDuringAddingOrUpdatingOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(customerDetailsPage.isCustomerMonitoringStatusContainsTextEnteredDuringAddingOrUpdating()).isTrue();
    }

    @When("^I search all Cards on Cards Page$")
    public void iSearchAllCardsOnCardsPage() {
        cardsPage = CardsPage.initCardsPage();
        cardsPage.fillSearchCardholderNameField("%C%");
        cardsPage.clickSearch();
    }

    @When("^I select first available Card checkbox on Cards Page$")
    public void iSelectFirstAvailableCardCheckboxOnCardsPage() {
        cardsPage = CardsPage.initCardsPage();
        cardsPage.selectFirstCardCheckbox();
    }

    @When("^I link Card to current Case \\(mass action\\) on Cards Page$")
    public void iLinkCardToCurrentCaseMassActionOnCardsPage() {
        cardsPage = CardsPage.initCardsPage();
        cardsPage.clickLinkCardToCurrentCaseMassActionButton();
    }

    @When("^I get first available Card Number on Cards Page$")
    public void iGetFirstAvailableCardNumberOnCardsPage() {
        cardsPage = CardsPage.initCardsPage();
        cardsPage.getFirstAvailableCardNumber();
    }

    @When("^I access first available Card on Cards Page$")
    public void iAccessFirstAvailableCardOnCardsPage() {
        cardsPage = CardsPage.initCardsPage();
        cardsPage.accessFirstAvailableCard();
    }

    @When("^I link Card to current Case \\(single action\\) on Cards Page$")
    public void iLinkCardToCurrentCaseSingleActionOnCardsPage() {
        cardsPage = CardsPage.initCardsPage();
        cardsPage.clickLinkCardToCurrentCaseSingleActionButton();
    }

    @And("^I search any Associated Party on Associated Parties Page$")
    public void iSearchAnyAssociatedPartyOnAssociatedPartiesPage() {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.fillSearchAssociatedPartyNameField("%A%");
        associatedPartiesPage.clickSearch();
    }

    @And("^I select the first available Associated Party on Associated Parties Page$")
    public void iSelectTheFirstAvailableAssociatedPartyOnAssociatedPartiesPage() {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.selectTheFirstAvailableAssociatedParty();
    }

    @And("^I navigate to \"(.*)\" tab on Associated Party Details Page$")
    public void iNavigateToTabOnAssociatedPartyDetailsPage(String tab) {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.navigateToTab(tab);
    }

    @And("^I add Associated Information about Arrest Details on Associated Party Details Page$")
    public void iAddAssociatedInformationAboutArrestDetailsOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickAddItemButton();
        associatedPartyDetailsPage.selectArrestDetailsOption();
        associatedPartyDetailsPage.fillRequiredFields();
        associatedPartyDetailsPage.clickSaveInformationButton();
    }

    @Then("^I assert that correct Associated Information about Arrest Details is present "
            + "on Associated Party Details Page$")
    public void iAssertThatCorrectAssociatedInformationAboutArrestDetailsIsPresentOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isCorrectAssociatedInformationAboutArrestDetailsPresent()).isTrue();
    }

    @And("^I update Associated Information about Arrest Details on Associated Party Details Page$")
    public void iUpdateAssociatedInformationAboutArrestDetailsOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.updateRequiredFields();
        associatedPartyDetailsPage.clickSaveInformationButton();
    }

    @And("^I get data from Charged Offence Field on Associated Party Details Page$")
    public void iGetDataFromChargedOffenceFieldOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.getDataFromChargedOffenceField();
    }

    @And("^I delete Associated Information about Arrest Details on Associated Party Details Page$")
    public void iDeleteAssociatedInformationAboutArrestDetailsOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickDeleteButton();
    }

    @Then("^I assert that Associated Information about Arrest Details is deleted on Associated Party Details Page$")
    public void iAssertThatAssociatedInformationAboutArrestDetailsIsDeletedOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedAssociatedInformationAboutArrestDetailsPresent()).isFalse();
    }

    @And("^I navigate to \"(.*)\" Arrest Details editing section on Associated Party Details Page$")
    public void iNavigateToArrestDetailsEditingSectionOnAssociatedPartyDetailsPage(Integer number) {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.navigateToArrestDetailsEditingSection(number);
    }

    @And("^I copy Associated Information about Arrest Details on Associated Party Details Page$")
    public void iCopyAssociatedInformationAboutArrestDetailsOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.copyArrestDetailsAssociatedInformation();
    }

    @Then("^I assert that copied Arrest Details Associated Information are correct on Associated Party Details Page$")
    public void iAssertThatCopiedArrestDetailsAssociatedInformationAreCorrectOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedAssociatedInformationAboutArrestDetailsPresent()).isTrue();
    }

    @And("^I create new Personal Associated Party on Associated Parties Page$")
    public void iCreateNewPersonalAssociatedPartyOnAssociatedPartiesPage() {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.clickCreateNewAssociatedPartyArrow();
        associatedPartiesPage.choosePersonalOptionOfNewAssociatedParty();
        associatedPartiesPage.fillRequiredField();
        associatedPartiesPage.clickCreateAssociatedPartyButton();
    }

    @And("^I search Associated Party with specific name on Associated Parties Page$")
    public void iSearchAssociatedPartyWithSpecificNameOnAssociatedPartiesPage() {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.fillSearchAssociatedPartyNameFieldWithSpecificName();
        associatedPartiesPage.clickSearch();
    }

    @Then("^I assert that Associated Party is created and contains data entered during creation "
            + "on Associated Parties Page$")
    public void iAssertThatAssociatedPartyIsCreatedAndContainsDataEnteredDuringCreationOnAssociatedPartiesPage() {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        assertThat(associatedPartiesPage.isAssociatedPartyContainsDataEnteredDuringCreating()).isTrue();
    }

    @And("^I update Associated Party Name on Associated Party Details Page$")
    public void iUpdateAssociatedPartyNameOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickEditNameButton();
        associatedPartyDetailsPage.editName();
        associatedPartyDetailsPage.clickUpdate();
    }

    @Then("^I assert that Associated Party is updated on Associated Party Details Page$")
    public void iAssertThatAssociatedPartyIsUpdatedOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isCorrectAssociatedPartyNamePresent()).isTrue();
    }

    @And("^I add note on Associated Party Details Page$")
    public void iAddNoteOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickAttachNewToAssociatedPartyNoteButton();
        associatedPartyDetailsPage.fillRequiredToAddNoteField();
        associatedPartyDetailsPage.clickAddNoteButton();
    }

    @Then("^I assert that note is created on Associated Party Details Page$")
    public void iAssertThatNoteIsCreatedOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isCorrectNotePresent()).isTrue();
    }
}