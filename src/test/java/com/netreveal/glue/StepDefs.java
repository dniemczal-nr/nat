package com.netreveal.glue;

import com.netreveal.pages.*;
import com.netreveal.pages.menuItems.Administration.Authentication.CreateUserPage;
import com.netreveal.pages.menuItems.Administration.Authentication.UsersPage;
import com.netreveal.pages.menuItems.BackOffice.AccountsPage;
import com.netreveal.pages.menuItems.BackOffice.Subjects.AssociatedPartiesPage;
import com.netreveal.pages.menuItems.BackOffice.Subjects.CounterpartiesPage;
import com.netreveal.pages.menuItems.BackOffice.Subjects.CounterpartsFSGs;
import com.netreveal.pages.menuItems.BackOffice.Subjects.CustomersPage;
import com.netreveal.pages.menuItems.BackOffice.TransactionsPage;
import com.netreveal.pages.menuItems.Cdd.SharedListsManagementPage;
import com.netreveal.pages.menuItems.CommandAndControl.ReportBuilderSavedReportsPage;
import com.netreveal.pages.menuItems.GroupWork.AllAlertsPage;
import com.netreveal.pages.menuItems.GroupWork.AllCasesPage;
import com.netreveal.pages.menuItems.GroupWork.AllMinorGroupsPage;
import com.netreveal.pages.menuItems.MyWork.MyActiveCasesPage;
import com.netreveal.pages.menuItems.MyWork.MyAlerts.CreateAlertPage;
import com.netreveal.pages.menuItems.MyWork.MyAlerts.MyAlertsPage;
import com.netreveal.pages.menuItems.MyWork.MyCases.CreateCasePage;
import com.netreveal.pages.menuItems.MyWork.MyCases.MyCasesPage;
import com.netreveal.pages.menuItems.MyWork.MyMinorGroups.CreateMinorGroupPage;
import com.netreveal.pages.menuItems.MyWork.MyMinorGroups.MyMinorGroupsPage;
import com.netreveal.pages.menuItems.ServicesManager.SendTestMessagePage;
import com.netreveal.pages.other.*;
import com.netreveal.pages.workflows.assignAlert.AssignAlertFindUserPage;
import com.netreveal.pages.workflows.assignAlert.AssignAlertSelectReasonAndCommentPage;
import com.netreveal.pages.workflows.assignAlert.AssignAlertSendEmailPage;
import com.netreveal.support.DatabaseOperations;
import com.netreveal.support.ServerOperations;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.Utils;
import com.util.Config;
import cucumber.api.DataTable;
import cucumber.api.java.en.And;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.io.IOException;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;
import static com.util.Config.getLoginURL;

