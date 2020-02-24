package com.netreveal.glue;

import com.netreveal.pages.*;
import com.netreveal.pages.keyActions.*;
import com.netreveal.pages.menuItems.Administration.Authentication.CreateUserPage;
import com.netreveal.pages.menuItems.Administration.Authentication.UsersPage;
import com.netreveal.pages.menuItems.Administration.Operations.LockManagerPage;
import com.netreveal.pages.menuItems.GroupWork.AllAlertsPage;
import com.netreveal.pages.menuItems.GroupWork.AllCasesPage;
import com.netreveal.pages.menuItems.GroupWork.AllMinorGroupsPage;
import com.netreveal.pages.menuItems.MyWork.MyActiveCasesPage;
import com.netreveal.pages.menuItems.MyWork.MyAlerts.CreateAlertPage;
import com.netreveal.pages.menuItems.MyWork.MyAlerts.MyAlertsPage;
import com.netreveal.pages.menuItems.MyWork.MyCases.CreateCasePage;
import com.netreveal.pages.menuItems.MyWork.MyCases.MyCasesPage;
import com.netreveal.pages.menuItems.MyWork.MyMinorGroups.CreateMinorGroupPage;
import com.netreveal.pages.menuItems.ServicesManager.SendTestMessagePage;
import com.netreveal.pages.menuItems.SourceData.AllSubjectsPage;
import com.netreveal.pages.other.*;
import com.netreveal.pages.other.auditPages.*;
import com.netreveal.pages.other.subjects.SubjectsAlertPage;
import com.netreveal.pages.other.subjects.SubjectsCasePage;
import com.netreveal.pages.other.task.CaseSelectRelationPage;
import com.netreveal.pages.other.task.TaskCasePage;
import com.netreveal.pages.other.task.TaskPage;
import com.netreveal.support.DateFromServer;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.Utils;
import com.util.StepDefsHelper;
import com.util.StepDefsLogin;
import cucumber.api.DataTable;
import cucumber.api.java.en.And;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;
import org.openqa.selenium.By;

import java.io.IOException;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDate;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;
import static com.netreveal.support.SimpleSupport.fixStingVariable;
import static com.util.Config.getLoginURL;

public class StepDefs {

