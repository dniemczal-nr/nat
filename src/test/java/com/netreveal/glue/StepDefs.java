package com.netreveal.glue;

import com.netreveal.pages.*;
import com.netreveal.pages.menuItems.groupWork.AllCasesPage;
import com.netreveal.pages.menuItems.myWork.HomePage;
import com.netreveal.pages.menuItems.myWork.myAlerts.CreateAlertPage;
import com.netreveal.pages.menuItems.myWork.myMinorGroups.CreateMinorGroupPage;
import com.netreveal.pages.menuItems.watchListManger.lists.StandardLists;
import com.netreveal.pages.other.*;
import com.netreveal.pages.workflows.alertsWorkflows.*;
import com.netreveal.pages.workflows.createCase.CreateCasePage;
import com.netreveal.support.DatabaseOperations;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.User;
import com.netreveal.support.Utils;
import com.netreveal.support.stepDefsHelpers.LoginHelper;
import cucumber.api.DataTable;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.And;
import cucumber.api.java.en.When;

import java.io.IOException;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.logging.Logger;
import java.util.stream.Collectors;
import java.util.stream.Stream;

import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;
import static com.util.Config.getLoginURL;

public class StepDefs {
    private AddNotePage addNotePage;
    private AllCasesPage allCasesPage;
    private AlertAuditLogPage alertAuditLogPage;
    private AssignAlertFindUserPage assignAlertFindUserPage;
    private AssignAlertSendEmailPage assignAlertSendEmailPage;
    private AttachFilePage attachFilePage;
    private CaseDetailsPage caseDetailsPage;
    private CaseAuditLogPage caseAuditLogPage;
    private CommonNetRevealPage commonNetRevealPage;
    private CorporateCustomerSummaryPage corporateCustomerSummaryPage;
    private CreateAlertPage createAlertPage;
    private CreateCasePage createCasePage;
    private CreateMinorGroupPage createMinorGroupPage;
    private CustomerOperationsPage customerOperationsPage;
    private DatabaseOperations databaseOperations;
    private FreeTextSearchPage freeTextSearchPage;
    private HomePage homePage;
    private LoginHelper loginHelper = new LoginHelper();
    private LoginPage loginPage;
    private LogoutPage logoutPage;
    private MainMenuPage mainMenuPage;
    private OperationCaseDetailsPage operationCaseDetailsPage;
    private SearchCasePage searchCasePage;
    private SearchSubjectsPage searchSubjectsPage;
    private SelectReasonAndCommentPage selectReasonAndCommentPage;
    private SimpleSupport simpleSupport;
    private StandardLists standardLists;
    private TransactionDetailsPage transactionDetailsPage;
    private TransactionSummaryDetailsPage transactionSummaryDetailsPage;
    private WlmAlertDetailsPage wlmAlertDetailsPage;
    private WlmCaseDetailsPage wlmCaseDetailsPage;

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        loginPage = LoginPage.initLoginPage();
        loginPage = loginPage.get().open(getLoginURL());
    }

    @Then("^I am on the NetReveal LoginPage$")
    public void iAmOnTheNetRevealLoginPage() {
        assertThat(loginPage.isLoginButtonPresent());
    }

    @When("^I log into NetReveal as \"(.*)\"$")
    public void iLogIntoNetRevealAs(String userType) {
        loginHelper.loginAsUser(userType,loginPage);
    }

    @When("^I am on Main Menu$")
    public void iAmOnMainMenu() {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToMainMenuSection();
    }

    @When("^I am on Home Page$")
    public void iAmOnHomePage() {
        commonNetRevealPage = HomePage.initHomePage();
    }

    @When("^I log out$")
    public void iLogOut() {
        logoutPage = LogoutPage.initLogoutPage();
        logoutPage.logout();
    }

    @When("^I open menu item: \"(.*)\"$")
    public void iOpenMenuItem(String pageName) {
        commonNetRevealPage = mainMenuPage.goToPage(pageName);
    }

    @Then("^I assert that the title of the page contains: \"(.*)\"$")
    public void iAssertThatTheTitleOfThePageContains(String title) {
        commonNetRevealPage.checkPageHeaderEquals(title);
    }

    @When("^I search for \"(.*)\" using free text search$")
    public void iSearchForUsingFreeTextSearch(String name) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.searchUsingFreeTextSearch(name);
    }

    @Then("^I should see \"(.*)\" as \"(.*)\" on search results$")
    public void iShouldSeeAsOnSearchResults(String name, String type) {
        freeTextSearchPage = FreeTextSearchPage.initFreeTextSearchPage();
        assertThat(freeTextSearchPage.findRowMachingNameAndTypeInSearchResults(name, type) >= 0).isTrue();
    }

    @Then("^I should be able to open and close the show more section of the free text search$")
    public void iShouldBeAbleToOpenAndCloseTheShowMoreSectionOfTheFreeTextSearch() {
        freeTextSearchPage.openAndCloseTheShowMoreSectionOfTheFreeTextSearch();
    }

    @Then("^I see multiple Organization Unit on Create Alert:$")
    public void iSeeMultipleOrganizationUnitOnCreateAlert(DataTable dataTable) {
        List<String> organizationUnitOptionList = dataTable.asList(String.class);
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        for (String orgUnitOption : organizationUnitOptionList) {
            createAlertPage.chooseElementFromOrgUnit(orgUnitOption);
        }
    }

    @When("^I am providing and submitting a search criteria on Create Alert:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnCreateAlert(DataTable dataTable) {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateAlert(list);
        createAlertPage.fillCreateAlertFirstFields(simpleSupport.getCreateAlert());
    }


    @When("^I am providing and submitting a search criteria on Create Alert second page:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnCreateAlertSecondPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateAlert(list);
        createAlertPage.fillCreateAlertWorkflowFields(simpleSupport.getCreateAlert());
    }

    @Then("^I check if there is word \"(.*)\" in the file \"(.*)\"$")
    public void iCheckIfThereIsWordInTheFile(String word, String filePath) throws IOException {
        Utils utils = new Utils();
        Path tempPath = Paths.get(filePath);
        Path path = Paths.get(tempPath.getParent() + "/" + LocalDate.now() + "/" + tempPath.getFileName());
        assertThat(utils.isWordInTheFile(word, path)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "Create Alert Page \"(.*)\"$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListCreateAlertPage(String option,
                                                                                                 String screenNumber) {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        assertThat(createAlertPage.isOrgUnitOptionPresent(option, screenNumber)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list Search Case Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListSearchCasePage(String option) {
        searchCasePage = SearchCasePage.initSearchCasePage();
        assertThat(searchCasePage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "Create Case Page \"(.*)\"$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListCreateCasePage(String option,
                                                                                                String screenNumber) {
        createCasePage = CreateCasePage.initCreateCasePage();
        assertThat(createCasePage.isOrgUnitOptionPresent(option, screenNumber)).isFalse();
    }

    @When("^I provide data and execute Create New Case workflow:$")
    public void iProvideDataAndExecuteCreateNewCaseWorkflow(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateCaseList(list);
        createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.fillCreateCaseFields(simpleSupport.getCreateCase(), list);
        createCasePage.clickSaveButton();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "Create Minor Group Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListCreateMinorGroupPage(String option) {
        createMinorGroupPage = CreateMinorGroupPage.initCreateMyMinorGroupsPage();
        assertThat(createMinorGroupPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is \"(.*)\" on the label Create New Alert dropdown list on Home Page$")
    public void iAssertThatTheOptionIsOnTheLabelCreateNewAlertDropdownListOnHomePage(String option, String isVisible) {
        homePage = HomePage.initHomePage();
        if (isVisible.startsWith("visible")) {
            assertThat(homePage.isCreateNewAlertOptionPresent(option)).isTrue();
        } else {
            assertThat(homePage.isCreateNewAlertOptionPresent(option)).isFalse();
        }
    }

    @When("^I enter the test description on Create Alert Page$")
    public void iEnterTheTestDescriptionOnCreateAlertPage() {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        createAlertPage.fillTestDescription();
    }

    @When("^I proceed to second step of Create Alert$")
    public void iProceedToSecondStepOfCreateAlert() {
        createAlertPage.goToNextStep();
    }

    @Then("^I assert that options on Create alert page in dropdown are$")
    public void iAssertThatOptionsOnCreateAlertPageInDropdownAre(DataTable dataTable) {
        List<Map<String, String>> organizationUnitOptionList = dataTable.asMaps(String.class, String.class);
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        String page = "";
        for (Map<String, String> aList : organizationUnitOptionList) {
            String orgUnit = aList.get("orgUnit");
            page = aList.get("page");
            assertThat(createAlertPage.isOrgUnitOptionPresent(orgUnit, page)).isTrue();
        }
        assertThat(organizationUnitOptionList.size() == createAlertPage.getOrgUnitCount(page)).isTrue();
    }

    @Then("^I assert that Accounting Date from Transaction Summary section is in correct format$")
    public void iAssertThatAccountingDateFromTransactionSummarySectionIsInCorrectFormat() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        assertThat(transactionDetailsPage.utils.checkDateFormat(transactionDetailsPage.getAccountingDate())).isTrue();
    }

    @Then("^I assert that Value Date from Transaction Summary section is in correct format$")
    public void iAssertThatValueDateFromTransactionSummarySectionIsInCorrectFormat() {
        assertThat(transactionDetailsPage.utils.checkDateFormat(transactionDetailsPage.getValueDate())).isTrue();
    }

    @When("^I save value of Amount, Currency and Amount in operation Currency on Transaction Summary Details")
    public void iSaveValueOfAmountCurrencyAndAmountInOperationCurrencyOnTransactionSummaryDetails() {
        transactionSummaryDetailsPage = TransactionSummaryDetailsPage.initTransactionSummaryDetailsPage();
        simpleSupport = new SimpleSupport();
        simpleSupport.setTransactionSummaryDetails(
                transactionSummaryDetailsPage.getAmountValue(),
                transactionSummaryDetailsPage.getCurrencyValue(),
                transactionSummaryDetailsPage.getAmountInOperationCurrencyValue());
    }

    @When("^I click on Counterpart / FSG ID on Transaction Summary Details$")
    public void iClickOnCounterpartFSGIDOnTransactionSummaryDetails() {
        transactionSummaryDetailsPage.clickCounterpartFsgId();
    }

    @Then("^I assert that menu item: \"(.*)\" is \"(.*)\"$")
    public void iAssertThatMenuItemIs(String menuItem, String isVisible) {
        if (isVisible.toLowerCase().startsWith("visible")) {
            assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isTrue();
        } else {
            assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isFalse();
        }
    }

    @Then("^I assert that menu items are:$")
    public void iAssertThatMenuItemsAre(DataTable dataTable) {
        assertThat(mainMenuPage.areMenuItemsPresent(dataTable)).isTrue();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "Case Details Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListCaseDetailsPage(String option) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I verify the list of Alert reasons$")
    public void iVerifyTheListOfAlertReasons(DataTable dataTable) {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        assertThat(createAlertPage.verifyAlertReason(dataTable)).isTrue();
    }

    @Then("^I assert that access to Case data is forbidden$")
    public void iAssertThatAccessToCaseDataIsForbidden() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isAccessToCaseActionsForbidden()).isTrue();
    }

    @Then("^I assert that modification of Case fields is forbidden$")
    public void iAssertThatModificationOfCaseFieldsIsForbidden() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isAccessToCaseModificationForbidden()).isTrue();
    }

    @Then("^I assert that the screen ID of the page contains: \"(.*)\"$")
    public void iAssertThatTheScreenIdOfThePageContains(String title) {
        commonNetRevealPage.checkPageFooterEquals(title);
    }

    @When("^I select \"(.*)\" tab on Corporate Customer Summary screen$")
    public void iSelectTabOnCorporateCustomerSummaryScreen(String tab) {
        corporateCustomerSummaryPage = CorporateCustomerSummaryPage.initCorporateCustomerSummaryPage();
        corporateCustomerSummaryPage.selectTab(tab);
    }

    @Then("^I assert that the page Corporate Customer Summary contains following tabs:$")
    public void iAssertThatThePageCorporateCustomerSummaryContainsFollowingTabs(DataTable dataTable) {
        List<Map<String, String>> corporateCustomerSummaryTabList = dataTable.asMaps(String.class, String.class);
        corporateCustomerSummaryPage = CorporateCustomerSummaryPage.initCorporateCustomerSummaryPage();
        for (Map<String, String> aList : corporateCustomerSummaryTabList) {
            String tab = aList.get("tab");
            assertThat(corporateCustomerSummaryPage.isTabPresent(tab)).isTrue();
        }
    }

    @Then("^I assert that the page Transaction Summary Details contains following tabs:$")
    public void iAssertThatThePageTransactionSummaryDetailsContainsFollowingTabs(DataTable dataTable) {
        List<Map<String, String>> transactionSummaryDetailsTabList = dataTable.asMaps(String.class, String.class);
        transactionSummaryDetailsPage = TransactionSummaryDetailsPage.initTransactionSummaryDetailsPage();
        for (Map<String, String> aList : transactionSummaryDetailsTabList) {
            String tab = aList.get("tab");
            assertThat(transactionSummaryDetailsPage.isTabPresent(tab)).isTrue();
        }
    }

    @Then("^I assert the page Transaction Summary Details contains following sections:$")
    public void iAssertThePageTransactionSummaryDetailsContainsFollowingSections(DataTable dataTable) {
        List<Map<String, String>> transactionSummaryDetailsSectionList = dataTable.asMaps(String.class, String.class);
        transactionSummaryDetailsPage = TransactionSummaryDetailsPage.initTransactionSummaryDetailsPage();
        for (Map<String, String> aList : transactionSummaryDetailsSectionList) {
            String tab = aList.get("section");
            assertThat(transactionSummaryDetailsPage.isSectionPresent(tab)).isTrue();
        }
    }

    @Then("^I assert that the following fields are displayed on Full Corporate Customer Record section$")
    public void iAssertThatTheFollowingFieldsAreDisplayedOnFullCorporateCustomerRecordSection(DataTable dataTable) {
        List<Map<String, String>> listOfFieldNames = dataTable.asMaps(String.class, String.class);
        corporateCustomerSummaryPage = CorporateCustomerSummaryPage.initCorporateCustomerSummaryPage();
        for (Map<String, String> aList : listOfFieldNames) {
            String field = aList.get("field");
            assertThat(corporateCustomerSummaryPage.isFieldVisible(field)).isTrue();
        }
    }

    @When("^I select view full details on Corporate Customers Page$")
    public void iSelectViewFullDetailsOnCorporateCustomersPage() {
        corporateCustomerSummaryPage = CorporateCustomerSummaryPage.initCorporateCustomerSummaryPage();
        corporateCustomerSummaryPage.openFullDetailsView();
    }

    @When("^I save country list \"(.*)\" in data container on Risque client tab on Corporate Customer Summary page$")
    public void iSaveCountryListInDataContainerOnRisqueClientTabOnCorporateCustomerSummaryPage(String valueName)
            throws Exception {
        corporateCustomerSummaryPage = CorporateCustomerSummaryPage.initCorporateCustomerSummaryPage();
        corporateCustomerSummaryPage.saveScoreAndCountryListInDataContainer(valueName);
    }

    @Then("^I assert that \"(.*)\" field is not present on Risque client tab on Corporate Customer Summary page$")
    public void iAssertThatFieldIsNotPresentOnRisqueClientTabOnCorporateCustomerSummaryPage(String fieldName) {
        corporateCustomerSummaryPage = CorporateCustomerSummaryPage.initCorporateCustomerSummaryPage();
        assertThat(corporateCustomerSummaryPage.isScoreFieldPresent(fieldName)).isFalse();
    }

    @Then("^I verify Date of creation and save age of the customer$")
    public void iVerifyDateOfCreationAndSaveAgeOfTheCustomer() {
        corporateCustomerSummaryPage = CorporateCustomerSummaryPage.initCorporateCustomerSummaryPage();
        assertThat(corporateCustomerSummaryPage.isDateOfCreationFieldPresent()).isTrue();
        corporateCustomerSummaryPage.saveCustomerAge();
    }

    @When("^I save age score \"(.*)\" in data container on Risque client tab on Corporate Customer Summary page$")
    public void iSaveAgeScoreInDataContainerOnRisqueClientTabOnCorporateCustomerSummaryPage(String valueName)
            throws Exception {
        corporateCustomerSummaryPage = CorporateCustomerSummaryPage.initCorporateCustomerSummaryPage();
        corporateCustomerSummaryPage.saveScoreInDataContainer(valueName);
        assertThat(corporateCustomerSummaryPage.isCustomerAgeCorrect(valueName)).isTrue();
    }

    @Then("^I verify Date of birth of the customer is present$")
    public void iVerifyDateOfBirthOfTheCustomerIsPresent() {
        corporateCustomerSummaryPage = CorporateCustomerSummaryPage.initCorporateCustomerSummaryPage();
        assertThat(corporateCustomerSummaryPage.isDateOfBirthPresent()).isTrue();
    }

    @When("^I search and select user \"(.*)\" on Assign Alert workflow$")
    public void iSearchAndSelectUserOnAssignAlertWorkflow(String nameOfUser) {
        assignAlertFindUserPage = AssignAlertFindUserPage.initAssignAlertFindUserPage();
        assignAlertFindUserPage.findAndSelectUser(nameOfUser);
    }

    @When("^I enter a comment \"(.*)\" and submit on Action Comment section$")
    public void iEnterACommentAndSubmitOnActionCommentSection(String text) {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.enterCommentAndClickSaveButton(text);
    }

    @When("^I enter email address \"(.*)\" and send a test message on Assign Alert workflow$")
    public void iEnterEmailAddressAndSendATestMessageOnAssignAlertWorkflow(String email) {
        assignAlertSendEmailPage = AssignAlertSendEmailPage.initAssignAlertSendEmailPage();
        assignAlertSendEmailPage.enterEmailAddress(email);
        assignAlertSendEmailPage.fillEmailBodyWithSampleText();
        assignAlertSendEmailPage.clickSendButton();
    }

    @Then("^I assert that dropdown contains option with text on Operation Summary page$")
    public void iAssertThatDropdownContainsOptionWithTextOnOperationSummaryPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        customerOperationsPage = CustomerOperationsPage.initCustomerOperationsPage();
        assertThat(customerOperationsPage.checkIfDropdownContainsOption(list)).isTrue();
    }

    @Then("^I assert that dropdown does not contain option with text on Operation Summary page$")
    public void iAssertThatDropdownDoesNotContainOptionWithTextOnOperationSummaryPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        assertThat(customerOperationsPage.checkIfDropdownContainsOption(list)).isFalse();
    }

    @Then("^I assert that the fields for Operation Summary tab on Operation Summary Details page are:$")
    public void iAssertThatTheFieldsForOperationSummaryTabOnOperationSummaryDetailsPageAre(DataTable dataTable) {
        customerOperationsPage = CustomerOperationsPage.initCustomerOperationsPage();
        List<String> listOfFields = dataTable.asList(String.class);
        assertThat(customerOperationsPage.checkIfPageContainsFields(listOfFields)).isTrue();
    }

    @When("^I go to Alerts tab on Operation Summary Details page$")
    public void iGoToAlertsTabOnOperationSummaryDetailsPage() {
        customerOperationsPage = CustomerOperationsPage.initCustomerOperationsPage();
        customerOperationsPage.goToAlertsTab();
    }

    @Then("^I assert that the fields for Cases tab on Operation Case Details page are:$")
    public void iAssertThatTheFieldsForCasesTabOnOperationCaseDetailsPageAre(DataTable dataTable) {
        operationCaseDetailsPage = OperationCaseDetailsPage.initOperationCaseDetailsPage();
        List<String> listOfFields = dataTable.asList(String.class);
        assertThat(operationCaseDetailsPage.checkIfPageContainsFields(listOfFields)).isTrue();
    }

    @Then("^I assert that section Cases List is present on Operation Case Details page$")
    public void iAssertThatSectionCasesListIsPresentOnOperationCaseDetailsPage() {
        operationCaseDetailsPage = OperationCaseDetailsPage.initOperationCaseDetailsPage();
        assertThat(operationCaseDetailsPage.isSectionCasesListPresent()).isTrue();
    }

    @Then("^I assert that dropdown contains option with text on Operation Case Details page$")
    public void iAssertThatDropdownContainsOptionWithTextOnOperationCaseDetailsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        assertThat(operationCaseDetailsPage.checkIfDropdownContainsOption(list)).isTrue();
    }

    @Then("^I assert that dropdown does not contain option with text on Operation Case Details page$")
    public void iAssertThatDropdownDoesNotContainOptionWithTextOnOperationCaseDetailsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        assertThat(operationCaseDetailsPage.checkIfDropdownContainsOption(list)).isFalse();
    }

    @When("^I go to Cases tab on Operation Summary Details page$")
    public void iGoToCasesTabOnOperationSummaryDetailsPage() {
        customerOperationsPage = CustomerOperationsPage.initCustomerOperationsPage();
        customerOperationsPage.goToCasesTab();
    }

    @Then("^I assert that there is section Key Actions on WLM Alert Details page$")
    public void iAssertThatThereIsSectionKeyActionsOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        assertThat(wlmAlertDetailsPage.isKeyActionSectionPresent()).isTrue();
    }

    @When("^I click Escalate button on WLM Alert Details page$")
    public void iClickEscalateButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickEscalateButton();
    }

    @Then("^I assert that alert has no assignee on Database$")
    public void iAssertThatAlertHasNoAssigneeOnDatabase() throws SQLException {
        databaseOperations = new DatabaseOperations();
        assertThat(databaseOperations.getUserIdConnectedToSelectedAlertId(
                wlmAlertDetailsPage.getAlertIdFromHeader())).isEqualTo("");
    }

    @Then("^I save alert identifier value for opened alert on WLM Alert Details page$")
    public void iSaveAlertIdentifierValueForOpenedAlertOnWlmFAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.saveAlertIdValue();
    }

    @When("^I select all matches and click on Exclude button on WLM Alert Details page$")
    public void iSelectAllMatchesAndClickOnExcludeButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.excludeAllMatches();
    }

    @Then("^I assert that workflow action is completed successfully on WLM Alert Details page$")
    public void iAssertThatWorkflowActionIsCompletedSuccessfullyOnWlmAlertDetailsPage() {
        assertThat(wlmAlertDetailsPage.isWorkflowActionSuccessPresent()).isEqualTo("success");
    }

    @Then("^I assert that status of the alert is \"(.*)\" on WLM Alert Details page$")
    public void iAssertThatStatusOfTheAlertIsOnWlmAlertDetailsPage(String statusOfAlert) {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        assertThat(wlmAlertDetailsPage.getStatusOfAlert()).isEqualTo(statusOfAlert);
    }

    @Then("^I assert that alert is assigned to user \"(.*)\" in database$")
    public void iAssertThatAlertIsAssignedToUserInDatabase(String user) throws Exception {
        databaseOperations = new DatabaseOperations();
        assertThat(databaseOperations.getUserIdConnectedToSelectedAlertId(
                wlmAlertDetailsPage.getAlertIdValueFromContainer())).startsWith(user);
    }

    @Then("^I assert that saved alert identifier value is same as opened alert on WLM Alert Details page$")
    public void iAssertThatSavedAlertIdentifierValueIsSameAsOpenedAlertOnWlmAlertDetailsPage() throws Exception {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        assertThat(wlmAlertDetailsPage.getAlertIdValueFromContainer())
                .isEqualTo(wlmAlertDetailsPage.getAlertIdFromHeader());
    }

    @Then("^I assert that \"(.*)\" button is on WLM Alert Details page$")
    public void iAssertThatButtonIsOnWlmAlertDetailsPage(String buttonName) {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        assertThat(wlmAlertDetailsPage.isButtonAvailable(buttonName)).isTrue();
    }

    @When("^I save Excluded statuses for All Matches and Individual Score Details on WLM Alert Details page$")
    public void iSaveExcludedStatusesForAllMatchesAndIndividualScoreDetailsOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.saveExcludedStatuses();
    }

    @When("^I click Close button on WLM Alert Details page$")
    public void iClickCloseButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickCloseButton();
    }

    @Then("^I assert that Excluded statuses are unchanged on WLM Alert Details page$")
    public void iAssertThatExcludedStatusesAreUnchangedOnWlmAlertDetailsPage() throws Exception {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.saveExcludedStatusesOnceAgain();
        List<String> excludedStatusesValues = wlmAlertDetailsPage.getExcludedStatusesValues();
        List<String> anotherExcludedStatusesValues = wlmAlertDetailsPage.getAnotherExcludedStatusesValues();
        assertThat(excludedStatusesValues).isEqualTo(anotherExcludedStatusesValues);
    }

    @Then("^I assert that following sections are present on WLM Alert Details page:$")
    public void iAssertThatFollowingSectionsArePresentOnWlmAlertDetailsPage(DataTable dataTable) {
        List<String> sectionsList = dataTable.asList(String.class);
        for (String section : sectionsList) {
            assertThat(wlmAlertDetailsPage.isSectionPresent(section)).isTrue();
        }
    }

    @When("^I click Request Information button on WLM Alert Details page$")
    public void iClickRequestInformationButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickRequestInformationButton();
    }

    @When("^I click Assign button on WLM Alert Details page$")
    public void iClickAssignButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickAssignButton();
    }

    @When("^I click Info Received button on WLM Alert Details page$")
    public void iClickInfoReceivedButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickInfoReceivedButton();
    }

    @When("^I click Link to existing case button on WLM Alert Details page$")
    public void iClickLinkToExistingCaseButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickLinkToExistingCaseButton();
    }

    @When("^I click Link alert to new case button on WLM Alert Details page$")
    public void iClickLinkAlertToNewCaseButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickLinkAlertToNewCaseButton();
    }

    @When("^I provide and submit a search criteria on Search Case page:$")
    public void iProvideAndSubmitASearchCriteriaOnSearchCasePage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setSearchCase(list);
        searchCasePage = SearchCasePage.initSearchCasePage();
        searchCasePage.fillSearchCaseFields(simpleSupport.getSearchCase(), list);
        searchCasePage.clickSearch();
    }

    @When("^I select first case link on All Alerts page$")
    public void iClickOnFirstAlertLinkOnAllAlertsPage() {
        searchCasePage.selectFirstCase();
    }

    @Then("^I assert that \"(.*)\" tab is present on Corporate Customer Summary page$")
    public void iAssertThatTabIsPresentOnCorporateCustomerSummaryPage(String tabName) {
        CorporateCustomerSummaryPage.initCorporateCustomerSummaryPage();
        assertThat(corporateCustomerSummaryPage.isTabPresent(tabName)).isTrue();
    }

    @When("^I click Reopen button on WLM Alert Details page$")
    public void iClickReopenButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickReopenButton();
    }

    @When("^I click button with label Create New Case on All Cases page$")
    public void iClickButtonWithLabelOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickCreateNewButton();
    }

    @Then("^I assert that workflow action is completed successfully on Case Details page$")
    public void iAssertThatWorkflowActionIsCompletedSuccessfullyOnCaseDetailsPage() {
        wlmCaseDetailsPage = WlmCaseDetailsPage.initCaseDetailsPage();
        assertThat(wlmCaseDetailsPage.isWorkflowActionSuccessPresent()).isTrue();
    }

    @Then("^I assert that Check Name column contains following key words on WLM Alert Details page:$")
    public void iAssertThatCheckNameColumnContainsKeyWordsOnWlmAlertDetailsPage(DataTable dataTable) {
        List<String> keyWords = dataTable.asList(String.class);
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        List<String> checkNames = wlmAlertDetailsPage.getCheckNamesText();
        for (String keyWord : keyWords) {
            for (String checkName : checkNames) {
                assertThat(checkName).contains(keyWord);
            }
        }
    }

    @Then("^I assert that REASON_GROUP column in ALERT_REASONS table contains \"(.*)\" in database$")
    public void iAssertThatReasonGroupColumnInAlertReasonTableContainsInDatabase(String keyWord) throws Exception {
        databaseOperations = new DatabaseOperations();
        List<String> reasonGroups = databaseOperations.getReasonGroupFromAlertReasons(wlmAlertDetailsPage
                .getAlertIdValueFromContainer());
        for (String reasonGroup : reasonGroups) {
            assertThat(reasonGroup).contains(keyWord);
        }
    }

    @When("^I click ReopenL1 button on WLM Alert Details page$")
    public void iClickReopenL1ButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.clickReopenL1Button();
    }

    @When("^I click ReopenL2 button on WLM Alert Details page$")
    public void iClickReopenLButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.clickReopenL2Button();
    }

    @When("^I click Save button on Action Comment Section in reopen workflow$")
    public void iClickSaveButtonOnActionCommentSectionInReopenWorkflow() {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.clickSaveButton();
    }

    @Then("^I assert that there are tabs with below labels on WLM Alert Details page:$")
    public void iAssertThatThereAreTabsWithBelowLabelsOnWlmAlertDetailsPage(DataTable dataTable) {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        List<String> tabNames = dataTable.asList(String.class);
        for (String tabName : tabNames) {
            assertThat(wlmAlertDetailsPage.isTabPresent(tabName)).isTrue();
        }
    }

    @Then("^I assert that there are labels with below names on WLM Alert Details page:$")
    public void iAssertThatThereAreLabelsWithBelowNamesOnWlmAlertDetailsPage(DataTable dataTable) {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        List<String> labelNames = dataTable.asList(String.class);
        for (String labelName : labelNames) {
            assertThat(wlmAlertDetailsPage.isLabelPresent(labelName)).isTrue();
        }
    }

    @Then("^I assert that Key Actions section do not have option Unlink on WLM Alert Details page$")
    public void iAssertThatKeyActionsSectionDoNotHaveOptionUnlinkOnWlmAlertDetailsPage() {
        assertThat(wlmAlertDetailsPage.isUnlinkCaseButtonPresent()).isFalse();
    }

    @Then("^I assert that Key Actions section has option Unlink on WLM Alert Details page$")
    public void iAssertThatKeyActionsSectionHasOptionUnlinkOnWlmAlertDetailsPage() {
        assertThat(wlmAlertDetailsPage.isUnlinkCaseButtonPresent()).isTrue();
    }

    @When("^I provide and submit a search criteria on All Cases page:$")
    public void iProvideAndSubmitASearchCriteriaOnAllCasesPage(DataTable dataTable) throws Exception {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllCases(list);
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.fillAllCasesFields(simpleSupport.getAllCases(), list);
        allCasesPage.clickSearch();
    }

    @When("^I provide and submit a search criteria on Search Subject page:$")
    public void iProvideAndSubmitASearchCriteriaOnSearchSubjectPage(DataTable dataTable) throws Exception {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAssociatedParty(list);
        searchSubjectsPage = SearchSubjectsPage.initSearchSubjectsPage();
        searchSubjectsPage.fillSearchAssociatedPartiesFields(simpleSupport.getAssociatedParty(), list);
        searchSubjectsPage.clickSearch();
    }

    @When("^I select first case link on All Cases page$")
    public void iClickOnFirstAlertLinkOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectFirstNoLockedCase();
    }

    @Then("^I assert that status of the case is \"(.*)\" on Case Details page$")
    public void iAssertThatStatusOfTheCaseIsOnCaseDetailsPage(String statusOfCase) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getStatusOfCase()).isEqualTo(statusOfCase);
    }

    @When("^I click on first alert id link on Case Details page$")
    public void iClickOnFirstAlertIdLinkOnCaseDetailsPage() {
        caseDetailsPage.iOpenAlertDetailsForFirstAlertFromList();
    }

    @When("^I click on saved alert id link on Case Details page$")
    public void iClickOnSavedAlertIdLinkOnCaseDetailsPage() throws Exception {
        caseDetailsPage.iOpenSavedAlertDetailsFromList();
    }

    @When("^I perform Link to existing case workflow on Select Reason And Comment page$")
    public void iPerformLinkToExistingCaseWorkflowOnSelectReasonAndCommentPage() {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.performLinkToExistingCaseWorkflow();
    }

    @When("^I click Rework needed button on WLM Alert Details page$")
    public void iClickReworkNeededButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickReworkNeededButton();
    }

    @When("^I click Confirm button on WLM Alert Details page$")
    public void iClickConfirmButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickConfirmButton();
    }

    @When("^I click Create Disclosure button on WLM Alert Details page$")
    public void iClickCreateDisclosureButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickCreateDisclosureButton();
    }

    @When("^I reload queuing and routing configuration from Main Menu$")
    public void iReloadQueuingAndRoutingConfigurationFromMainMenu() {
        mainMenuPage.goToMainMenuSection();
        commonNetRevealPage = mainMenuPage.goToPage(
                "Administration->Queuing and Routing->Reload Configuration");
    }

    @When("^I click Refresh button on WLM Alert Details page$")
    public void iClickRefreshButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.clickRefreshButton();
    }

    @When("^I click Back button on WLM Alert Details page$")
    public void iClickBackButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickBackButton();
    }

    @When("^I go to Search Alerts page via History List dropdown on WLM Alert Details page$")
    public void iGoToSearchAlertsPageViaHistoryDropdownOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.goToPageUsingHistoryList("Search Alerts");
    }

    @When("^I go to tab with label \"(.*)\" on WLM Alert Details page$")
    public void iGoToTabWithLabelOnWlmAlertDetailsPage(String tabName) {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.goToTab(tabName);
    }

    @When("^I save case ID on WLM Case Details page$")
    public void iSaveCaseIdOnWlmCaseDetailsPage() {
        wlmCaseDetailsPage = WlmCaseDetailsPage.initCaseDetailsPage();
        wlmCaseDetailsPage.saveCaseId();
    }

    @When("^I go to details of alert from first row on WLM Case Details page$")
    public void iGoToDetailsOfAlertFromFirstRowOnWlmCaseDetailsPage() {
        wlmCaseDetailsPage.goToAlertDetailsFromFirstRow();
    }

    @When("^I click Unlink button on WLM Alert Details page$")
    public void iClickUnlinkButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.clickUnlinkButton();
    }

    @When("^I click Save button on Select Reason and Comment page$")
    public void iClickSaveButtonOnSelectReasonAndCommentPage() {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.clickSaveButton();
    }

    @When("^I unlink alerts if there are any by entering them and clicking on Unlink buttons on WLM Case Details page$")
    public void iUnlinkAlertsIfThereAreAnyByEnteringThemAndClickingOnUnlinkButtonsOnWlmCaseDetailsPage()
            throws Exception {
        if (wlmCaseDetailsPage.getListOfAlertsAssignedToCase().size() > 0) {
            while (wlmCaseDetailsPage.getListOfAlertsAssignedToCase().size() > 0) {
                wlmCaseDetailsPage.clickFirstAlertFromList();

                wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
                wlmAlertDetailsPage.clickUnlinkButton();

                selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
                selectReasonAndCommentPage.clickSaveButton();

                mainMenuPage = MainMenuPage.initMainMenuPage();
                mainMenuPage.goToMainMenuSection();
                commonNetRevealPage = mainMenuPage.goToPage("Group Work->All Cases");

                allCasesPage = AllCasesPage.initAllCasesPage();
                allCasesPage.searchForSavedCaseId();
                allCasesPage.selectFirstNoLockedCase();
            }
        } else {
            Logger logger = Logger.getLogger(AdministrationStepDefs.class.getName());
            logger.info("No alerts were linked to that case.");
        }
    }

    @Then("^I assert that status of the case is \"(.*)\" on WLM Case Details page$")
    public void iAssertThatStatusOfTheCaseIsOnWlmCaseDetailsPage(String expectedCaseStatus) {
        wlmCaseDetailsPage = WlmCaseDetailsPage.initCaseDetailsPage();
        assertThat(wlmCaseDetailsPage.getCaseStatus()).isEqualTo(expectedCaseStatus);
    }

    @Then("^I assert that assignee of the case is \"(.*)\" on WLM Case Details page$")
    public void iAssertThatAssigneeOfTheCaseIsOnWlmCaseDetailsPage(String expectedCaseStatus) {
        wlmCaseDetailsPage = WlmCaseDetailsPage.initCaseDetailsPage();
        assertThat(wlmCaseDetailsPage.getCaseOwner()).isEqualTo(expectedCaseStatus);
    }

    @Then("^I assert that Reason dropdown contains only following options on Select Reason and Comment page:$")
    public void iAssertThatReasonDropdownContainsOnlyFollowingOptionsOnSelectReasonAndCommentPage(List<String> list) {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        assertThat(selectReasonAndCommentPage.getAvailableReasons()).isEqualTo(list);
        assertThat(selectReasonAndCommentPage.getAvailableReasons().size()).isEqualTo(list.size());
    }

    @When("^I select Reason \"(.*)\" on Select Reason and Comment page$")
    public void iSelectReasonOnSelectReasonAndCommentPage(String reason) {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.selectReason(reason);
    }

    @When("^I select Reason \"(.*)\" and default Comment on Select Reason and Comment page$")
    public void iSelectReasonAndDefaultCommentOnSelectReasonAndCommentPage(String reason) {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.selectReason(reason);
        selectReasonAndCommentPage.giveDefaultComment();
    }

    @When("^I click Audit button on WLM Alert Details Page$")
    public void iClickAuditButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.clickAuditButton();
    }

    @When("^I click Audit button on WLM Case Details Page$")
    public void iClickAuditButtonOnWlmCaseDetailsPage() {
        wlmCaseDetailsPage = WlmCaseDetailsPage.initCaseDetailsPage();
        wlmCaseDetailsPage.clickAuditButton();
    }

    @When("^I click Subjects button on WLM Case Details Page$")
    public void iClickSubjectsButtonOnWlmCaseDetailsPage() {
        wlmCaseDetailsPage = WlmCaseDetailsPage.initCaseDetailsPage();
        wlmCaseDetailsPage.clickSubjectButton();
    }

    @When("^I provide and submit a search criteria on Alert Audit Log page:$")
    public void iProvideAndSubmitASearchCriteriaOnAlertAuditLogPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAlertAuditLog(list);
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        alertAuditLogPage.fillAlertAuditLogFields(simpleSupport.getAlertAuditLog(), list);
        alertAuditLogPage.clickSearch();
    }

    @When("^I provide and submit a search criteria on WLM Case Audit Log page:$")
    public void iProvideAndSubmitASearchCriteriaOnWlmCaseAuditLogPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCaseAuditLog(list);
        caseAuditLogPage = CaseAuditLogPage.initCaseAuditLogPage();
        caseAuditLogPage.fillCaseAuditLogFields(simpleSupport.getCaseAuditLog(), list);
        caseAuditLogPage.clickSearch();
    }

    @When("^I am on Main Menu and I open menu item \"(.*)\" if \"(.*)\" subscribe to queues$")
    public void iAmOnMainMenuAndIOpenMenuItem(String pageName, String username) {
        if (!User.getUsersWithoutQueues().contains(username)) {
            mainMenuPage = MainMenuPage.initMainMenuPage();
            mainMenuPage.goToMainMenuSection();
            commonNetRevealPage = mainMenuPage.goToPage(pageName);
        }
    }

    @When("^I select Stay on this alert on Select Reason and Comment page$")
    public void iSelectStayOnThisAlertOnSelectReasonAndCommentPage() {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.selectStayOnThisAlertOption();
    }

    @Then("^Success prompt is visible on Any NetReveal page$")
    public void successPromptIsVisibleOnNetRevealPage() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.checkIsSuccessPromptVisible()).isTrue();
    }

    @Then("^I assert that status did not changed on Audit Log Page$")
    public void iAssertThatStatusDidNotChangedOnAuditLogPage() {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        assertThat(alertAuditLogPage.getValueFromResultAuditLog("From Status"))
                .matches(alertAuditLogPage.getValueFromResultAuditLog("To Status"));
    }

    @Then("^Subject Alert Audit Log Table shows values as follows on Alert Audit Log page:$")
    public void subjectAlertAuditLogTableShowsValuesAsFollowsOnAlertAuditLogPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        alertAuditLogPage.returnAuditLogResultList(list);
        assertThat(alertAuditLogPage.returnAuditLogResultList(list))
                .containsExactlyElementsIn(alertAuditLogPage.getUserExpectedValuesList(list));
    }

    @Then("^Subject Case Audit Log Table shows values as follows on Case Audit Log page:$")
    public void subjectCaseAuditLogTableShowsValuesAsFollowsOnCaseAuditLogPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        caseAuditLogPage = CaseAuditLogPage.initCaseAuditLogPage();
        assertThat(caseAuditLogPage.returnAuditLogResultList(list))
                .containsExactlyElementsIn(caseAuditLogPage.getUserExpectedValuesList(list));
    }

    @Then("^I assert that Reason dropdown has at least following options on Select Reason and Comment page:$")
    public void iAssertThatReasonDropdownHasAtLeastFollowingOptionsOnSelectReasonAndCommentPage(DataTable dataTable) {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        List<String> listOfExpectedReasons = dataTable.asList(String.class);
        assertThat(selectReasonAndCommentPage.getAvailableReasons()).containsAtLeastElementsIn(listOfExpectedReasons);
    }

    @Then("^I assert that fields \"(.*)\" are displayed on Alert Audit Log page$")
    public void iAssertThatFieldsAreDisplayedOnAlertAuditLogPage(String fields) {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        List<String> listOfAuditLogColumns = new ArrayList<>();
        for (String value : fields.split(",")) {
            listOfAuditLogColumns.add(value.trim());
        }
        assertWithMessage("The list of Audit Log - columns is incorrect")
                .that(alertAuditLogPage.getListOfVisibleColumns())
                .containsExactlyElementsIn(listOfAuditLogColumns);
    }

    @Then("^I check is export button is displayed on Alert Audit Log page$")
    public void iCheckIsExportButtonIsDisplayedOnAlertAuditLogPage() {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        assertThat(alertAuditLogPage.isExportToCSVButton()).isTrue();
    }

    @Then("^I verify that the PEP Type dropdown has the following values on Select Reason and Comment page:$")
    public void iVerifyThatThePEPTypeDropdownInActionCommentSectionHasTheFollowingValues(List<String> list) {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        assertThat(selectReasonAndCommentPage.getAvailablePepType()).containsAtLeastElementsIn(list);
        assertThat(selectReasonAndCommentPage.getAvailablePepType().size()).isAtLeast(list.size());
    }

    @Then("^I select \"(.*)\" Pep Type from dropdown on Select Reason and Comment page$")
    public void iSelectPEPTypeFromDropdownOnSelectReasonAndCommentPage(String option) {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.selectPepType(option);
    }

    @When("^I select the following Sanctions & Pep flags in the Action Comment Section:$")
    public void iSelectTheFollowingSanctionsPEPFlagsInTheActionCommentSection(List<String> list) {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.selectCheckboxByLabelList(list);
    }

    @When("^I provide data and execute Create New Case Workflow Next page:$")
    public void iProvideDataAndExecuteCreateNewCaseWorkflowNextPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateCaseList(list);
        createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.fillCreateCaseFieldsNextPage(simpleSupport.getCreateCase(), list);
        createCasePage.clickSaveButton();
    }

    @Then("^I take note of the Exclusion List for verification on Select Reason and Comment page$")
    public void iTakeNoteOfTheExclusionListForVerificationOnSelectReasonAndCommentPage() {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.saveExclusionListName();
    }

    @Then("^I verify that the Excluded Match is added into List Data section of the Exclusion List$")
    public void iVerifyThatTheExcludedMatchIsAddedIntoListDataSectionOfTheExclusionList() throws Exception {
        standardLists = StandardLists.initStandardLists();
        assertWithMessage("Element was not found in exclusion list")
                .that(standardLists.validateListWithStoredInformationDisprove())
                .doesNotContain("false");
    }

    @When("^I fill and submit all the fields for new file on Attach File page:$")
    public void iFillAndSubmitAllTheFieldsForNewFileOnAttachFilePage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAttachFile(list);
        attachFilePage = AttachFilePage.initAttachFilePage();
        attachFilePage.fillAllFieldsForAttachingNewFile(simpleSupport.getAttachFile(), list);
    }

    @When("^I pass default path to \"(.*)\" file on Attach File page$")
    public void iPassDefaultPathToFileOnAttachFilePage(String fileType) {
        attachFilePage = AttachFilePage.initAttachFilePage();
        attachFilePage.addPathToFile(fileType);
    }

    @Then("^Error prompt is visible at Attach File page$")
    public void errorPromptIsVisibleAtAttachFilePage() {
        attachFilePage = AttachFilePage.initAttachFilePage();
        attachFilePage.isEmptyFilePromptDisplayed();
    }

    @When("^I click on delete attachment on Attach File page$")
    public void iClickOnDeleteAttachmentOnAttachFilePage() {
        attachFilePage = AttachFilePage.initAttachFilePage();
        attachFilePage.removeAttachment();
    }

    @When("^I finalize attaching file after verification on Attach File page$")
    public void iFinalizeAttachingFileAfterVerificationOnAttachFilePage() {
        attachFilePage = AttachFilePage.initAttachFilePage();
        attachFilePage.attachFile();
    }

    @When("^I click on attach new file on Attach File page$")
    public void iClickOnAttachNewFileOnAttachFilePage() {
        attachFilePage = AttachFilePage.initAttachFilePage();
        attachFilePage.clickOnAttachNewFile();
    }

    @Then("^I assert \"(.*)\" with record of last attached file is in Attached Files List on Attach File page$")
    public void iAssertWithRecordOfLastAttachedFileIsInAttachedFilesListOnAttachFilePage(String listOfRecords) {
        attachFilePage = AttachFilePage.initAttachFilePage();
        List<String> valuesForLastRecord = Stream.of(listOfRecords.split(",")).collect(Collectors.toList());
        assertWithMessage("Record is missing of the expected values")
                .that(attachFilePage.getValuesFromDocumentList())
                .containsAtLeastElementsIn(valuesForLastRecord);
    }

    @When("^I enter note less then max chars to alert on Add Note page$")
    public void iEnterNoteLessThenMaxCharsToAlertOnAddNotePage() {
        addNotePage = AddNotePage.initAddNotePage();
        addNotePage.enterLessThen4kLengthNoteIntoDialogBoxOnAllAlertPage();
    }

    @When("^I add note more then max chars to alert on Add Note page$")
    public void iAddNoteMoreThenMaxCharsToAlertOnAddNotePage() {
        addNotePage = AddNotePage.initAddNotePage();
        addNotePage.enterOver4kLengthNoteIntoDialogBoxOnAllAlertPage();
    }

    @Then("^I assert that comment field contains text \"(.*)\" on Alert Audit Log$")
    public void iAssertThatCommentFieldContainsTextOnAlertAuditLog(String requiredText) {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        assertWithMessage("Comment field on Audit log Page does not contains text"
        + requiredText)
                .that(alertAuditLogPage.getValueFromResultAuditLog("Comment"))
                .contains(requiredText);
    }

    @When("^I click \"(.*)\" tab on Wlm Case Details Page$")
    public void iClickTabOnWlmCaseDetailsPage(String tabName)  {
        wlmCaseDetailsPage = WlmCaseDetailsPage.initCaseDetailsPage();
        wlmCaseDetailsPage.clickOnTab(tabName);
    }

    @When("^I click \"(.*)\" button on Wlm Case Details Page$")
    public void iClickButtonOnWlmCaseDetailsPage(String buttonAltName)  {
        wlmCaseDetailsPage = WlmCaseDetailsPage.initCaseDetailsPage();
        wlmCaseDetailsPage.clickOnButton(buttonAltName);
    }

    @When("^I add first matched associated party to current case on Search Subject page$")
    public void iAddFirstMatchedAssociatedPartyToCurrentCaseOnSearchSubjectPage() {
        searchSubjectsPage = SearchSubjectsPage.initSearchSubjectsPage();
        searchSubjectsPage.linkFirstMatchedAssociatedPartyToCurrentCase();
    }

    @When("^I edit case details on Wlm Case Details Page$")
    public void iEditDetailsOnWlmCaseDetailsPage() {
        wlmCaseDetailsPage = WlmCaseDetailsPage.initCaseDetailsPage();
        wlmCaseDetailsPage.editDescription();
        wlmCaseDetailsPage.editCaseRisk("Low");
    }
}