public class StepDefs {
    private AccountDetailsPage accountDetailsPage;
    private AccountsPage accountsPage;
    private AlertDetailsManualPage alertDetailsManualPage;
    private AlertDetailsPage alertDetailsPage;
    private AlertEntitiesPage alertEntitiesPage;
    private AlertsComparisonPage alertsComparisonPage;
    private AllAlertsPage allAlertsPage;
    private AllCasesPage allCasesPage;
    private AllMinorGroupsPage allMinorGroupsPage;
    private AssignAlertFindUserPage assignAlertFindUserPage;
    private AssignAlertSelectReasonAndCommentPage assignAlertSelectReasonAndCommentPage;
    private AssignAlertSendEmailPage assignAlertSendEmailPage;
    private AssociatedPartiesPage associatedPartiesPage;
    private AssociatedPartiesDetailsPage associatedPartiesDetailsPage;
    private CaseDetailsPage caseDetailsPage;
    private CddConfigurationDetailsPage cddConfigurationDetailsPage;
    private CommonNetRevealPage commonNetRevealPage;
    private CorporateCustomerSummaryPage corporateCustomerSummaryPage;
    private CounterpartiesPage counterpartiesPage;
    private CounterpartsFSGs counterpartsFSGs;
    private CounterpartsFSGsDetailPage counterpartsFSGsDetailPage;
    private CreateAlertPage createAlertPage;
    private CreateCasePage createCasePage;
    private CreateMinorGroupPage createMinorGroupPage;
    private CreateUserPage createUserPage;
    private CustomerOperationsPage customerOperationsPage;
    private CustomerOperationsPersonalPage customerOperationsPersonalPage;
    private CustomersPage customersPage;
    private DatabaseOperations databaseOperations;
    private EimCounterpartPage eimCounterpartPage;
    private FreeTextSearchPage freeTextSearchPage;
    private HomePage homePage;
    private LoginPage loginPage;
    private MainMenuPage mainMenuPage;
    private MyActiveCasesPage myActiveCasesPage;
    private MyAlertsPage myAlertsPage;
    private MyCasesPage myCasesPage;
    private MyMinorGroupsPage myMinorGroupsPage;
    private OperationAlertDetailsPage operationAlertDetailsPage;
    private OperationCaseDetailsPage operationCaseDetailsPage;
    private PersonalCustomerSummaryPage personalCustomerSummaryPage;
    private PolicyDetailsPage policyDetailsPage;
    private PolicySearchPage policySearchPage;
    private ReportBuilderSavedReportsPage reportBuilderSavedReportsPage;
    private SearchCasePage searchCasePage;
    private SendTestMessagePage sendTestMessagePage;
    private ServerOperations serverOperations;
    private SharedListsManagementPage sharedListsManagementPage;
    private SimpleSupport simpleSupport;
    private TransactionDetailsPage transactionDetailsPage;
    private TransactionsPage transactionsPage;
    private TransactionSummaryDetailsPage transactionSummaryDetailsPage;
    private UserDetailPage userDetailPage;
    private UsersPage usersPage;
    private WlmAlertDetailsPage wlmAlertDetailsPage;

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
        switch (userType.toLowerCase()) {
            case "admin":
                loginPage.loginToNetReveal(Config.getUserDataAdminUsername(),
                        Config.getUserDataAdminPassword());
                break;
            case "sm_admin":
                loginPage.loginToNetReveal(Config.getUserDataSmAdminUsername(),
                        Config.getUserDataSmAdminPassword());
                break;
            case "qatestuser":
                loginPage.loginToNetReveal(Config.getUserDataQaTestUserUsername(),
                        Config.getUserDataQaTestUserPassword());
                break;
            case "test_asia_aml_inv":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaAmlInvUsername(),
                        Config.getUserDataTestPassword());
                break;
            case "test_asia_aml_sup":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaAmlSupUsername(),
                        Config.getUserDataTestPassword());
                break;
            case "test_asia_cdd_inv":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaCddInvUsername(),
                        Config.getUserDataTestPassword());
                break;
            case "test_asia_cdd_sup":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaCddSupUsername(),
                        Config.getUserDataTestPassword());
                break;
            case "test_global_admin":
                loginPage.loginToNetReveal(Config.getUserDataTestGlobalAdminUsername(),
                        Config.getUserDataTestPassword());
                break;
            case "test_asia_user_admin":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaUserAdminUsername(),
                        Config.getUserDataTestPassword());
                break;
            case "test_asia_investigator_wlm":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaInvestigatorWlmUsername(),
                        Config.getUserDataTestPassword());
                break;
            case "test_asia_wlm_sup":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaWlmSupUsername(),
                        Config.getUserDataTestPassword());
                break;
            case "axagcinvasia":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaAmlInvUsername(),
                        Config.getUserDataTestPassword());
                break;
            case "axagcgfcc":
                loginPage.loginToNetReveal(Config.getUserDataTestGlobalAdminUsername(),
                        Config.getUserDataTestPassword());
                break;
            case "testasianuseradmin":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaUserAdminUsername(),
                        Config.getUserDataTestPassword());
                break;
            case "axagcuseradmeu":
                loginPage.loginToNetReveal(Config.getUserDataTestEuropeUserAdminUsername(),
                        Config.getUserDataTestPassword());
                break;
            case "europeconfigadmin":
                loginPage.loginToNetReveal(Config.getUserDataTestEuropeConfigAdminUsername(),
                        Config.getUserDataTestPassword());
                break;
            case "indonesiainvestigator":
                loginPage.loginToNetReveal(Config.getUserDataTestIndonesiaAmlInvUsername(),
                        Config.getUserDataTestPassword());
                break;
            case "testinvestigatorwlm":
                loginPage.loginToNetReveal(Config.getUserDataTestIndonesiaWlmInvUsername(),
                        Config.getUserDataTestPassword());
                break;
            case "amleuropeinv":
                loginPage.loginToNetReveal(Config.getUserDataTestEuropeAmlInvUsername(),
                        Config.getUserDataTestPassword());
                break;
            case "inveurope":
                loginPage.loginToNetReveal(Config.getUserDataTestEuropeCddInvUsername(),
                        Config.getUserDataTestPassword());
                break;
            default:
                System.out.println("Enter the correct user type: [admin, investigator] " + userType);
                break;
        }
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
        allAlertsPage.fillAllAlertsFields(simpleSupport.getAllAlerts(), list);
        allAlertsPage.clickSearch();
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

    @Then("^I verify that the account: \"(.*)\" exists$")
    public void iVerifyThatTheAccountExists(String accountName) {
        accountsPage = AccountsPage.initAccountsPage();
        assertThat(accountsPage.verifyCustomerExists(accountName));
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

    @Then("^In the Matching Alerts section table there should be a column \"(.*)\"$")
    public void inTheMatchingAlertsSectionTableThereShouldBeAColumn(String name) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.checkOpenForColumn(name)).isTrue();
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

    @When("^I am searching for all alerts in status \"(.*)\"$")
    public void iAmSearchingForAllAlertsInStatus(String status) throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.fillSearchAlertIdField("A%");
        allAlertsPage.openAdditionalAttributesSection();
        allAlertsPage.selectStatus(status);
        allAlertsPage.clickSearch();
    }

    @When("^I open alert in status \"(.*)\"$")
    public void iOpenAlertInStatus(String status) {
        allAlertsPage.openAlertInStatus(status);
    }

    @Then("^The alert status should be \"(.*)\"$")
    public void theAlertStatusShouldBe(String status) {
        alertDetailsPage.selectManagementOfTheAlertTab();
        assertThat(alertDetailsPage.getAlertStatus().contains(status)).isTrue();
    }

    @Then("^The alert is assigned to: \"(.*)\"$")
    public void theAlertIsAssignedTo(String user) {
        assertThat(alertDetailsPage.getAssignedTo().contains(user)).isTrue();
    }

    @When("^I click on \"(.*)\" alert link on All Alerts$")
    public void iClickOnFirstAlertLinkOnAllAlerts(String row) {
        allAlertsPage.openAlertFromListWithRow(row);
    }

    @Then("^I assert that there is \"(.*)\" button displayed$")
    public void iAssertThatThereIsButtonDisplayed(String buttonName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isButtonDisplayed(buttonName)).isTrue();
    }

    @When("^I select action type: \"(.*)\"$")
    public void iSelectActionType(String action) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.selectAlertAction(action);
    }

    @When("^I select action type: \"(.*)\" to save$")
    public void iSelectActionTypeToSave(String action) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.selectAlertAction(action, simpleSupport.getAlertDetails());
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list All Alerts Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropownListAllAlertsPage(String option) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list My Alerts Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListMyAlertsPage(String option) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        assertThat(myAlertsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "Alert Details Manual Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListAlertDetailsManualPage(String option) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "Create Alert Page \"(.*)\"$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListCreateAlertPage(String option,
                                                                                                 String screenNumber) {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        assertThat(createAlertPage.isOrgUnitOptionPresent(option, screenNumber)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list All Cases Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListAllCasesPage(String option) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list My Cases Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListMyCasesPage(String option) {
        myActiveCasesPage = MyActiveCasesPage.initMyActiveCasesPage();
        assertThat(myActiveCasesPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @When("^I am providing and submitting a search criteria on Transactions:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnTransactions(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setTransactions(list);
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.fillTransactionFields(simpleSupport.getTransactions(), list);
        transactionsPage.clickSearch();
    }

    @When("^I check \"(.*)\" alert on Transactions and click Link selected Transactions to an existing case$")
    public void iCheckAlertOnTransactionsAndClickLinkSelectedTransactionSToAnExistingCase(String row) {
        transactionsPage.checkAlertFromListWithRow(row);
        transactionsPage.clickLinkTransactionToCase();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list Search Case Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListSearchCasePage(String option) {
        searchCasePage = SearchCasePage.initSearchCasePage();
        assertThat(searchCasePage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @When("^I am providing and submitting a search criteria on My Cases:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnMyAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setMyCasesList(list);
        myCasesPage = MyCasesPage.initMyCasesPage();
        myCasesPage.fillMyAlertsFields(simpleSupport.getMyCases());
        myCasesPage.clickSearch();
    }

    @When("^I click on \"(.*)\" alert link on My Cases$")
    public void iClickOnAlertLinkOnMyCases(String row) {
        myCasesPage.openAlertFromListWithRow(row);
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

    @Then("^I assert that Customer status is: \"(.*)\"$")
    public void iAssertThatCustomerStatusIs(String status) {
        counterpartsFSGsDetailPage = CounterpartsFSGsDetailPage.initCounterpartsFSGsDetailPage();
        assertThat(counterpartsFSGsDetailPage.getCustomerStatus().equals(status)).isTrue();
    }

    @When("^I select view full details on counterparts screen$")
    public void iSelectViewFullDetailsOnCounterpartscreen() {
        counterpartsFSGsDetailPage.viewFullDetails();
    }

    @Then("^I assert that the value \"(.*)\" is present in the list$")
    public void iAssertThatTheValueIsPresentInTheList(String value) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isElementPresentOnPlusMinusList(value)).isTrue();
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
            + "Create Case Page \"(.*)\"$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListCreateCasePage(String option,
                                                                                                String screenNumber) {
        createCasePage = CreateCasePage.initCreateCasePage();
        assertThat(createCasePage.isOrgUnitOptionPresent(option, screenNumber)).isFalse();
    }

    @When("^I am providing and submitting a search criteria on Create Case:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnCreateCase(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateCaseList(list);
        createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.fillCreateCaseFields(simpleSupport.getCreateCase());
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "All Minor Group Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListAllMinorGroupPage(String option) {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        assertThat(allMinorGroupsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "My Minor Group Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListMyMinorGroupPage(String option) {
        myMinorGroupsPage = MyMinorGroupsPage.initMyMinorGroupsPage();
        assertThat(myMinorGroupsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "Create Minor Group Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListCreateMinorGroupPage(String option) {
        createMinorGroupPage = CreateMinorGroupPage.initCreateMyMinorGroupsPage();
        assertThat(createMinorGroupPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "Counterparts / FSGs Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListCounterpartsFSGsPage(String option) {
        counterpartsFSGs = CounterpartsFSGs.initCounterpartsFSGs();
        assertThat(counterpartsFSGs.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "Transactions Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListTransactionsPage(String option) {
        transactionsPage = TransactionsPage.initTransactionsPage();
        assertThat(transactionsPage.isOrgUnitOptionPresent(option)).isFalse();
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

    /**
     * @param id - Searched Alert Id,
     *           if set to "saved" will get this parameter from scenarioDataContainer.getValue("alertId")
     */
    @When("^I am searching for alert with ID \"(.*)\" on all alerts page$")
    public void iAmSearchingForAlertWithIdOnAllAlertsPage(String id) throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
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

    @Then("^I assert that Accounting Date from Transactions screen is in correct format$")
    public void iAssertThatAccountingDateFromTransactionsScreenIsInCorrectFormat() {
        transactionsPage = TransactionsPage.initTransactionsPage();
        assertThat(transactionsPage.utils.checkDateFormat(transactionsPage.getFirstAccountingDate())).isTrue();
    }

    @Then("^I assert that Value Date from Transactions screen is in correct format$")
    public void iAssertThatValueDateFromTransactionsScreenIsInCorrectFormat() {
        assertThat(transactionsPage.utils.checkDateFormat(transactionsPage.getValueDate())).isTrue();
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

    @Then("^I assert that Creation Date from All Alerts screen is in correct format$")
    public void iAssertThatCreationDateFromAllAlertsScreenIsInCorrectFormat() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.utils.checkDateFormat(allAlertsPage.getFirstCreationDate())).isTrue();
    }

    @Then("^I assert that Accounting Date from Alert Entities for first transaction is in correct format$")
    public void iAssertThatAccountingDateFromAlertEntitiesForFirstTransactionIsInCorrectFormat() {
        alertEntitiesPage = AlertEntitiesPage.initAlertEntitiesPage();
        alertEntitiesPage.waitForTransactionToBeDisplayed();
        assertThat(alertEntitiesPage.utils.checkDateFormat(
                alertEntitiesPage.getFirstAccountingOriginDate())).isTrue();
    }

    @When("^I select value: \"(.*)\" from \"(.*)\" dropdown list on Alert Details Page$")
    public void iSelectValueFromDropdownListOnAlertDetailsPage(String value, String dropdownName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.selectElementFromDropdown(alertDetailsPage.hoverOverDropdown(dropdownName), value);
    }

    @When("^I click on \"(.*)\" transaction link on Transactions")
    public void iClickOnTransactionLinkOnTransactions(String rowNumber) {
        transactionsPage.openTransactionFromListWithRow(rowNumber);
    }

    @When("^I save value of Amount, Currency and Amount in operation Currency on Transaction Summary Details")
    public void iSaveValueOfAmountCurrencyAndAmountInOperationCurrencyOnTransactionSummaryDetails() {
        transactionSummaryDetailsPage = TransactionSummaryDetailsPage.initTransactionSummaryDetailsPage();
        simpleSupport = new SimpleSupport();
        simpleSupport.setTransactionSummaryDetails(
                transactionSummaryDetailsPage.getAmountValue(),
                transactionSummaryDetailsPage.getCurrencyValue(),
                transactionSummaryDetailsPage.getAmountInOperationCurrencyValue()
        );
    }

    @When("^I click on Counterpart / FSG ID on Transaction Summary Details$")
    public void iClickOnCounterpartFSGIDOnTransactionSummaryDetails() {
        transactionSummaryDetailsPage.clickCounterpartFsgId();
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

    @Then("^I assert that Value Date from Alert Entities for transaction: \"(.*)\" is in correct format$")
    public void iAssertThatValueDateFromAlertEntitiesForTransactionIsInCorrectFormat(String transactionId) {
        assertThat(alertEntitiesPage.utils.checkDateFormat(
                alertEntitiesPage.getValueDateByTransactionId(transactionId))).isTrue();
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

    @When("^I open Alert Management tab on the Alert details screen$")
    public void iOpenAlertManagementTabOnTheAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.selectManagementOfTheAlertTab();
        alertDetailsPage.openPeoplesAndDates();
    }

    @Then("^I save value of \"(.*)\" field on Alert details screen$")
    public void iSaveValueOfFieldOnAlertDetailsScreen(String userValueType) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        simpleSupport = new SimpleSupport();
        switch (userValueType) {
            case "Assigné à":
                simpleSupport.setAlertDetails(userValueType, alertDetailsPage.getAssignedToValue());
                break;
            case "Mis à jour par":
                simpleSupport.setAlertDetails(userValueType, alertDetailsPage.getUpdatedByValue());
                break;
            case "Assigné par":
                simpleSupport.setAlertDetails(userValueType, alertDetailsPage.getAssignedByValue());
                break;
            default:
                break;
        }
    }

    @Then("^I assert that \"(.*)\" user haven't change$")
    public void iAssertThatUserHaventChange(String userValueType) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.selectManagementOfTheAlertTab();
        switch (userValueType) {
            case "Assigné à":
                assertThat(alertDetailsPage.getAssignedToValue()
                        .equals(simpleSupport.getAlertDetails().getAssignedTo())).isTrue();
                break;
            case "Mis à jour par":
                assertThat(alertDetailsPage.getUpdatedByValue()
                        .equals(simpleSupport.getAlertDetails().getUpdatedBy())).isTrue();
                break;
            case "Assigné par":
                assertThat(alertDetailsPage.getAssignedByValue()
                        .equals(simpleSupport.getAlertDetails().getAssignedBy())).isTrue();
                break;
            default:
                break;
        }
    }

    @When("^I click create new alert button on All Alerts page$")
    public void iClickCreateNewAlertButtonOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickCreateNewAlert();
    }

    @Then("^I verify the list of Alert reasons$")
    public void iVerifyTheListOfAlertReasons(DataTable dataTable) {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        assertThat(createAlertPage.verifyAlertReason(dataTable)).isTrue();
    }

    @When("^I save Alert ID from alert details page$")
    public void iSaveAlertIdFromAlertDetailsPage() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.saveAlertId();
    }

    @Then("^I assert that the alert with ID \"(.*)\" is in the list with status \"(.*)\"$")
    public void iAssertThatTheAlertWithIdIsInTheListWithStatus(String alertId, String status) throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.theAlertStatusIs(alertId, status)).isTrue();
    }

    @When("^I open first available alert$")
    public void iOpenFirstAvailableAlert() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.clickSearch();
        allAlertsPage.openFirstAvailableAlert();
    }

    @Then("^I assert that access to Alert actions is forbidden$")
    public void iAssertThatAccessToAlertActionsIsForbidden() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isAccessToAlertActionsForbidden()).isTrue();
    }

    @Then("^I assert that modification of alert fields is forbidden$")
    public void iAssertThatModificationOfAlertFieldsIsForbidden() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isAccessToAlertModificationForbidden()).isTrue();
    }

    @When("^I open first available case$")
    public void iOpenFirstAvailableCase() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.fillDateFromField("01/05/2009");
        allCasesPage.clickSearch();
        allCasesPage.openFirstAvailableCase();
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

    @When("^I select view full details on Account Details")
    public void iSelectViewFullDetailsOnAccountDetailsScreen() {
        accountDetailsPage = AccountDetailsPage.initAccountDetailsPage();
        accountDetailsPage.viewFullDetails();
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

    @When("^I select \"(.*)\" tab on Personal Customer Summary screen$")
    public void iSelectTabOnPersonalCustomerSummaryScreen(String tab) {
        personalCustomerSummaryPage = PersonalCustomerSummaryPage.initPersonalCustomerSummaryPage();
        personalCustomerSummaryPage.selectTab(tab);
    }

    @When("^I select \"(.*)\" tab on Corporate Customer Summary screen$")
    public void iSelectTabOnCorporateCustomerSummaryScreen(String tab) {
        corporateCustomerSummaryPage = CorporateCustomerSummaryPage.initCorporateCustomerSummaryPage();
        corporateCustomerSummaryPage.selectTab(tab);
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

    @When("^I open first available Customer$")
    public void iOpenFirstAvailableCustomer() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.openFirstAvailableCustomer();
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

    @Then("^I assert that the page Personal Customer Summary contains following tabs:$")
    public void iAssertThatThePagePersonalCustomerSummaryContainsFollowingTabs(DataTable dataTable) {
        List<Map<String, String>> personalCustomerSummaryTabList = dataTable.asMaps(String.class, String.class);
        personalCustomerSummaryPage = PersonalCustomerSummaryPage.initPersonalCustomerSummaryPage();
        for (Map<String, String> aList : personalCustomerSummaryTabList) {
            String tab = aList.get("tab");
            assertThat(personalCustomerSummaryPage.isTabPresent(tab)).isTrue();
        }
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

    @Then("^I assert that the page Subject Account Details contains following tabs:$")
    public void iAssertThatThePageSubjectAccountDetailsContainsFollowingTabs(DataTable dataTable) {
        List<Map<String, String>> personalCustomerSummaryTabList = dataTable.asMaps(String.class, String.class);
        accountDetailsPage = AccountDetailsPage.initAccountDetailsPage();
        for (Map<String, String> aList : personalCustomerSummaryTabList) {
            String tab = aList.get("tab");
            assertThat(accountDetailsPage.isTabPresent(tab)).isTrue();
        }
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
            commonNetRevealPage.checkPageFooterEquals(screenID);
        }
    }

    @When("^I click on \"(.*)\" account link on Transactions")
    public void iClickOnAccountLinkOnTransactions(String rowNumber) {
        transactionsPage.openAccountFromListWithRow(rowNumber);
    }

    @Then("^I assert that following tabs are available on Account Details screen:$")
    public void iAssertThatFollowingTabsAreAvailableOnAccountDetailsScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        accountDetailsPage = AccountDetailsPage.initAccountDetailsPage();
        for (Map<String, String> aList : list) {
            String nameOfTab = aList.get("name of tab");
            accountDetailsPage.selectTab(nameOfTab);
            String screenID = aList.get("screen ID");
            commonNetRevealPage.checkPageFooterEquals(screenID);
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
            commonNetRevealPage.checkPageFooterEquals(screenID);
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

    @Then("^I assert that the following fields are displayed on Full Customer Record section$")
    public void iAssertThatTheFollowingFieldsAreDisplayedOnFullCustomerRecordSection(DataTable dataTable) {
        List<Map<String, String>> listOfFieldNames = dataTable.asMaps(String.class, String.class);
        personalCustomerSummaryPage = PersonalCustomerSummaryPage.initPersonalCustomerSummaryPage();
        for (Map<String, String> aList : listOfFieldNames) {
            String field = aList.get("field");
            assertThat(personalCustomerSummaryPage.isFieldVisible(field)).isTrue();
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

    @Then("^I assert that the page Accociated Party Search contains following elements:$")
    public void iAssertThatThePageAccociatedPartySearchContainsFollowingElements(DataTable dataTable) {
        List<Map<String, String>> associatedPartiesElementList = dataTable.asMaps(String.class, String.class);
        associatedPartiesPage = AssociatedPartiesPage.initAssociatedPartiesPage();
        for (Map<String, String> aList : associatedPartiesElementList) {
            String element = aList.get("element");
            assertThat(associatedPartiesPage.isElementPresent(element)).isTrue();
        }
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

    @When("^I open Configuration with Id: \"(.*)\" on CDD Page$")
    public void iOpenConfigurationWithIdOnCddPage(String id) {
        sharedListsManagementPage = SharedListsManagementPage.initSharedListsManagementPage();
        sharedListsManagementPage.openConfigurationDetails(id);
    }

    @When("^I open \"(.*)\" list details on CDD Configuration details page$")
    public void iOpenListDetailsOnCddConfigurationDetailsPage(String listName) {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        cddConfigurationDetailsPage.openListWithName(listName);
    }

    @Then("^I assert that RISK_WEIGHT of row with CODE: \"(.*)\" is equal to \"(.*)\" "
            + "on CDD Configuration details page$")
    public void iAssertThatRiskWeightOfRowWithCodeIsEqualToOnCddConfigurationDetailsPage(String code, String weight) {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkThatRowHasCorrectRiskWeight(code, weight)).isTrue();
    }

    @Then("^I assert that row with CODE: \"(.*)\" is not present on CDD Configuration details page$")
    public void iAssertThatRowWithCodeIsNotPresentOnCddConfigurationDetailsPage(String code) {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkThatRowWithCodeExists(code)).isFalse();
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

    @Then("^I assert that RISK_WEIGHT is correct using saved Data on CDD Configuration details page$")
    public void iAssertThatRiskWeightIsCorrectUsingSavedDataOnCddConfigurationDetailsPage()
            throws Exception {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkThatRowHasCorrectSavedRiskWeight()).isTrue();
    }

    @When("^I save \"(.*)\" value in data container on Quotation RSF tab on connected party details page$")
    public void iSaveValueInDataContainerOnQuotationRsfTabOnConnectedPartyDetailsPage(String valueName) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        associatedPartiesDetailsPage.saveScoreInDataContainer(valueName);
    }

    @Then("^I assert that saved data is not on the list on CDD Configuration details page$")
    public void iAssertThatSavedDataIsNotOnTheListOnCddConfigurationDetailsPage() throws Exception {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.isSavedCountryOnTheList()).isFalse();
    }

    @Then("^I assert that VariableRSF saved value is equal to \"(.*)\" on CDD Configuration details page$")
    public void iAssertThatVariableRsfSavedValueIsEqualToOnCddConfigurationDetailsPage(String value) throws Exception {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.isVariableRsfEqualTo(value)).isTrue();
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

    @When("^I open production Configuration on CDD Page$")
    public void iOpenProductionConfigurationOnCddPage() {
        sharedListsManagementPage = SharedListsManagementPage.initSharedListsManagementPage();
        sharedListsManagementPage.openNewestConfigurationDetails();
    }

    @When("^I save \"(.*)\" values in data container on Quotation RSF tab on connected party details page$")
    public void iSaveValuesInDataContainerOnQuotationRsfTabOnConnectedPartyDetailsPage(String valueName)
            throws Exception {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        associatedPartiesDetailsPage.saveScoreAndCountryListInDataContainer(valueName);
    }

    @Then("^I assert that country list RISK_WEIGHT is correct using saved Data on CDD Configuration details page$")
    public void iAssertThatCountryListRiskWeightIsCorrectUsingSavedDataOnCddConfigurationDetailsPage()
            throws Exception {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkThatCountryListRowsHaveCorrectSavedRiskWeight()).isTrue();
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

    @Then("^I assert that previously saved addresses are not displayed on CDD Configuration details page$")
    public void iAssertThatPreviouslySavedAddressesAreNotDisplayedOnCddConfigurationDetailsPage() throws Throwable {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkThatAddressCountryListAreNotPresent()).isTrue();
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

    @Then("^I assert that sanction RISK_WEIGHT is correct using saved Data on CDD Configuration details page$")
    public void iAssertThatSanctionRiskWeightIsCorrectUsingSavedDataOnCddConfigurationDetailsPage() throws Throwable {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkIfSanctionRowHasCorrectSavedRiskWeight()).isTrue();
    }

    @Then("^I assert that surveillance RISK_WEIGHT is correct using saved Data on CDD Configuration details page$")
    public void iAssertThatSurveillanceRiskWeightIsCorrectUsingSavedDataOnCDDConfigurationDetailsPage()
            throws Throwable {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkIfSurveillanceRowHasCorrectSavedRiskWeight()).isTrue();
    }

    @When("^I save surveillance \"(.*)\" value in data container "
            + "on Quotation RSF tab on connected party details page$")
    public void iSaveSurveillanceValueInDataContainerOnQuotationRsfTabOnConnectedPartyDetailsPage(String valueName) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        associatedPartiesDetailsPage.saveScoreInDataContainer(valueName);
        associatedPartiesDetailsPage.saveSurveillanceStatusInDataContainer();
    }

    @When("^I search for Customer using ID \"(.*)\" on customer page$")
    public void iSearchForCustomerUsingIdOnCustomerPage(String id) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.searchForCustomerUsingId(id);
    }

    @When("^I save country list \"(.*)\" in data container on Risque client tab on Corporate Customer Summary page$")
    public void iSaveCountryListInDataContainerOnRisqueClientTabOnCorporateCustomerSummaryPage(String valueName)
            throws Exception {
        corporateCustomerSummaryPage = CorporateCustomerSummaryPage.initCorporateCustomerSummaryPage();
        corporateCustomerSummaryPage.saveScoreAndCountryListInDataContainer(valueName);
    }

    @When("^I open customer with ID \"(.*)\" on customer page$")
    public void iOpenCustomerWithIdOnCustomerPage(String id) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.openCustomerWithId(id);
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

    @Then("^I assert that \"(.*)\" field is not present on Risque client tab on Corporate Customer Summary page$")
    public void iAssertThatFieldIsNotPresentOnRisqueClientTabOnCorporateCustomerSummaryPage(String fieldName) {
        corporateCustomerSummaryPage = CorporateCustomerSummaryPage.initCorporateCustomerSummaryPage();
        assertThat(corporateCustomerSummaryPage.isScoreFieldPresent(fieldName)).isFalse();
    }

    @Then("^I assert that previously saved countries are not displayed on CDD Configuration details page$")
    public void iAssertThatPreviouslySavedCountriesAreNotDisplayedOnCddConfigurationDetailsPage() throws Throwable {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkThatCountryListAreNotPresent()).isTrue();
    }

    @When("^I save Tracfin \"(.*)\" value in data container on Quotation RSF tab on connected party details page$")
    public void iSaveTracfinValueInDataContainerOnQuotationRSFTabOnConnectedPartyDetailsPage(String valueName) {
        associatedPartiesDetailsPage = AssociatedPartiesDetailsPage.initAssociatedPartiesDetailsPage();
        associatedPartiesDetailsPage.saveScoreInDataContainer(valueName);
        associatedPartiesDetailsPage.saveTracfinStatusInDataContainer();
    }

    @Then("^I assert that tracfin RISK_WEIGHT is correct using saved Data on CDD Configuration details page$")
    public void iAssertThatTracfinRiskWeightIsCorrectUsingSavedDataOnCddConfigurationDetailsPage()
            throws Throwable {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkIfTracfinRowHasCorrectSavedRiskWeight()).isTrue();
    }

    @Then("^I verify Date of creation and save age of the customer$")
    public void iVerifyDateOfCreationAndSaveAgeOfTheCustomer() {
        corporateCustomerSummaryPage = CorporateCustomerSummaryPage.initCorporateCustomerSummaryPage();
        assertThat(corporateCustomerSummaryPage.isDateOfCreationFieldPresent()).isTrue();
        corporateCustomerSummaryPage.saveCustomerAge();
    }

    @Then("^I assert that age RISK_WEIGHT is correct using saved Data on CDD Configuration details page$")
    public void iAssertThatAgeRiskWeightIsCorrectUsingSavedDataOnCddConfigurationDetailsPage()
            throws Exception {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.checkIfAgeRowHasCorrectSavedRiskWeight()).isTrue();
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

    @When("^I go to tab with label Saved Reports on Report Builder - Saved Reports screen$")
    public void iGoToTabWithLabelSavedReportsOnReportBuilderSavedReportsScreen() {
        reportBuilderSavedReportsPage = ReportBuilderSavedReportsPage.initReportBuilderSavedReportsPage();
        reportBuilderSavedReportsPage.selectSavedReportsTab();
    }

    @Then("^I select option \"(.*)\" from Channel dropdown list and search on Report Builder - Saved Reports screen$")
    public void iSelectOptionFromChannelDropdownListAndSearchOnReportBuilderSavedReportsScreen(String option) {
        reportBuilderSavedReportsPage.selectOptionFromChannelDropdown(option);
        reportBuilderSavedReportsPage.clickSearchButton();
    }

    @Then("^I assert that table in Saved Reports section on Report Builder - Saved Reports screen contains any data$")
    public void iAssertThatTableInTheSavedReportsSectionOnReportBuilderSavedReportsScreenContainsAnyData() {
        assertThat(reportBuilderSavedReportsPage.doesReportsTableContainsAnyRows()).isTrue();
    }

    @Then("^I assert that ORGUNIT_CODE is restricted to one specific ORGUNIT on CDD Configuration details page$")
    public void iAssertThatOrgUnitCodeIsRestrictedToOneSpecificOrgUnitOnCddConfigurationDetailsPage() {
        cddConfigurationDetailsPage = CddConfigurationDetailsPage.initCddConfigurationDetailsPage();
        assertThat(cddConfigurationDetailsPage.isOrgUnitCodeRestrictedToOneSpecific()).isTrue();
    }

    @When("^I select \"(.*)\" view on All Alerts page$")
    public void iSelectViewOnAllAlertsPage(String viewType) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseView(viewType);
    }

    @When("^I click on Assign button on All Alerts page$")
    public void iClickOnAssignButtonOnAllAlertsPage() {
        allAlertsPage.clickOnAssignButton();
    }

    @When("^I am searching and selecting user \"(.*)\" on Assign Alert workflow$")
    public void iAmSearchingAndSelectingUserOnAssignAlertWorkflow(String nameOfUser) {
        assignAlertFindUserPage = AssignAlertFindUserPage.initAssignAlertFindUserPage();
        assignAlertFindUserPage.findAndSelectUser(nameOfUser);
    }

    @When("^I am entering a comment \"(.*)\" and submitting on Assign Alert workflow$")
    public void iAmEnteringACommentAndSubmittingOnAssignAlertWorkflow(String text) {
        assignAlertSelectReasonAndCommentPage =
                AssignAlertSelectReasonAndCommentPage.initAssignAlertSelectReasonAndCommentPage();
        assignAlertSelectReasonAndCommentPage.enterCommentAndClickSaveButton(text);
    }

    @When("^I am entering email address \"(.*)\" and sending a test message on Assign Alert workflow$")
    public void iAmEnteringEmailAddressAndSendingATestMessageOnAssignAlertWorkflow(String email) {
        assignAlertSendEmailPage = AssignAlertSendEmailPage.initAssignAlertSendEmailPage();
        assignAlertSendEmailPage.enterEmailAddress(email);
        assignAlertSendEmailPage.fillEmailBodyWithSampleText();
        assignAlertSendEmailPage.clickSendButton();
    }

    @Then("^I assert that workflow action is completed successfully on All Alerts page$")
    public void iAssertThatWorkflowActionIsCompletedSuccessfullyOnAllAlertsPage() {
        assertThat(allAlertsPage.isWorkflowActionSuccessPresent()).isTrue();
    }

    @When("^I go to details of alert: \"(.*)\" on All Alerts page$")
    public void iGoToDetailsOfAlertOnAllAlertsPage(String alertId) {
        allAlertsPage.iOpenAlertDetailsForAlertWithId(alertId);
    }

    @When("^I click on Operations button on Alert Details page$")
    public void iClickOnOperationsButtonOnAlertDetailsPage() {
        alertDetailsPage.clickOnOperationsButton();
    }

    @When("^I go to details of alert from first row on All Alerts page$")
    public void iGoToDetailsOfAlertFromFirstRowOnAllAlertsPage() {
        allAlertsPage.iOpenAlertDetailsForFirstAlertFromList();
    }

    @When("^I click on first operation ID link on Alert Details page$")
    public void iClickOnFirstOperationIDLinkOnAlertDetailsPage() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.clickOnFirstOperationIdLink();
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

    @Then("^I assert that section Alerts List is present on Operation Alert Details page$")
    public void iAssertThatSectionAlertsListIsPresentOnOperationAlertDetailsPage() {
        operationAlertDetailsPage = OperationAlertDetailsPage.initOperationAlertDetailsPage();
        assertThat(operationAlertDetailsPage.isSectionAlertsListPresent()).isTrue();
    }

    @When("^I go to Cases tab on Operation Alert Details page$")
    public void iGoToCasesTabOnOperationAlertDetailsPage() {
        operationAlertDetailsPage = OperationAlertDetailsPage.initOperationAlertDetailsPage();
        operationAlertDetailsPage.goToCasesTab();
    }

    @Then("^I assert that the fields for Alerts tab on Operation Alert Details page are:$")
    public void iAssertThatTheFieldsForAlertsTabOnOperationAlertDetailsPageAre(DataTable dataTable) {
        operationAlertDetailsPage = OperationAlertDetailsPage.initOperationAlertDetailsPage();
        List<String> listOfFields = dataTable.asList(String.class);
        assertThat(operationAlertDetailsPage.checkIfPageContainsFields(listOfFields)).isTrue();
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

    @Then("^I assert that dropdown contains option with text on Operation Alert Details page$")
    public void iAssertThatDropdownContainsOptionWithTextOnOperationAlertDetailsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        assertThat(operationAlertDetailsPage.checkIfDropdownContainsOption(list)).isTrue();
    }

    @Then("^I assert that dropdown does not contain option with text on Operation Alert Details page$")
    public void iAssertThatDropdownDoesNotContainOptionWithTextOnOperationAlertDetailsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        assertThat(operationAlertDetailsPage.checkIfDropdownContainsOption(list)).isFalse();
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

    @When("^I click on tab Customer Policies on Alert Details page$")
    public void iClickOnTabCustomerPoliciesOnAlertDetailsPage() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.clickOnCustomerPoliciesTab();
    }

    @When("^I click on first policy ID link on Alert Details page$")
    public void iClickOnFirstPolicyIdLinkOnAlertDetailsPage() {
        alertDetailsPage.clickOnFirstPolicyIdLink();
    }

    @Then("^I assert that the page contains tabs:$")
    public void iAssertThatThePageContainsTabs(DataTable dataTable) {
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
        assertThat(policyDetailsPage.checkIfPolicyIntermediaryDetailsTabIsASecondTab()).isTrue();
    }

    @Then("^I assert that field \"(.*)\" has a hyperlink as value on Policy Details page$")
    public void iAssertThatFieldHasAHyperlinkAsValueOnPolicyDetailsPage(String fieldName) {
        assertThat(policyDetailsPage.checkIfFieldHasHyperlinkAsValue(fieldName)).isTrue();
    }

    @When("^I go to details of policy from first row on Policy Search page$")
    public void iGoToDetailsOfPolicyFromFirstRowOnPolicySearchPage() {
        policySearchPage = PolicySearchPage.initPolicySearchPage();
        policySearchPage.iOpenPolicyDetailsOfFirstPolicyFromList();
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

    @Then("^I assert that dropdown contains option with text on All Alerts page$")
    public void iAssertThatDropdownContainsOptionWithTextOnAllAlertsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.checkIfDropdownContainsOption(list)).isTrue();
    }

    @Then("^I assert that dropdown does not contain option with text on All Alerts page$")
    public void iAssertThatDropdownDoesNotContainOptionWithTextOnAllAlertsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        assertThat(allAlertsPage.checkIfDropdownContainsOption(list)).isFalse();
    }

    @Then("^I assert that fields on All Alerts page are:$")
    public void iAssertThatFieldsOnAllAlertsPageAre(DataTable dataTable) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        List<String> listOfFields = dataTable.asList(String.class);
        assertThat(allAlertsPage.checkIfPageContainsFields(listOfFields)).isTrue();
    }

    @Then("^I assert that elements are displayed on list table on All Alerts page:$")
    public void iAssertThatElementsAreDisplayedOnListTableOnAllAlertsPage(DataTable dataTable) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        List<String> listOfFields = dataTable.asList(String.class);
        assertThat(allAlertsPage.checkIfElementsAreDisplayedOnListTable(listOfFields)).isTrue();
    }

    @Then("^I assert that value in column Operation ID inside Policy Operations section has link on Policy "
            + "Details Page$")
    public void iAssertThatValueInColumnOperationIdInsidePolicyOperationsSectionHasLinkOnPolicyDetailsPage()
            throws NoSuchFieldException {
        assertThat(policyDetailsPage.doesValueInColumnOperationIdHasHyperlink()).isTrue();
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
                databaseOperations.getPolicyWithLinkedIntermediaryInstitution());
    }

    @When("^I am searching for alert that has linked operation ID on All Alerts page$")
    public void iAmSearchingForAlertThatHasLinkedOperationIdOnAllAlertsPage() throws SQLException {
        databaseOperations = new DatabaseOperations();
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.iOpenDetailsOfAlertFetchedFromDatabase(databaseOperations.getAlertWithLinkedOperationId());
    }

    @Then("^I assert that there are tabs with below labels on Alert Details page:$")
    public void iAssertThatThereAreTabsWithBelowLabelsOnAlertDetailsPage(DataTable dataTable) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        List<String> listOfFields = dataTable.asList(String.class);
        assertThat(alertDetailsPage.areTabsPresent(listOfFields)).isTrue();
    }

    @Then("^I assert that dropdown contains option with text on My Alerts page$")
    public void iAssertThatDropdownContainsOptionWithTextOnMyAlertsPage(DataTable dataTable) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        assertThat(myAlertsPage.checkIfDropdownContainsOption(list)).isTrue();
    }

    @When("^I select \"(.*)\" view on My Alerts page$")
    public void iSelectViewOnMyAlertsPage(String viewType) {
        myAlertsPage.chooseView(viewType);
    }

    @Then("^I assert that dropdown Organization Unit options are equal to list fetched from database "
            + "on My Alerts page$")
    public void iAssertThatDropdownOrganizationUnitOptionsAreEqualToListFetchedFromDatabaseOnMyAlertsPage()
            throws SQLException {
        databaseOperations = new DatabaseOperations();
        assertThat(myAlertsPage.compareOrganizationUnitDropdownOptionsWithOrgUnitsFromDatabase(
                databaseOperations.getOrgUnitsAssignedToUser())).isTrue();
    }

    @Then("^I assert that fields on My Alerts page are:$")
    public void iAssertThatFieldsOnMyAlertsPageAre(DataTable dataTable) {
        List<String> listOfFields = dataTable.asList(String.class);
        assertThat(myAlertsPage.checkIfPageContainsFields(listOfFields)).isTrue();
    }

    @Then("^I go to details of customer from first row on All Alerts page$")
    public void iGoToDetailsOfCustomerFromFirstRowOnAllAlertsPage() {
        allAlertsPage.iOpenCustomerDetailsForFirstAlertFromList();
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

    @When("^I am providing and submitting a search criteria on Customer Operations Personal page:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnCustomerOperationsPersonalPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        customerOperationsPersonalPage.fillSearchForOperationsFields(list);
        customerOperationsPersonalPage.clickSearch();
    }

    @Then("^I assert that dropdown contains option with text on Alerts Details page$")
    public void iAssertThatDropdownContainsOptionWithTextOnAlertDetailsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.checkIfDropdownContainsOption(list)).isTrue();
    }

    @Then("^I assert that dropdown do not contains option with text on Alerts Details page$")
    public void iAssertThatDropdownDontContainsOptionWithTextOnAlertDetailsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.checkIfDropdownContainsOption(list)).isFalse();
    }

    @Then("^I assert that following columns are present on Alert Details page:$")
    public void iAssertThatFollowingColumnsArePresentOnAlertDetailsPage(DataTable dataTable) {
        List<String> sectionsList = dataTable.asList(String.class);
        for (String section : sectionsList) {
            assertThat(alertDetailsPage.isColumnPresent(section)).isTrue();
        }
    }

    @Then("^I assert that Operation button is present on Alert Details page$")
    public void iAssertThatOperationsButtonIsPresentOnAlertDetailsPage() {
        assertThat(alertDetailsPage.isOperationButtonPresent()).isTrue();
    }

    @When("^I click Compare button on All Alerts page$")
    public void iClickCompareButtonOnAllAlertsPage() {
        allAlertsPage.clickOnCompareButton();
    }

    @Then("^I assert I receive following warning message on All Alerts page:$")
    public void iAssertIReceiveFollowingWarningMessageOnAllAlertsPage(DataTable dataTable) {
        List<String> message = dataTable.asList(String.class);
        String expectedMessage = message.get(0);
        assertThat(allAlertsPage.compareStringWithWarningMessage(expectedMessage)).isTrue();
    }

    @When("^I select check box for first \"(.*)\" alerts in Matching Alerts section on All Alerts page$")
    public void iSelectCheckBoxForFirstAlertsInMatchingAlertsSectionOnAllAlertsPage(int numberOfAlerts) {
        allAlertsPage.selectCheckBoxesForFirstAlerts(numberOfAlerts);
    }

    @When("^I save alert identifier values for first \"(.*)\" alerts in Matching Alerts section on All Alerts page$")
    public void iSaveAlertIdentifierValuesForFirstAlertsInMatchingAlertsSectionOnAllAlertsPage(int numberOfAlerts) {
        allAlertsPage.saveAlertIdentifierValuesForAlerts(numberOfAlerts);
    }

    @Then("^I assert that below sections are duplicated on Alerts Comparison page:$")
    public void iAssertThatBelowSectionsAreDuplicatedOnAlertsComparisonPage(DataTable dataTable) {
        alertsComparisonPage = AlertsComparisonPage.initAlertsComparisonPage();
        List<String> sectionsList = dataTable.asList(String.class);
        assertThat(alertsComparisonPage.areDuplicatedSectionsPresent(sectionsList)).isTrue();
    }

    @Then("^I assert that All Alert Details sections are containing following fields on Alerts Comparison page:$")
    public void iAssertThatAllAlertDetailsSectionsAreContainingFollowingFieldsOnAlertsComparisonPage(
            DataTable dataTable) {
        List<String> fieldsList = dataTable.asList(String.class);
        assertThat(alertsComparisonPage.areFieldsPresentForAllAlertDetailsSections(fieldsList)).isTrue();
    }

    @Then("^I assert that All Details Customer sections are containing following fields on Alerts Comparison page:$")
    public void iAssertThatAllDetailsCustomerSectionsAreContainingFollowingFieldsOnAlertsComparisonPage(
            DataTable dataTable) {
        List<String> fieldsList = dataTable.asList(String.class);
        assertThat(alertsComparisonPage.areFieldsPresentForAllDetailsCustomerSections(fieldsList)).isTrue();
    }

    @Then("^I assert that Customer Alert Data sections are containing following fields on Alerts Comparison page:$")
    public void iAssertThatCustomerAlertDataSectionsAreContainingFollowingFieldsOnAlertsComparisonPage(
            DataTable dataTable) {
        List<String> fieldsList = dataTable.asList(String.class);
        assertThat(alertsComparisonPage.areFieldsPresentForCustomerAlertDataSections(fieldsList)).isTrue();
    }

    @Then("^I assert that Alert Comparison Summary table contains saved alert id on Alerts Comparison page$")
    public void iAssertThatAlertComparisonSummaryTableContainsSavedAlertIdOnAlertsComparisonPage() throws Exception {
        alertsComparisonPage = AlertsComparisonPage.initAlertsComparisonPage();
        assertThat(alertsComparisonPage.areAlertIdsPresentForAlertComparisonSummaryTableSection()).isTrue();
    }

    @Then("^I assert that Watch List sections are containing following fields on Alerts Comparison page:$")
    public void iAssertThatWatchListSectionsAreContainingFollowingFieldsOnAlertsComparisonPage(DataTable dataTable) {
        List<String> fieldsList = dataTable.asList(String.class);
        assertThat(alertsComparisonPage.areFieldsPresentForWatchListSections(fieldsList)).isTrue();
    }

    @Then("^I assert that there are text areas next to Further Information fields on Alerts Comparison page$")
    public void iAssertThatThereAreTextAreasNextToFurtherInformationFieldsOnAlertsComparisonPage() {
        assertThat(alertsComparisonPage.areTextAreasPresent()).isTrue();
    }

    @Then("^I assert that there is section Alert Comparison Summary on Alerts Comparison page$")
    public void iAssertThatThereIsSectionAlertComparisonSummaryOnAlertsComparisonPage() {
        assertThat(alertsComparisonPage.isAlertComparisonSummarySectionPresent()).isTrue();
    }

    @Then("^I assert that there is section Key Actions on WLM Alert Details page$")
    public void iAssertThatThereIsSectionKeyActionsOnWLMAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        assertThat(wlmAlertDetailsPage.isKeyActionSectionPresent()).isTrue();
    }

    @Then("^I click Escalate button on WLM Alert Details page$")
    public void iClickEscalateButtonOnWLMAlertDetailsPage() {
        wlmAlertDetailsPage.clickEscalateButton();
    }

    @Then("^I assert that status of alert is changed to \"(.*)\" on WLM Alert Details page$")
    public void iAssertThatStatusOfAlertIsChangedToOnWlmAlertDetailsPage(String statusOfAlert) {
        assertThat(wlmAlertDetailsPage.isWorkflowActionSuccessPresent()).isTrue();
        assertThat(wlmAlertDetailsPage.getKeyActionTabText()).startsWith(statusOfAlert);
    }

    @Then("^I assert that alert has no assignee$")
    public void iAssertThatAlertHasNoAssignee() {
        assertThat(wlmAlertDetailsPage.isAnyAlertAssigned()).isFalse();
    }

    @Then("^I assert that alert is assigned to user \"(.*)\" in database$")
    public void iAssertThatAlertIsAssignedToUserTest_coe_investigatorInDatabase(String user) throws Exception {
        assertThat(databaseOperations.getUserIdConnectedToSelectedAlertId(wlmAlertDetailsPage.getAlertIdValue()))
                .startsWith(user);
    }

    @Then("^I assert that status of the alert is \"(.*)\" on WLM Alert Details page$")
    public void iAssertThatStatusOfTheAlertIsOnWlmAlertDetailsPage(String statusOfAlert) {
        assertThat(wlmAlertDetailsPage.isStatusOfAlertCorrect(statusOfAlert)).isTrue();
    }

    @And("^I save alert identifier value for open alert on WLM Alert Details page$")
    public void iSaveAlertIdentifierValueForOpenAlertOnWLMAlertDetailsPage() {
        wlmAlertDetailsPage.saveAlertIdValue();
    }
}