    private ALAlertAttachFilePage alAlertAttachFilePage;
    private ALCaseAttachFilePage alCaseAttachFilePage;
    private AlertAssignPage alertAssignPage;
    private AlertAttachFilePage alertAttachFilePage;
    private AlertCommentaryPage alertCommentaryPage;
    private AlertDetailsManualPage alertDetailsManualPage;
    private AlertFraudPage alertFraudPage;
    private AlertNotePage alertNotePage;
    private AlertReasonPage alertReasonPage;
    private AllAlertsPage allAlertsPage;
    private AllCasesPage allCasesPage;
    private AllSubjectsPage allSubjectsPage;
    private AllMinorGroupsPage allMinorGroupsPage;
    private AuditLogCasePage auditLogCasePage;
    private AuditLogPage auditLogPage;
    private AuditLogSubjectPage auditLogSubjectPage;
    private CaseAssignPage caseAssignPage;
    private CaseAttachFilePage caseAttachFilePage;
    private CaseCommentaryPage caseCommentaryPage;
    private CaseDetailsPage caseDetailsPage;
    private CaseFraudPage caseFraudPage;
    private CaseNotePage caseNotePage;
    private CaseReasonPage caseReasonPage;
    private CaseSelectRelationPage caseSelectRelationPage;
    private CommonNetRevealPage commonNetRevealPage;
    private CreateAlertPage createAlertPage;
    private CreateCasePage createCasePage;
    private CreateMinorGroupPage createMinorGroupPage;
    private CreateUserPage createUserPage;
    private FreeTextSearchPage freeTextSearchPage;
    private HomePage homePage;
    private LockManagerPage lockManagerPage;
    private LoginPage loginPage;
    private MainMenuPage mainMenuPage;
    private MyActiveCasesPage myActiveCasesPage;
    private MyAlertsPage myAlertsPage;
    private MyCasesPage myCasesPage;
    private NarrativePage narrativePage;
    private NotificationPage notificationPage;
    private PersonalCustomerSummaryPage personalCustomerSummaryPage;
    private PnCAlertDetailsPage pnCAlertDetailsPage;
    private SearchCasePage searchCasePage;
    private SearchAllAlertsPage searchAllAlertsPage;
    private SelectCaseGroupPage selectCaseGroupPage;
    private SelectCasePage selectCasePage;
    private SendEmailPage sendEmailPage;
    private SendTestMessagePage sendTestMessagePage;
    private SimpleSupport simpleSupport;
    private StepDefsHelper stepDefsHelper = new StepDefsHelper();
    private StepDefsLogin stepDefsLogin = new StepDefsLogin();
    private SubjectsAlertPage subjectsAlertPage;
    private SubjectsCasePage subjectsCasePage;
    private SubjectNotePage subjectNotePage;
    private TaskCasePage taskCasePage;
    private TaskPage taskPage;
    private UserDetailPage userDetailPage;
    private UsersPage usersPage;

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        loginPage = LoginPage.initLoginPage();
        loginPage = loginPage.get().open(getLoginURL());
    }

    @Then("^I am on the NetReveal LoginPage$")
    public void iAmOnTheNetRevealLoginPage() {
        assertThat(loginPage.getLoginFormTitle())
                .contains("Login");
    }

    @When("^I log into NetReveal as \"(.*)\"$")
    public void iLogIntoNetRevealAs(String userType) {
        stepDefsLogin.loginAsUser(userType, loginPage);
    }

    @When("^I am on Main Menu")
    public void iAmOnMainMenu() {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToMainMenuSection();
    }

    @When("^I am logging out")
    public void iLogOut() {
        loginPage = mainMenuPage.clickOnLogout();
    }

    @When("^On the page User Create I am filling fields with value and random id added to login:$")
    public void onThePageUserCreateIAmFillingFieldsWithValueAndRandomIdAddedToLogin(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setUser(list);
        createUserPage = CreateUserPage.initCreateUserPage();
        createUserPage.fillUserFields(simpleSupport.getUser());
    }

    @When("^I am saving User Create$")
    public void iAmSavingUserCreate() {
        createUserPage.saveCreatedUser();
    }

    @When("^I am going to User Create Role Tab$")
    public void iAmGoingToUserCreateRoleTab() {
        userDetailPage = UserDetailPage.initUserDetailPage();
        userDetailPage.goToRolesTab();
    }

    @When("^I am creating user role with values - Role: \"(.*)\", Domain: \"(.*)\", Organization Unit: \"(.*)\"$")
    public void iAmCreatingUserCreateRoleWithRoleDomainOrganizationUnit(String role, String domain, String unit) {
        userDetailPage.grantRole(role, domain, unit);
    }

    @Then("^I am searching created User Login from list$")
    public void iAmSearchingCreatedUserLoginFromList() {
        usersPage = UsersPage.initUserPage();
        userDetailPage = usersPage.findUser(simpleSupport.getUser().getLogin());
    }

    @When("^on the page Send Real-Time Message I am filling Message Text field with message$")
    public void onThePageSendRealTimeMessageIAmFillingMessageTextFieldWithMessage() {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        sendTestMessagePage.fillMessageFieldHardcoded();
    }

    @When("^I am clicking Send on Send Real-Time Message page$")
    public void iAmClickingSendOnSendRealTimeMessagePage() {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        sendTestMessagePage.clickOnSend();
    }

    @Then("^I am checking success message on Send Real-Time Message page$")
    public void iAmCheckingSuccessMessageOnSendRealTimeMessagePage() {
        assertThat(sendTestMessagePage.getSuccessMessage())
                .contains("Action completed successfully");
    }

    @Then("^I am checking success message for all files in svn message directory")
    public void iAmCheckingSuccessMessageForAllFilesInSvnMessageDirectory() {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        sendTestMessagePage.checkSuccessMessageForAllFilesInSvnMessageDirectory();
    }

    @When("^I am searching default alerts$")
    public void iAmSearchingDefaultAlerts() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickSearch();
    }

    @Then("^I see at least: \"(.*)\" rows in All Alerts section$")
    public void iSeeAtLeastRowsInAllAlertsSection(String rowNumber) {
        assertThat(allAlertsPage.getListOfAlertsSearchResults().size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    @When("^I am providing and submitting a search criteria on All Alerts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnAllAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(list);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickClear();
        allAlertsPage.fillAllAlertsFields(simpleSupport.getAllAlerts(), list);
        allAlertsPage.clickSearch();
    }

    @When("^I open menu item: \"(.*)\"$")
    public void iOpenMenuItem(String pageName) {
        commonNetRevealPage = mainMenuPage.goToPage(pageName);
    }

    @Then("^I assert that the title of the page contains: \"(.*)\"$")
    public void iAssertThatTheTitleOfThePageContains(String title) {
        Utils utils = new Utils();
        if (!title.equals("")) {
            assertThat(commonNetRevealPage.getHeader().getText().contains(title));
        } else if ((utils.isElementPresent(By.id(commonNetRevealPage.getsHeaderId())))
                || (utils.isElementPresent(By.id(commonNetRevealPage.getsAlternativeHeaderId())))) {
            assertThat(commonNetRevealPage.getHeader().getText().contains(title));
        } else {
            assertThat((commonNetRevealPage.getFooter().getText().contains("NRK-HOM")));
        }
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

    @Then("^I see successfully created Manual Alert with alert ID, status and description$")
    public void iSeeSuccessfullyCreatedManualAlertWithAlertIDStatusAndDescription() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.verifyAlertCreatedSuccessfully());
    }

    @Then("^I check if there is word \"(.*)\" in the file \"(.*)\"$")
    public void iCheckIfThereIsWordInTheFile(String word, String filePath) throws IOException {
        Utils utils = new Utils();
        Path tempPath = Paths.get(filePath);
        Path path = Paths.get(tempPath.getParent() + "/" + LocalDate.now() + "/" + tempPath.getFileName());
        assertThat(utils.isWordInTheFile(word, path)).isFalse();
    }

    @Then("^In the My Alerts section table there should be a column \"(.*)\"$")
    public void inTheMyAlertsSectionTableThereShouldBeAColumn(String name) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        assertThat(myAlertsPage.checkOpenForColumn(name)).isTrue();
    }

    @Then("^I double-check if Description column can be added to all alerts$")
    public void iDoubleCheckIfDescriptionColumnCanBeAddedToAllAlerts() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectDescriptionToBeVisible();
        assertThat(allAlertsPage.isDescriptionVisible()).isTrue();
        allAlertsPage.selectDescriptionToBeInvisible();
        assertThat(allAlertsPage.isDescriptionVisible()).isFalse();
    }

    @Then("^I double-check if Description column can be added to my alerts$")
    public void iDoubleCheckIfDescriptionColumnCanBeAddedToMyAlerts() {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.selectDescriptionToBeVisible();
        assertThat(myAlertsPage.isDescriptionVisible()).isTrue();
        myAlertsPage.selectDescriptionToBeInvisible();
        assertThat(myAlertsPage.isDescriptionVisible()).isFalse();
    }

    @When("^I open alert in status \"(.*)\"$")
    public void iOpenAlertInStatus(String status) {
        allAlertsPage.openAlertInStatus(status);
    }

    @When("^I click on \"(.*)\" alert link on All Alerts$")
    public void iClickOnFirstAlertLinkOnAllAlerts(String row) {
        allAlertsPage.openAlertFromListWithRow(row);
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list All Alerts Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListAllAlertsPage(String option) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list My Alerts Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListMyAlertsPage(String option) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        assertThat(myAlertsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "Alert Details Manual Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListAlertDetailsManualPage(String option) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "Create Alert Page \"(.*)\"$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListCreateAlertPage(String option,
                                                                                                 String screenNumber) {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        assertThat(createAlertPage.isOrgUnitOptionPresent(option, screenNumber)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list All Cases Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListAllCasesPage(String option) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list My Cases Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListMyCasesPage(String option) {
        myActiveCasesPage = MyActiveCasesPage.initMyActiveCasesPage();
        assertThat(myActiveCasesPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list Search Case Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListSearchCasePage(String option) {
        searchCasePage = SearchCasePage.initSearchCasePage();
        assertThat(searchCasePage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @When("^I am providing and submitting a search criteria on My Cases:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnMyAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setMyCasesList(list);
        myCasesPage = MyCasesPage.initMyCasesPage();
        myCasesPage.fillMyCasesFields(simpleSupport.getMyCases());
        myCasesPage.clickSearch();
    }

    @When("^I click on \"(.*)\" alert link on My Cases$")
    public void iClickOnAlertLinkOnMyCases(String row) {
        myCasesPage.openCaseFromListWithRow(row);
    }

    @Then("^I assert that the value \"(.*)\" is present in the list$")
    public void iAssertThatTheValueIsPresentInTheList(String value) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isElementPresentOnPlusMinusList(value)).isTrue();
    }

    @When("^I am providing and submitting a search criteria on Create Case:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnCreateCase(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateCaseList(list);
        createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.fillCreateCaseFields(simpleSupport.getCreateCase());
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "All Minor Group Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListAllMinorGroupPage(String option) {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        assertThat(allMinorGroupsPage.isOrgUnitOptionPresent(option)).isFalse();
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

    /**
     * @param id - Searched Alert Id,
     *           if set to "saved" will get this parameter from commonDataContainer.getValue("alertId")
     */
    @When("^I am searching for alert with ID \"(.*)\" on all alerts page$")
    public void iAmSearchingForAlertWithIdOnAllAlertsPage(String id) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickClear();
        allAlertsPage.fillSearchAlertIdField(id);
        allAlertsPage.fillTypeSubType("");
        allAlertsPage.clickSearch();
    }

    @Then("^I assert that Scenario Name popup on all alerts page contains more than \"(.*)\" characters$")
    public void iAssertThatScenarioNamePopupOnAllAlertsPageContainsMoreThanCharacters(String numberOfChars) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.getNumberOfCharsScenarioNamePopup() > Integer.parseInt(numberOfChars)).isTrue();
    }

    @When("^I filter Scenario name on all alerts page using: \"(.*)\"$")
    public void iFilterScenarioNameOnAllAlertsPageUsing(String value) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.filterResultsTableByScenarioName(value);
    }

    @Then("^I see exactly: \"(.*)\" rows in All Alerts section$")
    public void iSeeExactlyRowsInAllAlertsSection(String rowNumber) {
        assertThat(allAlertsPage.getListOfAlertsSearchResults().size()).isEqualTo(Integer.parseInt(rowNumber));
    }

    @When("^I am searching for alert with ID \"(.*)\" on My alerts page$")
    public void iAmSearchingForAlertWithIdOnMyAlertsPage(String id) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.fillDateFromField("01/05/2009");
        myAlertsPage.fillSearchAlertIdField(id);
        myAlertsPage.clickSearch();
    }

    @Then("^I assert that Scenario Name popup on my alerts page contains more than \"(.*)\" characters$")
    public void iAssertThatScenarioNamePopupOnMyAlertsPageContainsMoreThanCharacters(String numberOfChars) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        assertThat(myAlertsPage.getNumberOfCharsScenarioNamePopup() > Integer.parseInt(numberOfChars)).isTrue();
    }

    @When("^I filter Scenario name on my alerts page using: \"(.*)\"$")
    public void iFilterScenarioNameOnMyAlertsPageUsing(String value) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.filterResultsTableByScenarioName(value);
    }

    @Then("^I see exactly: \"(.*)\" rows in My Alerts section$")
    public void iSeeExactlyRowsInMyAlertsSection(String rowNumber) {
        assertThat(myAlertsPage.getListOfAlertsSearchResults().size()).isEqualTo(Integer.parseInt(rowNumber));
    }

    @Then("^I assert that Creation Date from All Alerts screen is in correct format$")
    public void iAssertThatCreationDateFromAllAlertsScreenIsInCorrectFormat() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.utils.checkDateFormat(allAlertsPage.getFirstCreationDate())).isTrue();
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

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "Case Details Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListCaseDetailsPage(String option) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I verify the list of Alert reasons$")
    public void iVerifyTheListOfAlertReasons(DataTable dataTable) {
        alertReasonPage = AlertReasonPage.initAlertReasonPage();
        assertThat(alertReasonPage.verifyAlertReason(dataTable)).isTrue();
    }

    @When("^I save Alert ID from alert details page$")
    public void iSaveAlertIDFromAlertDetailsPage() {
        pnCAlertDetailsPage = PnCAlertDetailsPage.initPnCAlertDetailsPage();
        pnCAlertDetailsPage.saveAlertId();
    }

    @Then("^I assert that the alert with ID \"(.*)\" is in the list with status \"(.*)\"$")
    public void iAssertThatTheAlertWithIDIsInTheListWithStatus(String alertId, String status) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.theAlertStatusIs(alertId, status)).isTrue();
    }

    @And("^I chose key action \"([^\"]*)\" from the Alert Details Page$")
    public void iChoseKeyActionFromTheAlertDetailsPage(String keyAction) {
        pnCAlertDetailsPage = PnCAlertDetailsPage.initPnCAlertDetailsPage();
        pnCAlertDetailsPage.selectAlertAction(keyAction);
    }

    @When("^I click on Audit Log on Alert Detail section$")
    public void iClickOnAuditLogOnAlertDetailSection() {
        pnCAlertDetailsPage = PnCAlertDetailsPage.initPnCAlertDetailsPage();
        pnCAlertDetailsPage.goToAuditLog();
    }

    @When("^I select the action dropdown in the Audit log screen as \"([^\"]*)\" and click on Search$")
    public void iSelectTheActionDropdownInTheAuditLogScreenAsAndClickOnSearch(String dropdownName) {
        auditLogPage = AuditLogPage.initAuditLogPage();
        auditLogPage.selectFromActionDropdown(dropdownName);
    }

    @And("^I sort the results of Audit Log by date$")
    public void iSortTheResultsOfAuditLogByDate() {
        auditLogPage = AuditLogPage.initAuditLogPage();
        auditLogPage.sortResultByDate();
    }

    @And("^I select action type: \"([^\"]*)\" in Alert Detail Page$")
    public void iSelectActionTypeInAlertDetailPage(String actionName) {
        pnCAlertDetailsPage = PnCAlertDetailsPage.initPnCAlertDetailsPage();
        pnCAlertDetailsPage.selectAlertAction(actionName);
    }

    @And("^I select action Assign to user \"([^\"]*)\" with reason \"([^\"]*)\" in Alert Detail Page$")
    public void iSelectActionAssignToUserWithReasonInAlertDetailPage(String userName, String reason) {
        pnCAlertDetailsPage = PnCAlertDetailsPage.initPnCAlertDetailsPage();
        pnCAlertDetailsPage.selectAlertAction("Assign");
        alertAssignPage = AlertAssignPage.initAlertAssignPage();
        alertAssignPage.clickOnTheUser(userName);
        alertReasonPage = AlertReasonPage.initAlertReasonPage();
        alertReasonPage.assignUserWithReason(reason);
    }


    @And("^I search for user \"([^\"]*)\" and assign alert to him with reason \"([^\"]*)\"$")
    public void iSearchForUserAndAssignAlertToHimWithReason(String userName, String reason) {
        alertAssignPage = AlertAssignPage.initAlertAssignPage();
        alertAssignPage.clickOnTheUser(userName);
        alertReasonPage = AlertReasonPage.initAlertReasonPage();
        alertReasonPage.assignUserWithReason(reason);

    }

    @And("^I verify the list of Alert reasons in Alerts Details:$")
    public void iVerifyTheListOfAlertReasonsInAlertsDetails(DataTable dataTable) {
        alertReasonPage = AlertReasonPage.initAlertReasonPage();
        assertThat(alertReasonPage.verifyAlertReason(dataTable)).isTrue();
    }

    @And("^I search for user \"([^\"]*)\" on Assign Alert Screen$")
    public void iSearchForUserOnAssignAlertScreen(String userName) {
        alertAssignPage = AlertAssignPage.initAlertAssignPage();
        alertAssignPage.clickOnTheUser(userName);
    }

    @And("^I assign user to it with reason \"([^\"]*)\" on Assign Alert Screen$")
    public void iAssignUserToItWithReasonOnAssignAlertScreen(String reason) {
        alertReasonPage = AlertReasonPage.initAlertReasonPage();
        alertReasonPage.assignUserWithReason(reason);

    }

    @And("^I click on \"([^\"]*)\" key action on Alert Details$")
    public void iClickOnKeyActionOnAlertDetails(String keyActionName) {
        pnCAlertDetailsPage = PnCAlertDetailsPage.initPnCAlertDetailsPage();
        pnCAlertDetailsPage.selectAlertAction(keyActionName);
    }

    @And("^I perform key action after verification$")
    public void iPerformKeyActionAfterVerification() {
        alertReasonPage = AlertReasonPage.initAlertReasonPage();
        alertReasonPage.saveReasonAndCommend();
    }

    @And("^I choose option \"([^\"]*)\" from select in Alert Reason dropdown$")
    public void iChooseOptionFromSelectInAlertReasonDropdown(String reason) {
        alertReasonPage = AlertReasonPage.initAlertReasonPage();
        alertReasonPage.selectElementFromDropdownByOption(reason);
    }

    @And("^I add default comment to Alert Reason key action$")
    public void iAddDefaultCommentToAlertReasonKeyAction() {
        alertReasonPage = AlertReasonPage.initAlertReasonPage();
        alertReasonPage.addDefaultComment();
    }

    @And("^I open first alert in All Alerts Page$")
    public void iOpenFirstAlertInAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickFirstAlert();
    }

    @And("^I perform mass action \"([^\"]*)\" on \"([^\"]*)\" alerts from All Alerts Page$")
    public void iPerformMassActionOnAlertsFromAllAlertsPage(String massAction, String alertsAmount) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        //allAlertsPage.chooseNotLockedAlerts(massAction,alertsAmount);
    }

    @And("^I check value of field$")
    public void iCheckValueOfField() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.printsValues("3");
    }

    @And("^I assert date from Audit Log with date saved to temporary container$")
    public void iAssertDateFromAuditLogWithDateSavedToTemporaryContainer() {
        auditLogPage = AuditLogPage.initAuditLogPage();
        assertThat(DateFromServer.getSavedDateFromCommonContainer())
                .matches(auditLogPage.substringDateFromDateField());
    }

    @And("^I fill the rest of fraud options:$")
    public void iFillTheRestOfFraudOptions(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setFraudCriteria(list);
        alertFraudPage = AlertFraudPage.initAlertFraudPage();
        alertFraudPage.fillAllFraudFields(list);
    }

    @And("^I fill all fields in create new case page:$")
    public void iFillAllFieldsInCreateNewCasesPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateCaseList(list);
        createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.fillCreateCaseFieldsWithAlternativeId(simpleSupport.getCreateCase());
    }

    @And("^I click on save button on create new case page$")
    public void iClickOnSaveButtonOnCreateNewCasePage() {
        createCasePage.clickOnSaveButton();
    }

    @When("^I assert assigned to field in Case Page \"([^\"]*)\"$")
    public void iAssertAssignedToFieldInCasePage(String assignedTo) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getAssignedToValue()).matches(assignedTo);
    }

    @When("^I click on Audit Log on Case Detail section on Case Page$")
    public void iClickOnAuditLogOnAlertDetailSectionOnCasePage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.goToAuditLog();
    }

    @And("^I open first not locked alert on All Alerts Page$")
    public void iOpenFirstNotLockedAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.openNotLockedAlert();
    }

    @And("^I save case id from alert detail page$")
    public void iSaveCaseIdFromAlertDetailPage() {
        pnCAlertDetailsPage = PnCAlertDetailsPage.initPnCAlertDetailsPage();
        pnCAlertDetailsPage.saveCaseIdToCommonDataContainer();
    }

    @And("^I am providing and submitting a search criteria on All Cases:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnAllCases(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllCasesSearch(list);
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickClear();
        allCasesPage.fillAllCasesFields(list);
        allCasesPage.clickSearch();
    }

    @Then("^I assert that field \"([^\"]*)\" is displayed in Audit Log$")
    public void iAssertThatFieldIsDisplayedInAuditLog(String columnName) {
        auditLogPage = AuditLogPage.initAuditLogPage();
        assertThat(auditLogPage.checkIsColumnDisplayedByName(columnName)).isTrue();
    }

    @And("^I check is button \"([^\"]*)\" present on Audit Log Page$")
    public void iCheckIsButtonPresentOnAuditLogPage(String buttonName) {
        auditLogPage = AuditLogPage.initAuditLogPage();
        auditLogPage.checkIsColumnDisplayedByName(buttonName);
    }

    @And("^I check is export button is displayed on Alert Log$")
    public void iCheckIsExportButtonIsDisplayedOnAlertLog() {
        auditLogPage = AuditLogPage.initAuditLogPage();
        auditLogPage.isExportIconDisplayed();
    }

    @And("^I check more then one not lock alert on all alerts page$")
    public void iCheckMoreThenOneNotLockAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.checkNotLockedAlert();
    }

    @And("^I perform mass action \"([^\"]*)\" on All Alerts Page$")
    public void iPerformMassActionOnAllAlertsPage(String MAName) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.performMultiActionByMAName(MAName);
    }


    @And("^I clear all fields at All Cases$")
    public void iClearAllFieldsAtAllCases() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickClear();
    }

    @And("^I click on search at All Cases$")
    public void iClickOnSearchAtAllCases() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickSearch();
    }

    @And("^I click on first case listed on All Cases Page$")
    public void iClickOnFirstCaseListedOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickOnFirstCaseListed();
    }

    @And("^I fill all fields in Case Details Page$")
    public void iFillAllFieldsInCaseDetailsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setUpdateCaseList(list);
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.editAndUpdateFields(list);
    }

    @And("^I click on Update Case Details button$")
    public void iClickOnUpdateCaseDetailsButton() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickUpdate();
    }

    @And("^I check first alert on the list$")
    public void iCheckFirstAlertOnTheList() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.checkFirstAlertOnList();
    }

    @And("^I click on Attach New Note To Selected Alert icon$")
    public void iClickOnAttachNewNoteToSelectedAlertIcon() {
        alertNotePage = AlertNotePage.initAlertNotePage();
        alertNotePage.clickOnAttachNoteIcon();
    }

    @And("^I wait for Add Note dialog to be visible$")
    public void iWaitForAddNoteDialogToBeVisible() {
        alertNotePage = AlertNotePage.initAlertNotePage();
        alertNotePage.waitForNotePopUpVisibility();
    }

    @And("^I enter note less then max chars to alert$")
    public void iEnterNoteLessThenMaxCharsToAlert() {
        alertNotePage = AlertNotePage.initAlertNotePage();
        alertNotePage.enterTheNoteIntoDialogBoxOnAllAlertPage();
    }

    @And("^I click on Save button on Note dialog box$")
    public void iClickOnSaveButtonOnNoteDialogBox() {
        alertNotePage = AlertNotePage.initAlertNotePage();
        alertNotePage.clickSaveNote();
    }

    @And("^I add note more then max chars to alert$")
    public void iAddNoteMoreThenMaxCharsToAlert() {
        alertNotePage = AlertNotePage.initAlertNotePage();
        alertNotePage.enterInvalidLengthNoteIntoDialogBoxOnAllAlertPage();
    }

    @Then("^Error validation prompt is displayed on All Alert Page$")
    public void errorValidationPromptIsDisplayedOnAllAlertPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.checkIsErrorPromptVisible()).isTrue();

    }

    @And("^I click on first alert listed on All Alerts page$")
    public void iClickOnFirstAlertListedOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickOnFirstAlertOnList();
    }

    @And("^I click on Unlink in Key Actions on Alert Details Page$")
    public void iClickOnUnlinkInKeyActionsOnAlertDetailsPage() {
        pnCAlertDetailsPage = PnCAlertDetailsPage.initPnCAlertDetailsPage();
        pnCAlertDetailsPage.clickOnUnlinkInKA();
    }

    @And("^I click on save button on Alert Reason key action$")
    public void iClickOnSaveButtonOnAlertReasonKeyAction() {
        alertReasonPage = AlertReasonPage.initAlertReasonPage();
        alertReasonPage.saveReasonAndCommend();
    }

    @And("^I choose option \"([^\"]*)\" from Reason dropdown on Alert Action Screen$")
    public void iChooseOptionFromReasonDropdownOnAlertActionScreen(String dropdownOption) {
        alertReasonPage = AlertReasonPage.initAlertReasonPage();
        alertReasonPage.selectReasonFromDropdown(dropdownOption);
    }

    @And("^I open first Case on All Cases List$")
    public void iOpenFirstCaseOnAllCasesList() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickOnFirstCaseListed();
    }

    @And("^I click on Entities Icon$")
    public void iClickOnEntitiesIcon() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnEntitiesIcon();
    }

    @And("^I click on Current Alerts Tab$")
    public void iClickOnCurrentAlertsTab() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnCurrentAlertsTab();
    }

    @And("^I save Alert ID that is first listed on Current Alerts Page$")
    public void iSaveAlertIDThatIsFirstListedOnCurrentAlertsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.saveFirstAlertIdListedInCurrentAlertsTabOnCase();
    }

    @And("^I click on Unlink icon on first listed alert$")
    public void iClickOnUnlinkIconOnFirstListedAlert() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.unlinkFirstListedAlertInCurrentAlertsTab();
    }

    @And("^I click on Case Details text button$")
    public void iClickOnCaseDetailsTextButton() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.goBackToCaseDetailsUsingCaseDetailsLink();
    }

    @And("^I fill text field with default text on Notification Page$")
    public void iFillTextFieldWithDefaultTextOnNotificationPage() {
        notificationPage = NotificationPage.initNotificationPage();
        notificationPage.fillTextArea();
    }

    @And("^I send notification for selected user on selected alerts$")
    public void iSendNotificationForSelectedUserOnSelectedAlerts() {
        notificationPage = NotificationPage.initNotificationPage();
        notificationPage.saveNotification();
    }

    @And("^I chose key action \"([^\"]*)\" from the Case Details Page$")
    public void iChoseKeyActionFromTheCaseDetailsPage(String keyAction) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectCaseAction(keyAction);
    }

    @And("^I choose option \"([^\"]*)\" from Reason dropdown on Case Action Screen$")
    public void iChooseOptionFromReasonDropdownOnCaseActionScreen(String reason) {
        caseReasonPage = CaseReasonPage.initCaseReasonPage();
        caseReasonPage.selectReasonFromDropdown(reason);
    }

    @And("^I verify the list of Case reasons in Case Details:$")
    public void iVerifyTheListOfCaseReasonsInCaseDetails(DataTable dataTable) {
        caseReasonPage = CaseReasonPage.initCaseReasonPage();
        assertThat(caseReasonPage.verifyCaseReason(dataTable)).isTrue();
    }

    @And("^I perform key action after verification on Case Reason Page$")
    public void iPerformKeyActionAfterVerificationOnCaseReasonPage() {
        caseReasonPage = CaseReasonPage.initCaseReasonPage();
        caseReasonPage.saveReasonAndCommend();
    }

    @And("^I open first not locked case on All Cases Page$")
    public void iOpenFirstNotLockedCaseOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.firstNotLockedCase();
    }

    @And("^I add default comment to Case Reason key action$")
    public void iAddDefaultCommentToCaseReasonKeyAction() {
        caseReasonPage = CaseReasonPage.initCaseReasonPage();
        caseReasonPage.addDefaultComment();
    }

    @And("^I go to linked case to the alert from Alert Details$")
    public void iGoToLinkedCaseToTheAlertFromAlertDetails() {
        pnCAlertDetailsPage = PnCAlertDetailsPage.initPnCAlertDetailsPage();
        pnCAlertDetailsPage.goToCaseLinkedToAlert();
    }

    //W
    @And("^I click on Subjects icon$")
    public void iClickOnSubjectsIcon() {
        pnCAlertDetailsPage = PnCAlertDetailsPage.initPnCAlertDetailsPage();
        pnCAlertDetailsPage.clickOnSubjectsIcon();
    }

    @And("^I click on Create Personal Subject icon$")
    public void iClickOnCreatePersonalSubjectIcon() {
        //to do
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.createNewPersonalSubject();
    }

    @And("^I click on Submit button on New Subject Popup$")
    public void iClickOnSubmitButtonOnNewSubjectPopup() {
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.clickOnSubmitButton();
    }

    @And("^I am providing and submitting data for new Subject$")
    public void iAmProvidingAndSubmittingDataForNewSubject(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllSubjectsData(list);
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.fillNewSubjectsFields(list);
    }

    @And("^I click on Create Corporate Subject icon$")
    public void iClickOnCreateCorporateSubjectIcon() {
        //to do
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.createNewCorporateSubject();
    }

    @And("^I fill the rest of fraud options for Cases:$")
    public void iFillTheRestOfFraudOptionsForCases(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setFraudCriteria(list);
        caseFraudPage = CaseFraudPage.initAlertFraudPage();
        caseFraudPage.fillAllFraudFields(list);
    }

    @And("^I search for user \"([^\"]*)\" on Assign Case Screen$")
    public void iSearchForUserOnAssignCaseScreen(String userName) {
        caseAssignPage = CaseAssignPage.initCaseAssignPage();
        caseAssignPage.clickOnTheUser(userName);
    }

    @And("^I perform mass action \"([^\"]*)\" on All Cases Page$")
    public void iPerformMassActionOnAllCasesPage(String MAName) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.performMultiActionByMAName(MAName);
    }

    @And("^I check more then one not lock case on all cases page$")
    public void iCheckMoreThenOneNotLockCaseOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.checkMoreThenOneNotLockedAlert();
    }

    @And("^I am searching for case with ID \"([^\"]*)\" on all case page$")
    public void iAmSearchingForCaseWithIDOnAllCasePage(String id) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickClear();
        allCasesPage.fillSearchCaseIdField(id);
        allCasesPage.clickSearch();
    }

    @And("^I save date to CommonContainer$")
    public void iSaveDateToCommonContainer() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.dateFromServer.saveDateToCommonContainer();
    }

    @Then("^Error validation prompt is displayed on All Cases Page$")
    public void errorValidationPromptIsDisplayedOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.checkIsErrorPromptVisible()).isTrue();
    }

    @And("^I click on Attach New Note To Selected Case icon$")
    public void iClickOnAttachNewNoteToSelectedCaseIcon() {
        caseNotePage = CaseNotePage.initCaseNotePage();
        caseNotePage.clickOnAttachNoteIcon();
    }

    @And("^I wait for Add Note Case dialog to be visible$")
    public void iWaitForAddNoteCaseDialogToBeVisible() {
        caseNotePage = CaseNotePage.initCaseNotePage();
        caseNotePage.waitForNotePopUpVisibility();
    }

    @And("^I enter note less then max chars to case$")
    public void iEnterNoteLessThenMaxCharsToCase() {
        caseNotePage = CaseNotePage.initCaseNotePage();
        caseNotePage.enterTheNoteIntoDialogBoxOnAllAlertPage();
    }

    @And("^I click on Save button on Case Note dialog box$")
    public void iClickOnSaveButtonOnCaseNoteDialogBox() {
        caseNotePage = CaseNotePage.initCaseNotePage();
        caseNotePage.clickSaveNote();
    }

    @And("^I add note more then max chars to case$")
    public void iAddNoteMoreThenMaxCharsToCase() {
        caseNotePage = CaseNotePage.initCaseNotePage();
        caseNotePage.enterInvalidLengthNoteIntoDialogBoxOnAllAlertPage();
    }

    @And("^I click on Link Another Subject icon$")
    public void iClickOnLinkAnotherSubjectIcon() {
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.clickOnLinkAnotherSubject();
    }

    @And("^I click on Unlink icon on first listed Subject$")
    public void iClickOnUnlinkIconOnFirstListedSubject() {
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.clickOnUnlinkFirstListedSubject();

    }

    @And("^I am providing and submitting a search criteria on Subject Search:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnSubjectSearch(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setSubjectSearch(list);
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.fillSearchSubjectsFields(list);
        subjectsAlertPage.clickSearch();
    }

    @And("^I check first Subject on the list$")
    public void iCheckFirstSubjectOnTheList() {
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.checkFirstSubjectInSearchResult();
    }

    @And("^I click on Link Subject to Current Alert icon$")
    public void iClickOnLinkSubjectToCurrentAlertIcon() {
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.clickOnLinkToCurrentAlertIcon();
    }

    @And("^I open first not locked Subject on the list$")
    public void iOpenFirstSubjectOnTheList() {
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.openFirstNotLockedListedSubject();
    }

    @And("^I enter Date Of Birth to Subject$")
    public void iEnterDateOfBirthToSubject() {
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.enterValidDateOfBirthToEditSubject();
    }

    @And("^I click on Save on Subject$")
    public void iClickOnSaveOnSubject() {
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.clickOnSaveSubject();
    }

    @And("^I click on Audit Log on Subject Page$")
    public void iClickOnAuditLogOnSubjectPage() {
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.clickOnSubjectAuditLog();
    }

    @Then("^I assert field action \"([^\"]*)\" saved in Subjects Audit Log$")
    public void iAssertFieldActionSavedInSubjectsAuditLog(String action) {
        auditLogSubjectPage = AuditLogSubjectPage.initAuditLogSubjectPage();
        String action1 = auditLogSubjectPage.takeValueFromAuditLogTable("action");
        fixStingVariable(action1);
        fixStingVariable(action);
        assertThat(action1).contains(action);
    }

    @And("^I click on Copy Subject icon$")
    public void iClickOnCopySubjectIcon() {
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.clickCopyFirstListedSubject();
    }

    @And("^I am providing and submitting data for new copied Subject$")
    public void iAmProvidingAndSubmittingDataForNewCopiedSubject(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setSubjectSearch(list);
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.waitForSaveCopyButton();
        subjectsAlertPage.fillCopiedSubjectsFields(list);
        subjectsAlertPage.clickOnSaveCopySubject();
    }

    @And("^I sort subject by personal type$")
    public void iSortSubjectByPersonalType() {
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.clickTwiceOnSubjectTypeColumnHeader();
    }

    @And("^I click on Tasks icon$")
    public void iClickOnTasksIcon() {
        pnCAlertDetailsPage = PnCAlertDetailsPage.initPnCAlertDetailsPage();
        pnCAlertDetailsPage.clickOnTasksIcon();
    }

    @And("^I click on Add New Task icon$")
    public void iClickOnAddNewTaskIcon() {
        pnCAlertDetailsPage = PnCAlertDetailsPage.initPnCAlertDetailsPage();
        pnCAlertDetailsPage.clickOnNewTasksIcon();
    }

    @And("^I am providing and submitting a search criteria on New Task:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnNewTask(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        taskPage = TaskPage.initTaskPage();
        taskPage.fillAllNewTaskFields(list);
    }

    @And("^I click on Save on New Task Alert$")
    public void iClickOnSaveOnNewTaskAlert() {
        taskPage = TaskPage.initTaskPage();
        taskPage.clickOnSaveNewTaskButton();
    }

    @And("^I fill all fields in create new case group page:$")
    public void iFillAllFieldsInCreateNewCaseGroupPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        createMinorGroupPage = CreateMinorGroupPage.initCreateMyMinorGroupsPage();
        createMinorGroupPage.fillAllFields(list);
    }

    @And("^I save and create new Case Group$")
    public void iSaveAndCreateNewCaseGroup() {
        createMinorGroupPage = CreateMinorGroupPage.initCreateMyMinorGroupsPage();
        createMinorGroupPage.saveAndCreateMinorGroup();
    }

    @And("^I pick status \"([^\"]*)\" from select on Audit Log$")
    public void iPickStatusFromSelectOnAuditLog(String value) {
        auditLogPage = AuditLogPage.initAuditLogPage();
        auditLogPage.selectElementFromActionDropdown(value);
    }

    @And("^I check \"([^\"]*)\" not lock alert on all alerts page$")
    public void iCheckNotLockAlertOnAllAlertsPage(String alertsToBeFound) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.checkNotLockedAlert(alertsToBeFound);
    }

    @And("^I pick status \"([^\"]*)\" from select on Case Audit Log$")
    public void iPickStatusFromSelectOnCaseAuditLog(String value) {
        auditLogCasePage = AuditLogCasePage.initAuditLogCasePage();
        auditLogCasePage.selectElementFromActionDropdown(value);
    }

    @And("^I sort result of Subject by Subject Type$")
    public void iSortResultOfSubjectBySubjectType() {
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.sortResultBySubjectTypeAlert();
    }

    @And("^I save name or last name from Subject to Common container$")
    public void iSaveNameOrLastNameFromSubjectToCommonContainer() {
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.saveNameOrLastName();
    }

    @And("^I search for saved subject on Subject Search Page$")
    public void iSearchForSavedSubjectOnSubjectSearchPage() {
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.searchForSavedSubjectName();
        subjectsAlertPage.clickSearch();
    }

    @And("^I click on Subjects icon on Case Details Page$")
    public void iClickOnSubjectsIconOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnSubjectsIcon();
    }

    @And("^I sort result of Subject by Subject Type Case Page$")
    public void iSortResultOfSubjectBySubjectTypeCasePage() {
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.sortResultBySubjectTypeCase();
    }

    @And("^I click on Tasks icon Case Page$")
    public void iClickOnTasksIconCasePage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnTasksIcon();
    }

    @And("^I click on Add New Task icon Case Page$")
    public void iClickOnAddNewTaskIconCasePage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnNewTasksIcon();
    }

    @And("^I am providing and submitting a search criteria on New Task Case Page:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnNewTaskCasePage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        taskCasePage = TaskCasePage.initTaskCasePage();
        taskCasePage.fillAllNewTaskFields(list);
    }

    @And("^I click on Commentary on Alert Details Page$")
    public void iClickOnCommentaryOnAlertDetailsPage() {
        alertCommentaryPage = AlertCommentaryPage.initAlertCommentaryPage();
        alertCommentaryPage.clickOnCommentary();
    }

    @And("^I clear and provide new description for Task:$")
    public void iClearAndProvideNewDescriptionForTask(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        taskPage = TaskPage.initTaskPage();
        //  taskPage.clearDescriptionOnTask();
        taskPage.fillAllNewTaskFields(list);
    }

    @And("^I click on first listed task$")
    public void iClickOnFirstListedTask() {
        taskPage = TaskPage.initTaskPage();
        taskPage.clickOnFirstListedTask();
    }

    @And("^I click Return To Previous Page button$")
    public void iClickReturnToPreviousPageButton() {
        taskPage = TaskPage.initTaskPage();
        taskPage.clickOnReturnToPreviousPageButton();
    }

    @And("^I click on Unlink icon on first listed task$")
    public void iClickOnUnlinkIconOnFirstListedTask() {
        taskPage = TaskPage.initTaskPage();
        taskPage.unlinkFirstListedTask();
    }

    @And("^I wait for result of Audit Log to be visible$")
    public void iWaitForResultOfAuditLogToBeVisible() {
        auditLogPage = AuditLogPage.initAuditLogPage();
        auditLogPage.waitForResultsVisible();
    }

    @And("^I perform commentary action \"([^\"]*)\"$")
    public void iPerformCommentaryAction(String action) {
        alertCommentaryPage = AlertCommentaryPage.initAlertCommentaryPage();
        alertCommentaryPage.performCommentaryAction(action);
    }

    @And("^I fill all information for email form:$")
    public void iFillAllInformationForEmailForm(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        sendEmailPage = SendEmailPage.initNotificationPage();
        sendEmailPage.fillEmailFormFields(list);
    }

    @And("^I send email to user$")
    public void iSendEmailToUser() {
        sendEmailPage = SendEmailPage.initNotificationPage();
        sendEmailPage.sendEmail();
    }

    @And("^I add default email message to email$")
    public void iAddDefaultEmailMessageToEmail() {
        sendEmailPage = SendEmailPage.initNotificationPage();
        sendEmailPage.addDefaultEmailMessage();
    }

    @And("^I am providing and submitting criteria on Close Not Investigated action:$")
    public void iAmProvidingAndSubmittingCriteriaOnCloseNotInvestigatedAction(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        homePage = HomePage.initHomePage();
        homePage.fillCloseNotInvestigateFields(list);
    }

    @And("^I click on Queued Claim Alerts tab$")
    public void iClickOnQueuedClaimAlertsTab() {
        homePage = HomePage.initHomePage();
        homePage.clickOnQueuedClaimAlertsTab();
    }

    @And("^I click on save button on Close Not Investigated action$")
    public void iClickOnSaveButtonOnCloseNotInvestigatedAction() {
        homePage = HomePage.initHomePage();
        homePage.saveNotInvestigatedAlert();
    }

    @And("^I check more then one not lock alert on Queued Alert Home page$")
    public void iCheckMoreThenOneNotLockAlertOnQueuedAlertHomePage() {
        homePage = HomePage.initHomePage();
        homePage.checkNotLockedAlert();
    }

    @And("^I click on Commentary on Case Details Page$")
    public void iClickOnCommentaryOnCaseDetailsPage() {
        caseCommentaryPage = CaseCommentaryPage.initCaseCommentaryPage();
        caseCommentaryPage.clickOnCommentary();
    }

    @And("^I perform commentary action \"([^\"]*)\" on Case Commentary Page$")
    public void iPerformCommentaryActionOnCaseCommentaryPage(String action) {
        caseCommentaryPage = CaseCommentaryPage.initCaseCommentaryPage();
        caseCommentaryPage.performCommentaryAction(action);
    }

    @And("^I check more then one not lock alert in status \"([^\"]*)\" on Queued Alert Home page$")
    public void iCheckMoreThenOneNotLockAlertInStatusOnQueuedAlertHomePage(String status) {
        homePage = HomePage.initHomePage();
        homePage.checkNotLockedAlertWithStatus(status);
    }

    @And("^I open first not locked alert in status \"([^\"]*)\" on Queued Alerts$")
    public void iOpenFirstNotLockedAlertInStatusOnQueuedAlerts(String status) {
        homePage = HomePage.initHomePage();
        homePage.clickOnFirstNotLockedWithStatus(status);
    }

    @And("^I Assign alert in status \"([^\"]*)\" to me on Queued Alert Page$")
    public void iAssignAlertInStatusToMeOnQueuedAlertPage(String status) {
        homePage = HomePage.initHomePage();
        homePage.clickAssignToMeWithStatus(status);
    }

    @And("^I open Attach File Page on Alert Details Page$")
    public void iOpenAttachFilePageOnAlertDetailsPage() {
        alertAttachFilePage = AlertAttachFilePage.initAlertAttachFilePage();
        alertAttachFilePage.clickOnAttachTabIcon();
    }

    @And("^I click on attach new file on Attach File Page$")
    public void iClickOnAttachNewFileOnAttachFilePage() {
        alertAttachFilePage = AlertAttachFilePage.initAlertAttachFilePage();
        alertAttachFilePage.clickOnAttachNewFile();
    }

    @And("^I fill and submit all the fields for new file on Attach File Page:$")
    public void iFillAndSubmitAllTheFieldsForNewFileOnAttachFilePage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAttachFile(list);
        alertAttachFilePage = AlertAttachFilePage.initAlertAttachFilePage();
        alertAttachFilePage.fillAllFieldsForAttachingNewFile(simpleSupport.getAttachFile(), list);
    }

    @And("^I finalize attaching file after verification$")
    public void iFinalizeAttachingFileAfterVerification() {
        alertAttachFilePage = AlertAttachFilePage.initAlertAttachFilePage();
        alertAttachFilePage.attachFile();
    }

    @And("^I pass default path to \"([^\"]*)\" file on Attach File$")
    public void iPassDefaultPathToFileOnAttachFile(String fileType) {
        alertAttachFilePage = AlertAttachFilePage.initAlertAttachFilePage();
        alertAttachFilePage.addPathToFile(fileType);
    }

    @And("^Error prompt is visible at Attach file page$")
    public void errorPromptIsVisibleAtAttachFilePage() {
        alertAttachFilePage = AlertAttachFilePage.initAlertAttachFilePage();
        alertAttachFilePage.isEmptyFilePromptDisplayed();
    }

    @And("^I click on cancel on any Page$")
    public void iClickOnCancelOnAnyPage() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.clickCancel();
    }

    @And("^I click on delete attachment on Attach File$")
    public void iClickOnDeleteAttachmentOnAttachFile() {
        alertAttachFilePage = AlertAttachFilePage.initAlertAttachFilePage();
        alertAttachFilePage.removeAttachment();
    }

    @And("^I open Attach File Page on Case Details Page$")
    public void iOpenAttachFilePageOnCaseDetailsPage() {
        caseAttachFilePage = CaseAttachFilePage.initCaseAttachFilePage();
        caseAttachFilePage.clickOnAttachTabIcon();
    }

    @And("^I sort the results of Attach File Log by date on \"([^\"]*)\" Page$")
    public void iSortTheResultsOfAttachFileLogByDateOnPage(String objectType) {
        switch (objectType.toLowerCase()) {
            case "alert":
                alAlertAttachFilePage = ALAlertAttachFilePage.initAuditLogAttachFilePage();
                alAlertAttachFilePage.sortResultByDate();
                break;
            case "case":
                alCaseAttachFilePage = ALCaseAttachFilePage.initALCaseAttachFilePage();
                alCaseAttachFilePage.sortResultByDate();
                break;
            default:
                System.out.println("Wrong value been passed please chose: alert or case.");
                break;
        }
    }

    @Then("^I assert field action \"([^\"]*)\" saved in \"([^\"]*)\" Audit Log$")
    public void iAssertFieldActionSavedInAuditLog(String action, String objectType) {
        String action1 = stepDefsHelper.returnCorrectCommentAuditLog(objectType,"action");
        String is = fixStingVariable(action1);
        String shouldBe = fixStingVariable(action);
        System.out.println("Value is " + is + " should be " + shouldBe);
        assertThat(is).contains(shouldBe);
    }

    @And("^I assert field performed by \"([^\"]*)\" saved in \"([^\"]*)\" Audit Log$")
    public void iAssertFieldPerformedBySavedInAuditLog(String performedBy, String objectType) {
        assertThat(stepDefsHelper.returnCorrectCommentAuditLog(objectType,"performed by"))
                .contains(performedBy);
    }

    @And("^I assert field reason \"([^\"]*)\" saved in \"([^\"]*)\" Audit Log$")
    public void iAssertFieldReasonSavedInAuditLog(String reason, String objectType) {
        String reason1 = stepDefsHelper.returnCorrectCommentAuditLog(objectType,"reason");
        //fixStingVariable(reason1);
        //fixStingVariable(reason);
        assertThat(fixStingVariable(reason1)).contains(fixStingVariable(reason));
    }

    @And("^I assert that status did not changed$")
    public void iAssertThatStatusDidNotChanged() {
        auditLogPage = AuditLogPage.initAuditLogPage();
        assertThat(auditLogPage.takeValueFromAuditLogTable("from status"))
                .matches(auditLogPage.takeValueFromAuditLogTable("to status"));
    }

    @And("^I assert field comment \"([^\"]*)\" saved in \"([^\"]*)\" Audit Log$")
    public void iAssertFieldCommentSavedInAuditLog(String comment, String objectType) {
        assertThat(stepDefsHelper.returnCorrectCommentAuditLog(objectType,"comment"))
                .contains(comment);
    }

    @And("^I assert field status from \"([^\"]*)\" saved in \"([^\"]*)\" Audit Log$")
    public void iAssertFieldStatusFromSavedInAuditLog(String fromStatus, String objectType) {
        String fromStatusWeb = stepDefsHelper.returnCorrectCommentAuditLog(objectType,"from status");
        assertThat(fixStingVariable(fromStatusWeb)).contains(fixStingVariable(fromStatus));
        
    }

    @And("^I assert field to status \"([^\"]*)\"saved in \"([^\"]*)\" Audit Log$")
    public void iAssertFieldToStatusSavedInAuditLog(String toStatus, String objectType) {
        String toStatusWeb = stepDefsHelper.returnCorrectCommentAuditLog(objectType,"to status");
        assertThat(fixStingVariable(toStatusWeb)).matches(fixStingVariable(toStatus));
    }

    @And("^I assert default field comment saved in \"([^\"]*)\" Audit Log$")
    public void iAssertDefaultFieldCommentSavedInAuditLog(String objectType) {
        assertThat(stepDefsHelper.returnCorrectCommentAuditLog(objectType,"comment"))
                .contains("Automatic Test");
    }

    @And("^I assert field date with dated added to comment at moment of action saved in \"([^\"]*)\" Audit Log$")
    public void iAssertFieldDateWithDatedAddedToCommentAtMomentOfActionSavedInAuditLog(String objectType) {
        assertThat(DateFromServer.getSavedDateFromCommonContainer())
                .contains(stepDefsHelper.returnCorrectDateFromCommentAuditLog(objectType.toLowerCase()));
    }

    @Then("^Success prompt is displayed on Any Page$")
    public void successPromptIsDisplayedOnAnyPage() {
        Utils utils = new Utils();
        utils.resetPageIfDead();
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.checkIsSuccessPromptVisible()).isTrue();
    }

    @Then("^I assert that \"([^\"]*)\" is \"([^\"]*)\" in Attached \"([^\"]*)\" Files List$")
    public void iAssertThatIsInAttachedFilesList(
            String columnNumber, String expectedResult, String objectType) {
        assertThat(stepDefsHelper.returnStringFromALAttachFile(columnNumber,objectType))
                .contains(expectedResult);
    }

    @And("^I assert that date in Common Container is same as in Attached \"([^\"]*)\" Files List$")
    public void iAssertThatDateInCommonContainerIsSameAsInAttachedFilesList(String objectType) {
        assertThat(DateFromServer.getSavedOnlyDateFromCommonContainer())
                .matches(stepDefsHelper.returnDateFromALAttachFile(objectType));
    }

    @And("^I open first Case on My Cases Page$")
    public void iOpenFirstCaseOnMyCasesPage() {
        myCasesPage = MyCasesPage.initMyCasesPage();
        myCasesPage.clickOnFirstNotLocked();
    }

    @And("^I perform mass action \"([^\"]*)\" on Subject Case Page$")
    public void iPerformMassActionOnSubjectCasePage(String MAName) {
        subjectsCasePage = SubjectsCasePage.initSubjectsCasePage();
        subjectsCasePage.performMultiActionByMAName(MAName);
    }

    @And("^I check more then one not lock subjects on cases page$")
    public void iCheckMoreThenOneNotLockSubjectsOnCasesPage() {
        subjectsCasePage = SubjectsCasePage.initSubjectsCasePage();
        subjectsCasePage.checkMoreThenOneSubject();
    }

    @And("^I wait for Add Note Case dialog to be visible on Subjects$")
    public void iWaitForAddNoteCaseDialogToBeVisibleOnSubjects() {
        subjectNotePage = SubjectNotePage.initSubjectNotePage();
        subjectNotePage.waitForNotePopUpVisibility();
    }

    @And("^I enter note less then max chars to case on Subjects$")
    public void iEnterNoteLessThenMaxCharsToCaseOnSubjects() {
        subjectNotePage = SubjectNotePage.initSubjectNotePage();
        subjectNotePage.enterTheNoteIntoDialogBoxOnAllAlertPage();
    }

    @And("^I add note more then max chars to case on Subjects$")
    public void iAddNoteMoreThenMaxCharsToCaseOnSubjects() {
        subjectNotePage = SubjectNotePage.initSubjectNotePage();
        subjectNotePage.enterInvalidLengthNoteIntoDialogBoxOnAllAlertPage();
    }

    @And("^I click on Save button on Case Note dialog box on Subject$")
    public void iClickOnSaveButtonOnCaseNoteDialogBoxOnSubject() {
        subjectNotePage = SubjectNotePage.initSubjectNotePage();
        subjectNotePage.clickSaveNote();
    }

    @And("^I select first not locked case on Select Cases Page$")
    public void iSelectFirstNotLockedCaseOnSelectCasesPage() {
        selectCasePage = SelectCasePage.initSelectCasePage();
        selectCasePage.selectNotLockedCase();
    }

    @And("^I click on delegate task on Edit Task Page$")
    public void iClickOnDelegateTaskOnEditTaskPage() {
        taskPage = TaskPage.initTaskPage();
        taskPage.delegateTask();
    }

    @And("^I click on Link an Alert to the Case button$")
    public void iClickOnLinkAnAlertToTheCaseButton() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnLinkAlertToCase();
    }

    @And("^I am providing and submitting a search criteria on Search Alerts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnSearchAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        searchAllAlertsPage = SearchAllAlertsPage.initSearchAllAlertsPage();
        searchAllAlertsPage.clickClear();
        searchAllAlertsPage.fillAllAlertsFields(list);
        searchAllAlertsPage.clickSearch();
    }

    @When("^I verify the \"([^\"]*)\" dropdown of Fraud Alert reasons:$")
    public void iVerifyTheDropdownOfFraudAlertReasons(String dropDown, DataTable dataTable) {
        alertFraudPage = AlertFraudPage.initAlertFraudPage();
        assertThat(alertFraudPage.verifyFraudReason(dataTable,dropDown)).isTrue();
    }

    @And("^I am providing and submitting a search criteria on Select Cases:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnSelectCases(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        selectCasePage = SelectCasePage.initSelectCasePage();
        selectCasePage.clickClear();
        selectCasePage.fillAllCasesFields(list);
        selectCasePage.clickSearch();
    }

    @And("^I am providing and submitting a search criteria on Select Cases Group:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnSelectCasesGroup(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        selectCaseGroupPage = SelectCaseGroupPage.initSelectCaseGroupPage();
        selectCaseGroupPage.clickClear();
        selectCaseGroupPage.fillAllCasesFields(list);
        selectCaseGroupPage.clickSearch();
    }

    @And("^I select first not locked case on Select Cases Group Page$")
    public void iSelectFirstNotLockedCaseOnSelectCasesGroupPage() {
        selectCaseGroupPage = SelectCaseGroupPage.initSelectCaseGroupPage();
        selectCaseGroupPage.selectNotLockedCase();
    }

    @And("^I click on Subject Name on Search Subject Page$")
    public void iClickOnSubjectNameOnSearchSubjectPage() {
        allSubjectsPage = AllSubjectsPage.initAllSubjectsPage();
        allSubjectsPage.selectFirstSubject();
    }

    @And("^I click on Linked Cases Tab on Case Entities$")
    public void iClickOnLinkedCasesTabOnCaseEntities() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnLinkedCasesTab();
    }

    @And("^I verify the case id listed on Cases Entities with case id saved in CDC$")
    public void iVerifyTheCaseIdListedOnCasesEntitiesWithCaseIdSavedInCDC() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.verifyCasesListedOnLinkedCaseTab();
    }

    @And("^I click on Link Another Case To This Case button$")
    public void iClickOnLinkAnotherCaseToThisCaseButton() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.linkToAnotherCaseButton();
    }

    @And("^I check \"([^\"]*)\" not lock case on all cases page$")
    public void iCheckNotLockCaseOnAllCasesPageString(String alertsToBeFound) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.checkNotLockedCase(alertsToBeFound);
    }

    @And("^I unlock all closed session on Lock Manager Page$")
    public void iUnlockAllClosedSessionOnLockManagerPage() {
        lockManagerPage = LockManagerPage.initLockManager();
        lockManagerPage.unlockSessions();
    }

    @And("^I click on Unlink icon on first listed case$")
    public void iClickOnUnlinkIconOnFirstListedCase() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnUnlinkFirstLinkedCase();
    }

    @And("^I click on change relationship button on Case Subject Page$")
    public void iClickOnChangeRelationshipButtonOnCaseSubjectPage() {
        subjectsCasePage = SubjectsCasePage.initSubjectsCasePage();
        subjectsCasePage.clickLinkedAs();
    }

    @And("^I change relationship on \"([^\"]*)\" of Subject and Case Subject Page$")
    public void iChangeRelationshipOnOfSubjectAndCaseSubjectPage(String option) {
        caseSelectRelationPage = CaseSelectRelationPage.initCaseSelectRelationPage();
        caseSelectRelationPage.changeRelationAndPerform(option);
    }

    @And("^I assert that field \"([^\"]*)\" is displayed in Alert Details$")
    public void iAssertThatFieldIsDisplayedInAlertDetails(String columnName) {
        pnCAlertDetailsPage = PnCAlertDetailsPage.initPnCAlertDetailsPage();
        assertThat(pnCAlertDetailsPage.checkIsColumnDisplayedByName(columnName)).isTrue();
    }

    @And("^I check \"([^\"]*)\" not lock subject on search subjects page$")
    public void iCheckNotLockSubjectOnSearchSubjectsPage(String subjectToCheck) {
        subjectsAlertPage = SubjectsAlertPage.initSubjectsAlertPage();
        subjectsAlertPage.checkNotLockedSubject(subjectToCheck);
    }

    @And("^I fill due date with value on Alert Detail page$")
    public void iFillDueDateWithValueOnAlertDetailPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        pnCAlertDetailsPage = PnCAlertDetailsPage.initPnCAlertDetailsPage();
        pnCAlertDetailsPage.changeAndSaveDueDate(list);
    }

    @And("^I open second not locked case on All Cases Page$")
    public void iOpenSecondNotLockedCaseOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.secondNotLockedCase();
    }

    @And("^I check more than one not lock case on my cases page$")
    public void iCheckMoreThanOneNotLockCaseOnMyCasesPage() {
        myCasesPage = MyCasesPage.initMyCasesPage();
        myCasesPage.checkNotLockedCase();
    }

    @And("^I click on Export to csv button on Queued Alerts Page$")
    public void iClickOnExportToCsvButtonOnQueuedAlertsPage() {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.clickExportToCSV();
    }

    @And("^I click on Export to csv button on My Cases Page$")
    public void iClickOnExportToCsvButtonOnMyCasesPage() {
        myCasesPage = MyCasesPage.initMyCasesPage();
        myCasesPage.clickExportToCSV();
    }

    @And("^I click on Narrative icon on Case Page$")
    public void iClickOnNarrativeIconOnCasePage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.goToNarrative();
    }

    @And("^I enter narrative and click on spell check$")
    public void iEnterNarrativeAndClickOnSpellCheck() {
        narrativePage = NarrativePage.initNarrativePage();
        narrativePage.enterNarrative();
        narrativePage.performSpellCheck();
    }

    @And("^I confirm prompt and get back to previous window$")
    public void iConfirmPromptAndGetBackToPreviousWindow() {
        narrativePage = NarrativePage.initNarrativePage();
        narrativePage.acceptPopUpAndGetBackToMainTab();
    }

    @And("^I click on save button on Narrative Page$")
    public void iClickOnSaveButtonOnNarrativePage() {
        narrativePage = NarrativePage.initNarrativePage();
        narrativePage.save();
    }
}
