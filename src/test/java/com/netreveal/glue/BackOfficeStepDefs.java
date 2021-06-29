package com.netreveal.glue;

import com.netreveal.pages.menuItems.backOffice.AccountsPage;
import com.netreveal.pages.menuItems.backOffice.CardsPage;
import com.netreveal.pages.menuItems.backOffice.TransactionsPage;
import com.netreveal.pages.menuItems.backOffice.subjects.AssociatedPartiesPage;
import com.netreveal.pages.menuItems.backOffice.subjects.CustomersPage;
import com.netreveal.pages.other.AccountDetailsPage;
import com.netreveal.pages.other.AssociatedPartyDetailsPage;
import com.netreveal.pages.other.CardDetailsPage;
import com.netreveal.pages.other.CustomerDetailsPage;
import com.netreveal.pages.other.EmployeeDetailsPage;
import com.netreveal.pages.other.TransactionDetailsPage;
import com.netreveal.support.SimpleSupport;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class BackOfficeStepDefs {
    private AccountsPage accountsPage;
    private AccountDetailsPage accountDetailPage;
    private AssociatedPartyDetailsPage associatedPartyDetailsPage;
    private AssociatedPartiesPage associatedPartiesPage;
    private CardDetailsPage cardDetailsPage;
    private CardsPage cardsPage;
    private CustomerDetailsPage customerDetailsPage;
    private CustomersPage customersPage;
    private EmployeeDetailsPage employeeDetailsPage;
    private SimpleSupport simpleSupport;
    private TransactionDetailsPage transactionDetailsPage;
    private TransactionsPage transactionsPage;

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

    @When("^I select the first available alert on Customer Page$")
    public void iSelectTheFirstAvailableAlertOnCustomerPage() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.selectFirstAvailableAlert();
    }

    @Then("^I assert that I can not select icon Assign To Me \\(Mass Action\\) on Customers Page$")
    public void iAssertThatICanNotSelectIconAssignToMeMassActionOnCustomersPage() {
        customersPage = CustomersPage.initCustomersPage();
        assertThat(customersPage.isAssignIconPresent()).isFalse();
    }

    @Then("^I assert that I can not go to Alert Details Page by clicking Alert Identifier on Customers Page$")
    public void iAssertThatICanNotGoToAlertDetailsPageByClickingAlertIdentifierOnCustomersPage() {
        customersPage = CustomersPage.initCustomersPage();
        assertThat(customersPage.isAlertIdentifierHyperlinkPresent()).isFalse();
    }

    @Then("^I assert that Alert status equals \"(.*)\" and Alert is assigned to \"(.*)\" in Open AML Alerts Tab "
            + "on Customer Page$")
    public void iAssertThatAlertStatusEqualsAndAlertIsAssignedToInOpenAmlAlertsTabOnCustomerPage(String status,
                                                                                                 String assignment) {
        customersPage = CustomersPage.initCustomersPage();
        assertThat(customersPage.isCorrectStatusPresentInOpenAmlAlertsTab(status)).isTrue();
        assertThat(customersPage.isCorrectAssignmentPresentInOpenAmlAlertsTab(assignment)).isTrue();
    }

    @When("^I search all account on Accounts Page$")
    public void iSearchAllAccountOnAccountsPage() {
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
        customerDetailsPage.clickSaveAssociatedPartyButton();
    }

    @Then("^I assert that Associated Party is created and contains data entered during creation "
            + "on Customer Details Page$")
    public void iAssertThatAssociatedPartyIsCreatedAndContainsDataEnteredDuringCreationOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isAssociatedPartyContainsDataEnteredDuringCreating()).isTrue();
    }

    @When("^I change first relationship type in Subject Customers tab on Customer Details Page$")
    public void iChangeFirstRelationshipTypeOfCustomerToCustomerInSubjectCustomersTabOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickOnFirstRelatedAsIcon();
        customerDetailsPage.changeRelationshipType();
        customerDetailsPage.clickSaveRelationshipStatusButton();
    }

    @When("^I change first relationship type in Subject Associated Parties tab on Customer Details Page$")
    public void iChangeFirstRelationshipTypeOfCustomerToCustomerInSubjectAssociatedPartiesTabOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickOnFirstRelatedAsIconInAssociatedPartyTab();
        customerDetailsPage.changeRelationshipType();
        customerDetailsPage.clickSaveRelationshipStatusButton();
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
        customerDetailsPage.makeSureThatFirstRecordHasCorrectRelationshipStatus("Current");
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
        cardsPage.selectFirstCheckbox();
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

    @When("^I search any Associated Party on Associated Parties Page$")
    public void iSearchAnyAssociatedPartyOnAssociatedPartiesPage() {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.fillSearchAssociatedPartyNameField("%A%");
        associatedPartiesPage.clickSearch();
    }

    @When("^I select the first available Associated Party on Associated Parties Page$")
    public void iSelectTheFirstAvailableAssociatedPartyOnAssociatedPartiesPage() {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.selectTheFirstAvailableAssociatedParty();
    }

    @When("^I navigate to \"(.*)\" tab on Associated Party Details Page$")
    public void iNavigateToTabOnAssociatedPartyDetailsPage(String tab) {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.navigateToTab(tab);
    }

    @When("^I add Associated Information about Arrest Details on Associated Party Details Page$")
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

    @When("^I update Associated Information about Arrest Details on Associated Party Details Page$")
    public void iUpdateAssociatedInformationAboutArrestDetailsOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.updateRequiredFields();
        associatedPartyDetailsPage.clickSaveInformationButton();
    }

    @When("^I get data from Charged Offence Field on Associated Party Details Page$")
    public void iGetDataFromChargedOffenceFieldOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.getDataFromChargedOffenceField();
    }

    @When("^I delete Associated Information about Arrest Details on Associated Party Details Page$")
    public void iDeleteAssociatedInformationAboutArrestDetailsOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickDeleteButton();
    }

    @Then("^I assert that Associated Information about Arrest Details is deleted on Associated Party Details Page$")
    public void iAssertThatAssociatedInformationAboutArrestDetailsIsDeletedOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedAssociatedInformationAboutArrestDetailsPresent()).isFalse();
    }

    @When("^I navigate to \"(.*)\" Arrest Details editing section on Associated Party Details Page$")
    public void iNavigateToArrestDetailsEditingSectionOnAssociatedPartyDetailsPage(Integer number) {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.navigateToArrestDetailsEditingSection(number);
    }

    @When("I navigate to remembered Arrest Details editing section on Associated Party Details Page")
    public void iNavigateToRememberedArrestDetailsEditingSectionOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.navigateToRememberedArrestDetailsEditingSection();
    }

    @When("^I copy Associated Information about Arrest Details on Associated Party Details Page$")
    public void iCopyAssociatedInformationAboutArrestDetailsOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.copyArrestDetailsAssociatedInformation();
    }

    @Then("^I assert that copied Arrest Details Associated Information are correct on Associated Party Details Page$")
    public void iAssertThatCopiedArrestDetailsAssociatedInformationAreCorrectOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedAssociatedInformationAboutArrestDetailsPresent()).isTrue();
    }

    @When("^I create new Personal Associated Party on Associated Parties Page$")
    public void iCreateNewPersonalAssociatedPartyOnAssociatedPartiesPage() {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.clickCreateNewAssociatedPartyArrow();
        associatedPartiesPage.choosePersonalOptionOfNewAssociatedParty();
        associatedPartiesPage.fillRequiredField();
        associatedPartiesPage.clickCreateAssociatedPartyButton();
    }

    @When("^I search Associated Party with specific name on Associated Parties Page$")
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

    @When("^I update Associated Party Name on Associated Party Details Page$")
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

    @When("^I add note on Associated Party Details Page$")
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

    @When("^I search Associated Party from \"(.*)\" Source on Associated Parties Page$")
    public void iSearchAssociatedPartyFromSourceOnAssociatedPartiesPage(String source) {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.fillSearchAssociatedPartyNameField("%A%");
        associatedPartiesPage.openSupplementaryAttributesSection();
        associatedPartiesPage.fillSourceAssociatedPartyField(source);
        associatedPartiesPage.clickSearch();
    }

    @When("^I get first Customer Name on Customers Page$")
    public void iGetFirstCustomerNameOnCustomersPage() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.getFirstCustomerName();
    }

    @When("^I select first Customer checkbox on Customers Page$")
    public void iSelectFirstCustomerCheckboxOnCustomersPage() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.chooseFirstCustomerCheckbox();
    }

    @When("^I link Customer To new Alert on Customers Page \\(Mass Action\\)$")
    public void iLinkCustomerToNewAlertOnCustomersPageMassAction() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.clickLinkCustomerToNewAlertIcon();
        customersPage.fillRequiredToCreateNewAlertFields();
    }

    @When("^I navigate to \"(.*)\" tab in Alerts tab on Customer Details Page$")
    public void iNavigateToTabInAlertsTabOnCustomerDetailsPage(String tabName) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.navigateToTab(tabName);
    }

    @Then("^I assert that remembered alert description is present on Customer Details Page$")
    public void iAssertThatRememberedAlertDescriptionIsPresentOnCustomerDetailsPage() throws InterruptedException {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isRememberedAlertDescriptionPresent()).isTrue();
    }

    @When("^I link Customer To new Alert in Alerts tab on Customer Details Page$")
    public void iLinkCustomerToNewAlertInAlertsTabOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickLinkCustomerToNewAlertButton();
        customersPage.fillRequiredToCreateNewAlertFields();
    }

    @When("^I link Customer to new Alert on Customer Details Page$")
    public void iLinkCustomerToNewAlertOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickMainActionButtonWithOption("Link to New Alert");
        customerDetailsPage.fillRequiredToCreateNewAlertFields();
    }

    @When("^I link Customer to current Alert on Customer Details Page$")
    public void iLinkCustomerToCurrentAlertOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickMainActionButtonWithOption("Link to Current Alert");
    }

    @Then("^I assert that Alert with remembered id is present on Customer Details Page$")
    public void iAssertThatAlertWithRememberedIdIsPresentOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isRememberedAlertIdPresent()).isTrue();
    }

    @When("^I link Customer To current Alert on Customers Page \\(Mass Action\\)$")
    public void iLinkCustomerToCurrentAlertOnCustomersPageMassAction() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.clickLinkCustomerToCurrentAlertIcon();
    }

    @When("^I get first Account Id on Accounts Page$")
    public void iGetFirstAccountIdOnAccountsPage() {
        accountsPage = AccountsPage.initAccountsPage();
        accountsPage.getFirstAccountName();
    }

    @When("^I select first Account checkbox on Accounts Page$")
    public void iSelectFirstAccountCheckboxOnAccountsPage() {
        accountsPage = AccountsPage.initAccountsPage();
        accountsPage.chooseFirstAccountCheckbox();
    }

    @When("^I link Account To new Alert on Accounts Page \\(Mass Action\\)$")
    public void iLinkAccountToNewAlertOnAccountsPageMassAction() {
        accountsPage = AccountsPage.initAccountsPage();
        accountsPage.clickLinkAccountToNewAlertIcon();
        accountsPage.fillRequiredToCreateNewAlertFields();
    }

    @Then("^I assert that remembered alert description is present on Account Details Page$")
    public void iAssertThatRememberedAlertDescriptionIsPresentOnAccountDetailsPage() throws InterruptedException {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        assertThat(accountDetailPage.isRememberedAlertDescriptionPresent()).isTrue();
    }

    @When("^I link Account To new Alert in Alerts tab on Account Details Page$")
    public void iLinkAccountToNewAlertInAlertsTabOnAccountDetailsPage() {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailPage.clickLinkAccountToNewAlertButton();
        accountDetailPage.fillRequiredToCreateNewAlertFields();
    }

    @When("^I link Account to new Alert on Account Details Page$")
    public void iLinkAccountToNewAlertOnAccountDetailsPage() {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailPage.clickMainActionButtonWithOption("Link to New Alert");
        accountDetailPage.fillRequiredToCreateNewAlertFields();
    }

    @When("^I link Account to current Alert on Account Details Page$")
    public void iLinkAccountToCurrentAlertOnAccountDetailsPage() {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailPage.clickMainActionButtonWithOption("Link to Current Alert");
    }

    @Then("^I assert that Alert with remembered id is present on Account Details Page$")
    public void iAssertThatAlertWithRememberedIdIsPresentOnAccountDetailsPage() throws InterruptedException {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        assertThat(accountDetailPage.isRememberedAlertIdPresent()).isTrue();
    }

    @When("^I link Account To current Alert on Accounts Page \\(Mass Action\\)$")
    public void iLinkAccountToCurrentAlertOnAccountsPageMassAction() {
        accountsPage = AccountsPage.initAccountsPage();
        accountsPage.clickLinkAccountToCurrentAlertIcon();
    }

    @When("^I link Card to new Alert on Cards Page \\(mass action\\)$")
    public void iLinkCardToNewAlertOnCardsPageMassAction() {
        cardsPage = CardsPage.initCardsPage();
        cardsPage.clickLinkAccountToNewAlertIcon();
        cardsPage.fillRequiredToCreateNewAlertFields();
    }

    @When("^I navigate to \"(.*)\" tab on Card Details Page$")
    public void iNavigateToTabOnCardDetailsPage(String tab) {
        cardDetailsPage = CardDetailsPage.initCardDetailsPage();
        cardDetailsPage.navigateToTab(tab);
    }

    @Then("^I assert that remembered alert description is present on Card Details Page$")
    public void iAssertThatRememberedAlertDescriptionIsPresentOnCardDetailsPage() {
        cardDetailsPage = CardDetailsPage.initCardDetailsPage();
        assertThat(cardDetailsPage.isRememberedAlertDescriptionPresent()).isTrue();
    }

    @When("^I link Account to new Alert on Card Details Page$")
    public void iLinkAccountToNewAlertOnCardDetailsPage() {
        cardDetailsPage = CardDetailsPage.initCardDetailsPage();
        cardDetailsPage.clickMainActionButtonWithOption("Link to New Alert");
        cardDetailsPage.fillRequiredToCreateNewAlertFields();
    }

    @When("^I link Account to current Alert on Card Details Page$")
    public void iLinkAccountToCurrentAlertOnCardDetailsPage() {
        cardDetailsPage = CardDetailsPage.initCardDetailsPage();
        cardDetailsPage.clickMainActionButtonWithOption("Link to Current Alert");
    }

    @Then("^I assert that Alert with remembered id is present on Card Details Page$")
    public void iAssertThatAlertWithRememberedIdIsPresentOnCardDetailsPage() {
        cardDetailsPage = CardDetailsPage.initCardDetailsPage();
        assertThat(cardDetailsPage.isRememberedAlertIdPresent()).isTrue();
    }

    @When("^I link Card to current Alert on Card Details Page \\(Mass Action\\)$")
    public void iLinkCardToCurrentAlertOnCardDetailsPageMassAction() {
        cardDetailsPage = CardDetailsPage.initCardDetailsPage();
        cardDetailsPage.clickLinkCardToCurrentAlertIcon();
    }

    @When("^I search all Transactions on Transactions Page$")
    public void iSearchAllTransactionsOnTransactionsPage() {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.fillSearchCardholderNameField("%T%");
        transactionsPage.clickSearch();
    }

    @When("^I select first available Transactions checkbox on Transactions Page$")
    public void iSelectFirstAvailableTransactionsCheckboxOnTransactionsPage() {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.selectFirstCheckbox();
    }

    @When("^I get first available Transactions Id on Transactions Page$")
    public void iGetFirstAvailableTransactionsIdOnTransactionsPage() {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.getFirstAvailableTransactionId();
    }

    @When("^I link Transaction to new Alert on Transactions Page \\(mass action\\)$")
    public void iLinkTransactionToNewAlertOnTransactionsPageMassAction() {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.clickLinkAccountToNewAlertIcon();
        transactionsPage.fillRequiredToCreateNewAlertFields();
    }

    @When("^I navigate to \"(.*)\" tab on Transaction Details Page$")
    public void iNavigateToTabOnTransactionDetailsPage(String tab) {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.navigateToTab(tab);
    }

    @Then("^I assert that remembered alert description is present on Transaction Details Page$")
    public void iAssertThatRememberedAlertDescriptionIsPresentOnTransactionDetailsPage() {
        transactionsPage = TransactionsPage.initTransactionsPage();
        assertThat(transactionsPage.isRememberedAlertDescriptionPresent()).isTrue();
    }

    @When("^I select the first available Transaction on Transactions Page$")
    public void iSelectTheFirstAvailableTransactionOnTransactionsPage() {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.selectFirstAvailableTransaction();
    }

    @When("^I link Transaction To new Alert in Alerts tab on Transaction Details Page$")
    public void iLinkTransactionToNewAlertInAlertsTabOnTransactionDetailsPage() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        transactionDetailsPage.clickLinkTransactionToNewAlertButton();
        transactionDetailsPage.fillRequiredToCreateNewAlertFields();
    }

    @When("^I link Transaction to new Alert on Transaction Details Page$")
    public void iLinkTransactionToNewAlertOnTransactionDetailsPage() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        transactionDetailsPage.clickMainActionButtonWithOption("Link entity to new alert");
        transactionDetailsPage.fillRequiredToCreateNewAlertFields();
    }

    @When("^I link Transaction to current Alert on Transaction Details Page$")
    public void iLinkTransactionToCurrentAlertOnTransactionDetailsPage() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        transactionDetailsPage.clickMainActionButtonWithOption("Link to Current Alert");
    }

    @Then("^I assert that Alert with remembered id is present on Transaction Details Page$")
    public void iAssertThatAlertWithRememberedIdIsPresentOnTransactionDetailsPage() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        assertThat(transactionDetailsPage.isRememberedAlertIdPresent()).isTrue();
    }

    @When("^I link Transaction to current Alert on Transaction Details Page \\(Mass Action\\)$")
    public void iLinkTransactionToCurrentAlertOnTransactionDetailsPageMassAction() {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.clickLinkCardToCurrentAlertIcon();
    }

    @When("^I link Employee to new Alert on Employee Details Page$")
    public void iLinkEmployeeToNewAlertOnEmployeeDetailsPage() {
        employeeDetailsPage = EmployeeDetailsPage.initEmployeeDetailsPage();
        employeeDetailsPage.clickMainActionButtonWithOption("Link to New Alert");
        employeeDetailsPage.fillRequiredToCreateNewAlertFields();
    }

    @When("^I link Employee to current Alert on Employee Details Page$")
    public void iLinkEmployeeToCurrentAlertOnEmployeeDetailsPage() {
        employeeDetailsPage = EmployeeDetailsPage.initEmployeeDetailsPage();
        employeeDetailsPage.clickMainActionButtonWithOption("Link to Current Alert");
    }

    @When("^I link Associated Party to new Alert on Associated Party Details Page$")
    public void iLinkAssociatedPartyToNewAlertOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickMainActionButtonWithOption("Link to New Alert");
        associatedPartyDetailsPage.fillRequiredToCreateNewAlertFields();
    }

    @When("^I get Associated Party Name on Associated Party Details Page$")
    public void iGetAssociatedPartyNameOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.getAssociatedPartyName();
    }

    @When("^I link Associated Party to current Alert on Associated Party Details Page$")
    public void iLinkAssociatedPartyToCurrentAlertOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickMainActionButtonWithOption("Link to Current Alert");
    }

    @Then("^I assert that remembered alert description is present on Associated Party Details Page$")
    public void iAssertThatRememberedAlertDescriptionIsPresentOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedAlertDescriptionPresent()).isTrue();
    }

    @Then("^I assert that Alert with remembered id is present on Associated Party Details Page$")
    public void iAssertThatAlertWithRememberedIdIsPresentOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedAlertIdPresent()).isTrue();
    }

    @When("^I get first Associated Party Name on Associated Parties Page$")
    public void iGetFirstAssociatedPartyNameOnAssociatedPartiesPage() {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.getFirstAssociatedPartyName();
    }

    @When("^I select first Associated Party checkbox on Associated Parties Page$")
    public void iSelectFirstAssociatedPartyCheckboxOnAssociatedPartiesPage() {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.chooseFirstAssociatedPartyCheckbox();
    }

    @When("^I link Associated Party to current Alert on Associated Parties Page \\(Mass Action\\)$")
    public void iLinkAssociatedPartyToCurrentAlertOnAssociatedPartiesPageMassAction() {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.clickLinkAssociatedPartyToCurrentAlertIcon();
    }

    @When("^I link Associated Party to new Alert on Associated Parties Page \\(Mass Action\\)$")
    public void iLinkAssociatedPartyToNewAlertOnAssociatedPartiesPageMassAction() {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.clickLinkAssociatedPartyToNewAlertIcon();
        associatedPartiesPage.fillRequiredToCreateNewAlertFields();
    }

    @Then("^I assert that Case with remembered Name is present on Customer Details Page$")
    public void iAssertThatCaseWithRememberedNameIsPresentOnCustomerDetailsPage() throws InterruptedException {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isRememberedCaseNamePresent()).isTrue();
    }

    @When("^I select remembered Case on Customer Details Page$")
    public void iSelectRememberedCaseOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.selectRememberedCase();
    }

    @When("^I link Customer To new Case in Cases tab on Customer Details Page$")
    public void iLinkCustomerToNewCaseInCasesTabOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickLinkCustomerToNewCaseButton();
        customerDetailsPage.fillRequiredToCreateNewCaseFields();
        customerDetailsPage.clickContinue();
        customerDetailsPage.clickSave();
    }

    @When("^I link Customer To new Case on Customers Page \\(Mass Action\\)$")
    public void iLinkCustomerToNewCaseOnCustomersPageMassAction() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.clickLinkCustomerToNewCaseIcon();
        customersPage.fillRequiredToCreateNewCaseFields();
        customersPage.clickContinue();
        customersPage.clickSave();
    }

    @When("^I link Customer to new Case on Customer Details Page$")
    public void iLinkCustomerToNewCaseOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickMainActionButtonWithOption("Link to New Case");
        customerDetailsPage.fillRequiredToCreateNewCaseFields();
        customerDetailsPage.clickContinue();
        customerDetailsPage.clickSave();
    }

    @When("^I link Customer To current Case on Customers Page \\(Mass Action\\)$")
    public void iLinkCustomerToCurrentCaseOnCustomersPageMassAction() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.clickLinkCustomerToCurrentCaseIcon();
    }

    @When("^I link Customer to current Case on Customer Details Page$")
    public void iLinkCustomerToCurrentCaseOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickMainActionButtonWithOption("Link to Current Case");
    }

    @When("^I link Customer To existing Case on Customers Page \\(Mass Action\\)$")
    public void iLinkCustomerToExistingCaseOnCustomersPageMassAction() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.clickLinkCustomerToExistingCaseIcon();
        customersPage.findCaseById("%C%");
        customersPage.getFirstCaseName();
        customersPage.selectFirstCase();
    }

    @When("^I link Account To new Case in Summary tab on Account Details Page$")
    public void iLinkAccountToNewCaseInSummaryTabOnAccountDetailsPage() {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailPage.clickLinkAccountToNewCaseButton();
        accountDetailPage.fillRequiredToCreateNewCaseFields();
        accountDetailPage.clickContinue();
        accountDetailPage.clickSave();
    }

    @Then("^I assert that Case with remembered Name is present on Account Details Page$")
    public void iAssertThatCaseWithRememberedNameIsPresentOnAccountDetailsPage() throws InterruptedException {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        assertThat(accountDetailPage.isRememberedCaseNamePresent()).isTrue();
    }

    @When("^I link Account to new Case on Accounts Page \\(Mass Action\\)$")
    public void iLinkAccountToNewCaseOnAccountsPageMassAction() {
        accountsPage = AccountsPage.initAccountsPage();
        accountsPage.clickLinkAccountToNewCaseIcon();
        accountsPage.fillRequiredToCreateNewCaseFields();
        accountsPage.clickContinue();
        accountsPage.clickSave();
    }

    @When("^I link Account to new Case on Account Details Page$")
    public void iLinkAccountToNewCaseOnAccountDetailsPage() {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailPage.clickMainActionButtonWithOption("Link to New Case");
        accountDetailPage.fillRequiredToCreateNewCaseFields();
        accountDetailPage.clickContinue();
        accountDetailPage.clickSave();
    }

    @When("^I link Account to current Case on Accounts Page \\(Mass Action\\)$")
    public void iLinkAccountToCurrentCaseOnAccountsPageMassAction() {
        accountsPage = AccountsPage.initAccountsPage();
        accountsPage.clickLinkAccountToCurrentCaseIcon();
    }

    @When("^I link Account to current Case on Account Details Page$")
    public void iLinkAccountToCurrentCaseOnAccountDetailsPage() {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailPage.clickMainActionButtonWithOption("Link to Current Case");
    }

    @When("^I link Account to existing Case on Accounts Page \\(Mass Action\\)$")
    public void iLinkAccountToExistingCaseOnAccountsPageMassAction() {
        accountsPage = AccountsPage.initAccountsPage();
        accountsPage.clickLinkAccountToExistingCaseIcon();
        accountsPage.findCaseById("%C%");
        accountsPage.getFirstCaseId();
        accountsPage.selectFirstCase();
    }

    @When("^I link Account to existing Case on Account Details Page$")
    public void iLinkAccountToExistingCaseOnAccountDetailsPage() {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailPage.clickMainActionButtonWithOption("Link to Existing Case");
        accountDetailPage.findCaseById("%C%");
        accountDetailPage.getFirstCaseName();
        accountDetailPage.selectFirstCase();
    }

    @When("^I link Transaction To new Case in Cases tab on Transaction Details Page$")
    public void iLinkTransactionToNewCaseInCasesTabOnTransactionDetailsPage() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        transactionDetailsPage.clickLinkTransactionToNewCaseButton();
        transactionDetailsPage.fillRequiredToCreateNewCaseFields();
        transactionDetailsPage.clickContinue();
        transactionDetailsPage.clickSave();
    }

    @Then("^I assert that Case with remembered Name is present on Transaction Details Page$")
    public void iAssertThatCaseWithRememberedNameIsPresentOnTransactionDetailsPage() throws InterruptedException {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        assertThat(transactionDetailsPage.isRememberedCaseNamePresent()).isTrue();
    }

    @When("^I link Transaction to new Case on Transactions Page \\(Mass Action\\)$")
    public void iLinkTransactionToNewCaseOnTransactionsPageMassAction() {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.clickLinkTransactionToNewCaseIcon();
        transactionsPage.fillRequiredToCreateNewCaseFields();
        transactionsPage.clickContinue();
        transactionsPage.clickSave();
    }

    @When("^I link Transaction to new Case on Transaction Details Page$")
    public void iLinkTransactionToNewCaseOnTransactionDetailsPage() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        transactionDetailsPage.clickMainActionButtonWithOption("Link to New Case");
        transactionDetailsPage.fillRequiredToCreateNewCaseFields();
        transactionDetailsPage.clickContinue();
        transactionDetailsPage.clickSave();
    }

    @When("^I link Transaction to current Case on Transactions Page \\(Mass Action\\)$")
    public void iLinkTransactionToCurrentCaseOnTransactionsPageMassAction() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        transactionDetailsPage.clickLinkTransactionToCurrentCaseIcon();
    }

    @When("^I link Transaction to current Case on Transaction Details Page$")
    public void iLinkTransactionToCurrentCaseOnTransactionDetailsPage() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        transactionDetailsPage.clickMainActionButtonWithOption("Link to Current Case");
    }

    @When("^I link Transaction to existing Case on Transactions Page \\(Mass Action\\)$")
    public void iLinkTransactionToExistingCaseOnTransactionsPageMassAction() {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.clickLinkTransactionToExistingCaseIcon();
        transactionsPage.findCaseById("%C%");
        transactionsPage.getFirstCaseId();
        transactionsPage.selectFirstCase();
    }

    @When("^I link Transaction to existing Case on Transaction Details Page$")
    public void iLinkTransactionToExistingCaseOnTransactionDetailsPage() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        transactionDetailsPage.clickMainActionButtonWithOption("Link to Existing Case");
        transactionDetailsPage.findCaseById("%C%");
        transactionDetailsPage.getFirstCaseId();
        transactionDetailsPage.selectFirstCase();
    }

    @Then("^I assert that Case with remembered Name is present on Card Details Page$")
    public void iAssertThatCaseWithRememberedNameIsPresentOnCardDetailsPage() throws InterruptedException {
        cardDetailsPage = CardDetailsPage.initCardDetailsPage();
        assertThat(cardDetailsPage.isRememberedCaseNamePresent()).isTrue();
    }

    @When("^I link Card to new Case in Summary tab on Card Details Page$")
    public void iLinkCardToNewCaseInSummaryTabOnCardDetailsPage() {
        cardDetailsPage = CardDetailsPage.initCardDetailsPage();
        cardDetailsPage.clickLinkCardToCaseButton();
        cardDetailsPage.fillRequiredToCreateNewCaseFields();
        cardDetailsPage.clickContinue();
        cardDetailsPage.clickSave();
    }

    @When("^I link Card to new Case on Cards Page \\(Mass Action\\)$")
    public void iLinkCardToNewCaseOnCardsPageMassAction() {
        cardsPage = CardsPage.initCardsPage();
        cardsPage.clickLinkCardToNewCaseIcon();
        cardsPage.fillRequiredToCreateNewCaseFields();
        cardsPage.clickContinue();
        cardsPage.clickSave();
    }

    @When("^I link Card to existing Case on Cards Page \\(Mass Action\\)$")
    public void iLinkCardToExistingCaseOnCardsPageMassAction() {
        cardsPage = CardsPage.initCardsPage();
        cardsPage.clickLinkCardToExistingCaseIcon();
        cardsPage.findCaseById("%C%");
        cardsPage.getFirstCaseName();
        cardsPage.selectFirstCase();
    }

    @When("^I link Card to new Case on Card Details Page$")
    public void iLinkCardToNewCaseOnCardDetailsPage() {
        cardDetailsPage = CardDetailsPage.initCardDetailsPage();
        cardDetailsPage.clickMainActionButtonWithOption("Link to New Case");
        cardDetailsPage.fillRequiredToCreateNewCaseFields();
        cardDetailsPage.clickContinue();
        cardDetailsPage.clickSave();
    }

    @When("^I link Card to existing Case on Card Details Page$")
    public void iLinkCardToExistingCaseOnCardDetailsPage() {
        cardDetailsPage = CardDetailsPage.initCardDetailsPage();
        cardDetailsPage.clickMainActionButtonWithOption("Link to Existing Case");
        cardDetailsPage.findCaseById("%C%");
        cardDetailsPage.getFirstCaseName();
        cardDetailsPage.selectFirstCase();
    }

    @When("^I link Employee to new Case on Employee Details Page$")
    public void iLinkEmployeeToNewCaseOnEmployeeDetailsPage() {
        employeeDetailsPage = EmployeeDetailsPage.initEmployeeDetailsPage();
        employeeDetailsPage.clickMainActionButtonWithOption("Link to New Case");
        employeeDetailsPage.fillRequiredToCreateNewCaseFields();
        employeeDetailsPage.clickContinue();
        employeeDetailsPage.clickSave();
    }

    @When("^I link Employee to current Case on Employee Details Page$")
    public void iLinkEmployeeToCurrentCaseOnEmployeeDetailsPage() {
        employeeDetailsPage = EmployeeDetailsPage.initEmployeeDetailsPage();
        employeeDetailsPage.clickMainActionButtonWithOption("Link to Current Case");
    }

    @When("^I link Employee to existing Case on Employee Details Page$")
    public void iLinkEmployeeToExistingCaseOnEmployeeDetailsPage() {
        employeeDetailsPage = EmployeeDetailsPage.initEmployeeDetailsPage();
        employeeDetailsPage.clickMainActionButtonWithOption("Link to Existing Case");
        employeeDetailsPage.findCaseById("%C%");
        employeeDetailsPage.getFirstCaseName();
        employeeDetailsPage.selectFirstCase();
    }

    @When("^I link Associated Party to new Case in Case tab on Associated Party Details Page$")
    public void iLinkAssociatedPartyToNewCaseInCaseTabOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickLinkAssociatedPartyToNewCaseButton();
        associatedPartyDetailsPage.fillRequiredToCreateNewCaseFields();
        associatedPartyDetailsPage.clickContinue();
        associatedPartyDetailsPage.clickSave();
    }

    @Then("^I assert that Case is linked to Associated Party in Case tab on Associated Party Details Page$")
    public void iAssertThatCaseIsLinkedToAssociatedPartyInCaseTabOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedCaseNamePresent()).isTrue();
    }

    @When("^I select remembered Case on Associated Party Details Page$")
    public void iSelectRememberedCaseOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.selectRememberedCase();
    }

    @When("^I link Associated Party to new Case on Associated Parties Page \\(Mass Action\\)$")
    public void iLinkAssociatedPartyToNewCaseOnAssociatedPartiesPageMassAction() {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.clickLinkAssociatedPartyToNewCaseIcon();
        associatedPartiesPage.fillRequiredToCreateNewCaseFields();
        associatedPartiesPage.clickContinue();
        associatedPartiesPage.clickSave();
    }

    @When("^I link Associated Party to new Case on Associated Party Details Page$")
    public void iLinkAssociatedPartyToNewCaseOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickMainActionButtonWithOption("Link to New Case");
        associatedPartyDetailsPage.fillRequiredToCreateNewCaseFields();
        associatedPartyDetailsPage.clickContinue();
        associatedPartyDetailsPage.clickSave();
    }

    @When("^I link Associated Party to current Case on Associated Parties Page \\(Mass Action\\)$")
    public void iLinkAssociatedPartyToCurrentCaseOnAssociatedPartiesPageMassAction() {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.clickLinkAssociatedPartyToCurrentCaseIcon();
    }

    @When("^I link Associated Party to current Case on Associated Party Details Page$")
    public void iLinkAssociatedPartyToCurrentCaseOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickMainActionButtonWithOption("Link to Current Case");
    }

    @When("^I link Associated Party to existing Case on Associated Parties Page \\(Mass Action\\)$")
    public void iLinkAssociatedPartyToExistingCaseOnAssociatedPartiesPageMassAction() {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.clickLinkAssociatedPartyToExistingCaseIcon();
        associatedPartiesPage.findCaseById("%C%");
        associatedPartiesPage.getFirstCaseName();
        associatedPartiesPage.selectFirstCase();
    }

    @When("^I link Associated Party to existing Case on Associated Party Details Page$")
    public void iLinkAssociatedPartyToExistingCaseOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickMainActionButtonWithOption("Link to Existing Case");
        associatedPartyDetailsPage.findCaseById("%C%");
        associatedPartyDetailsPage.getFirstCaseName();
        associatedPartyDetailsPage.selectFirstCase();
    }

    @When("^I link another \"(.*)\" Customer if there is no customer linked on Customer Details Page$")
    public void iLinkAnotherCustomerIfThereIsNoCustomerLinkedOnCustomerDetailsPage(String customerType) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.linkAnotherCustomerIfThereIsNoCustomerLinked(customerType);
    }

    @Then("^I assert that there is one more Arrest Details Associated Information after copy on Customer Details Page$")
    public void iAssertThatThereIsOneMoreArrestDetailsAssociatedInformationAfterCopyOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isOneMoreArrestDetailsAssociatedInformation()).isTrue();
    }

    @When("^I link Associated Party if there is no Associated Party linked on Customer Details Page$")
    public void iLinkAssociatedPartyIfThereIsNoAssociatedPartyLinkedOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.linkAnotherAssociatedPartyIfThereIsNoAssociatedPartyLinked("%A%");
    }

    @When("^I add Associated Information about Arrest Details if there is no added on Associated Party Details Page$")
    public void iAddAssociatedInformationAboutArrestDetailsIfThereIsNoAddedOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.addAssociatedInformationAboutArrestDetailsIfThereIsNoAdded();
    }

    @When("^I add Associated Information about Arrest Details if there is no added on Customer Details Page$")
    public void iAddAssociatedInformationAboutArrestDetailsIfThereIsNoAddedOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.addAssociatedInformationAboutArrestDetailsIfThereIsNoAdded();
    }

    @When("^I count number of Arrest Details Associated Information on Associated Party Details Page$")
    public void iCountNumberOfArrestDetailsAssociatedInformationOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.countNumberOfArrestDetailsInformation();
    }

    @Then("^I assert that there is one more Arrest Details Associated Information after copy "
            + "on Associated Party Details Page$")
    public void iAssertThatThereIsOneMoreArrestDetailsAssociatedInformationAfterCopyOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isOneMoreArrestDetailsAssociatedInformation()).isTrue();
    }

    @When("^I make sure that transaction view is set to \"(.*)\" on Transactions Page$")
    public void iMakeSureThatTransactionViewIsSetToOnTransactionsPage(String view) {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.makeSureThatTransactionViewIsSetTo(view);
    }

    @When("^I attach document on Associated Party Details Page$")
    public void iAttachDocumentOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickAttachFileButton();
        associatedPartyDetailsPage.fillRequiredToAttachFileFields();
        associatedPartyDetailsPage.clickSave();
    }

    @Then("^I assert that remembered document is present on Associated Party Details Page$")
    public void iAssertThatRememberedDocumentIsPresentOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedDocumentPresent()).isTrue();
    }

    @When("^I attach document if there is no attachment added on Associated Party Details Page$")
    public void iAttachDocumentIfThereIsNoAttachmentAddedOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.attachDocumentIfThereIsNoAttachmentAdded();
    }

    @When("^I get first attached document name on Associated Party Details Page$")
    public void iGetFirstAttachedDocumentNameOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.getFirstAttachedDocumentName();
    }

    @When("^I delete first attached document using trash icon on Associated Party Details Page$")
    public void iDeleteFirstAttachedDocumentUsingTrashIconOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.deleteFirstAttachedDocumentUsingTrashIcon();
    }

    @Then("^I assert that remembered document is deleted on Associated Party Details Page$")
    public void iAssertThatRememberedDocumentIsDeletedOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedDocumentPresent()).isFalse();
    }

    @When("^I link another Customer to Associated Party on Associated Party Details Page$")
    public void iLinkAnotherCustomerToAssociatedPartyOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickLinkAnotherCustomerButton();
        associatedPartyDetailsPage.findCustomerById("%C%");
        associatedPartyDetailsPage.getFirstAvailableCustomerName();
        associatedPartyDetailsPage.selectFirstAvailableCustomer();
    }

    @Then("^I assert that remembered Customer is present on Associated Party Details Page$")
    public void iAssertThatRememberedCustomerIsPresentOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedCustomerPresent()).isTrue();
    }

    @Then("^I assert that remembered Customer is not present on Associated Party Details Page$")
    public void iAssertThatRememberedCustomerIsNotPresentOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedCustomerPresent()).isFalse();
    }

    @When("^I link Customer if there is no Customer linked on Associated Party Details Page$")
    public void iLinkCustomerIfThereIsNoCustomerLinkedOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.linkCustomerIfThereIsNoCustomerLinked("%C%");
    }

    @When("^I get first Customer name on Associated Party Details Page$")
    public void iGetFirstCustomerNameOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.getFirstCustomerName();
    }

    @When("^I remove first link in Subjects tab on Associated Party Details Page$")
    public void iRemoveFirstLinkInSubjectsTabOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.removeFirstLinkLinkInSubjectsTab();
    }

    @When("^I change first relationship type in Subject \"(.*)\" tab on Associated Party Details Page$")
    public void iChangeFirstRelationshipTypeInSubjectTabOnAssociatedPartyDetailsPage(String tab) {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickOnFirstRelatedAsIconInSubjectCustomersTab(tab);
        associatedPartyDetailsPage.changeCustomerRelationshipType();
        associatedPartyDetailsPage.clickSaveRelationshipStatusButton();
    }

    @Then("^I assert that first relationship type in Subjects tab is changed on Associated Party Details Page$")
    public void iAssertThatFirstRelationshipTypeInSubjectsTabIsChangedOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isFirstRelationshipTypeInSubjectsTabIsChanged()).isTrue();
    }

    @When("^I link another Associated Party to Associated Party on Associated Party Details Page$")
    public void iLinkAnotherAssociatedPartyToAssociatedPartyOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickLinkAnotherAssociatedPartyButton();
        associatedPartyDetailsPage.findAssociatedPartyByName("%A%");
        associatedPartyDetailsPage.getFirstAvailableToSelectAssociatedPartyName();
        associatedPartyDetailsPage.selectFirstAvailableAssociatedParty();
    }

    @When("^I link manual Associated Party to Associated Party on Associated Party Details Page$")
    public void iLinkManualAssociatedPartyToAssociatedPartyOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickLinkAnotherAssociatedPartyButton();
        associatedPartyDetailsPage.findAssociatedPartyByName("%A%");
        associatedPartyDetailsPage.openSupplementaryAttributesSection();
        associatedPartyDetailsPage.findAssociatedPartyBySource("Manual");
        associatedPartyDetailsPage.getFirstAvailableToSelectAssociatedPartyName();
        associatedPartyDetailsPage.selectFirstAvailableAssociatedParty();
    }

    @Then("^I assert that remembered Associated Party is present on Associated Party Details Page$")
    public void iAssertThatRememberedAssociatedPartyIsPresentOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedAssociatedPartyPresent()).isTrue();
    }

    @Then("^I assert that remembered Associated Party is not present on Associated Party Details Page$")
    public void iAssertThatRememberedAssociatedPartyIsNotPresentOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedAssociatedPartyPresent()).isFalse();
    }

    @When("^I link Associated Party if there is no Associated Party linked on Associated Party Details Page$")
    public void iLinkAssociatedPartyIfThereIsNoAssociatedPartyLinkedOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.linkAssociatedPartyIfThereIsNoAssociatedPartyLinked("%A%");
    }

    @When("^I get first Associated Party name on Associated Party Details Page$")
    public void iGetFirstAssociatedPartyNameOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.getFirstAssociatedPartyName();
    }

    @When("^I update CDD Rick factor on Associated Party Details Page$")
    public void iUpdateCddRickFactorOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.updateCddRickFactor();
        associatedPartyDetailsPage.clickSaveCddRisk();
    }

    @Then("^I assert that remembered CDD Risk factor is present on Associated Party Details Page$")
    public void iAssertThatRememberedCddRiskFactorIsPresentOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedCddRiskFactorIsPresent()).isTrue();
    }

    @When("^I update PEP factor on Associated Party Details Page$")
    public void iUpdatePepFactorOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickEditPepButton();
        associatedPartyDetailsPage.updatePepFactor();
        associatedPartyDetailsPage.clickSavePep();
    }

    @Then("^I assert that remembered PEP factor is present on Associated Party Details Page$")
    public void iAssertThatRememberedPepFactorIsPresentOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedPepFactorIsPresent()).isTrue();
    }

    @When("^I make sure that PEP factor is set to Yes on Associated Party Details Page$")
    public void iMakeSureThatPepFactorIsSetToYesOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.makeSureThatPEPFactorIsSetToYes();
    }

    @When("^I update PEP Type factor on Associated Party Details Page$")
    public void iUpdatePepTypeFactorOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickEditPepTypeButton();
        associatedPartyDetailsPage.updatePepTypeFactor();
        associatedPartyDetailsPage.clickSavePep();
    }

    @Then("^I assert that remembered PEP Type factor is present on Associated Party Details Page$")
    public void iAssertThatRememberedPepTypeFactorIsPresentOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedPepTypeFactorPresent()).isTrue();
    }

    @When("^I update Sanctioned factor on Associated Party Details Page$")
    public void iUpdateSanctionedFactorOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickEditSanctionedButton();
        associatedPartyDetailsPage.updateSanctionedFactor();
        associatedPartyDetailsPage.clickSaveSanction();
    }

    @Then("^I assert that remembered Sanctioned factor is present on Associated Party Details Page$")
    public void iAssertThatRememberedSanctionedFactorIsPresentOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedSanctionedFactorPresent()).isTrue();
    }

    @When("^I update On Other Watch List factor on Associated Party Details Page$")
    public void iUpdateOnOtherWatchListFactorOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickEditOnOtherWatchListButton();
        associatedPartyDetailsPage.updateOnOtherWatchListFactor();
        associatedPartyDetailsPage.clickSaveOnOtherWatchList();
    }

    @Then("^I assert that remembered On Other Watch List factor is present on Associated Party Details Page$")
    public void iAssertThatRememberedOnOtherWatchListFactorIsPresentOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedOnOtherWatchListFactorPresent()).isTrue();
    }

    @When("^I search Associated Party from \"(.*)\" source and category \"(.*)\" on Associated Parties Page$")
    public void iSearchAssociatedPartyFromSourceAndCategoryOnAssociatedPartiesPage(String source, String category) {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.fillSearchAssociatedPartyNameField("%C%");
        associatedPartiesPage.openSupplementaryAttributesSection();
        associatedPartiesPage.fillSourceAssociatedPartyField(source);
        associatedPartiesPage.selectCategory(category);
        associatedPartiesPage.clickSearch();
    }

    @When("^I update RCA factor on Associated Party Details Page$")
    public void iUpdateRcaFactorOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickEditRcaButton();
        associatedPartyDetailsPage.updateRcaFactor();
        associatedPartyDetailsPage.clickSaveRca();
    }

    @Then("^I assert that remembered RCA factor is present on Associated Party Details Page$")
    public void iAssertThatRememberedRcaFactorIsPresentOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isRememberedRcaFactorPresent()).isTrue();
    }

    @When("^I make sure there are no linked Cases on Associated Party Details Page$")
    public void iMakeSureThereAreNoLinkedCasesOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.makeSureThereAreNoLinkedCases();
    }

    @When("^I make sure there are no linked Alerts on Associated Party Details Page$")
    public void iMakeSureThereAreNoLinkedAlertsOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.makeSureThereAreNoLinkedAlerts();
    }

    @When("^I make sure there are no linked Customers in Subjects tab on Associated Party Details Page$")
    public void iMakeSureThereAreNoLinkedCustomersInSubjectsTabOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.makeSureThereAreNoLinkedCustomers();
    }

    @When("^I make sure there are no linked Associated Party in Subjects tab on Associated Party Details Page$")
    public void iMakeSureThereAreNoLinkedAssociatedPartyInSubjectsTabOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.makeSureThereAreNoLinkedAssociatedParty();
    }

    @When("^I delete Associated Party on Associated Party Details Page$")
    public void iDeleteAssociatedPartyOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.deleteAssociatedParty();
    }

    @When("^I search remembered Associated Party on Associated Parties Page$")
    public void iSearchRememberedAssociatedPartyOnAssociatedPartiesPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickClear();
        associatedPartyDetailsPage.fillSearchAssociatedPartyNameFieldWithRememberedValue();
        associatedPartyDetailsPage.clickSearch();
    }

    @Then("^I assert that remembered Associated Party is not present on Associated Parties Page$")
    public void iAssertThatRememberedAssociatedPartyIsNotPresentOnAssociatedPartiesPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartiesPage.isRememberedAssociatedPartyPresent()).isFalse();
    }

    @When("^I am providing and submitting a search criteria on Customers Page:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnCustomersPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCustomersList(list);
        customersPage = CustomersPage.initCustomersPage();
        customersPage.maximiseSupplementaryAttributesSection();
        customersPage.fillAllCustomerFields(simpleSupport.getCustomers(), list);
        customersPage.clickSearch();
    }

    @When("^I click Change Risk button on Customer Details Page$")
    public void iClickChangeRiskButtonOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickChangeRiskButton();
    }

    @When("^I set CDD Risk value to \"(.*)\" on Customer Details Page$")
    public void iSetCddRiskValueToOnCustomerDetailsPage(String cddRiskLevel) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.setCddRiskValueTo(cddRiskLevel);
        customerDetailsPage.fillCommentField();
        customerDetailsPage.clickSave();
    }

    @Then("^I assert that success label is present on Customer Details Page$")
    public void iAssertThatSuccessLabelIsPresentOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isWorkflowActionCompletedLabelPresent()).isTrue();
    }

    @Then("^I assert that current CDD Risk level is \"(.*)\" on Customer Details Page$")
    public void iAssertThatCurrentCddRiskLevelIsOnCustomerDetailsPage(String cddRiskLevel) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isCddRiskLevelPresent(cddRiskLevel)).isTrue();
    }

    @Then("^I assert that FI Questionnaire Page is displayed correctly on Customer Details Page$")
    public void iAssertThatFiQuestionnairePageIsDisplayedCorrectlyOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isFIQuestionnairePageDisplayedCorrectly()).isTrue();
    }

    @Then("^I assert that information about Legal Proceedings is not present on Customer Details Page$")
    public void iAssertThatInformationAboutLegalProceedingsIsNotPresentOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isInformationAboutLegalProceedingsPresent()).isFalse();
    }

    @Then("^I assert that \"(.*)\" tab is not present on Customer Details Page$")
    public void iAssertThatTabIsNotPresentOnCustomerDetailsPage(String tabName) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isTabPresent(tabName)).isFalse();
    }

    @When("^I am providing and submitting a search criteria on Transactions Page:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnTransactionsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setTransactions(list);
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.maximiseOtherTransactionAttributesSection();
        transactionsPage.fillAllTransactionFields(simpleSupport.getTransactions(), list);
        transactionsPage.clickSearch();
    }

    @When("^I select the first available alert on Transaction Details Page$")
    public void iSelectTheFirstAvailableAlertOnTransactionDetailsPage() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        transactionDetailsPage.selectFirstAvailableAlert();
    }

    @When("^I am providing and submitting a search criteria on Accounts Page:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnAccountsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAccounts(list);
        accountsPage = AccountsPage.initAccountsPage();
        accountsPage.maximiseOtherAccountAttributesSection();
        accountsPage.fillAllAccountFields(simpleSupport.getAccounts(), list);
        accountsPage.clickSearch();
    }

    @Then("^I assert that CDD Risk information is not present on Customer Details Page$")
    public void iAssertThatCddRiskInformationIsNotPresentOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isCddRiskInformationPresent()).isFalse();
    }

    @Then("^I assert that Score Contributions tab is displayed correctly on Customer Details Page$")
    public void iAssertThatScoreContributionsTabIsDisplayedCorrectlyOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isScoreContributionsTabIsDisplayedCorrectly()).isTrue();
    }

    @When("^I make sure that the sort is Risk Source ascending on Customers Page$")
    public void iMakeSureThatTheSortIsRiskSourceAscendingOnCustomersPage() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.makeSureThatTheSortIsRiskSourceAscending();
    }

    @When("^I click view full details on Customer Details Page$")
    public void iClickViewFullDetailsOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickViewFullDetailsButton();
    }

    @When("^I make sure that the sort is ascending by name in CDD Risk tab on Customer Details Page$")
    public void iMakeSureThatTheSortIsAscendingByNameInCDDRiskTabOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.makeSureThatTheSortIsAscendingByName();
    }

    @When("I search remembered Alert ID using subsearcher on Customer Details Page")
    public void iSearchRememberedAlertIdUsingSubsearcherOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.searchRememberedAlertIdUsingSubsearcher();
    }

    @When("I search remembered Alert description using subsearcher on Transaction Details Page")
    public void iSearchRememberedAlertDescriptionUsingSubsearcherOnTransactionDetailsPage() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        transactionDetailsPage.searchRememberedAlertDescriptionUsingSubsearcher();
    }

    @When("I search remembered Customer ID using subsearcher on Customer Details Page")
    public void iSearchRememberedCustomerIdUsingSubsearcherOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.searchRememberedCustomerIdUsingSubsearcher();
    }

    @When("I search remembered Associated Party Name using subsearcher on Customer Details Page")
    public void iSearchRememberedAssociatedPartyNameUsingSubsearcherOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.searchRememberedAssociatedPartyNameUsingSubsearcher();
    }

    @When("I search remembered Associated Party Name using subsearcher on Associated Party Details Page")
    public void iSearchRememberedAssociatedPartyNameUsingSubsearcherOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.searchRememberedAssociatedPartyNameUsingSubsearcher();
    }

    @When("I navigate to the {string} page of the search results if it is possible on Associated Party Details Page")
    public void iNavigateToThePageOfTheSearchResultsIfItIsPossibleOnAssociatedPartyDetailsPage(String pageNumber) {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.navigateToThePageOfTheSearchResultsIfItIsPossible(pageNumber);
    }

    @When("I search remembered Alert description using subsearcher on Account Details Page")
    public void iSearchRememberedAlertDescriptionUsingSubsearcherOnAccountDetailsPage() {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailPage.searchRememberedAlertDescriptionUsingSubsearcher();
    }

    @When("I search remembered Alert ID using subsearcher on Account Details Page")
    public void iSearchRememberedAlertIdUsingSubsearcherOnAccountDetailsPage() {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailPage.searchRememberedAlertIdUsingSubsearcher();
    }

    @When("I am searching for all alerts on Associated Party Details Page")
    public void iAmSearchingForAllAlertsOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.searchForAllAlerts("%A%");
    }

    @When("I am searching for remembered alert on Associated Party Details Page")
    public void iAmSearchingForRememberedAlertOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.searchForRememberedAlert();
    }

    @When("I am searching for remembered alert on Account Details Page")
    public void iAmSearchingForRememberedAlertOnAccountDetailsPage() {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailPage.searchForRememberedAlert();
    }

    @When("I search remembered Alert ID using subsearcher on Transaction Details Page")
    public void iSearchRememberedAlertIDUsingSubsearcherOnTransactionDetailsPage() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        transactionDetailsPage.searchRememberedAlertIDUsingSubsearcher();
    }

    @When("I search remembered Case Name using subsearcher on Customer Details Page")
    public void iSearchRememberedCaseNameUsingSubsearcherOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.searchRememberedCaseNameUsingSubsearcher();
    }

    @When("I get Case Name on Case Details Page")
    public void iGetCaseNameOnCaseDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.getCaseName();
    }

    @When("I search remembered Case Name using subsearcher on Transaction Details Page")
    public void iSearchRememberedCaseNameUsingSubsearcherOnTransactionDetailsPage() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        transactionDetailsPage.searchRememberedCaseNameUsingSubsearcher();
    }

    @When("I search remembered Case ID using subsearcher on Transaction Details Page")
    public void iSearchRememberedCaseIdUsingSubsearcherOnTransactionDetailsPage() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        transactionDetailsPage.searchRememberedCaseIdUsingSubsearcher();
    }

    @Then("I assert that Case with remembered ID is present on Transaction Details Page")
    public void iAssertThatCaseWithRememberedIDIsPresentOnTransactionDetailsPage() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        assertThat(transactionDetailsPage.isRememberedCaseIdPresent()).isTrue();
    }

    @When("I select the first not locked Associated Party on Associated Parties Page")
    public void iSelectTheFirstNotLockedAssociatedPartyOnAssociatedPartiesPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.selectTheFirstNotLockedAssociatedParty();
    }

    @When("I select the first not locked Customer on Customers Page")
    public void iSelectTheFirstNotLockedCustomerOnCustomersPage() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.selectTheFirstNotLockedCustomer();
    }

    @When("I select first not locked Customer checkbox and link Customer To new Alert on Customers Page "
            + "\\(Mass Action)")
    public void iSelectFirstNotLockedCustomerCheckboxAndLinkCustomerToNewAlertOnCustomersPageMassAction() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.selectFirstNotLockedCustomerCheckboxAndLinkCustomerToNewAlertMassAction();

    }

    @When("I access first not locked Customer on Customers Page")
    public void iAccessFirstNotLockedCustomerOnCustomersPage() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.accessFirstNotLockedCustomer();
    }

    @When("I count how many {string} records are displaying on Customer Details Page")
    public void iCountHowManyRecordsAreDisplayingOnCustomerDetailsPage(String entity) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.countDisplayingRecords(entity);
    }

    @Then("I assert that one {string} record is removed on Customer Details Page")
    public void iAssertThatOneRecordIsRemovedOnCustomerDetailsPage(String entity) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isNumberOfRecordsDecreasedByOne(entity)).isTrue();
    }

    @Then("I assert that one {string} record is removed on Associated Party Details Page")
    public void iAssertThatOneRecordIsRemovedOnAssociatedPartyDetailsPage(String entity) {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        assertThat(associatedPartyDetailsPage.isNumberOfRecordsDecreasedByOne(entity)).isTrue();
    }

    @When("I count how many {string} records are displaying on Associated Party Details Page")
    public void iCountHowManyRecordsAreDisplayingOnAssociatedPartyDetailsPage(String entity) {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.countDisplayingRecords(entity);
    }
}