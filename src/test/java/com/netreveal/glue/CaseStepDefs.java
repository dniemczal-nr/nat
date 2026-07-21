package com.netreveal.glue;

import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.MainMenuPage;
import com.netreveal.pages.ReasonAndCommentPage;
import com.netreveal.pages.menuItems.groupWork.AllAlertsPage;
import com.netreveal.pages.menuItems.groupWork.AllCasesPage;
import com.netreveal.pages.menuItems.myWork.myCases.CreateCasePage;
import com.netreveal.pages.other.CaseAuditLogPage;
import com.netreveal.pages.other.CaseDetailsPage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.TestDataHandler;
import com.netreveal.support.Utils;
import com.util.Config;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.testng.asserts.SoftAssert;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Objects;

import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;
import static com.frameworkium.core.ui.UITestLifecycle.get;

public class CaseStepDefs {
    private CaseDetailsPage caseDetailsPage;
    private SimpleSupport simpleSupport;
    private CaseAuditLogPage caseAuditLogPage;
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();

    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    @Then("^I see successfully created Case on case Details Page$")
    public void iSeeSuccessfullyCreatedCaseOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.verifyCaseCreatedSuccessfully());
    }

    @Then("^I assert that Case is Assigned to \"(.*)\" on Case Details Page$")
    public void iAssertThatCaseIsAssignedToOnCaseDetailsPage(String assignment) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.openCaseManagementSection();
        assertThat(caseDetailsPage.getAssignedToValue().equals(assignment)).isTrue();
    }

    @Then("^I enter the comment on Action Comment Section on Case Details Page$")
    public void iEnterTheCommentOnActionCommentSectionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.fillCommentFieldWithDefaultText();
        caseDetailsPage.clickSave();
    }

    @Then("I assert that first current linked alert has status {string} on Case Details Page")
    public void iAssertThatFirstCurrentLinkedSpAlertHasStatusOnCaseDetailsPage(String status) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isFirstCurrentAlertStatusCorrect(status)).isTrue();
    }

    @When("I click on first current linked alert on case details page")
    public void iClickOnFirstCurrentLinkedAlertOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.iClickOnFirstCurrentAlertId();
    }

    @When("I continue action choosing reason {string} on Case Details Page")
    public void iContinueActionChoosingReasonOnCaseDetailsPage(String reason) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectReason(reason);
    }

    @Then("^I assert that Case status is \"(.*)\" on Case Details Page$")
    public void iAssertThatCaseStatusIsOnCaseDetailsPage(String status) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCorrectStatusPresent(status)).isTrue();
    }

    @Then("^I am not able to select key action type: \"(.*)\" on Case Details Page$")
    public void andINotAbleToSelectKeyActionTypeOnCaseDetailsPage(String action) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCorrectButtonPresent(action)).isFalse();
    }

    @When("^I am getting Case ID from main content on Case Details Page$")
    public void iAmGettingCaseIdFromMainContentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getCaseIdFromMainContent();
    }

    @When("I am getting Alternative Case ID from main content on Case Details page")
    public void iAmGettingAlternativeCaseIdFromMainContentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getAlternativeCaseIdFromMainContent();
    }

    @Then("^I check if Case has appropriate Alert with correct status \"(.*)\" in Current Alerts tab on Case Details " + "Page$")
    public void iCheckIfCaseHasAppropriateAlertWithCorrectStatusInCurrentAlertsTabOnCaseDetailsPage(String status) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isAppropriateLinkedAlertStatusPresent(status)).isTrue();
    }

    @When("^I am updating description area with text on Case Details Page$")
    public void iAmUpdatingDescriptionAreaWithTextOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.fillDescriptionField();
    }

    @Then("^I assert that description area contains text entered during the edition on Case Details Page$")
    public void iAssertThatDescriptionAreaContainsTextEnteredDuringTheEditionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isTextEnteredDuringEditionPresent()).isTrue();
    }

    @Then("^I assert that there is no Update Case Details Button on Case Details Page$")
    public void iAssertThatThereIsNoUpdateCaseDetailsButtonOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isUpdateCaseDetailsButtonPresent()).isFalse();
    }

    @Then("^I assert that entities that are linked to the selected alert are also linked to the case$")
    public void iAssertThatEntitiesThatAreLinkedToTheSelectedAlertAreAlsoLinkedToTheCase() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getIntoCardsTab();
        assertThat(caseDetailsPage.isAppropriateCardPresent()).isTrue();
    }

    @When("^I am going back to current Alert$")
    public void iAmGoingBackToCurrentAlert() {
        caseDetailsPage.clickCurrentAlertButton();
    }

    @When("^I link a specific Alert to Current Case on Case Details Page - Mass Action$")
    public void iLinkASpecificAlertToCurrentCaseOnCaseDetailsPageMassAction() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkAlertToTheCaseButton();
        caseDetailsPage.fillSearchAlertIdFieldWithSpecificId();
        caseDetailsPage.clickSearch();
        caseDetailsPage.selectFirstAvailableAlert();
    }

    @Then("^I assert that icon \"(.*)\" is not displayed on Case Details Page$")
    public void iAssertThatIconIsNotDisplayedOnCaseDetailsPage(String iconName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCorrectIconPresent(iconName)).isFalse();
    }

    @When("^I am searching for all alerts in status \"(.*)\" using subsearcher on Case Details Page$")
    public void iAmSearchingForAllAlertsInStatusUsingSubsearcherOnCaseDetailsPage(String status) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.searchAlertInStatusUsingSubsearcher(status);
    }

    @When("^I select first alert and choose icon link Alert to current Case \\(Mass Action\\) in Related Alerts tab " + "on Case Detail Page$")
    public void iSelectFirstAlertAndChooseIconLinkAlertToCurrentCaseMassActionInRelatedAlertsTabOnCaseDetailPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectFirstCheckbox();
        caseDetailsPage.chooseLinkAlertToCurrentCaseIcon();
    }

    @When("^I navigate to Current Alerts tab on Case Details Page$")
    public void iNavigateToCurrentAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnCurrentAlertsTab();
    }

    @Then("^I assert that specific Alert is in Current Alerts tab on Case Details Page$")
    public void iAssertThatSpecificAlertIsInCurrentAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isAppropriateAlertIdPresent()).isTrue();
    }

    @When("^I select the first available alert on Case Details Page$")
    public void iSelectTheFirstAvailableAlertOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectFirstAvailableAlertInRelatedAlertTab();
    }

    @When("^I navigate to Related Alerts tab on Case Details Page$")
    public void iNavigateToRelatedAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnRelatedAlertsTab();
    }

    @When("^I am getting Alert ID from first Alert in Related Alerts tab on Case Details Page$")
    public void iAmGettingAlertIDFromFirstAlertInRelatedAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getAlertIdFromFirstAlertInRelatedAlertsTab();
    }

    @When("^I click key action type: \"(.*)\" on Case Details Page$")
    public void iClickKeyActionTypeOnCaseDetailsPage(String action) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectCaseAction(action);
    }

    @When("^I link Customer to current Case in Customers tab on Case Details Page$")
    public void iLinkCustomerToCurrentCaseInCustomersTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkCustomerToCaseArrow();
        caseDetailsPage.findCustomerById("%C%");
        caseDetailsPage.getFirstAvailableCustomerName();
        caseDetailsPage.selectFirstAvailableCustomer();
    }

    @When("^I link Customer to current Case in Customers tab and store its ID on Case Details Page$")
    public void iLinkCustomerToCurrentCaseInCustomersTabAndStoreItsIdOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkCustomerToCaseArrow();
        caseDetailsPage.findCustomerById("%C%");
        caseDetailsPage.getFirstAvailableCustomerId();
        caseDetailsPage.selectFirstAvailableCustomer();
    }

    @When("I link Customer with remembered customerId to current Case in Customers tab on Case Details Page")
    public void iLinkCustomerWithRememberedIdToCurrentCaseInCustomersTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkCustomerToCaseArrow();
        caseDetailsPage.findCustomerById(scenarioDataContainer.getValue("customerId"));
        caseDetailsPage.getFirstAvailableCustomerId();
        caseDetailsPage.selectFirstAvailableCustomer();
    }

    @Then("^I assert that remembered Customer is present on Case Details Page$")
    public void iAssertThatRememberedCustomerIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.resetResultView();
        assertThat(caseDetailsPage.isRememberedCustomerPresent()).isTrue();
    }

    @Then("^I assert that remembered Customer Id is present on Case Details Page$")
    public void iAssertThatRememberedCustomerIdIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.resetResultView();
        assertThat(caseDetailsPage.isRememberedCustomerIdPresent()).isTrue();
    }

    @When("^I select remembered Customer on Case Details Page$")
    public void iSelectRememberedCustomerOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectRememberedCustomer();
    }

    @When("^I link Customer To current Case by clicking person icon in Subjects tab on Case Details Page$")
    public void iLinkCustomerToCurrentCaseByClickingPersonIconInSubjectsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickPersonIconToLinkCustomer();
        caseDetailsPage.findCustomerById("%C%");
        caseDetailsPage.getFirstAvailableCustomerName();
        caseDetailsPage.selectFirstAvailableCustomer();
    }

    @When("^I am getting Case Name on Case Details Page$")
    public void iAmGettingCaseNameOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getCaseName();
    }

    @Then("^I assert that remembered Account is present on Case Details Page$")
    public void iAssertThatRememberedAccountIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedAccountPresent()).isTrue();
    }

    @When("^I select remembered Account on Case Details Page$")
    public void iSelectRememberedAccountOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectRememberedAccount();
    }

    @When("^I click link Another Transaction to the Case in Transactions tab on Transactions Page$")
    public void iClickLinkAnotherTransactionToTheCaseInTransactionsTabOnTransactionsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkTransactionToCaseArrow();
    }

    @When("^I link Transaction To current Case in Transactions tab on Case Details Page using transaction date$")
    public void iLinkTransactionToCurrentCaseInTransactionsTabOnCaseDetailsPageUsingTransactionDate(DataTable dataTable) {
        String transactionDateBetween = "";
        List<Map<String, String>> rows = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> row : rows) {
            if ("Transaction Date Between".equalsIgnoreCase(row.get("field"))) {
                String value = row.get("value");
                if (value != null) {
                    transactionDateBetween = value;
                }
                break;
            }
        }
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.linkTransactionToCurrentCaseUsingWildcardAndDateSafely("%TXN%", transactionDateBetween);
    }

    @When("^I link (\\d+) Transactions To current Case in Transactions tab on Case Details Page using transaction date$")
    public void iLinkTransactionsToCurrentCaseInTransactionsTabOnCaseDetailsPageUsingTransactionDate(int transactionCount, DataTable dataTable) {
        String transactionDateBetween = "";
        List<Map<String, String>> rows = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> row : rows) {
            if ("Transaction Date Between".equalsIgnoreCase(row.get("field"))) {
                String value = row.get("value");
                if (value != null) {
                    transactionDateBetween = value;
                }
                break;
            }
        }
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.linkTransactionsToCurrentCaseUsingWildcardAndDate("%TXN%", transactionDateBetween, transactionCount);
    }

    @When("^I link Account To current Case in Accounts tab on Case Details Page$")
    public void iLinkAccountToCurrentCaseInAccountsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkAccountToCaseArrow();
        caseDetailsPage.findAccountByName("%A%");
        caseDetailsPage.getFirstAvailableAccountName();
        caseDetailsPage.selectFirstAvailableAccount();
    }

    @Then("^I assert that remembered Transaction is present on Case Details Page$")
    public void iAssertThatRememberedTransactionIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedTransactionPresent()).isTrue();
    }

    @When("^I select remembered Transaction on Case Details Page$")
    public void iSelectRememberedTransactionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectRememberedTransaction();
    }

    @When("^I link Card To Case in Cards tab on Case Details Page$")
    public void iLinkCardToCaseInCardsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkCardToCaseArrow();
        caseDetailsPage.findCardByName("%C%");
        caseDetailsPage.getFirstCardNumberAvailableToSelect();
        caseDetailsPage.selectFirstCard();
    }

    @When("^I select remembered Card on Case Details Page$")
    public void iSelectRememberedCardOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectRememberedCard();
    }

    @When("^I link Employee to Case in Subjects tab on Case Details Page$")
    public void iLinkEmployeeToCaseInSubjectsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkEmployeeToCaseButton();
        caseDetailsPage.findEmployeeById("%E%");
        caseDetailsPage.getFirstEmployeeNameAvailableToSelect();
        caseDetailsPage.selectFirstEmployee();
    }

    @Then("^I assert that Employee is linked to Case in Employee Tab on Case Details Page$")
    public void iAssertThatEmployeeIsLinkedToCaseInEmployeeTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedEmployeePresent()).isTrue();
    }

    @When("^I link Employee to current Case by clicking person icon in All Subject section on Case Details Page$")
    public void iLinkEmployeeToCurrentCaseByClickingPersonIconInAllSubjectSectionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickPersonIconToLinkEmployee();
        caseDetailsPage.findEmployeeById("%E%");
        caseDetailsPage.getFirstEmployeeNameAvailableToSelect();
        caseDetailsPage.selectFirstEmployee();
    }

    @When("^I link Employee to new Case on Case Details Page \\(Mass Action\\)$")
    public void iLinkEmployeeToNewCaseOnCaseDetailsPageMassAction() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkEmployeeToNewCaseIcon();
        caseDetailsPage.fillRequiredToCreateNewCaseFields();
        caseDetailsPage.clickContinue();
        caseDetailsPage.clickSave();
    }

    @When("^I get first available Employee Name in Subjects Tab on Case Details Page$")
    public void iGetFirstAvailableEmployeeNameInSubjectsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getFirstAvailableEmployeeNameInSubjectTab();
    }

    @When("^I select first available Employee on Case Details Page$")
    public void iSelectFirstAvailableEmployeeOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectFirstAvailableEmployee();
    }

    @When("^I link Employee to existing Case on Case Details Page \\(Mass Action\\)$")
    public void iLinkEmployeeToExistingCaseOnCaseDetailsPageMassAction() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkEmployeeToExistingCaseIcon();
        caseDetailsPage.findCaseById("%C%");
        caseDetailsPage.getFirstCaseNameAvailableToSelect();
        caseDetailsPage.selectFirstCase();
    }

    @When("^I link Associated Party to Case in Subjects tab on Case Details Page$")
    public void iLinkAssociatedPartyToCaseInSubjectsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkAssociatedPartyButton();
        caseDetailsPage.findAssociatedPartyByName("%A%");
        caseDetailsPage.getFirstAssociatedPartyName();
        caseDetailsPage.selectFirstAssociatedParty();
        caseDetailsPage.clickMainActionButtonWithOption("Link entity to current case");
    }

    @When("^I link Associated Party by clicking person icon in Subjects tab on Case Details Page$")
    public void iLinkAssociatedPartyByClickingPersonIconInSubjectsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickPersonIconToLinkAssociatedParty();
        caseDetailsPage.findAssociatedPartyByName("%A%");
        caseDetailsPage.getFirstSelectAssociatedPartyName();
        caseDetailsPage.selectAssociatedParty();
    }

    @When("^I select first entity checkbox on Case Details Page$")
    public void iSelectFirstEntityCheckboxOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectFirstCheckbox();
    }

    @When("^I select remembered Associated Party on Case Details Page$")
    public void iSelectRememberedAssociatedPartyOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectRememberedAssociatedParty();
    }

    @When("I Generate Correspondence using {string} template for selected Customer on Case Details Page")
    public void iGenerateCorrespondenceUsingTemplateForSelectedCustomerOnCaseDetailsPage(String template) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.generateCorrespondence(template);
    }

    @Then("^I assert that remembered Customer is not present on Case Details Page$")
    public void iAssertThatRememberedCustomerIsNotPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedCustomerPresent()).isFalse();
    }

    @Then("I assert that new Correspondence with {string} template is generated on Case Details Page")
    public void iAssetThatNewCorrespondenceWithTemplateIsGeneratedOnCaseDetailsPage(String template) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCorrespondenceDisplayed(template)).isTrue();
    }

    @When("^I get first Customer name on Case Details Page$")
    public void iGetFirstCustomerNameOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getFirstCustomerName();
    }

    @When("^I unlink first Entity on Case Details Page$")
    public void iUnlinkFirstEntityOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickFirstUnlinkButton();
    }

    @When("^I unlink (\\d+) desired Transactions on Case Details Page$")
    public void iUnlinkDesiredTransactionsOnCaseDetailsPage(int transactionCount) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.unlinkDesiredTransactionsSafely(transactionCount);
    }

    @Then("^I assert that remembered Account is not present on Case Details Page$")
    public void iAssertThatRememberedAccountIsNotPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedAccountPresent()).isFalse();
    }

    @When("^I get first Account Id on Case Details Page$")
    public void iGetFirstAccountIdOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getFirstAccountId();
    }

    @When("^I get first Transaction Id on Case Details Page$")
    public void iGetFirstTransactionIdOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getFirstTransactionId();
    }

    @Then("^I assert that remembered Transaction is not present on Case Details Page$")
    public void iAssertThatRememberedTransactionIsNotPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedTransactionPresent()).isFalse();
    }

    @When("^I get first Card Number on Case Details Page$")
    public void iGetFirstCardNumberOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getFirstCardNumber();
    }

    @Then("^I assert that remembered Card is not present on Case Details Page$")
    public void iAssertThatRememberedCardIsNotPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedCardPresent()).isFalse();
    }

    @Then("^I assert that remembered Employee is not present on Case Details Page$")
    public void iAssertThatRememberedEmployeeIsNotPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedEmployeePresent()).isFalse();
    }

    @When("^I get first Associated Party Name on Case Details Page$")
    public void iGetFirstAssociatedPartyNameOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getFirstAssociatedPartyName();
    }

    @Then("^I assert that remembered Associated Party is not present on Case Details Page$")
    public void iAssertThatRememberedAssociatedPartyIsNotPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedAssociatedPartyPresent()).isFalse();
    }

    @When("^I link Customer if there is no Customer linked on Case Details Page$")
    public void iLinkCustomerIfThereIsNoCustomerLinkedOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.linkCustomerIfThereIsNoCustomerLinked();
    }

    @When("^I link Account if there is no Account linked on Case Details Page$")
    public void iLinkAccountIfThereIsNoAccountLinkedOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.linkAccountIfThereIsNoAccountLinked();
    }

    @When("^I link Transaction if there is no Transaction linked on Case Details Page$")
    public void iLinkTransactionIfThereIsNoTransactionLinkedOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.linkTransactionIfThereIsNoTransactionLinked();
    }

    @When("^I link Card if there is no Card linked on Case Details Page$")
    public void iLinkCardIfThereIsNoCardLinkedOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.linkCardIfThereIsNoCardLinked();
    }

    @When("^I link Employee if there is no Employee linked on Case Details Page$")
    public void iLinkEmployeeIfThereIsNoEmployeeLinkedOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.linkEmployeeIfThereIsNoEmployeeLinked();
    }

    @When("^I link Associated Party if there is no Associated Party linked on Case Details Page$")
    public void iLinkAssociatedPartyIfThereIsNoAssociatedPartyLinkedOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.linkAssociatedPartyIfThereIsNoAssociatedPartyLinked();
    }

    @When("^I link Associated Party to current Case on Case Details Page$")
    public void iLinkAssociatedPartyToCurrentCaseOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickPersonIconToLinkAssociatedParty();
        caseDetailsPage.searchAndlinkAssociatedParty();
    }

    @When("^I add a note on Case Details Page$")
    public void iAddANoteOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickAddNoteButtonSafely();
        caseDetailsPage.fillRequiredToAddNoteFields();
        caseDetailsPage.clickSaveNote();
    }

    @Then("^I assert that correct note is present on Case Details Page$")
    public void iAssertThatCorrectNoteIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCorrectNotePresent()).isTrue();
    }

    @When("^I link another Case to current Case in Related Cases tab on Case Details Page$")
    public void iLinkAnotherCaseToCurrentCaseInRelatedCasesTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkCaseToCaseArrow();
        caseDetailsPage.findCaseById("%C%");
        caseDetailsPage.getFirstCaseNameAvailableToSelect();
        caseDetailsPage.selectFirstCase();
        int counter = 0;
        while (caseDetailsPage.isEntityLockedNotificationPresent() && counter < 5) {
            caseDetailsPage.selectAnotherCaseThanRememberedOneAndSaveItsName();
            counter++;
        }
        if (caseDetailsPage.isEntityLockedNotificationPresent()) {
            try {
                caseDetailsPage.logThatEntityIsLocked();
            } catch (Exception e) {
                throw new RuntimeException(e);
            }
        }
    }

    @Then("^I assert that remembered Case is present on Case Details Page$")
    public void iAssertThatRememberedCaseIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedCasePresent()).isTrue();
    }

    @Then("^I assert that remembered Case Name is present on Case Details Page$")
    public void iAssertThatRememberedCaseNameIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedCaseNamePresent()).isTrue();
    }

    @Then("^I assert that remembered Case is not present on Case Details Page$")
    public void iAssertThatRememberedCaseIsNotPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedCasePresent()).isFalse();
    }

    @Then("^I assert that remembered Linked Case is not present on Case Details Page$")
    public void iAssertThatRememberedLinkedCaseIsNotPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedLinkedCasePresent()).isFalse();
    }

    @When("^I search remembered Case using filter cell on Case Details Page$")
    public void iSearchRememberedCaseUsingFilterCellOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.searchRememberedCaseUsingFilterCell();
    }

    @When("^I get first Case Name on Case Details Page$")
    public void iGetFirstCaseNameOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getFirstCaseName();
    }

    @When("^I change relationship type on Case Details Page$")
    public void iChangeRelationshipTypeOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.changeRelationshipType();
    }

    @When("I change Customer relationship type to {string} on Case Details Page")
    public void iChangeRelationshipTypeToOnCaseDetailsPage(String newRelationshipType) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.changeRelationshipType(newRelationshipType);
    }

    @Then("^I assert that remembered relationship type is present on Case Details Page$")
    public void iAssertThatRememberedRelationshipTypeIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedRelationshipTypePresent()).isTrue();
    }

    @Then("I assert that relationship type is changed on Case Details Page")
    public void iAssertThatRelationshipTypeIsChangedOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertWithMessage("Check logs for more info.").that(caseDetailsPage.isRelationshipTypeChanged()).isTrue();
    }

    @When("^I send Notification to \"(.*)\" on Case Details Page$")
    public void iSendNotificationToOnCaseDetailsPage(String user) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickSendNotificationIcon();
        caseDetailsPage.selectUserToWhomNotificationWillBeSent(user);
        caseDetailsPage.fillNotificationMessage();
        caseDetailsPage.clickSend();
    }

    @Then("^I assert that Notification is present on Case Details Page$")
    public void iAssertThatNotificationIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isNotificationPresent()).isTrue();
    }

    @When("^I create a new Task on Case Details Page$")
    public void iCreateANewTaskOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickNewTaskButton();
        caseDetailsPage.fillRequiredToCreateNewTaskFields();
        caseDetailsPage.clickSave();
    }

    @Then("^I assert that remembered Task is present on Case Details Page$")
    public void iAssertThatRememberedTaskIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isTaskPresent()).isTrue();
    }

    @When("^I access first Task by clicking Task description on Case Details Page$")
    public void iAccessFirstTaskByClickingTaskDescriptionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickFirstTaskDescription();
    }

    @When("^I navigate to \"(.*)\" Tab in Task Tab on Case Details Page$")
    public void iNavigateToTabInTaskTabOnCaseDetailsPage(String tabName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.navigateToSpecifiedTabInTaskTab(tabName);
    }

    @When("^I link another Case to Task on Case Details Page$")
    public void iLinkAnotherCaseToTaskOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkAnotherCaseToTaskButton();
        caseDetailsPage.findCaseById("%C%");
        caseDetailsPage.getFirstCaseAvailableToSelect();
        caseDetailsPage.selectFirstCaseAvailableToSelect();
    }

    @Then("^I assert that selected Case is linked to Task on Case Details Page$")
    public void iAssertThatSelectedCaseIsLinkedToTaskOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedCaseLinkedToTask()).isTrue();
    }

    @When("^I add a Task if there is no Task added on Case Details Page$")
    public void iAddATaskIfThereIsNoTaskAddedOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.addATaskIfThereIsNoTaskAdded();
    }

    @When("^I get task description from first available task on Case Details Page$")
    public void iGetTaskDescriptionFromFirstAvailableTaskOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getTaskDescriptionFromFirstAvailableTask();
    }

    @When("^I delete first task using trash icon on Case Details Page$")
    public void iDeleteFirstTaskUsingTrashIconOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectFirstAvailableTask();
        caseDetailsPage.clickTrashIcon();
    }

    @Then("^I assert that remembered task is not present on Case Details Page$")
    public void iAssertThatRememberedTaskIsNotPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isTaskPresent()).isFalse();
    }

    @Then("^I assert that remembered email is present on Case Details Page$")
    public void iAssertThatRememberedEmailIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isEmailPresent()).isTrue();
    }

    @When("^I send Email to \"(.*)\" on on Case Details Page$")
    public void iSendEmailToOnOnCaseDetailsPage(String addressee) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickSendEmailIcon();
        caseDetailsPage.fillRequiredToSendEmailFields(addressee);
        caseDetailsPage.clickSend();
    }

    @When("^I attach document if there is no documents attached on Case Details Page$")
    public void iAttachDocumentIfThereIsNoDocumentsAttachedOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.attachDocumentIfThereIsNoDocumentsAdded();
    }

    @When("I search remembered Alert ID using subsearcher on Case Details Page")
    public void iSearchRememberedAlertIdUsingSubsearcherOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.searchRememberedAlertIdUsingSubsearcher();
    }

    @When("I select remembered Alert on Case Details Page")
    public void iSelectRememberedAlertOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectRememberedAlert();
    }

    @When("I search remembered Associated Party Name using subsearcher on Case Details Page")
    public void iSearchRememberedAssociatedPartyNameUsingSubsearcherOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.searchRememberedAssociatedPartyNameUsingSubsearcher();
    }

    @Then("I assert that Alert with remembered id is present on Case Details Page")
    public void iAssertThatAlertWithRememberedIdIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedAlertIdPresent()).isTrue();
    }

    @When("I link Alert to current Case in Current Alerts tab on Case Details Page")
    public void iLinkAlertToCurrentCaseInCurrentAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkAlertToCaseButton();
        caseDetailsPage.fillSearchAlertIdField("%A%");
        caseDetailsPage.clickSearch();
        caseDetailsPage.selectFirstNotLockedAlert();
        caseDetailsPage.selectReason("Doubt Present");
        caseDetailsPage.fillCommentFieldWithDefaultText();
        caseDetailsPage.clickSave();
    }

    @When("I select first Alert in Related Alerts tab on Case Details Page")
    public void iSelectFirstAlertInRelatedAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectFirstAvailableAlertInRelatedAlertTab();
    }

    @When("^I apply the following filters in Customers view on Case Details Page:$")
    public void iApplyTheFollowingFiltersInCustomersViewOnCaseDetailsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.applyFiltersToCustomersView(list);
    }

    @Then("I assert that Case Reason value is: \"(.*)\"$")
    public void iAssertThatCaseReasonValueIs(String caseReasonValue) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.openCaseManagementSection();
        assertThat(caseDetailsPage.getCaseReason()).contains(caseReasonValue);
    }

    @Then("I assert that WLM Case Reason value is: \"(.*)\"$")
    public void iAssertThatWlmCaseReasonValueIs(String caseReasonValue) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getCaseReason()).contains(caseReasonValue);
    }

    @Then("I assert that Case Priority value is: \"(.*)\"$")
    public void iAssertThatCasePriorityValueIs(String casePriorityValue) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getCasePriority()).contains(casePriorityValue);
    }

    @Then("I edit case details with following data and update:")
    public void iEditCaseDetailsWithFollowingDataAndUpdate(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setEditCaseDetailsList(list);
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.fillCaseDetailsFields(simpleSupport.getCaseDetails());
    }

    @Then("I assert that case details have following data:")
    public void iAssertThatCaseDetailsHaveFollowingData(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setEditCaseDetailsList(list);
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.checkCaseDetailsFields(simpleSupport.getCaseDetails())).isTrue();
    }

    @When("I click on Audit button on Case Details Page")
    public void iClickOnAuditButtonOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickAuditButton();
    }

    @When("I select date from on Case Audit Page")
    public void iSelectDateFromOnCaseAuditPage() {
        caseAuditLogPage = CaseAuditLogPage.initCaseAuditLogPage();
        caseAuditLogPage.searchTodayDateFromDateFromField();
    }

    @Then("I assert that there is Audit Logs entry that contains following columns values " + "on Case Details Page:")
    public void iAssertThatThereIsAuditLogsEntryThatContainsFollowingColumnValuesOnCaseDetailsPage(DataTable dataTable) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        List<Map<String, String>> auditLogRowToFind = dataTable.asMaps(String.class, String.class);
        assertThat(caseDetailsPage.doesAuditLogsContainEntryWithSuchColumnsValues(auditLogRowToFind)).isTrue();
    }

    @When("I store all entries from Audit Logs on AML Case Details Page")
    public void iStoreAllEntriesFromAuditLogsAmlCaseAuditLogPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.storeCaseAuditLogEntries();
    }

    @When("I fill DateFrom filter field with datetime from 2 minutes before " + "to gather newest log entry on Case Details Page")
    public void iFillDateFromFilterFieldWithDatetimeFromMinBeforeToGatherNewestLogEntryOnAlertAuditLogPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.fillDateFromFilterFieldWithCurrentDatetimeWithMinutesSubtracted(-2);
    }

    @Then("^I assert that entry with action \"(.*)\" is present in Case Audit Log$")
    public void iAssertThatEntryWithActionIsPresentInCaseAuditLog(String action) {
        caseAuditLogPage = CaseAuditLogPage.initCaseAuditLogPage();
        assertThat(caseAuditLogPage.isCorrectActionPresent(action)).isTrue();
    }

    @When("^I wait, refresh and check status with name: \"([^\"]*)\"$")
    public void iWaitRefreshAndCheckStatus(String statusName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.iWaitRefreshAndCheckStatus(statusName);
    }

    @When("I create test file {string} with content {string} in CUSTOMERS test files directory")
    public void iCreateTestFileWithContentInCustomersTestFilesDirectory(String fileName, String content) {
        testDataHandler.createNewTextFile(Config.getCustomerTestFilesPath(), fileName, content);
    }

    @Then("I remove test file from default test files directory")
    public void iRemoveTestFileFromDefaultTestFilesDirectory(String fileName) {
        testDataHandler.removeFileFromLocalDirectory(Config.getTestDataAcquisitionFolderPath(), fileName);
    }

    @Then("I edit and save Case Name, Description, Risk, OrgUnit and Alternative Identifier " + "on the Case Details Page with following data:")
    public void iEditAndSaveCaseNameDescRiskOrgUnitAndAltIdOnTheCaseDetailsPageWithData(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setEditCaseDetailsList(list);
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.editCaseDetailsOrgUnitAndRisks(simpleSupport.getCaseDetails());
        caseDetailsPage.editUniqueCaseName(simpleSupport.getCaseDetails());
        caseDetailsPage.editUniqueDescription(simpleSupport.getCaseDetails());
        caseDetailsPage.setUniqueAlternativeCaseIdentifier();
        caseDetailsPage.saveCaseDetails();
    }

    @When("I assert that case edition record is present in the Audit Log on Case Log page")
    public void iAssertThatCaseEditionRecordIsPresentInTheAuditLogOnCaseLogPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.editRecordIsPresent()).isTrue();
    }

    @When("^I create a manual case for RTM if \"(.*)\"$")
    public void iCreateManualCaseForRTM(String isCaseCreationReqd, DataTable dataTable) {
        if (Boolean.parseBoolean(isCaseCreationReqd)) {
            MainMenuPage mainMenuPage = MainMenuPage.initMainMenuPage();
            mainMenuPage.goToMainMenuSection();
            mainMenuPage.goToPage("My Work->My Cases->Create Case");
            Map<String, String> data = dataTable.asMap(String.class, String.class);
            CreateCasePage createCasePage = CreateCasePage.initCreateCasePage();
            createCasePage.fillCreateCaseRTM(data);
            AlertDetailsManualPage alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
            alertDetailsManualPage.verifyWorkflowActionCompletion();
        }
    }

    @When("^I create \"(.*)\" manual cases for RTM")
    public void iCreateManualCasesForRTM(String noOfCases, DataTable dataTable) {
        for (int i = 0; i < Integer.parseInt(noOfCases); i++) {
            iCreateManualCaseForRTM("true", dataTable);
        }
    }

    @When("^I create a manual case for RTM, remember it and open it from All Cases Page if \"(.*)\"$")
    public void iCreateManualCaseForRtmRememberItAndOpenItFromAllCasesPageIf(String isCaseCreationReqd, DataTable dataTable) {
        if (Boolean.parseBoolean(isCaseCreationReqd)) {
            iCreateManualCaseForRtmAndRememberItForFurtherStepsIf("true", dataTable);
            iOpenRememberedManuallyCreatedCaseFromAllCasesPage();
        }
    }

    @When("^I create \"(.*)\" manual cases for RTM, remember them and open each from All Cases Page if \"(.*)\"$")
    public void iCreateManualCasesForRtmRememberThemAndOpenEachFromAllCasesPageIf(String noOfCases, String isCaseCreationReqd, DataTable dataTable) {
        if (Boolean.parseBoolean(isCaseCreationReqd)) {
            List<String> createdCaseIds = new ArrayList<>();
            int caseCount = Integer.parseInt(noOfCases);
            for (int i = 0; i < caseCount; i++) {
                iCreateManualCaseForRtmAndRememberItForFurtherStepsIf("true", dataTable);
                createdCaseIds.add(scenarioDataContainer.getValue("caseId"));
            }
            scenarioDataContainer.putList("rememberedManualCaseIds", createdCaseIds);
        }
    }

    @When("^I create a manual case for RTM and remember it for further steps if \"(.*)\"$")
    public void iCreateManualCaseForRtmAndRememberItForFurtherStepsIf(String isCaseCreationReqd, DataTable dataTable) {
        if (Boolean.parseBoolean(isCaseCreationReqd)) {
            iCreateManualCaseForRTM("true", dataTable);
            caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
            caseDetailsPage.getCaseIdFromMainContent();
        }
    }

    @When("I open remembered manually created Case from All Cases Page")
    public void iOpenRememberedManuallyCreatedCaseFromAllCasesPage() {
        openCaseFromAllCasesById(scenarioDataContainer.getValue("caseId"));
    }

    private void openCaseFromAllCasesById(String caseId) {
        Objects.requireNonNull(caseId, "No remembered caseId found. Please create and remember case first.");
        scenarioDataContainer.putValue("caseId", caseId);
        MainMenuPage mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToMainMenuSection();
        mainMenuPage.goToPage("Group Work->All Cases");
        AllCasesPage allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickClearButton();
        allCasesPage.fillCaseIdField(caseId);
        allCasesPage.clickSearch();
        allCasesPage.openCaseByCaseId(caseId);
    }

    @When("I create a case from alert for RTM")
    public void iCreateCaseFromAlertForRTM(DataTable dataTable) {
        MainMenuPage mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToMainMenuSection();
        mainMenuPage.goToPage("Group Work->All Alerts");
        GroupWorkStepDefs groupWorkStepDefs = new GroupWorkStepDefs();
        groupWorkStepDefs.iFilterB2bcAmlSmAlerts("MANUAL");
        AllAlertsPage allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clearFiltersFromMatchingAlertsTable();
        Utils utils = new Utils();
        utils.filterResultsByColumnAndValue("Status", "Ready");
        allAlertsPage.openFirstNotLockedAlertId("Ready");
        AlertDetailsManualPage alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectRTMAlertKeyAction("Link to New Case");
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
        reasonAndCommentPage.selectActionOnSaveIfPresent(Boolean.valueOf("true"), "Go to case details");
        reasonAndCommentPage.selectReasonIfEmptyFillCommentIfMandatoryAndClickOnSave("Linking as part of a wider investigation");
        Map<String, String> data = dataTable.asMap(String.class, String.class);
        CreateCasePage createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.fillCreateCaseRTM(data);
        alertDetailsManualPage.verifyWorkflowActionCompletion();
    }

    @When("I select key action {string} on 'AML - Suspicious Activity B2BC' Case Details Page")
    public void iSelectKeyActionOnAmlB2BCCaseDetailsPage(String keyAction) {
        CaseDetailsPage caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectRTMCaseKeyAction(keyAction);
    }

    @Then("^I validate on case details - case status is \"(.*)\", assigned to is \"(.*)\", closed by is \"(.*)\"$")
    public void iValidateOnCaseDetailsCaseStatusIsAssignedToIsClosedByIsClosedOn(String expectedStatus, String expectedAssignedTo, String expectedClosedBy) {
        CaseDetailsPage caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.expandCaseManagementIfCollapsed();
        String actualStatus = caseDetailsPage.getCaseStatus();
        String actualAssignedTo = caseDetailsPage.getAssignedToUserRTM();
        String actualClosedBy = caseDetailsPage.getClosedByUserRTM();
        SoftAssert softAssert = new SoftAssert();
        softAssert.assertEquals(actualStatus, expectedStatus, "Mismatched Alert Status. Expected: " + expectedStatus + ", but was: " + actualStatus);
        softAssert.assertEquals(actualAssignedTo, expectedAssignedTo, "Mismatched Assigned To. Expected: " + expectedAssignedTo + ", but was: " + actualAssignedTo);
        softAssert.assertEquals(actualClosedBy, expectedClosedBy, "Mismatched Closed By. Expected: " + expectedClosedBy + ", but was: " + actualClosedBy);
        softAssert.assertAll();
    }

    @When("I sort the case audit log by date in descending order")
    public void iSortCaseAuditByDateInDescendingOrder() {
        caseAuditLogPage = CaseAuditLogPage.initCaseAuditLogPage();
        caseAuditLogPage.sortAuditLogByDateDescending();
        Utils utils = new Utils();
        utils.waitForTableProcessingToFinish();
    }

    @Then("^I assert that below values are present on case audit log row \"(.*)\" if \"(.*)\"$")
    public void assertCaseAuditFromRow(String rowNum, String isReqd, DataTable dataTable) {
        if (Boolean.parseBoolean(isReqd)) {
            caseAuditLogPage = CaseAuditLogPage.initCaseAuditLogPage();
            List<Map<String, String>> data = dataTable.asMaps(String.class, String.class);
            caseAuditLogPage.assertAuditLogRow(rowNum, data);
        }
    }

    @Then("I verify latest case audit log entry for document upload has values:")
    public void iVerifyLatestCaseAuditLogEntryForDocumentUploadHasValues(DataTable dataTable) {
        WebDriver driver = get().getWebDriver();
        WebElement latestRow = driver.findElement(By.xpath("//table[contains(@id, 'AuditLog')]/tbody/tr[1]"));
        List<Map<String, String>> values = dataTable.asMaps(String.class, String.class);
        String expectedAction = getExpectedAuditAction(values);
        String actualAction = getLatestCaseAuditCellValue(latestRow, "Action");
        assertCaseAuditUploadAction(actualAction, expectedAction);
    }

    @Then("I verify latest case audit log entry for document removal has values:")
    public void iVerifyLatestCaseAuditLogEntryForDocumentRemovalHasValues(DataTable dataTable) {
        WebDriver driver = get().getWebDriver();
        WebElement latestRow = driver.findElement(By.xpath("//table[contains(@id, 'AuditLog')]/tbody/tr[1]"));
        List<Map<String, String>> values = dataTable.asMaps(String.class, String.class);

        for (Map<String, String> valueRow : values) {
            String field = valueRow.get("field");
            String expectedValue = valueRow.get("value");
            String actualValue = getLatestCaseAuditCellValue(latestRow, field);

            if ("Date".equals(field) && "Latest Timestamp".equals(expectedValue)) {
                assertThat(actualValue).isNotEmpty();
            } else if ("Action".equals(field)) {
                assertCaseAuditAction(actualValue, expectedValue);
            } else if ("Comment".equals(field)) {
                assertCaseAuditComment(actualValue, expectedValue);
            } else {
                assertThat(actualValue).isEqualTo(expectedValue);
            }
        }
    }

    private void assertCaseAuditAction(String actualValue, String expectedValue) {
        String actualLower = actualValue.toLowerCase();
        String expectedLower = expectedValue.toLowerCase();

        if ("add document".equals(expectedLower)) {
            assertThat(actualLower).contains("add document");
        } else if ("remove document".equals(expectedLower)) {
            assertThat(actualLower).contains("remove document");
        } else {
            assertThat(actualValue).isEqualTo(expectedValue);
        }
    }

    private String getExpectedAuditAction(List<Map<String, String>> values) {
        for (Map<String, String> valueRow : values) {
            if ("Action".equalsIgnoreCase(valueRow.get("field"))) {
                return valueRow.get("value");
            }
        }
        return "";
    }

    private void assertCaseAuditUploadAction(String actualValue, String expectedValue) {
        String actualLower = actualValue.toLowerCase();
        String expectedLower = expectedValue.toLowerCase();

        assertWithMessage("Expected Action value is missing in audit verification datatable").that(expectedLower).isNotEmpty();

        if (expectedLower.contains("add document") || expectedLower.contains("attach document") || expectedLower.contains("attaching document")) {
            assertThat(actualLower).contains("add document");
        } else {
            assertThat(actualLower).contains(expectedLower);
        }
    }

    private void assertCaseAuditComment(String actualValue, String expectedValue) {
        String actualLower = actualValue.toLowerCase();
        String expectedLower = expectedValue.toLowerCase();

        if ("removed document from case".equals(expectedLower)) {
            assertThat(actualLower).contains("removing document from case");
        } else {
            assertThat(actualLower).contains(expectedLower);
        }
    }

    private String getLatestCaseAuditCellValue(WebElement latestRow, String field) {
        switch (field) {
            case "Date":
                return latestRow.findElement(By.xpath(".//td[contains(@class, 'ACTION_DATE')]")).getText().trim();
            case "Action":
                return latestRow.findElement(By.xpath(".//td[contains(@class, 'ACTION_RESOURCE')]")).getText().trim();
            case "Comment":
                return latestRow.findElement(By.xpath(".//td[contains(@class, 'COMMENT')]")).getText().trim();
            case "Performed By":
                return latestRow.findElement(By.xpath(".//td[contains(@class, 'PERFORMED_BY')]")).getText().trim();
            default:
                throw new IllegalArgumentException("Unknown field: " + field);
        }
    }
}