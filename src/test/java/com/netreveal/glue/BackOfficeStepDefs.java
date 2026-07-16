package com.netreveal.glue;

import com.netreveal.enums.RiskScore;
import com.netreveal.pages.menuItems.backOffice.AccountsPage;
import com.netreveal.pages.menuItems.backOffice.CardsPage;
import com.netreveal.pages.menuItems.backOffice.TransactionsPage;
import com.netreveal.pages.menuItems.backOffice.subjects.AssociatedPartiesPage;
import com.netreveal.pages.menuItems.backOffice.subjects.CustomersPage;
import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.other.*;
import com.netreveal.support.ScenarioDataContainer;
import com.util.DateUtil;
import com.util.DownloadHelper;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.testng.Assert;
import org.testng.asserts.SoftAssert;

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
    private CaseDetailsPage caseDetailsPage;
    private CustomerDetailsPage customerDetailsPage;
    private CustomersPage customersPage;
    private EmployeeDetailsPage employeeDetailsPage;
    private TransactionDetailsPage transactionDetailsPage;
    private TransactionsPage transactionsPage;
    private CommonNetRevealPage commonNetRevealPage;

    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    @When("^I am searching for all customers on Customers Page$")
    public void iAmSearchingForAllCustomersOnCustomersPage() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.findCustomerById("%C%");
    }

    @When("^I am searching for all customers with type \"(.*)\" and category \"(.*)\"$")
    public void iAmSearchingForAllCustomersWithTypeAndCategory(String customerType, String customerCategory) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.findCustomerByIdAndType("%C%", customerType, customerCategory);
    }

    @When("^I am searching for all customers with type \"(.*)\"$")
    public void iAmSearchingForAllCustomersWithType(String customerType) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.findCustomerByIdAndType("%C%", customerType);
    }

    @When("^I am searching for all customer with type \"(.*)\"$")
    public void iAmSearchingForAllCustomerWithType(String customerType) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.findCustomerByNameAndType("%S%", customerType);
    }

    @When("^I am searching for all customers with ctype \"(.*)\" and ptype \"(.*)\" and category \"(.*)\"$")
    public void iAmSearchingForAllCustomersWithCTypeAndPTypeAndCategory(String customerType, String partnerType,
                                                                        String customerCategory) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.findCustomerByIdAndPartnerTypeAndCategory("%C%", customerType, partnerType,
                customerCategory);
    }

    @When("^I am searching for all customers with type \"(.*)\" and type \"(.*)\" and unit \"(.*)\"$")
    public void iAmSearchingForAllCustomersWithTypeAndTypeAndUnit(String customerType, String partnerType,
                                                                  String organizationUnit) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.findCustomerByIdAndTypeAndUnit("%C%", customerType, partnerType, organizationUnit);
    }

    @When("^I am searching for all customers with partner type \"(.*)\"$")
    public void iAmSearchingForAllCustomersWithPartnerType(String partnerType) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.findCustomerByPartnerType("%C%", partnerType);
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

    @When("I submit customer for rescore with {string} reason on Customer Details Page")
    public void iSubmitCustomerForRescoreWithReasonOnCustomerDetailsPage(String reason) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.rescoreCustomerCddRiskWithReason(reason);
        customerDetailsPage.waitForActionSuccess();
    }

    @When("I adjust the CDD Risk level for Customer with {string} reason on Customer Details Page")
    public void iAdjustTheCddRiskLevelForCustomerWithReasonOnCustomerDetailsPage(String reason) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.adjustCustomerCddRiskWithReasonForVisa(reason);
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
        assertThat(customerDetailsPage.isWorkflowActionCompletedLabelPresent()).isTrue();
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

    @When("^I filter linked Customers with remembered Customer ID on Customer Details Page$")
    public void iFilterLinkedCustomersWithRememberedCustomerIdOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.filterForRememberedLinkedCustomerId();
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
        cardsPage.fillSearchCardholderNameField("%A%");
        cardsPage.clickSearch();
    }

    @When("^I select first available Card checkbox on Cards Page$")
    public void iSelectFirstAvailableCardCheckboxOnCardsPage() {
        cardsPage = CardsPage.initCardsPage();
        cardsPage.selectFirstCheckbox();
    }

    @When("^I link Card to existing Case on Cards Page \\(mass action\\)$")
    public void iLinkCardToExistingCaseOnCardsPage() {
        cardsPage = CardsPage.initCardsPage();
        cardsPage.clickLinkCardToExistingCaseMassActionButton();
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.findCaseById("%0%");
        caseDetailsPage.selectFirstCase();
    }

    @When("I unlink all listed entities from Case on Case Details Page")
    public void iUnlinkAllListedEntitiesFromCaseOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickAllUnlinkIcons();
    }

    @Then("I assert that no entity is linked to case on the current entity view on Case Details Page")
    public void iAssertThatNoEntityIsLinkedToCaseOnTheCurrentEntityViewOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isAnyUnlinkIconVisible()).isFalse();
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
    public void iNavigateToTabOnAssociatedPartyDetailsPage(String tab) throws InterruptedException {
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

    @When("^I update Associated Information about Occupation Details and remember it on Associated Party Details Page$")
    public void iUpdateAssociatedInformationAboutOccupationDetailsAndRememberItOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.updateOccupationField();
        associatedPartyDetailsPage.clickSaveAssociatedPartyInformationButton();
        associatedPartyDetailsPage.clickBackButton();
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

    @Then("^I assert that remembered Associated Party Occupation is changed on Case Details Page$")
    public void iAssertThatRememberedAssociatedPartyOccupationIsChangedOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCorrectAssociatedPartyOccupationPresent()).isTrue();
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

    @When("^I get and store first Customer Id on Customers Page$")
    public void iGetAndStoreFirstCustomerIdOnCustomersPage() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.getFirstAvailableCustomerId();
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
    public void iAssertThatRememberedAlertDescriptionIsPresentOnCustomerDetailsPage() {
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

    @When("^I select (\\d+) available Customer checkboxes on Customers Page for current alert link$")
    public void iSelectAvailableCustomerCheckboxesOnCustomersPageForCurrentAlertLink(int customerCount) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.selectAvailableCustomerCheckboxesAndRememberDetails(customerCount);
    }

    @When("^I select (\\d+) available Customer checkboxes on Customers Page for current case link$")
    public void iSelectAvailableCustomerCheckboxesOnCustomersPageForCurrentCaseLink(int customerCount) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.selectAvailableCustomerCheckboxesAndRememberDetails(customerCount);
    }

    @When("^I link selected Customers to current Alert on Customers Page mass action$")
    public void iLinkSelectedCustomersToCurrentAlertOnCustomersPageMassAction() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.clickLinkCustomerToCurrentAlertIcon();
    }

    @When("^I link selected Customers to current Case on Customers Page mass action$")
    public void iLinkSelectedCustomersToCurrentCaseOnCustomersPageMassAction() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.clickLinkCustomerToCurrentCaseIcon();
    }

    @When("^I get first Account Id on Accounts Page$")
    public void iGetFirstAccountIdOnAccountsPage() {
        accountsPage = AccountsPage.initAccountsPage();
        accountsPage.getFirstAccountId();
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
        accountDetailPage.clickMainActionButtonWithOption("Link entity to new alert");
        accountDetailPage.fillRequiredToCreateNewAlertFields();
    }

    @When("^I link Account to current Alert on Account Details Page$")
    public void iLinkAccountToCurrentAlertOnAccountDetailsPage() {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailPage.clickMainActionButtonWithOption("Link entity to current alert");
    }

    @Then("^I assert that Alert with remembered id is present on Account Details Page$")
    public void iAssertThatAlertWithRememberedIdIsPresentOnAccountDetailsPage() {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailPage.expandAlertsSearchSection();
        accountDetailPage.clickClearButtonToClearSearchCriteria();
        accountDetailPage.searchRememberedAlertIdOnAccountDetails();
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
        cardDetailsPage.clickMainActionButtonWithOption("Link entity to new alert");
        cardDetailsPage.fillRequiredToCreateNewAlertFields();
    }

    @When("^I link Account to current Alert on Card Details Page$")
    public void iLinkAccountToCurrentAlertOnCardDetailsPage() {
        cardDetailsPage = CardDetailsPage.initCardDetailsPage();
        cardDetailsPage.clickMainActionButtonWithOption("Link entity to current alert");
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

    @When("^I select (.*) available Transactions checkboxes on Transactions Page for current alert link$")
    public void iSelectAvailableTransactionsCheckboxesOnTransactionsPageForCurrentAlertLink(String transactionCount) {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.selectAvailableTransactionCheckboxesAndRememberIds(Integer.parseInt(transactionCount));
    }

    @When("^I select (.*) available Transactions checkboxes on Transactions Page for current case link$")
    public void iSelectAvailableTransactionsCheckboxesOnTransactionsPageForCurrentCaseLink(String transactionCount) {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.selectAvailableTransactionCheckboxesAndRememberIds(Integer.parseInt(transactionCount));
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
        transactionDetailsPage.clickMainActionButtonWithOption("Link entity to current alert");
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

    @When("^I link selected Transactions to current Alert on Transactions Page mass action$")
    public void iLinkSelectedTransactionsToCurrentAlertOnTransactionsPageMassAction() {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.clickLinkCardToCurrentAlertIcon();
    }

    @When("^I link selected Transactions to current Case on Transactions Page mass action$")
    public void iLinkSelectedTransactionsToCurrentCaseOnTransactionsPageMassAction() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        transactionDetailsPage.clickLinkTransactionToCurrentCaseIcon();
    }

    @When("^I link Employee to new Alert on Employee Details Page$")
    public void iLinkEmployeeToNewAlertOnEmployeeDetailsPage() {
        employeeDetailsPage = EmployeeDetailsPage.initEmployeeDetailsPage();
        employeeDetailsPage.clickMainActionButtonWithOption("Link entity to new alert");
        employeeDetailsPage.fillRequiredToCreateNewAlertFields();
    }

    @When("^I link Employee to current Alert on Employee Details Page$")
    public void iLinkEmployeeToCurrentAlertOnEmployeeDetailsPage() {
        employeeDetailsPage = EmployeeDetailsPage.initEmployeeDetailsPage();
        employeeDetailsPage.clickMainActionButtonWithOption("Link entity to current alert");
    }

    @When("^I link Associated Party to new Alert on Associated Party Details Page$")
    public void iLinkAssociatedPartyToNewAlertOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickMainActionButtonWithOption("Link entity to new alert");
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
        associatedPartyDetailsPage.clickMainActionButtonWithOption("Link entity to current alert");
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

    @Then("^I assert that Case Details with remembered Name is present on Customer Details Page$")
    public void iAssertThatCaseDetailsWithRememberedNameIsPresentOnCustomerDetailsPage() throws InterruptedException {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isRememberedCaseNameDetailsPresent()).isTrue();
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
    }

    @When("I link Customer To new {string} Case on Customers Page - Mass Action")
    public void iLinkCustomerToNewCaseOnCustomersPageMassAction(String caseType) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.clickLinkCustomerToNewCaseIcon();
        customersPage.fillRequiredToCreateNewCaseFields(caseType);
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
        customersPage.getSecondCaseName();
    }

    @When("^I link Customer to remembered Existing Case on Customers Page \\(Mass Action\\)$")
    public void iLinkCustomerToRememberedExistingCaseOnCustomersPageMassAction() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.clickLinkCustomerToExistingCaseIcon();
        customersPage.findCaseById(scenarioDataContainer.getValue("caseId"));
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
        accountDetailPage.clickMainActionButtonWithOption("Link entity to new case");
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
        accountDetailPage.clickMainActionButtonWithOption("Link entity to current case");
    }

    @When("^I link Account to existing Case on Accounts Page \\(Mass Action\\)$")
    public void iLinkAccountToExistingCaseOnAccountsPageMassAction() {
        accountsPage = AccountsPage.initAccountsPage();
        accountsPage.clickLinkAccountToExistingCaseIcon();
        accountsPage.findCaseById("%0%");
        accountsPage.getFirstCaseName();
        accountsPage.selectFirstCase();
    }

    @When("^I link Account to existing Case on Account Details Page$")
    public void iLinkAccountToExistingCaseOnAccountDetailsPage() {
        accountDetailPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailPage.clickMainActionButtonWithOption("Link entity to existing case");
        accountDetailPage.findCaseById("%0%");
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
        transactionDetailsPage.clickMainActionButtonWithOption("Link entity to new case");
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
        transactionDetailsPage.clickMainActionButtonWithOption("Link entity to current case");
    }

    @When("^I link Transaction to existing Case on Transactions Page \\(Mass Action\\)$")
    public void iLinkTransactionToExistingCaseOnTransactionsPageMassAction() {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.clickLinkTransactionToExistingCaseIcon();
        transactionsPage.findCaseById("%0%");
        transactionsPage.getFirstCaseName();
        transactionsPage.selectFirstCase();
    }

    @When("^I link Transaction to existing Case on Transaction Details Page$")
    public void iLinkTransactionToExistingCaseOnTransactionDetailsPage() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        transactionDetailsPage.clickMainActionButtonWithOption("Link entity to existing case");
        transactionDetailsPage.findCaseById("%C%");
        transactionDetailsPage.getFirstCaseName();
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

    @When("^I link Card to new Case on Card Details Page$")
    public void iLinkCardToNewCaseOnCardDetailsPage() {
        cardDetailsPage = CardDetailsPage.initCardDetailsPage();
        cardDetailsPage.clickMainActionButtonWithOption("Link entity to new case");
        cardDetailsPage.fillRequiredToCreateNewCaseFields();
        cardDetailsPage.clickContinue();
        cardDetailsPage.clickSave();
    }

    @When("^I link Card to existing Case on Card Details Page$")
    public void iLinkCardToExistingCaseOnCardDetailsPage() {
        cardDetailsPage = CardDetailsPage.initCardDetailsPage();
        cardDetailsPage.clickMainActionButtonWithOption("Link entity to existing case");
        cardDetailsPage.findCaseById("%C%");
        cardDetailsPage.getFirstCaseName();
        cardDetailsPage.selectFirstCase();
    }

    @When("^I link Employee to new Case on Employee Details Page$")
    public void iLinkEmployeeToNewCaseOnEmployeeDetailsPage() {
        employeeDetailsPage = EmployeeDetailsPage.initEmployeeDetailsPage();
        employeeDetailsPage.clickMainActionButtonWithOption("Link entity to new case");
        employeeDetailsPage.fillRequiredToCreateNewCaseFields();
        employeeDetailsPage.clickContinue();
        employeeDetailsPage.clickSave();
    }

    @When("^I link Employee to current Case on Employee Details Page$")
    public void iLinkEmployeeToCurrentCaseOnEmployeeDetailsPage() {
        employeeDetailsPage = EmployeeDetailsPage.initEmployeeDetailsPage();
        employeeDetailsPage.clickMainActionButtonWithOption("Link entity to current case");
    }

    @When("^I link Employee to existing Case on Employee Details Page$")
    public void iLinkEmployeeToExistingCaseOnEmployeeDetailsPage() {
        employeeDetailsPage = EmployeeDetailsPage.initEmployeeDetailsPage();
        employeeDetailsPage.clickMainActionButtonWithOption("Link entity to existing case");
        employeeDetailsPage.findCaseById("%C%");
        employeeDetailsPage.getFirstCaseName();
        employeeDetailsPage.selectFirstCase();
    }

    @When("^I link Associated Party to new Case in Case tab on Associated Party Details Page$")
    public void iLinkAssociatedPartyToNewCaseInCaseTabOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickLinkAssociatedPartyToNewCaseButton();
        associatedPartyDetailsPage.fillRequiredToCreateNewCaseFields();
    }

    @Then("^I assert that Case is linked to Associated Party in Case tab on Associated Party Details Page$")
    public void iAssertThatCaseIsLinkedToAssociatedPartyInCaseTabOnAssociatedPartyDetailsPage() throws InterruptedException {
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
    }

    @When("^I link Associated Party to new Case on Associated Party Details Page$")
    public void iLinkAssociatedPartyToNewCaseOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickMainActionButtonWithOption("Link entity to new case");
        associatedPartyDetailsPage.fillRequiredToCreateNewCaseFields();
    }

    @When("^I link Associated Party to current Case on Associated Parties Page \\(Mass Action\\)$")
    public void iLinkAssociatedPartyToCurrentCaseOnAssociatedPartiesPageMassAction() {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.clickLinkAssociatedPartyToCurrentCaseIcon();
    }

    @When("^I link Associated Party to current Case on Associated Party Details Page$")
    public void iLinkAssociatedPartyToCurrentCaseOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickMainActionButtonWithOption("Link entity to current case");
    }

    @When("^I link Associated Party to existing Case on Associated Parties Page \\(Mass Action\\)$")
    public void iLinkAssociatedPartyToExistingCaseOnAssociatedPartiesPageMassAction() {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.clickLinkAssociatedPartyToExistingCaseIcon();
        associatedPartiesPage.findCaseById("%C%");
        //associatedPartiesPage.getFirstCaseName();
        associatedPartiesPage.selectFirstCase();
    }

    @When("^I link Associated Party to existing Case on Associated Party Details Page$")
    public void iLinkAssociatedPartyToExistingCaseOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.clickMainActionButtonWithOption("Link entity to existing case");
        associatedPartyDetailsPage.findCaseById("%C%");
        associatedPartyDetailsPage.selectFirstCase();
    }

    @When("^I link another \"(.*)\" Customer if there is no customer linked on Customer Details Page$")
    public void iLinkAnotherCustomerIfThereIsNoCustomerLinkedOnCustomerDetailsPage(String customerType) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.linkAnotherCustomerIfThereIsNoCustomerLinked(customerType);
    }

    @When("^I count number of Arrest Details Associated Information on Customer Details Page$")
    public void iCountNumberOfArrestDetailsAssociatedInformationOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.countNumberOfArrestDetailsInformation();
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

    @When("^I add Associated Information about Phone Number on Associated Party Details Page$")
    public void iAddAssociatedInformationAboutPhoneNumberOnAssociatedPartyDetailsPage() {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.addAssociatedInformationAboutPhoneNumber();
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
        associatedPartyDetailsPage.fillRequiredToAttachFileFields();
        associatedPartyDetailsPage.clickSaveAttachment();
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
        assertThat(associatedPartyDetailsPage.isWorkflowActionCompletedLabelPresent()).isTrue();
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
        assertThat(associatedPartyDetailsPage.isRememberedCDDRiskFactorIsPresent()).isTrue();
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
        associatedPartiesPage.fillSearchAssociatedPartyNameField("%A%");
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

    @Then("I assert that remembered comment is present on Audit Log list on Customer Details Page")
    public void iAssertThatRememberedCommentIsPresentOnAuditLogListOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isCommentValuePresentOnPage()).isTrue();
    }

    @When("I get Case Name on Case Details Page")
    public void iGetCaseNameOnCaseDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.getCaseName();
    }

    @When("I select the create {} Associated Party button")
    public void iSelectTheCreateTypeAssociatedPartyButton(String type) {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.createAssociationParty(type);
    }

    @When("I fill the New Associated Party pop up window's fields for {}")
    public void iFillTheNewAssociatedPartyPopUpWindowSFields(String type) {
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        associatedPartiesPage.fillTheAssociatedPartyPopUp(type);
    }

    @When("I am searching with customer name {string} and customer with type {string}")
    public void iAmSearchingWithCustomerNameAndCustomerWithType(String name, String customerType) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.findCustomerByNameAndType(name, customerType);
    }

    @When("I changed next review date to current date to create periodic review alert on Customer Details Page")
    public void iAmChangingNRDtoCurrentDate() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.navigateToCddRisk();
        customerDetailsPage.nextReviewDate();
    }

    @When("I go to summary tab on Customer Details Page")
    public void iAmClickOnSummaryTab() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.navigateToSummaryTab();
    }

    @When("I select alert {string} created for the customer on Customer Details Page")
    public void iAmselectingPRalert(String alertType) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.selectAlertType(alertType);
        customerDetailsPage.verifyTableHasRecords();
    }

    @When("I select the cdd risk level change alert created for the customer on Customer Details Page")
    public void iSelectCddAlertRiskLevelCreatedFromCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickOnCddRiskLevelChangeAlert();
    }

    @When("I select the cdd periodic review alert created for the customer on Customer Details Page")
    public void iSelectCddPeriodicReviewAlertCreatedFromCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickOnCddPeriodicReviewAlert();
    }

    @When("I select first available alert on Customer Details Page")
    public void iSelectFirstAvailableAlert() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickOnAlertIdLink();
    }

    @When("I clicks on the PDF download link")
    public void iClicksOnThePDFDownloadLink() {
        DownloadHelper downloadHelper = new DownloadHelper();
        downloadHelper.prepareDownloadDirectory();
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.clickOnPDFDownloadLink();
    }

    @Then("I verify AMLQ PDF file is downloaded successfully")
    public void iVerifyAmlqPdfFileIsDownloadedSuccessfully() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.validatePdfIsDownloadedSuccessfully(ScenarioDataContainer.getInstance().getValue("uniquePdfFileName"), customerDetailsPage.getPdfDownloadLink());
    }

    @Then("I verify that periodic review alert is present on Customer Details Page")
    public void iVerifyPeriodicReviewAlertIsPresent() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.verifyTableHasRecords();
    }

    @When("I assert that cdd risk is {string} on Customer detail page")
    public void iVerifyCddRiskForACustomer(String expectedRiskLevel) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        String actualRiskLevel = customerDetailsPage.getCurrentCddRisk();
        Assert.assertEquals(actualRiskLevel,expectedRiskLevel,  "Risk level is not as expected" + "Expected:" + expectedRiskLevel + "Actual:" + actualRiskLevel);
    }

    @When("I deSelect all reason selected for adjustment of CDD Risk level for Customer on Customer Details Page")
    public void iUnSelectAllRiskAdjustmentReasonForCddRisk() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.deSelectAllReasonForCddRiskAdjustment();
    }

    @When("I deSelect reason {string} selected for adjustment of CDD Risk level for Customer on Customer Details Page")
    public void iUnSelectReasonForRiskAdjustmentReasonForCddRisk(String reason) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        customerDetailsPage.deSelectReasonForCddRiskAdjustment(reason);
    }

    @When("I verify that next review date is as expected for given risk score {string} alert on Customer Details Page")
    public void iVerifyNextReviewDate(String riskLevel) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        String currentScoreDate = customerDetailsPage.getCurrentScoreDate().split(",")[0];
        String actualNextReviewDate = customerDetailsPage.getNextReviewDate();
        String expectedNextReviewDate = DateUtil.calculateNextDate(currentScoreDate, RiskScore.valueOf(riskLevel.toUpperCase()).getTotalNoOfDays());
        Assert.assertEquals(actualNextReviewDate, expectedNextReviewDate, "Next review date is not as expected" + "Expected:" + expectedNextReviewDate + "Actual:" + actualNextReviewDate);
    }

    @When("I am searching with customer id on Customers Page")
    public void iSearchWithCustomerId() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.findCustomerById(ScenarioDataContainer.getInstance().getValue("id"));
    }

    @When("I verify address present on Customer detail page is expected {string}")
    public void iVerifyAddressForCustomer(String customerAddress) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        Assert.assertEquals(customerDetailsPage.getCustomerAddress().trim(),customerAddress);
    }

    @Then("I Validate below fields are displayed in Customers Tab on Alert Details Page")
    public void iAssertFieldValuesInLinkedCustomerDetailTab(io.cucumber.datatable.DataTable dataTable) {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        SoftAssert softAssert = new SoftAssert();
        List<Map<String, String>> fields = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> field : fields) {
            String fieldName = field.get("fieldName");
            String expectedValue = field.get("expectedValue");
            String actualValue = customerDetailsPage
                    .getCustomerHeaderValue(fieldName)
                    .trim();
            softAssert.assertTrue(
                    actualValue.contains(expectedValue),
                    "Expected value to be contained. Actual: " + actualValue + " | Expected part: " + expectedValue);
        }
        softAssert.assertAll();
    }

    @Then("I verify that no risk level alert is generated for the customer on Customer Details Page")
    public void iVerifyNoRiskLevelChangeAlertIsGenerated() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        Assert.assertEquals(customerDetailsPage.getTotalCddAlertOnCustomer(),1, "Risk level change alert is generated for the customer");

    }
}
