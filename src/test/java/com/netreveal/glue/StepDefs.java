package com.netreveal.glue;

import com.google.common.base.Splitter;
import com.google.common.reflect.TypeToken;
import com.netreveal.pages.*;
import com.netreveal.pages.Other.CaseAuditLogPage;
import com.netreveal.pages.accountPages.HistoricalAccountSummaryPage;
import com.netreveal.pages.alertDetailsPages.*;
import com.netreveal.pages.caseDetailsPages.*;
import com.netreveal.pages.customerPages.HistoricalCorporateCustomerSummaryPage;
import com.netreveal.pages.customerPages.HistoricalPersonalCustomerSummaryPage;
import com.netreveal.pages.historicalAlertPages.HistoricalAmlAlertDetailsPage;
import com.netreveal.pages.historicalAlertPages.HistoricalAmlAlertEntitiesPage;
import com.netreveal.pages.historicalAlertPages.HistoricalAmlAlertSubjectsPage;
import com.netreveal.pages.historicalCasePages.HistoricalAmlCaseDetailsPage;
import com.netreveal.pages.historicalCasePages.HistoricalAmlCaseEntitiesPage;
import com.netreveal.pages.historicalCasePages.HistoricalAmlCaseSubjectsPage;
import com.netreveal.pages.menuItems.administration.*;
import com.netreveal.pages.menuItems.backOffice.AccountsPage;
import com.netreveal.pages.menuItems.backOffice.CounterpartiesPage;
import com.netreveal.pages.menuItems.backOffice.CustomersPage;
import com.netreveal.pages.menuItems.backOffice.TransactionsPage;
import com.netreveal.pages.menuItems.commandAndControl.ConfigurationPage;
import com.netreveal.pages.menuItems.commandAndControl.ReportBuilderPage;
import com.netreveal.pages.menuItems.dashboards.AlertsDashboardPage;
import com.netreveal.pages.menuItems.dashboards.TransactionFilteringMISAlertsPage;
import com.netreveal.pages.menuItems.dashboards.TransactionFilteringMISPage;
import com.netreveal.pages.menuItems.groupWork.*;
import com.netreveal.pages.menuItems.myWork.*;
import com.netreveal.pages.menuItems.scenarioManagerAmlSuspiciousActivity.AmlScenarioManagerPage;
import com.netreveal.pages.menuItems.scenarioManagerAmlSuspiciousActivity.SharedListManagementPage;
import com.netreveal.pages.menuItems.servicesManager.SendTestMessagePage;
import com.netreveal.pages.menuItems.watchlistManager.*;
import com.netreveal.pages.userPages.UserDetailsPage;
import com.netreveal.pages.userPages.UserGroupDetailsPage;
import com.netreveal.pages.userPages.UserRoleDetailsPage;
import com.netreveal.pages.workflowsRelatedPages.*;
import com.netreveal.pages.workflowsRelatedPages.EimApproveDisclosurePage;
import com.netreveal.pages.workflowsRelatedPages.EimDeclineDisclosurePage;
import com.netreveal.pages.workflowsRelatedPages.EimSubmitDisclosureForReworkPage;
import com.netreveal.support.*;
import com.netreveal.support.Utils;
import com.netreveal.support.pages.MatchExclusionRuleSet;
import com.netreveal.support.pages.ReportBuilder;
import com.netreveal.support.pages.User;
import cucumber.api.DataTable;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;
import gherkin.deps.com.google.gson.Gson;
import org.testng.asserts.SoftAssert;

import java.io.File;
import java.io.IOException;
import java.lang.reflect.Type;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardOpenOption;
import java.sql.SQLException;
import java.text.ParseException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;
import java.util.*;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;

import static com.google.common.truth.Truth.assertThat;
import static com.netreveal.support.ScenarioDataContainer.Property.*;
import static com.util.Config.*;
import static org.awaitility.Awaitility.await;

public class StepDefs {
    private AccountsPage accountsPage;
    private AddChannelPage addChannelPage;
    private AddPaymentToCplPage addPaymentToCplPage;
    private AlertDetailsAmlManualPage alertDetailsAmlManualPage;
    private AlertDetailsAmlPage alertDetailsAmlPage;
    private AlertDetailsPage alertDetailsPage;
    private AlertDetailsSaPepBatchPage alertDetailsSaPepBatchPage;
    private AlertDetailsWlmSepaPage alertDetailsWlmSepaPage;
    private AlertDetailsWlmSwiftPage alertDetailsWlmSwiftPage;
    private AlertingSubjectsPage alertingSubjectsPage;
    private AlertsDashboardPage alertsDashboardPage;
    private AllAlertsPage allAlertsPage;
    private AllCasesPage allCasesPage;
    private AllDisclosuresPage allDisclosuresPage;
    private AllHistoricalAmlAlertsPage allHistoricalAmlAlertsPage;
    private AllMinorGroupsPage allMinorGroupsPage;
    private AllScreeningBatchesPage allScreeningBatchesPage;
    private AmlAlertContentPage amlAlertContentPage;
    private AmlAlertEntitiesPage amlAlertEntitiesPage;
    private AmlAlertSubjectsPage amlAlertSubjectsPage;
    private AmlAlertTasksPage amlAlertTasksPage;
    private AmlCaseContentPage amlCaseContentPage;
    private AmlCaseEntitiesPage amlCaseEntitiesPage;
    private AmlCaseNarrativePage amlCaseNarrativePage;
    private AmlCaseSubjectsPage amlCaseSubjectsPage;
    private AmlCaseTasksPage amlCaseTasksPage;
    private AmlScenarioManagerPage amlScenarioManagerPage;
    private AssociatedPartyDetailsPage associatedPartyDetailsPage;
    private AuditLogSearchPage auditLogSearchPage;
    private BatchProcessingPage batchProcessingPage;
    private CancelledPaymentListEntryPage cancelledPaymentListEntryPage;
    private CaseAuditLogPage caseAuditLogPage;
    private CaseDetailsAmlPage caseDetailsAmlPage;
    private CaseDetailsPage caseDetailsPage;
    private ChangePasswordPage changePasswordPage;
    private CommonNetRevealPage commonNetRevealPage;
    private ConfigurationPage configurationPage;
    private CounterpartiesPage counterpartiesPage;
    private CplCommentPage cplCommentPage;
    private CplRequestsPage cplRequestsPage;
    private CreateAlertPage createAlertPage;
    private CreateCasePage createCasePage;
    private CreateGroupsPage createGroupsPage;
    private CreateMyMinorGroupsPage createMyMinorGroupsPage;
    private CreateUserPage createUserPage;
    private CustomersPage customersPage;
    private DataSourceManagerPage dataSourceManagerPage;
    private DelegateTaskToPage delegateTaskToPage;
    private DeletedNotificationsPage deletedNotificationsPage;
    private DisclosureNarrativePage disclosureNarrativePage;
    private DowJonesPFAPage dowJonesPFAPage;
    private EditChannelPage editChannelPage;
    private EimActionCommentPage eimActionCommentPage;
    private EimActionEscalatePage eimActionEscalatePage;
    private EimApproveDisclosurePage eimApproveDisclosurePage;
    private EimAuditLogSearchPage eimAuditLogSearchPage;
    private EimCaseContentPage eimCaseContentPage;
    private EimCreateEmailPage eimCreateEmailPage;
    private EimCreateNewTask eimCreateNewTask;
    private EimDeclineDisclosurePage eimDeclineDisclosurePage;
    private EimFileDisclosurePage eimFileDisclosurePage;
    private EimMyDisclosuresPage eimMyDisclosuresPage;
    private EimNotificationsNew eimNotificationsNew;
    private EimSearchAccountsPage eimSearchAccountsPage;
    private EimSearchAlertsPage eimSearchAlertsPage;
    private EimSearchCasesPage eimSearchCasesPage;
    private EimSearchDisclosuresPage eimSearchDisclosuresPage;
    private EimSearchSubjectsPage eimSearchSubjectsPage;
    private EimSearchTransactionsPage eimSearchTransactionsPage;
    private EimSubmitDisclosureForApprovalPage eimSubmitDisclosureForApprovalPage;
    private EimSubmitDisclosureForReworkPage eimSubmitDisclosureForReworkPage;
    private ExportConfigurationPage exportConfigurationPage;
    private ExportMatchExclusionConfigurationPage exportMatchExclusionConfigurationPage;
    private ExportWlmConfigPage exportWlmConfigPage;
    private FreeTextSearchPage freeTextSearchPage;
    private GroupDetailsPage groupDetailsPage;
    private GroupsPage groupsPage;
    private HistoricalAccountSummaryPage historicalAccountSummaryPage;
    private HistoricalAmlAlertDetailsPage historicalAmlAlertDetailsPage;
    private HistoricalAmlAlertEntitiesPage historicalAmlAlertEntitiesPage;
    private HistoricalAmlAlertSubjectsPage historicalAmlAlertSubjectsPage;
    private HistoricalAmlCaseDetailsPage historicalAmlCaseDetailsPage;
    private HistoricalAmlCaseEntitiesPage historicalAmlCaseEntitiesPage;
    private HistoricalAmlCaseSubjectsPage historicalAmlCaseSubjectsPage;
    private HistoricalCorporateCustomerSummaryPage historicalCorporateCustomerSummaryPage;
    private HistoricalPersonalCustomerSummaryPage historicalPersonalCustomerSummaryPage;
    private HomePage homePage;
    private InboxPage inboxPage;
    private LockManagerPage lockManagerPage;
    private LoginPage loginPage;
    private LostEmailManagerPage lostEmailManagerPage;
    private LostEmailManagerSearchAlertsPage lostEmailManagerSearchAlertsPage;
    private MainMenuPage mainMenuPage;
    private ManageQueuesPage manageQueuesPage;
    private ManageSubscribersPage manageSubscribersPage;
    private ManageWorkflowRulesPage manageWorkflowRulesPage;
    private MatchExclusionRulesPage matchExclusionRulesPage;
    private MinorGroupDetailsPage minorGroupDetailsPage;
    private MyActiveAlertsPage myActiveAlertsPage;
    private MyActiveCasesPage myActiveCasesPage;
    private MyDelegatedTasksDailyViewPage myDelegatedTasksDailyViewPage;
    private MyDelegatedTasksOverduePage myDelegatedTasksOverduePage;
    private MyDelegatedTasksWeeklyViewPage myDelegatedTasksWeeklyViewPage;
    private MyDisclosuresPage myDisclosuresPage;
    private MyNotificationsPage myNotificationsPage;
    private MyTasksDailyViewPage myTasksDailyViewPage;
    private MyTasksOverduePage myTasksOverduePage;
    private MyTasksWeeklyViewPage myTasksWeeklyViewPage;
    private final NorkomlogUtils norkomlogUtils = new NorkomlogUtils();
    private NotificationDetailsPage notificationDetailsPage;
    private RecordedMatchExclusionsPage recordedMatchExclusionsPage;
    private ReloadMatchExclusionConfigurationPage reloadMatchExclusionConfigurationPage;
    private ReportBuilderPage reportBuilderPage;
    private RequestTransactionInfoWizardPage requestTransactionInfoWizardPage;
    private RolesPage rolesPage;
    private RuleSetDetailsPage ruleSetDetailsPage;
    private SearchEimUserPage searchEimUserPage;
    private SendTestMessagePage sendTestMessagePage;
    private SentNotificationsPage sentNotificationsPage;
    private SharedListManagementPage sharedListManagementPage;
    private SimpleSupport simpleSupport;
    private SingleLookupPage singleLookupPage;
    private StandardListsPage standardListsPage;
    private TaskDetailsPage taskDetailsPage;
    private TextNormalizationDataSourceRulesPage textNormalizationDataSourceRulesPage;
    private TextNormalizationRuleSetsPage textNormalizationRuleSetsPage;
    private TextNormalizationWatchListRulesPage textNormalizationWatchListRulesPage;
    private TransactionDetailsPage transactionDetailsPage;
    private TransactionFilteringMISAlertsPage transactionFilteringMISAlertsPage;
    private TransactionFilteringMISPage transactionFilteringMISPage;
    private TransactionsPage transactionsPage;
    private TransactionWorklistPage transactionWorklistPage;
    private TransactionWorklistPreferencesPage transactionWorklistPreferencesPage;
    private UserDetailsPage userDetailsPage;
    private UserGroupDetailsPage userGroupDetailsPage;
    private UserPage userPage;
    private UserRoleDetailsPage userRoleDetailsPage;
    private ZeppelinPage zeppelinPage;

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        loginPage = LoginPage.initLoginPage();
        loginPage = loginPage.get().open(getLoginURL());
    }

    @Given("^I open Zeppelin Environment$")
    public void iOpenZeppelinEnvironment() {
        loginPage = LoginPage.initLoginPage();
        loginPage = loginPage.get().open(getLoginZeppelinURL());
    }

    @Given("^I open NetReveal RT Environment$")
    public void iOpenNetRevealRtEnvironment() {
        loginPage = LoginPage.initLoginPage();
        loginPage = loginPage.get().open(getLoginRtURL());
    }

    @Then("^I am on the NetReveal LoginPage$")
    public void iAmOnTheNetRevealLoginPage() {
        assertThat(loginPage.getLoginFormTitle()).contains("Login");
    }

    @When("^I log into NetReveal as \"(.*)\"$")
    public void iLogIntoNetRevealAs(String userName) {
        simpleSupport = new SimpleSupport();
        simpleSupport.getLoginHelper().loginAsUser(userName, loginPage);
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.isWarningOrErrorMsgDisplayed()).isFalse();
    }

    @When("^I am on Main Menu")
    public void iAmOnMainMenu() {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToMainMenuSection();
    }

    @When("^I log out")
    public void iLogOut() {
        loginPage = LoginPage.initLoginPage();
        loginPage = mainMenuPage.clickOnLogout();
        assertThat(loginPage.isUserLoggedOut()).isTrue();
    }

    @When("^I provide following values on Create User screen:$")
    public void iProvideFollowingValuesOnCreateUserScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setUser(list);
        createUserPage = CreateUserPage.initCreateUserPage();
        createUserPage.fillUserFields(simpleSupport.getUser());
        ScenarioDataContainer.getInstance().putValue(userDetails, simpleSupport.getUser());
    }

    @When("^I provide following values using unique login on Create User screen:$")
    public void iProvideFollowingValuesUsingUniqueLoginOnCreateUserScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setUserWithUniqueLogin(list);
        createUserPage = CreateUserPage.initCreateUserPage();
        createUserPage.fillUserFields(simpleSupport.getUser());
        ScenarioDataContainer.getInstance().putValue(userDetails, simpleSupport.getUser());
    }

    @When("^I save user details$")
    public void iSaveUserDetails() {
        createUserPage = CreateUserPage.initCreateUserPage();
        createUserPage.saveCreatedUser();
    }

    @When("^I open the Roles tab$")
    public void iOpenTheRolesTab() {
        userDetailsPage = UserDetailsPage.initUserDetailPage();
        userDetailsPage.goToRolesTab();
    }

    @When("^I add user role with values - Role: \"(.*)\", Domain: \"(.*)\", Organization Unit: \"(.*)\"$")
    public void iAddUserRoleWithRoleDomainOrganizationUnit(String role, String domain, String unit) {
        userDetailsPage = UserDetailsPage.initUserDetailPage();
        userDetailsPage.grantRole(role, domain, unit);
    }

    @Then("^I assert that created user is present on the Users list$")
    public void iAssertThatCreatedUserIsPresentOnTheUsersList() {
        userPage = UserPage.initUserPage();
        userDetailsPage = userPage.findUser(simpleSupport.getUser().getLogin());
    }

    @When("^I provide any value for Message Text field$")
    public void iProvideAnyValueForMessageTextField() {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        sendTestMessagePage.fillMessageFieldHardcoded();
    }

    @When("^I send the test message$")
    public void iSendTheTestMessage() {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        sendTestMessagePage.clickOnSend();
    }

    @Then("^I assert that success message is displayed$")
    public void iAssertThatSuccessMessageIsDisplayed() {
        Utils utils = new Utils();
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(utils.isElementPresent(commonNetRevealPage.getSuccess())).isTrue();
    }

    @Then("^I assert that The Action completed successfully message is displayed for all files from the SVN directory")
    public void iAssertThatTheActionCompletedSuccessfullyMessageIsDisplayedForAllFilesFromTheSvnDirectory() {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        sendTestMessagePage.checkSuccessMessageForAllFilesInSvnMessageDirectory();
    }

    @When("^I search for alerts using default search parameters$")
    public void iSearchForAlertsUsingDefaultSearchParameters() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickSearch();
    }

    @Then("^I assert that I see at least: \"(.*)\" rows in Matching Alerts section on All Alerts screen$")
    public void iAssertThatISeeAtLeastRowsInMatchingAlertsSectionOnAllAlertsScreen(String rowNumber) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.getListOfAlertsSearchResults().size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    @Then("^I assert that I see at least one alert in Matching Alerts section on All Alerts screen$")
    public void iAssertThatISeeAtLeastOneAlertInMatchingAlertsSectionOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAnyAlertDisplayed()).isTrue();
    }

    @Then("^I assert that I see at least one case in Matching Cases section on All Cases screen$")
    public void iAssertThatISeeAtLeastOneCaseInMatchingCasesSectionOnAllCasesScreen() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isAnyCaseDisplayed()).isTrue();
    }

    @When("^I provide and submit a search criteria on All Alerts screen:$")
    public void iProvideAndSubmitASearchCriteriaOnAllAlertsScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(list);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillAllAlertsFields(simpleSupport.getAllAlerts());
        allAlertsPage.clickSearch();
    }

    @When("^I provide and submit current date on All Alerts screen")
    public void iProvideAndSubmitCurrentDateOnAllAlertsScreen() {
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlertsDateToday();
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillAllAlertsFields(simpleSupport.getAllAlerts());
        allAlertsPage.clickSearch();
    }

    @When("^I open menu item: \"(.*)\"$")
    public void iOpenMenuItem(String pageName) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage = mainMenuPage.goToPage(pageName);
    }

    @Then("^I assert that the title of the page contains: \"(.*)\"$")
    public void iAssertThatTheTitleOfThePageContains(String title) {
        Utils utils = new Utils();
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        mainMenuPage = MainMenuPage.initMainMenuPage();
        if (!title.equals("")) {
            await()
                    .atMost(30, TimeUnit.SECONDS)
                    .pollDelay(100, TimeUnit.MILLISECONDS)
                    .pollInterval(5, TimeUnit.SECONDS)
                    .until(() -> !commonNetRevealPage.getHeader().getText().isEmpty());
            assertThat(commonNetRevealPage.getHeader().getText()).contains(title);
        } else if (utils.isElementPresent(commonNetRevealPage.getHeader())) {
            assertThat(commonNetRevealPage.getHeader().getText()).contains(title);
        } else {
            assertThat(commonNetRevealPage.getFooter().getText()).contains("NRK-HOM");
        }
        assertThat(utils.isElementPresent(commonNetRevealPage.getError())).isFalse();
    }

    @Then("^I assert that the footer of the page contains: \"(.*)\"$")
    public void iAssertThatTheFooterOfThePageContains(String footer) {
        Utils utils = new Utils();
        if (!footer.equals("")) {
            await()
                    .atMost(30, TimeUnit.SECONDS)
                    .pollDelay(100, TimeUnit.MILLISECONDS)
                    .pollInterval(1, TimeUnit.SECONDS)
                    .until(() -> !commonNetRevealPage.getFooter().getText().isEmpty());
            assertThat(commonNetRevealPage.getFooter().getText()).contains(footer);
        } else if (utils.isElementPresent(commonNetRevealPage.getFooter())) {
            assertThat(commonNetRevealPage.getFooter().getText()).contains(footer);
        } else {
            mainMenuPage.closeMenu();
            assertThat(commonNetRevealPage.getFooter().getText()).contains("NRK-HOM");
        }
        assertThat(utils.isElementPresent(commonNetRevealPage.getError())).isFalse();
    }

    @Then("^I assert that the page contains \"(.*)\" tab$")
    public void iAssertThatThePageContainsTab(String tabName) {
        Utils utils = new Utils();
        assertThat(utils.isTabVisible(tabName)).isTrue();
    }

    @Then("^I assert that the page does not contain \"(.*)\" tab$")
    public void iAssertThatThePageDoesNotContainTab(String tabName) {
        Utils utils = new Utils();
        assertThat(utils.isTabVisible(tabName)).isFalse();
    }

    @When("^I search for \"(.*)\" using free text search$")
    public void iSearchForUsingFreeTextSearch(String name) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.searchUsingFreeTextSearch(name);
    }

    @Then("^I assert that I see \"(.*)\" as \"(.*)\" on search results$")
    public void iAssertThatISeeAsOnSearchResults(String name, String type) {
        freeTextSearchPage = FreeTextSearchPage.initFreeTextSearchPage();
        assertThat(freeTextSearchPage.findRowMachingNameAndTypeInSearchResults(name, type) >= 0);
    }

    @Then("^I assert that I am able to open and close the show more section of the free text search$")
    public void iAssertThatIAmAbleToOpenAndCloseTheShowMoreSectionOfTheFreeTextSearch() {
        freeTextSearchPage = FreeTextSearchPage.initFreeTextSearchPage();
        freeTextSearchPage.openAndCloseTheShowMoreSectionOfTheFreeTextSearch();
    }

    @Then("^I assert that the customer: \"(.*)\" exists$")
    public void iAssertThatTheCustomerExists(String customerName) {
        customersPage = CustomersPage.initCustomersPage();
        assertThat(customersPage.verifyCustomerExists(customerName));
    }

    @Then("^I assert that the account: \"(.*)\" exists$")
    public void iAssertThatTheAccountExists(String accountName) {
        accountsPage = AccountsPage.initAccountsPage();
        assertThat(accountsPage.verifyCustomerExists(accountName));
    }

    @Then("^I assert that I see multiple Organization Unit on Create Alert screen:$")
    public void iAssertThatISeeMultipleOrganizationUnitOnCreateAlertScreen(DataTable dataTable) {
        List<String> organizationUnitOptionList = dataTable.asList(String.class);
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        for (String orgUnitOption : organizationUnitOptionList) {
            createAlertPage.chooseElementFromOrgUnit(orgUnitOption);
        }
    }

    @When("^I provide and submit following values on Create Alert screen:$")
    public void iProvideAndSubmitFollowingValuesOnCreateAlertScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateAlert(list);
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        createAlertPage.fillCreateAlertFirstFields(simpleSupport.getCreateAlert());
        createAlertPage.fillCreateAlertWorkflowFields(simpleSupport.getCreateAlert());
    }

    @Then("^I assert that I see successfully created Manual Alert with alert ID, status and description$")
    public void iAssertThatISeeSuccessfullyCreatedManualAlertWithAlertIdStatusAndDescription() {
        alertDetailsAmlManualPage = AlertDetailsAmlManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsAmlManualPage.verifyAlertCreatedSuccessfully());
    }

    @When("^I select watchlist file to import from \"(.*)\" in a \"(.*)\" mode$")
    public void iSelectWatchlistFileToImportFromInAMode(String fileLocation, String mode) {
        Path path = Paths.get(fileLocation);
        dowJonesPFAPage = DowJonesPFAPage.initDowJonesPFAPage();
        dowJonesPFAPage.importFile(path.toAbsolutePath().toString(), mode);
    }

    @Given("^I download Dow Jones test file to \"(.*)\" and unzip it into \"(.*)\" folder$")
    public void iDownloadDowJonesTestFileToAndUnzipItIntoFolder(String savePath, String unzipPath) throws IOException {
        Utils utils = new Utils();
        Path tempPath = Paths.get(savePath);
        Path path = Paths.get(tempPath.getParent() + "/" + LocalDate.now() + "/" + tempPath.getFileName());
        utils.deleteOldFiles(path.subpath(0, 1));
        utils.scpDownload(getNordeaBatchWatchlistDirectory(), getNordeaBatchHostname(), path.toString());
        utils.unzip(path.toString(), unzipPath);
    }

    @Then("^I assert that the Dow Jones list is imported successfully$")
    public void iAssertThatTheDowJonesListIsImportedSuccessfully() {
        dowJonesPFAPage = DowJonesPFAPage.initDowJonesPFAPage();
        assertThat(dowJonesPFAPage.wasImportSuccessfull()).isTrue();
    }

    @Given("^I download Norkom.log file to \"(.*)\"$")
    public void iDownloadNorkomLogTo(String savePath) throws IOException {
        Utils utils = new Utils();
        Path tempPath = Paths.get(savePath);
        Path path = Paths.get(tempPath.getParent() + "/" + LocalDate.now() + "/" + tempPath.getFileName());
        utils.deleteOldFiles(path.subpath(0, 1));
        utils.scpDownload(getNordeaQaUiNorkomLogDirectory(), getNordeaQaUiHostname(), path.toString());
    }


    @Given("^I download Norkom.log file from RT to \"(.*)\"$")
    public void iDownloadNorkomLogFileFromRtTo(String savePath) throws IOException {
        Utils utils = new Utils();
        Path tempPath = Paths.get(savePath);
        Path path = Paths.get(tempPath.getParent() + "/" + LocalDate.now() + "/" + tempPath.getFileName());
        utils.deleteOldFiles(path.subpath(0, 1));
        utils.scpDownload(getNordeaQaRtNorkomLogDirectory(), getRtHostname(), path.toString());
    }

    @Then("^I assert that there is no \"(.*)\" word in the file \"(.*)\"$")
    public void iAssertThatThereIsNoWordInTheFile(String word, String filePath) throws IOException {
        Path tempPath = Paths.get(filePath);
        Path path = Paths.get(tempPath.getParent() + "/" + LocalDate.now() + "/" + tempPath.getFileName());
        assertThat(new Utils().isWordInTheFile(word, path)).isFalse();
    }

    @Given("^I have file \"(.*)\" available in SVN$")
    public void iHaveFileAvailableInSvn(String filename) {
        assertThat(new SvnClient().getMessageFromFileFromSvn(filename)).isNotEmpty();
    }

    @Given("^I have file \"(.*)\" available in SVN testBox directory$")
    public void iHaveFileAvailableInSvnTestBoxDirectory(String filename) {
        assertThat(new SvnClient().getMessageFromFileFromSvn(filename, getSvnMessageDirectory() + "/testBox"))
                .isNotEmpty();
    }

    @Given("^I have file \"(.*)\" available in SVN directory \"(.*)\"$")
    public void iHaveFileAvailableInSvnDirectory(String filename, String directory) {
        assertThat(new SvnClient().getMessageFromFileFromSvn(filename, directory))
                .isNotEmpty();
    }

    @When("^I send this \"(.*)\" through NetReveal SVN$")
    public void iSendThisThroughNetRevealSvn(String filename) {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        sendTestMessagePage.sendRealTimeMessageFromFileFromSvn(filename);
    }

    @When("^I send this \"(.*)\" through NetReveal SVN directory \"(.*)\"$")
    public void iSendThisThroughNetRevealSvnDirectory(String filename, String directory) {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        sendTestMessagePage.sendRealTimeMessageFromFileFromSvn(filename, directory);
    }

    @Then("^The message gets successfully processed$")
    public void theMessageGetsSuccessfullyProcessed() {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        assertThat(sendTestMessagePage.checkIfMessageWasSuccessfullySent()).isTrue();
    }

    @When("^I search for an alert with the Transaction Reference: \"(.*)\"$")
    public void iSearchForAnAlertWithTheTransactionReference(String transactionReference) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        transactionWorklistPage.filterAlertsByTransactionReference(transactionReference);
    }

    @Then("^I assert that searched alert \"(.*)\" is displayed in Selected Transactions section$")
    public void iAssertThatSearchedAlertIsDisplayedInSelectedTransactionsSection(String transactionReference) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        assertThat(transactionWorklistPage.getListOfDisplayedAlerts()).isNotEmpty();
        for (String tableRow : transactionWorklistPage.getListOfDisplayedAlerts()) {
            assertThat(tableRow).isEqualTo(transactionReference);
        }
    }

    @When("^I click on the hyperlink of the newest batch alert containing \"(.*)\"$")
    public void iClickOnTheHyperlinkOfTheNewestBatchAlertContaining(
            String transactionReference) throws SQLException {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        assertThat(new Queries().getSwiftBatchAlertIdFromDb(transactionReference)).isNotEmpty();
        transactionWorklistPage.clickSearchedBatchAlertHyperlink(transactionReference);
    }

    @When("^I click on the hyperlink of the newest RT alert containing \"(.*)\"$")
    public void iClickOnTheHyperlinkOfTheNewestRtAlertContaining(
            String transactionReference) throws SQLException {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        assertThat(new Queries().getSwiftRealTimeAlertIdFromDb(transactionReference)).isNotEmpty();
        transactionWorklistPage.clickSearchedRealTimeAlertHyperlink(transactionReference);
    }

    @Then("^I assert that I see a match in the All Matches section with \"(.*)\" in Check Name column$")
    public void iAssertThatISeeAMatchInTheAllMatchesSectionWithInCheckNameColumn(String checkName) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        for (String tableRow : transactionWorklistPage.getListOfCheckNameFieldValues()) {
            assertThat(tableRow).isEqualTo(checkName);
        }
    }

    @Then("^I assert that \"(.*)\" is highlighted in yellow in the match's entry$")
    public void iAssertThatIsHighlightedInYellowInTheMatchsEntry(String matchText) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        for (String highlitedText : transactionWorklistPage.getListOfMatchDataFieldValues()) {
            assertThat(highlitedText).containsMatch(matchText);
        }
    }

    @Then("^I assert that I find matching entry with transaction reference: \"(.*)\" and check name: \"(.*)\" in "
            + "database$")
    public void iAssertThatIFindMatchingEntryWithTransactionReferenceAndCheckNameInDatabase(
            String transactionReference, String checkName) throws SQLException {
        Queries queries = new Queries();
        await()
                .atMost(5, TimeUnit.MINUTES)
                .pollDelay(100, TimeUnit.MILLISECONDS)
                .pollInterval(30, TimeUnit.SECONDS)
                .until(() -> !queries.getSwiftAlertCheckNameFromDb(transactionReference, checkName).isEmpty());
        assertThat(queries.getMessageContentFromDb(transactionReference, checkName)).isNotEmpty();
        for (String result : queries.getSwiftAlertCheckNameFromDb(transactionReference, checkName)) {
            assertThat(result).isEqualTo(checkName);
        }
        for (String result : queries.getMessageContentFromDb(transactionReference, checkName)) {
            assertThat(result).containsMatch(transactionReference);
        }
    }

    @Then("^I assert that the match with transaction reference: \"(.*)\" was created against index: \"(.*)\"$")
    public void iAssertThatTheMatchWithTransactionReferenceWasCreatedAgainstIndex(
            String transactionReference, String indexName) throws SQLException {
        Queries queries = new Queries();
        assertThat(queries.getSwiftRealTimeAlertIndexNameFromDb(transactionReference)).isNotEmpty();
        for (String result : queries.getSwiftRealTimeAlertIndexNameFromDb(transactionReference)) {
            assertThat(result).isEqualTo(indexName);
        }
    }

    @When("^I put \"(.*)\" batch named \"(.*)\" from SVN dir \"(.*)\" with its corresponding flag file$")
    public void iPutBatchNamedFromSvnDirWithItsCorrespondingFlagFile(String messageType, String filename, String dir)
            throws IOException {
        String uploadDir = SimpleSupport.setUploadDir(messageType);
        SshClient sshClient = new SshClient(getNordeaBatchHostname(), getNordeaQaUsername(), getNordeaQaPassword());
        Path localPath = Paths.get("TestFiles/" + messageType);
        new SvnClient()
                .createTxtFileAndFillItFromSvn(filename, localPath, getSvnMessageDirectory() + dir);
        Files.write(Paths.get(localPath + "/" + filename + ".flag"), "".getBytes(), StandardOpenOption.CREATE);
        sshClient.uploadFileToTheServer(filename, localPath.toString(), uploadDir);
        sshClient.uploadFileToTheServer(filename + ".flag", localPath.toString(), uploadDir);
        sshClient.waitForFilesToBeProcessed(filename, uploadDir);
    }

    @When("^I search for batch \"(.*)\" and data source: \"(.*)\"$")
    public void iSearchForBatchAndDataSource(String filename, String dataSource) throws SQLException {
        allScreeningBatchesPage = AllScreeningBatchesPage.initAllScreeningBatchesPage();
        SimpleSupport simpleSupport = new SimpleSupport();
        allScreeningBatchesPage.setYesterdayDateAsStartDate(simpleSupport.getDateString(simpleSupport.dateYesterday()));
        allScreeningBatchesPage.filterByDataSource(dataSource);
        allScreeningBatchesPage.filterByBatchName(filename);
        allScreeningBatchesPage.clickSubmitButton();
    }

    @Then("^I assert that I find \"(.*)\" alerts generated by \"(.*)\" in database$")
    public void iAssertThatIFindAlertsGeneratedByInDatabase(Long numberOfAlerts, String filename) throws SQLException {
        assertThat(new Queries().getNumberOfAlertsGeneratedByOneBatchMessage(filename))
                .isEqualTo(numberOfAlerts);
    }

    @Then("^I assert that searched batch has \"(.*)\" alerts and \"(.*)\" records assigned to it$")
    public void iAssertThatISearchedBatchHasAlertsAndRecordsAssignedToIt(String numberOfAlerts,
                                                                         String numberOfRecords) {
        allScreeningBatchesPage = AllScreeningBatchesPage.initAllScreeningBatchesPage();
        allScreeningBatchesPage.waitForBatchStatusToChangeFromRunning();
        assertThat(allScreeningBatchesPage.getNumberOfAlertsFromGui()).isEqualTo(numberOfAlerts);
        assertThat(allScreeningBatchesPage.getNumberOfRecordsFromGui()).isEqualTo(numberOfRecords);
    }

    @Then("^I assert that in DB I find matches triggered by \"(.*)\" batch file against following checks using"
            + " \"(.*)\" index:$")
    public void iAssertThatInDbIFindMatchesTriggeredByBatchFileAgainstFollowingChecksUsingIndex(
            String filename, String index, DataTable table) throws SQLException {
        Queries queries = new Queries();
        List<String> expectedChecks = table.asList(String.class);
        await()
                .atMost(10, TimeUnit.MINUTES)
                .pollDelay(100, TimeUnit.MILLISECONDS)
                .pollInterval(30, TimeUnit.SECONDS)
                .until(() -> !queries.getSepaBatchAlertIndexNameFromDb(filename).isEmpty());
        List<String> alertsChecks = queries.getSepaBatchAlertCheckNameFromDb(filename);
        for (String result : queries.getSepaBatchAlertIndexNameFromDb(filename)) {
            assertThat(result).isEqualTo(index);
        }
        for (String result : alertsChecks) {
            assertThat(expectedChecks).contains(result);
        }
        assertThat(expectedChecks.size()).isEqualTo(alertsChecks.size());
    }

    @When("^I put \"(.*)\" from SVN into \"(.*)\" on SMBD server$")
    public void iPutFromSvnIntoOnSmbdServer(String filename, String uploadDir)
            throws IOException {
        uploadDir = SimpleSupport.setUploadDir(uploadDir);
        Path localPath = Paths.get("TestFiles/SMBD");
        new SvnClient().createTxtFileAndFillItFromSvn(filename, localPath, getSvnSmbdTestdataDirectory());
        new SshClient(getNordeaSmbdHostname(), getNordeaSmbdUsername(), getNordeaSmbdPassword())
                .uploadFileToTheServer(filename, localPath.toString(), uploadDir);
    }

    @When("I run remote script \"(.*)\" from \"(.*)\" on SMBD server$")
    public void iRunRemoteScriptFromOnSMBDServer(String scriptName, String dir) throws IOException {
        dir = SimpleSupport.setUploadDir(dir);
        new SshClient(getNordeaSmbdHostname(), getNordeaSmbdUsername(), getNordeaSmbdPassword())
                .loginToRemoteServerAndRunScript(scriptName, dir);
    }

    @Then("^I assert that jobs are finished and I am able to see following detection in SMBD_detection DB table$")
    public void iAssertThatJobsAreFinishedAndIAmAbleToSeeFollowingDetectionInSmbdDetectionDbTable(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> element : data) {
            await()
                    .atMost(5, TimeUnit.MINUTES)
                    .pollDelay(100, TimeUnit.MILLISECONDS)
                    .pollInterval(1, TimeUnit.SECONDS)
                    .until(() -> new Queries()
                            .getNumberOfDesiredSmbdDetections(element.get("CHECK_NAME"), element.get("VIEW_ID"),
                                    element.get("CHECK_TIME_PERIOD"), element.get("VALID")) == 1);
        }
    }

    @Then("^I assert that jobs are finished and I am able to see detection in SMBD_detection DB table$")
    public void iAssertThatJobsAreFinishedAndIAmAbleToSeeDetectionInSmbdDetectionDbTable(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> element : data) {
            await()
                    .atMost(1, TimeUnit.MINUTES)
                    .pollDelay(100, TimeUnit.MILLISECONDS)
                    .pollInterval(1, TimeUnit.SECONDS)
                    .until(() -> new Queries()
                            .getNumberOfDesiredSmbdDetections(element.get("CHECK_NAME"),
                                    element.get("DATASOURCE_ID"), element.get("EVENT_TIMESTAMP"),
                                    element.get("VIEW_ID"), element.get("CHECK_GROUP"),
                                    element.get("CHECK_TIME_PERIOD"), element.get("VALID")) == 1);
        }
    }

    @Then("^I assert that jobs are finished and I am not able to see detection in SMBD_detection DB table$")
    public void iAssertThatJobsAreFinishedAndIAmNotAbleToSeeDetectionInSmbdDetectionDbTable(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> element : data) {
            await()
                    .atMost(5, TimeUnit.MINUTES)
                    .pollDelay(100, TimeUnit.MILLISECONDS)
                    .pollInterval(1, TimeUnit.SECONDS)
                    .until(() -> new Queries()
                            .getNumberOfDesiredSmbdDetections(element.get("CHECK_NAME"),
                                    element.get("DATASOURCE_ID"), element.get("EVENT_TIMESTAMP"),
                                    element.get("VIEW_ID"), element.get("CHECK_GROUP"),
                                    element.get("CHECK_TIME_PERIOD"), element.get("VALID")) == 0);
        }
    }

    @Then("^I assert that I am not able to see any detection in SMBD_detection DB table$")
    public void iAssertThatIAmNotAbleToSeeAnyDetectionInSmbdDetectionDbTable(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> element : data) {
            await()
                    .atMost(5, TimeUnit.MINUTES)
                    .pollDelay(100, TimeUnit.MILLISECONDS)
                    .pollInterval(1, TimeUnit.SECONDS)
                    .until(() -> new Queries()
                            .getNumberOfCheckNameSmbdDetections(element.get("CHECK_NAME")) == 0);
        }
    }

    @When("^I search for the customer: \"(.*)\" and I click on the value in Name column to go to EIM: Customer screen$")
    public void iSearchForTheCustomerAndIClickOnTheValueInNameColumnToGoToEimCustomerScreen(String customerID) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.findCustomerById(customerID);
    }

    @When("^I open the Alerts tab$")
    public void iOpenTheAlertsTab() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.openAlertsTab();
    }

    @When("^I click on the first Alert Identifier$")
    public void iClickOnTheFirstAlertIdentifier() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.clickOnTheFirstAlert();
    }

    @When("^I click on the Alert Identifier value with description \"(.*)\" to open alert displayed on the list$")
    public void iClickOnTheAlertIdentifierValueWithDescriptionToOpenAlertDisplayedOnTheList(String description)
            throws InterruptedException {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.alertTabInsertFilterCriteria(description);
        customersPage.clickOnTheFirstAlert();
    }

    @Given("^I have the information about a Transaction made on Account of a Customer in the DB$")
    public void iHaveTheInformationAboutATransactionMadeOnAccountOfACustomerInTheDb(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        List<String> customerSourceUniqueIdList = new ArrayList<>();
        List<String> accountSourceUniqueIdList = new ArrayList<>();
        for (Map<String, String> element : data) {
            customerSourceUniqueIdList.add(element.get("CUSTOMER_SOURCE_UNIQUE_ID"));
            accountSourceUniqueIdList.add(element.get("ACCOUNT_SOURCE_UNIQUE_ID"));
        }
        Queries queries = new Queries();
        for (String customer : customerSourceUniqueIdList) {
            queries.waitForCustomerWithSourceUniqueIdFromCustomersTable(customer);
        }
        for (String account : accountSourceUniqueIdList) {
            queries.waitForAccountWithSourceUniqueIdFromAccountsTable(account);
        }
    }

    @Then("^I assert that the following detection is visible in Alert Score section on AML Alert Details screen:$")
    public void iAssertThatTheFollowingDetectionIsVisibleInAlertScoreSectionOnAmlAlertDetailsScreen(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        for (Map<String, String> element : data) {
            alertDetailsAmlPage.alertScoreTabInsertFilterCriteria(element.get("Time Period"),
                    element.get("Scenario Name"), element.get("Account ID"));
            assertThat(alertDetailsAmlPage.getFirstMatchingTimePeriod()).isEqualTo(element.get("Time Period"));
            assertThat(alertDetailsAmlPage.getFirstMatchingScenarioName()).isEqualTo(element.get("Scenario Name"));
            assertThat(alertDetailsAmlPage.getFirstMatchingAccountId())
                    .isEqualTo(alertDetailsAmlPage.getElementWithAttentionToPrefix(element.get("Account ID")));
        }
    }

    @Then("^I assert that the following detection with reason in Alert Score section on AML Alert Details screen:$")
    public void iAssertThatTheFollowingDetectionWithReasonInAlertScoreSectionOnAmlAlertDetailsScreen(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();

        for (Map<String, String> element : data) {
            alertDetailsAmlPage.alertScoreTabInsertReasonFilterCriteria(
                    element.get("Scenario Name"), element.get("Account ID"), element.get("Transaction ID"),
                    element.get("Scenario Group"));
            if (alertDetailsAmlPage.isTableContainingText("No records found")) {
                alertDetailsAmlPage.returnAndOpenSecondAlert();
                alertDetailsAmlPage.alertScoreTabInsertReasonFilterCriteria(
                        element.get("Scenario Name"), element.get("Account ID"), element.get("Transaction ID"),
                        element.get("Scenario Group"));
            }
            if (!element.get("Scenario Name").isEmpty()
                    && Objects.equals(alertDetailsAmlPage.getFirstMatchingScenarioName(),
                    element.get("Scenario Name"))) {
                assertThat(alertDetailsAmlPage.getFirstMatchingScenarioName()).isEqualTo(element.get("Scenario Name"));
            } else if (!element.get("Scenario Name").isEmpty()) {
                alertDetailsAmlPage.returnAndOpenSecondAlert();
                alertDetailsAmlPage.alertScoreTabInsertReasonFilterCriteria(
                        element.get("Scenario Name"), element.get("Account ID"), element.get("Transaction ID"),
                        element.get("Scenario Group"));
                assertThat(alertDetailsAmlPage.getFirstMatchingScenarioName()).isEqualTo(element.get("Scenario Name"));
            }
            if (!element.get("Account ID").isEmpty()
                    && Objects.equals(alertDetailsAmlPage.getFirstMatchingAccountId(),
                    alertDetailsAmlPage.getElementWithAttentionToPrefix(element.get("Account ID")))) {
                assertThat(alertDetailsAmlPage.getFirstMatchingAccountId())
                        .isEqualTo(alertDetailsAmlPage.getElementWithAttentionToPrefix(element.get("Account ID")));
            } else if (!element.get("Account ID").isEmpty()) {
                alertDetailsAmlPage.returnAndOpenSecondAlert();
                alertDetailsAmlPage.alertScoreTabInsertReasonFilterCriteria(
                        element.get("Scenario Name"), element.get("Account ID"), element.get("Transaction ID"),
                        element.get("Scenario Group"));
                assertThat(alertDetailsAmlPage.getFirstMatchingAccountId())
                        .isEqualTo(alertDetailsAmlPage.getElementWithAttentionToPrefix(element.get("Account ID")));
            }
            if (!element.get("Scenario Group").isEmpty()
                    && Objects.equals(alertDetailsAmlPage.getFirstMatchingScenarioGroup(),
                    element.get("Scenario Group"))) {
                assertThat(alertDetailsAmlPage.getFirstMatchingScenarioGroup())
                        .isEqualTo(element.get("Scenario Group"));
            } else if (!element.get("Scenario Group").isEmpty()) {
                alertDetailsAmlPage.returnAndOpenSecondAlert();
                alertDetailsAmlPage.alertScoreTabInsertReasonFilterCriteria(
                        element.get("Scenario Name"), element.get("Account ID"), element.get("Transaction ID"),
                        element.get("Scenario Group"));
                assertThat(alertDetailsAmlPage.getFirstMatchingScenarioGroup())
                        .isEqualTo(element.get("Scenario Group"));
            }
            if (!element.get("Transaction ID").isEmpty()
                    && Objects.equals(alertDetailsAmlPage.getFirstMatchingTransactionId(),
                    alertDetailsAmlPage.getElementWithAttentionToPrefix(element.get("Transaction ID")))) {
                assertThat(alertDetailsAmlPage.getFirstMatchingTransactionId())
                        .isEqualTo(alertDetailsAmlPage.getElementWithAttentionToPrefix(element.get("Transaction ID")));
            } else if (!element.get("Transaction ID").isEmpty()) {
                alertDetailsAmlPage.returnAndOpenSecondAlert();
                alertDetailsAmlPage.alertScoreTabInsertReasonFilterCriteria(
                        element.get("Scenario Name"), element.get("Account ID"), element.get("Transaction ID"),
                        element.get("Scenario Group"));
                assertThat(alertDetailsAmlPage.getFirstMatchingTransactionId())
                        .isEqualTo(alertDetailsAmlPage.getElementWithAttentionToPrefix(element.get("Transaction ID")));
            }
            if (!element.get("Reason").isEmpty()
                    && alertDetailsAmlPage.checkFirstMatchingReason(element.get("Reason"))) {
                assertThat(alertDetailsAmlPage.checkFirstMatchingReason(element.get("Reason"))).isTrue();
            } else if (!element.get("Reason").isEmpty()) {
                alertDetailsAmlPage.returnAndOpenSecondAlert();
                alertDetailsAmlPage.alertScoreTabInsertReasonFilterCriteria(
                        element.get("Scenario Name"), element.get("Account ID"), element.get("Transaction ID"),
                        element.get("Scenario Group"));
                assertThat(alertDetailsAmlPage.checkFirstMatchingReason(element.get("Reason"))).isTrue();
            }
        }
    }

    @Then("^I enter following filtering data on AML Alert Details screen:$")
    public void iEnterFollowingFilteringDataOnAmlAlertDetailsScreen(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        for (Map<String, String> element : data) {
            alertDetailsAmlPage.alertScoreTabInsertReasonFilterCriteria(
                    element.get("Scenario Name"), element.get("Account ID"), element.get("Transaction ID"),
                    element.get("Scenario Group"));
        }
    }

    @When("^I click on view hyperlink in Contributing Transactions column next to detection details on AML Alert "
            + "Details screen$")
    public void iClickOnViewHyperlinkInContributingTransactionsColumnNextToDetectionDetailsOnAmlAlertDetailsScreen() {
        alertDetailsAmlPage.clickOnTheFirstContributingTransactionsView();
    }

    @Then("^I assert that the Contributing Transactions section gets populated with transactions on AML Alert "
            + "Details screen:$")
    public void iAssertThatTheContributingTransactionsSectionGetsPopulatedWithTransactionsOnAmlAlertDetailsScreen(
            DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> element : data) {
            assertThat(alertDetailsAmlPage.getFirstMatchingIdFromContributingTransactions())
                    .isEqualTo(alertDetailsAmlPage.getElementWithAttentionToPrefix(element.get("Transaction ID")));
            assertThat(alertDetailsAmlPage.getFirstMatchingLinkedAsFromContributingTransactions())
                    .isEqualTo(element.get("Linked As"));
            assertThat(alertDetailsAmlPage.getFirstMatchingUnlinkFromContributingTransactions())
                    .isEqualTo(element.get("Unlink"));
        }
    }

    @When("^I click on Link transactions to current alert icon on AML Alert Details screen$")
    public void iClickOnLinkTransactionsToCurrentAlertIconOnAmlAlertDetailsScreen() {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        alertDetailsAmlPage.clickFirstMatchingContributingTransactionsCheckbox();
        alertDetailsAmlPage.clickLinkTransactionsToCurrentAlert();
    }

    @Then("^I assert that the transaction is described by initial values on AML Alert Details screen$")
    public void iAssertThatTheTransactionIsDescribedByInitialValuesOnAmlAlertDetailsScreen(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        for (Map<String, String> element : data) {
            assertThat(alertDetailsAmlPage.getFirstMatchingIdFromContributingTransactions())
                    .isEqualTo(alertDetailsAmlPage.getElementWithAttentionToPrefix(element.get("Transaction ID")));
            assertThat(alertDetailsAmlPage.getFirstMatchingLinkedAsFromContributingTransactions())
                    .isEqualTo(element.get("Linked As"));
            assertThat(alertDetailsAmlPage.getFirstMatchingUnlinkFromContributingTransactions())
                    .isEqualTo(element.get("Unlink"));
        }
    }

    @Then("^I assert that Linked As value is changed to \"(.*)\" on AML Alert Details screen$")
    public void iAssertThatLinkedAsValueIsChangedToOnAmlAlertDetailsScreen(String linkedAs) {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        assertThat(alertDetailsAmlPage.getFirstMatchingLinkedAsFromContributingTransactions())
                .isEqualTo(linkedAs);
    }

    @When("^I click on Unlink Transaction From Alert icon on AML Alert Details screen$")
    public void iClickOnUnlinkTransactionFromAlertIconOnAmlAlertDetailsScreen() {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        alertDetailsAmlPage.clickUnlinkTransactionFromAlertIcon();
    }

    @When("^I open the first not locked alert from the search results list on All Alerts screen$")
    public void iOpenTheFirstNotLockedAlertFromTheSearchResultsListOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.openUnlockedAlertFromAllAlertsScreen();
        assertThat(allAlertsPage.isWarningOrErrorMsgDisplayed()).isFalse();
    }

    @When("^I open the first not locked not confirmed alert from the search results list on All Alerts screen$")
    public void iOpenTheFirstNotLockedNotConfirmedAlertFromTheSearchResultsListOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.openUnlockedUnconfirmedAlertFromAllAlertsScreen();
        assertThat(allAlertsPage.isWarningOrErrorMsgDisplayed()).isFalse();
    }

    @When("^I switch My Alerts screen view to \"(.*)\"$")
    public void iSwitchMyAlertsScreenViewTo(String viewName) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        myActiveAlertsPage.changeView(viewName);
    }

    @Then("^I assert that I don't see \"(.*)\" button in My Alerts section on My Alerts screen$")
    public void iAssertThatIDontSeeButtonInMyAlertsSectionOnMyAlertsScreen(String actionButton) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        assertThat(myActiveAlertsPage.checkIfElementIsPresent(actionButton)).isFalse();
    }

    @Then("^I assert that I don't see \"(.*)\" button in Toolbar section on My Alerts screen$")
    public void iAssertThatIDontSeeButtonInToolbarSectionOnMyAlertsScreen(String actionButton) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        assertThat(myActiveAlertsPage.checkIfElementIsPresent(actionButton)).isFalse();
    }

    @When("^I switch All Alerts screen view to \"(.*)\"$")
    public void iSwitchAllAlertsScreenViewTo(String viewName) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.changeView(viewName);
    }

    @Then("^I assert that I see \"(.*)\" button in Key Actions section on Alert Details screen$")
    public void iAssertThatISeeButtonInKeyActionsSectionOnAlertDetailsScreen(String button) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isKeyActionButtonDisplayed(button)).isTrue();
    }

    @When("^I go to EIM: screen by clicking on \"(.*)\" button on Alert Details screen$")
    public void iGoToEimScreenByClickingOnButtonOnAlertDetailsScreen(String button) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.selectKeyActionButton(button);
    }

    @Then("^I assert that I don't see \"(.*)\" link in Matching Alerts section$")
    public void iAssertThatIDontSeeLinkInMatchingAlertsSection(String actionLink) {
        assertThat(new Utils().checkIfElementLocatedByLinkTextIsPresent(actionLink)).isFalse();
    }

    @Then("^I assert that I see \"(.*)\" link in Matching Alerts section$")
    public void iAssertThatISeeLinkInMatchingAlertsSection(String actionLink) {
        assertThat(new Utils().checkIfElementLocatedByLinkTextIsPresent(actionLink)).isTrue();
    }

    @Then("^I assert that I don't see \"(.*)\" button in Matching Alerts section on All Alerts screen$")
    public void iAssertThatIDontSeeButtonInMatchingAlertsSectionOnAllAlertsScreen(String actionButton) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.checkIfElementIsPresentInMatchingAlertsSection(actionButton)).isFalse();
    }

    @Then("^I assert that I don't see \"(.*)\" button in Toolbar section on All Alerts screen$")
    public void iDontSeeButtonInToolbarSectionOnAllAlertsScreen(String actionButton) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.checkIfElementIsPresentInToolbar(actionButton)).isFalse();
    }

    @When("^I select \"(.*)\" unlocked alerts without \"(.*)\" value in Assigned to column on All Alerts screen$")
    public void iSelectUnlockedAlertsWithoutValueInAssignedToColumnOnAllAlertsScreen(int numberOfAlerts,
                                                                                     String assigneeName) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.checkAlertsUnlockedNotAssignedToGivenAssignee(assigneeName, numberOfAlerts);
    }

    @When("^I select \"(.*)\" unlocked alerts on All Alerts screen$")
    public void iSelectUnlockedAlertsOnAllAlertsScreen(int numberOfAlerts) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.checkUnlockedAlerts(numberOfAlerts);
    }

    @When("^I select an unlocked alert without \"(.*)\" value in Assigned to column on All Alerts screen$")
    public void iSelectAnUnlockedAlertWithoutValueInAssignedToColumnOnAllAlertsScreen(String assigneeName) {
        Utils utils = new Utils();
        utils.waitForTableProcessingToFinish();
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.checkAlertUnlockedNotAssignedToGivenAssignee(assigneeName);
    }

    @When("^I note down selected Alerts IDs on All Alerts screen$")
    public void iNoteDownSelectedAlertsIdsOnAllAlertsScreen() throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.saveCheckedAlertsId();
    }

    @When("^I search for \"(.*)\" Name in Find User section on EIM Search User screen$")
    public void iSearchForNameInFindUserSectionOnEimSearchUserScreen(String userName) {
        searchEimUserPage = SearchEimUserPage.initSearchEimUser();
        searchEimUserPage.searchByUserName(userName);
    }

    @When("^I select \"(.*)\" from search results list in Matching Users section on EIM Search User screen$")
    public void iSelectFromSearchResultsListInMatchingUsersSectionOnEimSearchUserScreen(String userName) {
        searchEimUserPage = SearchEimUserPage.initSearchEimUser();
        searchEimUserPage.chooseUserToAssignAlert(userName);
    }

    @When("^I populate mandatory fields on Action Comment Section and click Save button$")
    public void iPopulateMandatoryFieldsOnActionCommentSectionAndClickSaveButton() {
        searchEimUserPage = SearchEimUserPage.initSearchEimUser();
        searchEimUserPage.insertMandatoryComment();
        searchEimUserPage.clickSaveButton();
    }

    @Then("^I assert that previously assigned alerts are assigned to \"(.*)\" in Assigned to column and they are in "
            + "status \"(.*)\" on All Alerts screen$")
    public void iAssertThatPreviouslyAssignedAlertsAreAssignedToInAssignedToColumnAlertsAreInStatusOnAllAlertsScreen(
            String userName, String status) throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        for (Object alertId : allAlertsPage.scenarioDataContainer.getValues(alertsIds)) {
            assertThat(allAlertsPage.getUserAssignedToAlert(alertId.toString())).isEqualTo(userName);
            assertThat(allAlertsPage.getAssignedAlertStatus(alertId.toString())).isEqualTo(status);
        }
    }

    @Then("^I assert that previously selected alerts are in status \"(.*)\" on All Alerts screen$")
    public void iAssertThatPreviouslySelectedAlertsAreInStatusOnAllAlertsScreen(String status) throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        for (Object alertId : allAlertsPage.scenarioDataContainer.getValues(alertsIds)) {
            assertThat(allAlertsPage.getAssignedAlertStatus(alertId.toString())).isEqualTo(status);
        }
    }

    @When("^I select Get next alert Action on Save and save changes$")
    public void iSelectGetNextAlertActionOnSaveAndSaveChanges() {
        eimActionEscalatePage = EimActionEscalatePage.initEimActionEscalatePage();
        eimActionEscalatePage.selectGetNextAlert();
    }

    @Then("^I assert that changed alert has now status \"(.*)\" in the database$")
    public void iAssertThatChangedAlertHasNowStatusInTheDatabase(String status) throws Exception {
        Queries queries = new Queries();
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(queries.getWlmRealTimeAlertStatusFromDb(alertDetailsPage.scenarioDataContainer
                .getValue(alertId))).isEqualTo(status);
    }

    @When("^I go to \"(.*)\" tab on Alert Details screen$")
    public void iGoToTabOnAlertDetailsScreen(String tabName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.openTab(tabName);
    }

    @Then("^I assert that I see that \"(.*)\" is displayed in Assigned To field on Alert Details screen$")
    public void iAssertThatISeeThatIsDisplayedInAssignedToFieldOnAlertDetailsScreen(String assignee) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.getAssignedToValue()).isEqualTo(assignee);
    }

    @Then("^I assert that the alert is still in status \"(.*)\" on Alert Details screen$")
    public void iAssertThatTheAlertIsStillInStatusOnAlertDetailsScreen(String status) throws Exception {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.scenarioDataContainer.getValue(alertStatus)).isEqualTo(status);
    }

    @When("^I go to Notes tab on Alert Details screen$")
    public void iGoToNotesTabOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.openTab("Notes");
    }

    @Then("^I assert that I can see the Add Note icon on Alert Details screen$")
    public void iAssertThatICanSeeTheAddNoteIconOnAlertDetailsScreen() {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        assertThat(alertDetailsAmlPage.isElementPresent("Add Note Icon")).isTrue();
    }

    @When("^I click on Add a note to alert icon, populate text field with \"(.*)\" "
            + "value on Add Note pop-up and save changes on Alert Details screen$")
    public void iClickOnAddANoteToAlertIconPopulateTextFieldWithValueOnAddNotePopUpAndSaveChangesOnAlertDetailsScreen(
            String note) {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        alertDetailsAmlPage.addNote(note);
    }

    @Then("^I assert that a record \"(.*)\" is added in the Notes tab on Alert Details screen$")
    public void iAssertThatARecordIsAddedInTheNotesTabOnAlertDetailsScreen(String note) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isNotePresent(note)).isTrue();
    }

    @When("^I select Assign to me option for an unlocked alert on All Alerts screen$")
    public void iSelectAssignToMeOptionForAnUnlockedAlertOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.assignAnAlertToMe();
    }

    @Then("^I assert that I don't see \"(.*)\" on toolbar on Alert Details screen$")
    public void iAssertThatIDontSeeOnToolbarOnAlertDetailsScreen(String buttonName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isButtonOnToolbarVisible(buttonName)).isFalse();
    }

    @When("^I note down opened alert status on Alert Details screen$")
    public void iNoteDownOpenedAlertStatusOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.saveAlertsStatus();
    }

    @When("^I note down opened alertID on Alert Details screen$")
    public void iNoteDownOpenedAlertIdOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.saveAlertsId();
    }

    @Then("^I assert that I see alert in status \"(.*)\" on All Alerts screen$")
    public void iAssertThatISeeAlertInStatusOnAllAlertsScreen(String status) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAnyAlertWithGivenStatusPresent(status)).isTrue();
    }

    @Then("^I assert that I see alert in status \"(.*)\" on My Alerts screen$")
    public void iAssertThatISeeAlertInStatusOnMyAlertsScreen(String status) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        assertThat(myActiveAlertsPage.isAnyAlertWithGivenStatusPresent(status)).isTrue();
    }

    @Then("^I assert that I don't see \"(.*)\" button on Alert Details screen$")
    public void iAssertThatIDontSeeButtonOnAlertDetailsScreen(String buttonName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isElementPresent(buttonName)).isFalse();
    }

    @Then("^I assert that I can see \"(.*)\" tab on Alert Details screen$")
    public void iAssertThatICanSeeTabOnAlertDetailsScreen(String tabName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isTabPresent(tabName)).isTrue();
    }

    @Then("^I assert that I can see related alerts in the related alerts tab on Alert Details screen$")
    public void iAssertThatICanSeeRelatedAlertsInTheRelatedAlertsTabOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.getRelatedAlerts().size() > 1).isTrue();
    }

    @Then("^I assert that I can't see Related Alerts tab on Alert Details screen$")
    public void iAssertThatICantSeeRelatedAlertsTabOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isTabPresent("Related Alerts")).isFalse();
    }

    @Then("^I assert that I can open menu item: \"(.*)\"$")
    public void iAssertThatICanOpenMenuItem(String menuItem) {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isTrue();
    }

    @Then("^I assert that I cannot open menu item: \"(.*)\"$")
    public void iAssertThatICannotOpenMenuItem(String menuItem) {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isFalse();
    }

    @When("^I search for \"(.*)\" Name and \"(.*)\" in Search for Users section on Manage Subscribers screen$")
    public void iSearchForNameAndInSearchForUsersSectionOnManageSubscribersScreen(String userName, String userGroup) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        manageSubscribersPage.searchForUser(userName, userGroup);
    }

    @Then("^I assert that \"(.*)\" is now visible in Subscribed Queues section on Manage Subscribers screen$")
    public void iAssertThatIsNowVisibleInSubscribedQueuesSectionOnManageSubscribersScreen(String queueName) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        assertThat(manageSubscribersPage.isQueueSubscribed(queueName)).isTrue();
    }

    @Then("^I assert that \"(.*)\" is now visible in Candidate Queues section on Manage Subscribers screen$")
    public void iAssertThatIsNowVisibleInCandidateQueuesSectionOnManageSubscribersScreen(String queueName) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        assertThat(manageSubscribersPage.isQueueInCandidateQueues(queueName)).isTrue();
    }

    @When("^I choose \"(.*)\" from Candidate Queues section and click Subscribe button on Manage Subscribers screen$")
    public void iChooseFromCandidateQueuesSectionAndClickSubscribeButtonOnManageSubscribersScreen(String queueName) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        manageSubscribersPage.subscribeUserToQueue(queueName);
    }

    @When("^I choose \"(.*)\" from Subscribed Queues section and click Unsubscribe button on Manage "
            + "Subscribers screen$")
    public void iChooseFromSubscribedQueuesSectionAndClickUnsubscribeButtonOnManageSubscribersScreen(String queueName) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        manageSubscribersPage.unsubscribeUserToQueue(queueName);
    }

    @Then("^I assert that \"(.*)\" is not already subscribed on Manage Subscribers screen$")
    public void iAssertThatIsNotAlreadySubscribedOnManageSubscribersScreen(String queueName) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        if (manageSubscribersPage.isQueueSubscribed(queueName)) {
            manageSubscribersPage.unsubscribeUserToQueue(queueName);
        }
        assertThat(manageSubscribersPage.isQueueSubscribed(queueName)).isFalse();
    }

    @Then("^I assert that \"(.*)\" is subscribed on Manage Subscribers screen$")
    public void iAssertThatIsSubscribedOnManageSubscribersScreen(String queueName) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        if (manageSubscribersPage.isQueueInCandidateQueues(queueName)) {
            manageSubscribersPage.subscribeUserToQueue(queueName);
        }
        assertThat(manageSubscribersPage.isQueueInCandidateQueues(queueName)).isFalse();
    }

    @Then("^I assert that I can see Outcome section on Alert Details screen$")
    public void iAssertThatICanSeeOutcomeSectionOnAlertDetailsScreen() {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        assertThat(alertDetailsWlmSwiftPage.isElementPresent("Outcome Section")).isTrue();
    }

    @Then("^I assert that outcome content contains only following entries:$")
    public void iAssertThatOutcomeContentContainsOnlyFollowingEntries(DataTable dataTable) {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        assertThat(dataTable.asList(String.class).equals(alertDetailsWlmSwiftPage.getOutcomeOptions())).isTrue();
    }

    @When("^I provide following outcomes \"(.*)\" and I assure that \"(.*)\""
            + " action cannot be performed for each outcome except the last$")
    public void iProvideFollowingOutcomesAndIAssureThatActionCannotBePerformedForEachOutcomeExceptTheLast(
            String outcomes, String action) {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        alertDetailsWlmSwiftPage.maximizeSection("All Matches Section");
        List<String> outcomesList = Arrays.asList(outcomes.split(", "));
        for (int i = 0; i < outcomesList.size() - 1; i++) {
            alertDetailsWlmSwiftPage.setOutcome(outcomesList.get(i), "Comment");
            alertDetailsWlmSwiftPage.maximizeSection("Top Key Section");
            assertThat(alertDetailsWlmSwiftPage.isKeyActionButtonDisplayedOnTopSection(action)).isFalse();
            assertThat(alertDetailsWlmSwiftPage.isElementPresent("Bottom Key Action Section")).isFalse();
        }
        alertDetailsWlmSwiftPage.setOutcome(outcomesList.get(outcomesList.size() - 1), "Comment");
        assertThat(alertDetailsWlmSwiftPage.isElementPresent("Bottom Key Action Section")).isTrue();
    }

    @When("^I provide following outcomes with comment \"(.*)\":$")
    public void iProvideFollowingOutcomesWithComment(String comment, DataTable dataTable) {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        alertDetailsWlmSwiftPage.maximizeSection("All Matches Section");
        new Utils().sortByColumnInOrder("Watchlist Entry ID", "asc");
        List<String> outcomesList = dataTable.asList(String.class);
        for (int i = 0; i < outcomesList.size(); i++) {
            alertDetailsWlmSwiftPage.pickWatchlistEntry(i);
            alertDetailsWlmSwiftPage.setOutcome(outcomesList.get(i), comment);
        }
        assertThat(alertDetailsWlmSwiftPage.isElementPresent("Bottom Key Action Section")).isTrue();
    }

    @When("^I provide following outcomes: \"(.*)\" with comment \"(.*)\"$")
    public void iProvideFollowingOutcomesWithComment(String outcomes, String comment) {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        alertDetailsWlmSwiftPage.maximizeSection("All Matches Section");
        new Utils().sortByColumnInOrder("Check Name", "asc");
        List<String> outcomesList = Arrays.asList(outcomes.split(", "));
        for (int i = 0; i < outcomesList.size(); i++) {
            alertDetailsWlmSwiftPage.pickWatchlistEntry(i);
            alertDetailsWlmSwiftPage.setOutcome(outcomesList.get(i), comment);
        }
        assertThat(alertDetailsWlmSwiftPage.isElementPresent("Bottom Key Action Section")).isTrue();
    }

    @When("^I go to Audit Log tab$")
    public void iGoToAuditLogTab() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.openTab("Audit Log");
    }

    @Then("^I assert that I can see Outcomes: \"(.*)\" in all matches section on alert details screen$")
    public void iAssertThatICanSeeOutcomesInAllMatchesSectionOnAlertDetailsScreen(String outcomes) {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        List<String> outcomesList = Arrays.asList(outcomes.split(", "));
        alertDetailsWlmSwiftPage.maximizeSection("All Matches Section");
        assertThat(alertDetailsWlmSwiftPage.areOutcomesInAllMatches(outcomesList)).isTrue();
    }

    @Then("^I assert that I can see following Outcomes: \"(.*)\" in Reason column on alert details screen$")
    public void iAssertThatICanSeeFollowingOutcomesInReasonColumn(String outcomes) {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        List<String> outcomesList = Arrays.asList(outcomes.split(", "));
        assertThat(alertDetailsWlmSwiftPage.areReasonInAuditLog(outcomesList)).isTrue();
    }

    @When("^I provide outcome \"(.*)\" for all matches$")
    public void iProvideOutcomeForAllMatches(String outcome) throws InterruptedException {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.maximizeSection("All Matches");
        new Utils().sortByColumnInOrder("###", "asc");
        int numberOfMatches = alertDetailsPage.getNumberOfMatches();
        for (int i = 0; i < numberOfMatches; i++) {
            while (!alertDetailsPage.getOutcome(i).contains(outcome)) {
                alertDetailsPage.pickWatchlistEntry(i);
                alertDetailsPage.setOutcome(outcome, "Comment");
                if (commonNetRevealPage.isWarningOrErrorMsgDisplayed()) {
                    break;
                }
            }
        }
    }

    @Then("^I assert that I cannot see \"(.*)\" button in Key Actions sections on Alert Details screen$")
    public void iAssertThatICannotSeeButtonInKeyActionsSectionsOnAlertDetailsScreen(String buttonText) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isKeyActionButtonDisplayed(buttonText)).isFalse();
    }

    @When("^I open the first not locked alert without provided outcomes from the search results list on All "
            + "Alerts screen$")
    public void iOpenTheFirstNotLockedAlertWithoutProvidedOutcomesFromTheSearchResultsListOnAllAlertsScreen() {
        allAlertsPage.openUnlockedAlertWithoutOutcome();
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
    }

    @When("^I add comment in Action Comment Section and click Save button$")
    public void iAddCommentInActionCommentSectionAndClickSaveButton() {
        eimActionCommentPage = EimActionCommentPage.initEimActionCommentPage();
        eimActionCommentPage.addCommentAndStayOnAlert("AutoTest");
    }

    @When("^I add comment: \"(.*)\" in Action Comment Section and click Save button$")
    public void iAddCommentInActionCommentSectionAndClickSaveButton(String comment) {
        eimActionCommentPage = EimActionCommentPage.initEimActionCommentPage();
        eimActionCommentPage.addCommentAndSave(comment);
    }

    @When("^I add comment in Action Comment Section without changing Action on Save and click Save button$")
    public void iAddCommentInActionCommentSectionWithoutChangingActionOnSaveAndClickSaveButton() {
        eimActionCommentPage = EimActionCommentPage.initEimActionCommentPage();
        eimActionCommentPage.addCommentAndSave("AutoTest");
    }

    @When("^I store alert identifier on Alert Details screen$")
    public void iStoreAlertIdentifierOnAlertDetailsScreen() {
        alertDetailsPage.saveAlertsId();
    }

    @When("^I search for an alert by previously stored alert identifier on All Alerts screen$")
    public void iSearchForAnAlertByPreviouslyStoredAlertIdentifierOnAllAlertsScreen() throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.searchForAnAlertByAlreadyStoredId();
    }

    @Then("^I assert that Customer with ID \"(.*)\" have following alert:$")
    public void iAssertThatCustomerWithIdHaveAnSMAlert(String customerId, DataTable dataTable) {
        Map<String, String> parameters = dataTable.asMaps(String.class, String.class).get(0);
        new Queries().waitForAlertGenerationForCustomer(customerId, parameters);
    }

    @When("^I provide and submit a search criteria on All Cases screen:$")
    public void iProvideAndSubmitASearchCriteriaOnAllCasesScreen(DataTable dataTable) throws Exception {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllCases(list);
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.fillAllCasesFields(simpleSupport.getAllCases());
        allCasesPage.clickSearch();
    }

    @When("^I open the first not locked case from the search results list on All Cases screen$")
    public void iOpenTheFirstNotLockedCaseFromTheSearchResultsListOnAllCasesScreen() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.openUnlockedCaseFromAllCasesScreen();
    }

    @Then("^I assert that Case is assigned to \"(.*)\" on Case Details screen$")
    public void iAssertThatCaseIsAssignedToOnCaseDetailsScreen(String userName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getAssignedToValue().toLowerCase()).isEqualTo(userName.toLowerCase());
    }

    @When("^I create a new Minor Group with following data:$")
    public void iCreateANewMinorGroupWithFollowingData(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateMinorGroup(list);
        createMyMinorGroupsPage = CreateMyMinorGroupsPage.initCreateMyMinorGroupsPage();
        createMyMinorGroupsPage.fillCreateMinorGroupFields(simpleSupport.getCreateMinorGroup());
    }

    @When("^I provide and submit a search criteria on All Minor Groups screen:$")
    public void iProvideAndSubmitASearchCriteriaOnAllMinorGroupsScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllMinorGroups(list);
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        allMinorGroupsPage.fillAllMinorGroupFields(simpleSupport.getAllMinorGroups());
    }

    @Then("^I assert that I see \"(.*)\" link in Matching Matching Minor Groups section$")
    public void iAssertThatISeeLinkInMatchingMinorGroupsSection(String actionLink) {
        assertThat(new Utils().checkIfElementLocatedByLinkTextIsPresent(actionLink)).isTrue();
    }

    @When("^I create a new case with the following data:$")
    public void iCreateANewCaseWithTheFollowingData(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.setCreateCase(list);
        createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.fillCreateNewCaseFields(simpleSupport.getCreateCase());
    }

    @When("^In Key Actions section I click on \"(.*)\" button on Case Details screen$")
    public void inKeyActionsSectionIClickOnButtonOnCaseDetailsScreen(String actionButton) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectKeyActionButton(actionButton);
    }

    @Then("^I assert that I am on Case Details screen and I see case is in status \"(.*)\"$")
    public void iAssertThatIAmOnCaseDetailsScreenAndISeeCaseIsInStatus(String status) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getStatus()).isEqualTo(status);
    }

    @Then("^I assert that I see alert in status \"(.*)\" on Alert Details screen$")
    public void iAssertThatISeeAlertInStatusOnAlertDetailsScreen(String status) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.getAlertsStatus()).isEqualTo(status);
    }

    @When("^I note case name on Case Details screen$")
    public void iNoteCaseNameOnCaseDetailsScreen() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.saveCaseName();
    }

    @When("^I note case identifier on Case Details screen$")
    public void iNoteCaseIdentifierOnCaseDetailsScreen() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.saveCaseIdentifier();
    }

    @When("^I open case with saved case identifier on My Active Cases screen$")
    public void iOpenCaseWithSavedCaseIdentifierOnMyActiveCasesScreen() throws Exception {
        myActiveCasesPage = MyActiveCasesPage.initMyActiveCasesPage();
        myActiveCasesPage.openCaseByIdentifier(ScenarioDataContainer.getInstance().getValue(caseId));
    }

    @When("^I click link alert to case icon on Case Details screen$")
    public void iClickLinkAlertToCaseIconOnCaseDetailsScreen() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkAlertToCaseIcon();
    }

    @When("^I search for alerts with following data on Eim Search Alerts screen:$")
    public void iSearchForAlertsWithFollowingDataOnEimSearchAlertsScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setEimSearchAlerts(dataTable.asMaps(String.class, String.class));
        eimSearchAlertsPage = EimSearchAlertsPage.initEimSearchAlertsPage();
        eimSearchAlertsPage.fillSearchForAlert(simpleSupport.getEimSearchAlerts());
    }

    @When("^I select first alert and save it's identifier on Eim Search Alerts screen$")
    public void iSelectFirstAlertAndSaveItsIdentifierOnEimSearchAlertsScreen() {
        eimSearchAlertsPage = EimSearchAlertsPage.initEimSearchAlertsPage();
        eimSearchAlertsPage.selectFirstAlertAndSaveItsId();
    }

    @Then("^I assert that I can see selected alert in Current Alerts tab on Case Details screen$")
    public void iAssertThatICanSeeSelectedAlertInCurrentAlertsTabOnCaseDetailsScreen() throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
        assertThat(caseDetailsPage.isAlertInCurrentAlerts(scenarioDataContainer.getValue(alertId))).isTrue();
    }

    @When("^I search for cases with following data on Eim Search Cases screen:$")
    public void iSearchForCasesWithFollowingDataOnEimSearchCasesScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setEimSearchCases(dataTable.asMaps(String.class, String.class));
        eimSearchCasesPage = EimSearchCasesPage.initEimSearchCasesPage();
        eimSearchCasesPage.fillSearchForCase(simpleSupport.getEimSearchCases());
    }

    @When("^I select first case and save it's identifier on Eim Search Cases screen$")
    public void iSelectFirstCaseAndSaveItsIdentifierOnEimSearchCasesScreen() {
        eimSearchCasesPage = EimSearchCasesPage.initEimSearchCasesPage();
        eimSearchCasesPage.selectFirstCaseAndSaveItsId();
    }

    @When("^I select first case on Eim Search Cases screen$")
    public void iSelectFirstCaseOnEimSearchCasesScreen() {
        eimSearchCasesPage = EimSearchCasesPage.initEimSearchCasesPage();
        eimSearchCasesPage.selectFirstCase();
    }

    @Then("^I assert that I can see selected case name on Manual Alert Details screen$")
    public void iAssertThatICanSeeSelectedCaseNameOnManualAlertDetailsScreen() throws Exception {
        alertDetailsAmlManualPage = AlertDetailsAmlManualPage.initAlertDetailsManualPage();
        assertThat((ScenarioDataContainer.getInstance().getValue(caseName))
                .contains(alertDetailsAmlManualPage.getCaseNameText()));
    }

    @When("^I get case name by case identifier from Database$")
    public void iGetCaseNameByCaseIdentifierFromDatabase() throws Exception {
        ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
        Queries queries = new Queries();
        String caseNameStr = queries.getCaseNameById(scenarioDataContainer.getValue(caseId));
        ScenarioDataContainer.getInstance().putValue(caseName, caseNameStr);
    }

    @When("^I click on Link another Case to this Minor Group icon on Minor Group Details screen$")
    public void iClickOnLinkAnotherCaseToThisMinorGroupIconOnMinorGroupDetailsScreen() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.linkCaseToMinorGroup();
    }

    @When("^I open cases tab on Minor Group Details screen$")
    public void iOpenCasesTabOnMinorGroupDetailsScreen() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.openCasesTab();
    }

    @Then("^I assert that the case with saved identifier is present in Matching cases on Minor Group Details screen$")
    public void iAssertThatTheCaseWithSavedIdentifierIsPresentInMatchingCasesOnMinorGroupDetailsScreen()
            throws Exception {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        assertThat(minorGroupDetailsPage.getLinkedCasesIdentifiers()).contains(
                minorGroupDetailsPage.scenarioDataContainer.getValue(caseId));
    }

    @When("^I click Create Role icon on Roles screen$")
    public void iClickCreateRoleIconOnRolesScreen() {
        rolesPage = RolesPage.initRolesPage();
        rolesPage.clickCreateRoleButton();
    }

    @When("^I create a new user role with following data:$")
    public void iCreateANewUserRoleWithFollowingData(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setUserRole(dataTable.asMaps(String.class, String.class));
        rolesPage = RolesPage.initRolesPage();
        rolesPage.fillCreateNewRolePopUp(simpleSupport.getUserRole());
    }

    @When("^I open role with name \"(.*)\"$")
    public void iOpenRoleWithName(String name) {
        rolesPage = RolesPage.initRolesPage();
        rolesPage.openRoleByName(name);
    }

    @When("^I click Roles icon on Roles Details screen$")
    public void iClickRolesIconOnRolesDetailsScreen() {
        userRoleDetailsPage = UserRoleDetailsPage.initUserRoleDetailsPage();
        userRoleDetailsPage.backToRolesPage();
    }

    @Then("^I assert that I see that role with name \"(.*)\" is disabled$")
    public void iAssertThatISeeThatRoleWithNameIsDisabled(String roleName) {
        rolesPage = RolesPage.initRolesPage();
        assertThat(rolesPage.isRoleDisabled(roleName)).isTrue();
    }

    @When("^I add user to \"(.*)\" group on User Details screen")
    public void iAddUserToGroupOnUserDetailsScreen(String groupName) {
        userDetailsPage = UserDetailsPage.initUserDetailPage();
        userDetailsPage.addToGroup(groupName);
    }

    @When("^I log into application by saved credentials$")
    public void iLogIntoApplicationBySavedCredentials() {
        User user = (User) ScenarioDataContainer.getInstance().getObject(userDetails);
        System.out.println(user.getLogin() + user.getPassword());
        loginPage = LoginPage.initLoginPage();
        loginPage.loginToNetReveal(user.getLogin(), user.getPassword(), 3);
    }

    @When("^I change password to \"(.*)\" and save it$")
    public void iChangePasswordToAndSaveIt(String newPassword) {
        User user = (User) ScenarioDataContainer.getInstance().getObject(userDetails);
        changePasswordPage = ChangePasswordPage.initChangePasswordPage();
        changePasswordPage.changePassword(user.getPassword(), newPassword);
        user.setValues("Password", newPassword);
    }

    @When("^I create a new user group with following data:$")
    public void iCreateANewUserGroupWithFollowingData(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setUserGroup(dataTable.asMaps(String.class, String.class));
        createGroupsPage = CreateGroupsPage.initCreateGroupsPage();
        createGroupsPage.createGroup(simpleSupport.getUserGroup());
    }

    @When("^I add user \"(.*)\" to group on Group Details screen$")
    public void iAddUserToGroupOnGroupDetailsScreen(String userName) {
        userGroupDetailsPage = UserGroupDetailsPage.initUserGroupDetailsPage();
        userGroupDetailsPage.addUserToGroup(userName);
    }

    @Then("^I assert that I see user \"(.*)\" in Member Of list$")
    public void iAssertThatISeeUserInMemberOfList(String userName) {
        userGroupDetailsPage = UserGroupDetailsPage.initUserGroupDetailsPage();
        assertThat(userGroupDetailsPage.getMembersOfGroup()).contains(userName);
    }

    @When("^I add remarks \"(.*)\" to first entry on Standard lists screen$")
    public void iAddRemarksToFirstEntryOnStandardListsScreen(String remarks) {
        standardListsPage = StandardListsPage.initStandardListsPage();
        standardListsPage.startEditingFirstEntry();
        standardListsPage.editRemarks(remarks);
    }

    @Then("^I assert that I can see \"(.*)\" remarks on the first entry on Standard Lists screen$")
    public void iAssertThatICanSeeRemarksOnTheFirstEntryOnStandardListsScreen(String remarks) {
        standardListsPage = StandardListsPage.initStandardListsPage();
        assertThat(standardListsPage.getRemarks().get(0)).isEqualTo(remarks);
    }

    @When("^I click add row icon on Standard Lists screen$")
    public void iClickAddRowIconOnStandardListsScreen() {
        standardListsPage = StandardListsPage.initStandardListsPage();
        standardListsPage.clickOnAddRowIcon();
    }

    @When("^I add row with following data on Standard Lists screen:$")
    public void iAddRowWithFollowingDataOnStandardListsScreen(DataTable dataTable) {
        standardListsPage = StandardListsPage.initStandardListsPage();
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.setStandardListRow(dataTable.asMaps(String.class, String.class));
        standardListsPage.addRow(simpleSupport.getStandardListRow());
    }

    @Then("^I assert that I can see row with Country Name \"(.*)\" on Standard Lists screen$")
    public void iAssertThatICanSeeRowWithCountryNameOnStandardListsScreen(String countryName) {
        standardListsPage = StandardListsPage.initStandardListsPage();
        assertThat(standardListsPage.getAllCountryNames()).contains(countryName);
    }

    @When("^I delete row with Country Name \"(.*)\" on Standard Lists screen$")
    public void iDeleteRowWithCountryNameOnStandardListsScreen(String countryName) {
        standardListsPage = StandardListsPage.initStandardListsPage();
        standardListsPage.deleteRowByCountryName(countryName);
    }

    @Then("^I assert that I can't see row with Country Name \"(.*)\" on Standard Lists screen$")
    public void iAssertThatICantSeeRowWithCountryNameOnStandardListsScreen(String countryName) {
        standardListsPage = StandardListsPage.initStandardListsPage();
        assertThat(standardListsPage.getAllCountryNames()).doesNotContain(countryName);
    }

    @When("^I rebuild \"(.*)\" index on Standard Lists screen$")
    public void iRebuildIndexOnStandardListsScreen(String indexName) {
        standardListsPage = StandardListsPage.initStandardListsPage();
        standardListsPage.rebuildIndex(indexName);
    }

    @Then("^I assert that I see that last build time for \"(.*)\" index correspond with today's date on Standard Lists "
            + "screen$")
    public void iAssertThatISeeThatLastBuildTimeForIndexCorrespondWithTodaysDateOnStandardListsScreen(
            String indexName) {
        standardListsPage = StandardListsPage.initStandardListsPage();
        LocalDateTime now = LocalDateTime.now().minusHours(1).truncatedTo(ChronoUnit.DAYS);
        await().atMost(2, TimeUnit.MINUTES)
                .pollDelay(1, TimeUnit.SECONDS)
                .pollInterval(20, TimeUnit.SECONDS)
                .until(() -> standardListsPage.getLastBuildTimeOfIndex(indexName).isAfter(now));
    }

    @Then("^I assert that I can't see any alerts in Matching Alerts section on All Alerts screen$")
    public void iAssertThatICantSeeAnyAlertsInMatchingAlertsSectionOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAnyAlertDisplayed()).isFalse();
    }

    @When("^I download \"(.*)\" file from SVN into \"(.*)\" directory$")
    public void iDownloadFileFromSvnIntoDirectory(String filename, String localDir) throws IOException {
        SvnClient svnClient = new SvnClient();
        svnClient.createTxtFileAndFillItFromSvn(filename, Paths.get(localDir), getSvnMessageDirectory());
    }

    @When("^I provide and submit a batch processing criteria on Batch Processing screen:$")
    public void iProvideAndSubmitABatchProcessingCriteriaOnBatchProcessingScreen(DataTable data) {
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.setBatchProcessing(data.asMaps(String.class, String.class));
        batchProcessingPage = BatchProcessingPage.initBatchProcessingPage();
        batchProcessingPage.processFile(simpleSupport.getBatchProcessing());
    }

    @Then("^I assert that I see \"(.*)\" success message$")
    public void iAssertThatISeeSuccessMessage(String message) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.getSuccessText()).contains(message);
    }

    @Then("^I assert that I see \"(.*)\" alert message$")
    public void iAssertThatISeeAlertMessage(String message) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.getAlertText()).contains(message);
    }

    @Then("^I assert that I can see \"(.*)\" in hovered for the data labels or full text in for the data label on "
            + "Aml Sa Scenario Manager screen$")
    public void iCanSeeInHoveredForTheDataLabelsOrFullTextInForTheDataLabelOnAmlSaScenarioManagerScreen(String label) {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        assertThat(amlScenarioManagerPage.getHoveredForTheDataLabel()).isEqualTo(label);
    }

    @Then("^I assert that I can see \"(.*)\" in scenario applies to data labels on AML Sa Scenario Manager screen$")
    public void iAssertThatICanSeeInScenarioAppliesToDataLabelsOnAmlSaScenarioManagerScreen(String dataLabelCondition) {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        assertThat(amlScenarioManagerPage.getScenarioAppliesToDataLabels(dataLabelCondition))
                .isEqualTo(dataLabelCondition);
    }

    @When("^I open production configuration on AML Scenario Manager screen$")
    public void iOpenProductionConfigurationOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.openConfigurationInProduction();
    }

    @Then("^I assert that \"(.*)\" status message is present on AML Scenario Manager screen$")
    public void iAssertThatStatusMessageIsPresentOnAmlScenarioManagerScreen(String statusMessage) {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        assertThat(amlScenarioManagerPage.getSmStatusMessage()).isEqualTo(statusMessage);
    }

    @When("^I go to \"(.*)\" tab on AML Scenario Manager screen$")
    public void iGoToTabOnAmlScenarioManagerScreen(String tab) {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.openTab(tab);
    }

    @When("^I select \"(.*)\" from Fetr tab on AML Scenario Manager screen$")
    public void iSelectFromFetrTabOnAmlScenarioManagerScreen(String field) {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.selectFetrField(field);
    }

    @When("^I hover over For the data labels on AML Scenario Manager screen$")
    public void iHoverOverForTheDataLabelsOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.hoverOverForTheDataLabels();
    }

    @When("^I select \"(.*)\" from \"(.*)\" panel on \"(.*)\" tab on AML Scenario Manager screen$")
    public void iSelectFromPanelOnTabOnAmlScenarioManagerScreen(String field, String panel, String tab) {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.selectFieldFromPanel(field, panel, tab);
    }

    @When("^I open \"(.*)\" panel on \"(.*)\" tab on AML Scenario Manager screen$")
    public void iOpenPanelOnTabOnAmlScearioManagerScreen(String panel, String tab) {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.openPanelOnTab(panel, tab);
    }

    @When("^I open latest configuration on AML Scenario Manager screen$")
    public void iOpenLatestConfigurationOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.openLatestConfiguration();
    }

    @When("^I start editing configuration on AML Scenario Manager screen$")
    public void iStartEditingConfigurationOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.startEditing();
    }

    @When("^I open case related to the alert on Alert Details screen$")
    public void iOpenCaseRelatedToTheAlertOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.openAlertsCase();
    }

    @When("^I go to the previous screen by clicking Back button$")
    public void iGoToThePreviousScreenByClickingBackButton() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.goToThePreviousPage();
    }

    @Then("^I assert that Key Actions section is empty on Alert Details screen$")
    public void iAssertThatKeyActionsSectionIsEmptyOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.getListOfVisibleKeyActions()).isEmpty();
    }

    @Then("^I assert that Key Actions section is empty on Case Details screen$")
    public void iAssertThatKeyActionsSectionIsEmptyOnCaseDetailsScreen() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getListOfVisibleKeyActions()).isEmpty();
    }

    @Then("^I assert that I cannot use 'Assign to me' on any alert on All Alerts screen$")
    public void iAssertThatICannotUseAssignToMeOnAnyAlertOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.canUserSeeAssignToMeActionLink()).isFalse();
    }

    @When("^I click on \"(.*)\" mass action button on All Alerts screen$")
    public void iClickOnMassActionButtonOnAllAlertsScreen(String buttonName) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.performMassActionInMatchingAlertsSection(buttonName);
    }

    @When("^I edit alert by replacing \"(.*)\" field value with \"(.*)\" on Manual AML Alert Details screen$")
    public void iEditAlertByReplacingFieldValueWithOnManualAmlAlertDetailsScreen(String field, String newFieldValue) {
        alertDetailsAmlManualPage = AlertDetailsAmlManualPage.initAlertDetailsManualPage();
        alertDetailsAmlManualPage.editAlert(field, newFieldValue);
    }

    @Then("^I assert that I see alert's \"(.*)\" field value equals \"(.*)\" on Manual AML Alert Details Screen$")
    public void iAssertThatISeeAlertsFieldValueEqualsOnManualAmlAlertDetailsScreen(String field, String fieldValue) {
        String getField = "";
        alertDetailsAmlManualPage = AlertDetailsAmlManualPage.initAlertDetailsManualPage();
        switch (field) {
            case "Description":
                getField = alertDetailsAmlManualPage.getAlertsDescription();
                break;
            case "Organization Unit":
                getField = alertDetailsAmlManualPage.getAlertsOrgUnit();
                break;
            case "Due Date":
                getField = alertDetailsAmlManualPage.getAlertsDueDate();
                break;
            default:
                System.out.println("Choose field to get text from");
        }
        assertThat(getField).isEqualTo(fieldValue);
    }

    @When("^I refresh page$")
    public void iRefreshPage() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.refreshPage();
    }

    @When("^I click on \"(.*)\" mass action button on My Alerts screen$")
    public void iClickOnMassActionButtonOnMyAlertsScreen(String actionButton) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        myActiveAlertsPage.performMassActionInMatchingAlertsSection(actionButton);
    }

    @When("^I provide and submit a search criteria on My Alerts screen:$")
    public void iProvideAndSubmitASearchCriteriaOnMyAlertsScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setMyAlerts(list);
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        myActiveAlertsPage.fillSearchMyAlertsFields(simpleSupport.getMyAlerts());
    }

    @When("^I select the first unlocked alert on the My Alerts screen$")
    public void iSelectTheFirstUnlockedAlertOnTheMyAlertsScreen() {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        myActiveAlertsPage.checkAlertUnlocked();
    }

    @Then("^I assert that the success message is displayed on the My Alerts screen$")
    public void iAssertThatTheSuccessMessageIsDisplayedOnTheMyAlertsScreen() {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        myActiveAlertsPage.checkIfWorkflowActionWasSuccessfullyCompleted();
    }

    @Then("^I assert that I cannot edit the alert's details on the Manual Alert Details screen$")
    public void iAssertThatICannotEditTheAlertsDetailsOnTheManualAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isSaveButtonEnabled()).isFalse();
    }

    @Then("^I assert that I see \"(.*)\" Key Actions which cannot move an alert into the 'Closed by Risk Event "
            + "Triage' status$")
    public void iAssertThatISeeKeyActionsWhichCannotMoveAnAlertIntoTheClosedByRiskEventTriageStatus(
            Integer numberOfActions) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.getListOfVisibleKeyActions().size()).isEqualTo(numberOfActions);
    }

    @When("^I provide and submit the following values in the first step on the Create Alert screen:$")
    public void iProvideAndSubmitTheFollowingValuesInTheFirstStepOnTheCreateAlertScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateAlert(list);
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        createAlertPage.fillCreateAlertFirstFields(simpleSupport.getCreateAlert());
    }

    @When("^I select the \"(.*)\" alert category on the Create Alert screen$")
    public void iSelectTheAlertCategoryOnTheCreateAlertScreen(String alertCategory) {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        createAlertPage.chooseElementFromAlertCategory(alertCategory);
    }

    @Then("^I assert that the following values are present in the Sub-Category dropdown on the Create Alert screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheSubCategoryDropdownOnTheCreateAlertScreen(
            DataTable dataTable) {
        List<String> subCategoryList = dataTable.asList(String.class);
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        assertThat(createAlertPage.getNumberOfElementsFromAlertSubCategoryDropdown()).isEqualTo(subCategoryList.size());
        for (String subCategory : subCategoryList) {
            createAlertPage.chooseElementFromAlertSubCategory(subCategory);
        }
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the Create Alert"
            + " screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheCreateAlertScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        assertThat(createAlertPage.getNumberOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList.size());
        for (String orgUnit : organizationUnitList) {
            createAlertPage.chooseElementFromOrgUnit(orgUnit);
        }
    }

    @When("^I select the \"(.*)\" alert category on the Manual Alert Details screen$")
    public void iSelectTheAlertCategoryOnTheManualAlertDetailsScreen(String alertCategory) {
        alertDetailsAmlManualPage = AlertDetailsAmlManualPage.initAlertDetailsManualPage();
        alertDetailsAmlManualPage.chooseElementFromAlertCategory(alertCategory);
    }

    @Then("^I assert that the following values are present in the Sub-Category dropdown on the Manual Alert Details"
            + " screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheSubCategoryDropdownOnTheManualAlertDetailsScreen(
            DataTable dataTable) {
        List<String> subCategoryList = dataTable.asList(String.class);
        alertDetailsAmlManualPage = AlertDetailsAmlManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsAmlManualPage.getNumberOfElementsFromAlertSubCategoryDropdown())
                .isEqualTo(subCategoryList.size());
        for (String subCategory : subCategoryList) {
            alertDetailsAmlManualPage.chooseElementFromAlertSubCategory(subCategory);
        }
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the Manual Alert"
            + " Details screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheManualAlertDetailsScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        alertDetailsAmlManualPage = AlertDetailsAmlManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsAmlManualPage.getNumberOfElementsFromOrgUnitDropdown())
                .isEqualTo(organizationUnitList.size());
        for (String orgUnit : organizationUnitList) {
            alertDetailsAmlManualPage.chooseElementFromOrgUnit(orgUnit);
        }
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the My Alerts screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheMyAlertsScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        myActiveAlertsPage.locateOrgUnitDropdown();
        assertThat(myActiveAlertsPage.getNumberOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList.size());
        for (String orgUnit : organizationUnitList) {
            myActiveAlertsPage.chooseElementFromOrgUnit(orgUnit);
        }
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the All Alerts"
            + " screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheAllAlertsScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.locateOrgUnitDropdown();
        assertThat(allAlertsPage.getNumberOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList.size());
        for (String orgUnit : organizationUnitList) {
            allAlertsPage.chooseElementFromOrgUnit(orgUnit);
        }
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the All Cases screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheAllCasesScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.locateOrgUnitDropdown();
        assertThat(allCasesPage.getNumberOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList.size());
        for (String orgUnit : organizationUnitList) {
            allCasesPage.chooseElementFromOrgUnit(orgUnit);
        }
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the My Cases screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheMyCasesScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        myActiveCasesPage = MyActiveCasesPage.initMyActiveCasesPage();
        myActiveCasesPage.locateOrgUnitDropdown();
        assertThat(myActiveCasesPage.getNumberOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList.size());
        for (String orgUnit : organizationUnitList) {
            myActiveCasesPage.chooseElementFromOrgUnit(orgUnit);
        }
    }

    @When("^I provide and submit the following values in the first step on the Create Case screen:$")
    public void iProvideAndSubmitTheFollowingValuesInTheFirstStepOnTheCreateCaseScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateCase(list);
        createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.fillCreateNewCaseFirstStepFields(simpleSupport.getCreateCase());
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the Create Case"
            + " screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheCreateCaseScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        createCasePage = CreateCasePage.initCreateCasePage();
        assertThat(createCasePage.getNumberOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList.size());
        for (String orgUnit : organizationUnitList) {
            createCasePage.chooseElementFromOrgUnit(orgUnit);
        }
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the Create Minor Group"
            + " screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheCreateMinorGroupScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        createMyMinorGroupsPage = CreateMyMinorGroupsPage.initCreateMyMinorGroupsPage();
        assertThat(createMyMinorGroupsPage.getNumberOfElementsFromOrgUnitDropdown())
                .isEqualTo(organizationUnitList.size());
        for (String orgUnit : organizationUnitList) {
            createMyMinorGroupsPage.chooseElementFromOrgUnit(orgUnit);
        }
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the All Minor Groups"
            + " screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheAllMinorGroupsScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        assertThat(allMinorGroupsPage.getNumberOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList.size());
        for (String orgUnit : organizationUnitList) {
            allMinorGroupsPage.chooseElementFromOrgUnit(orgUnit);
        }
    }

    @When("^I switch All Disclosures screen view to \"(.*)\"$")
    public void iSwitchAllDisclosuresScreenViewTo(String viewName) {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.changeView(viewName);
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the All Disclosures"
            + " screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheAllDisclosuresScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        assertThat(allDisclosuresPage.getNumberOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList.size());
        for (String orgUnit : organizationUnitList) {
            allDisclosuresPage.chooseElementFromOrgUnit(orgUnit);
        }
    }

    @Then("^I assert that there are \"(.*)\" browser tabs opened$")
    public void iAssertThatThereAreBrowserTabsOpened(int numberOfBrowserTabs) {
        Utils utils = new Utils();
        assertThat(utils.getNumberOfBrowserTabs()).isEqualTo(numberOfBrowserTabs);
    }

    @Then("^I assert that the URL of opened browser tab contains \"(.*)\"$")
    public void iAssertThatTheURLOfOpenedBrowserTabContains(String url) {
        Utils utils = new Utils();
        await()
                .atMost(120, TimeUnit.SECONDS)
                .pollDelay(100, TimeUnit.MILLISECONDS)
                .pollInterval(5, TimeUnit.SECONDS)
                .until(() -> !utils.getListOfUrlOfOpenedBrowserTabs(url).isEmpty());
        assertThat(utils.getListOfUrlOfOpenedBrowserTabs(url)).isNotEmpty();
    }

    @When("^I switch to the NetReveal browser tab$")
    public void iSwitchToTheNetRevealBrowserTab() {
        Utils utils = new Utils();
        utils.clickOnBrowserTabWithTitle("NORDEA");
    }

    @Then("^I assert that I see a message that I cannot create a case because of missing permissions$")
    public void iAssertThatIseeAMessageThatICannotCreateACaseBecauseOfMissingPermissions() {
        createCasePage = CreateCasePage.initCreateCasePage();
        assertThat(createCasePage.isWarningOrErrorMsgDisplayed()).isTrue();
    }

    @Then("^I assert that I see a message that I cannot create an alert because of missing permissions$")
    public void iAssertThatIseeAMessageThatICannotCreateAnAlertBecauseOfMissingPermissions() {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        assertThat(createAlertPage.isWarningOrErrorMsgDisplayed()).isTrue();
    }

    @When("^I open the first not locked case from the search results list on My Cases screen$")
    public void iOpenTheFirstNotLockedCaseFromTheSearchResultsListOnMyCasesScreen() {
        myActiveCasesPage = MyActiveCasesPage.initMyActiveCasesPage();
        myActiveCasesPage.openUnlockedCaseFromMyCasesScreen();
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.isWarningOrErrorMsgDisplayed()).isFalse();
    }

    @When("^I open the first not locked alert from the search results list on My Alerts screen$")
    public void iOpenTheFirstNotLockedAlertFromTheSearchResultsListOnMyAlertsScreen() {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        myActiveAlertsPage.openUnlockedAlertFromMyAlertsScreen();
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.isWarningOrErrorMsgDisplayed()).isFalse();
    }

    @Then("^I assert that I do not see any error or warning message$")
    public void iAssertThatIDoNotSeeAnyErrorOrWarningMessage() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.isWarningOrErrorMsgDisplayed()).isFalse();
    }

    @When("^I provide and submit a search criteria on My Cases screen:$")
    public void iProvideAndSubmitASearchCriteriaOnMyCasesScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setMyCases(list);
        myActiveCasesPage = MyActiveCasesPage.initMyActiveCasesPage();
        myActiveCasesPage.fillSearchMyCasesFields(simpleSupport.getMyCases());
    }

    @When("^I select configuration in production on AML Scenario Manager screen$")
    public void iSelectConfigurationInProductionOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.selectConfigurationInProduction();
    }

    @When("^I finish editing configuration on AML Scenario Manager screen$")
    public void iFinishEditingConfigurationOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.finishEditing();
    }

    @When("^I go back from editing to configurations screen on AML Scenario Manager screen$")
    public void iGoBackFromEditingToConfigurationsScreenOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.goBackFromEditingToConfigurations();
    }

    @Then("^I assert that I successfully promoted the latest configuration to production on AML Scenario "
            + "Manager screen$")
    public void iAssertThatISuccessfullyPromotedTheLatestConfigurationToProductionOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.promoteTheLatestConfigurationFromDevelopmentToProduction();
        assertThat(amlScenarioManagerPage.getSuccessText()).isNotEmpty();
    }

    @When("^I open the first configuration on Shared Lists Management screen$")
    public void iOpenTheFirstConfigurationOnSharedListsManagementScreen() {
        sharedListManagementPage = SharedListManagementPage.initSharedListManagementPage();
        sharedListManagementPage.openTheFirstVisibleConfiguration();
    }

    @When("^I open Currently In Production configuration on Shared Lists Management screen$")
    public void iOpenCurrentlyInProductionConfigurationOnSharedListsManagementScreen() {
        sharedListManagementPage = SharedListManagementPage.initSharedListManagementPage();
        sharedListManagementPage.openCurrentlyInProductionConfiguration();
    }

    @Then("^I assert that folder \"(.*)\" is visible in Shared Lists section on Shared Lists Management screen$")
    public void iAssertThatFolderIsVisibleInSharedListsSectionOnSharedListsManagementScreen(String folderName) {
        sharedListManagementPage = SharedListManagementPage.initSharedListManagementPage();
        assertThat(sharedListManagementPage.isSharedListsFolderVisible(folderName)).isTrue();
    }

    @Then("^I assert that there are \"(.*)\" not empty folders in Shared Lists section on Shared Lists "
            + "Management screen$")
    public void iAssertThatThereAreNotEmptyFoldersInSharedListsSectionOnSharedListsManagementScreen(
            int numberOFfolders) {
        sharedListManagementPage = SharedListManagementPage.initSharedListManagementPage();
        assertThat(sharedListManagementPage.getNumberOfNotEmptyFolders()).isEqualTo(numberOFfolders);
    }

    @Then("^I assert that alert is assigned to \"(.*)\" on Case Details screen$")
    public void iAssertThatAlertIsAssignedToOnCaseDetailsScreen(String userName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.getAssignedToValue().toLowerCase()).isEqualTo(userName.toLowerCase());
    }

    @When("^I click on link customer to case icon on Case Details screen$")
    public void iClickOnLinkCustomerToCaseIconOnCaseDetailsScreen() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkCustomerToCaseIcon();
    }

    @When("^I provide and submit a delta search criteria on EIM Search Subjects screen:$")
    public void iProvideAndSubmitADeltaSearchCriteriaOnEimSearchSubjectsScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setEimDeltaSearchSubjects(dataTable.asMaps(String.class, String.class));
        eimSearchSubjectsPage = EimSearchSubjectsPage.initEimSearchSubjectsPage();
        eimSearchSubjectsPage.fillSearchForSubject(simpleSupport.getEimSearchSubjects());
    }

    @When("^I provide and submit a search criteria on EIM Search Subjects screen:$")
    public void iProvideAndSubmitASearchCriteriaOnEimSearchSubjectsScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setEimSearchSubjects(dataTable.asMaps(String.class, String.class));
        eimSearchSubjectsPage = EimSearchSubjectsPage.initEimSearchSubjectsPage();
        eimSearchSubjectsPage.fillSearchForSubject(simpleSupport.getEimSearchSubjects());
    }

    @When("^I provide and submit a search criteria on EIM Search Transactions screen:$")
    public void iProvideAndSubmitASearchCriteriaOnEimSearchTransactionsScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setEimSearchTransactions(dataTable.asMaps(String.class, String.class));
        eimSearchTransactionsPage = EimSearchTransactionsPage.initEimSearchSubjectsPage();
        eimSearchTransactionsPage.fillSearchForTransactions(simpleSupport.getEimSearchTransactions());
    }

    @When("^I provide and submit a search criteria on EIM Search Accounts screen:$")
    public void iProvideAndSubmitASearchCriteriaOnEimSearchAccountsScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setEimSearchAccounts(dataTable.asMaps(String.class, String.class));
        eimSearchAccountsPage = EimSearchAccountsPage.initEimSearchAccountsPage();
        eimSearchAccountsPage.fillSearchForAccounts(simpleSupport.getEimSearchAccounts());
    }

    @When("^I save first matched customer name on EIM Search Subjects screen$")
    public void iSaveFirstMatchedCustomerNameOnEimSearchSubjectsScreen() {
        eimSearchSubjectsPage = EimSearchSubjectsPage.initEimSearchSubjectsPage();
        eimSearchSubjectsPage.saveFirstMatchedCustomerName();
    }

    @When("^I select first matched customer and save its id on EIM Search Subjects screen$")
    public void iSelectFirstMatchedCustomerAndSaveItsIdOnEimSearchSubjectsScreen() {
        eimSearchSubjectsPage = EimSearchSubjectsPage.initEimSearchSubjectsPage();
        eimSearchSubjectsPage.selectFirstMatchedCustomer();
    }

    @Then("^I assert that the customer with saved name is linked to case on Case Details screen$")
    public void iAssertThatTheCustomerWithSavedNameIsLinkedToCaseOnCaseDetailsScreen() throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getLinkedCustomersNames())
                .contains(caseDetailsPage.scenarioDataContainer.getValue(customerName));
    }

    @When("^I click on link another transaction to the case on Case Details screen$")
    public void iClickOnLinkAnotherTransactionToTheCaseOnCaseDetailsScreen() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkTransactionToCaseIcon();
    }

    @When("^I save first matched transaction id on EIM Search Transactions screen$")
    public void iSaveFirstMatchedTransactionIdOnEimSearchTransactionsScreen() {
        eimSearchTransactionsPage = EimSearchTransactionsPage.initEimSearchSubjectsPage();
        eimSearchTransactionsPage.saveFirstMatchedTransactionId();
    }

    @When("^I select first matched transaction on EIM Search Transactions screen$")
    public void iSelectFirstMatchedTransactionOnEimSearchTransactionsScreen() {
        eimSearchTransactionsPage = EimSearchTransactionsPage.initEimSearchSubjectsPage();
        eimSearchTransactionsPage.linkFirstMatchedTransactionToCurrentCase();
    }

    @Then("^I assert that the transaction with saved ID is linked to case on Case Details screen$")
    public void iAssertThatTheTransactionWithSavedIdIsLinkedToCaseOnCaseDetailsScreen() throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getLinkedTransactionsIds())
                .contains(caseDetailsPage.scenarioDataContainer.getValue(transactionId));
    }

    @When("^I click on link an account to the case on Case Details screen$")
    public void iClickOnLinkAnAccountToTheCaseOnCaseDetailsScreen() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkAccountToCaseIcon();
    }

    @When("^I save first matched account name on EIM Search Accounts screen$")
    public void iSaveFirstMatchedAccountNameOnEimSearchAccountsScreen() {
        eimSearchAccountsPage = EimSearchAccountsPage.initEimSearchAccountsPage();
        eimSearchAccountsPage.saveFirstMatchedAccountName();
    }

    @When("^I select first matched account on EIM Search Accounts screen$")
    public void iSelectFirstMatchedAccountOnEimSearchAccountsScreen() {
        eimSearchAccountsPage = EimSearchAccountsPage.initEimSearchAccountsPage();
        eimSearchAccountsPage.linkFirstMatchedAccountToCurrentCase();
    }

    @Then("^I assert that the account with saved name is linked to case$")
    public void iAssertThatTheAccountWithSavedNameIsLinkedToCase() throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getLinkedAccountsNames())
                .contains(caseDetailsPage.scenarioDataContainer.getValue(accountName));
    }

    @Then("^I assert that the case is in status \"(.*)\" on Case Details screen$")
    public void iAssertThatTheCaseIsInStatusOnCaseDetailsScreen(String status) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getStatus()).contains(status);
    }

    @Then("^I assert that case description is equal to \"(.*)\" on Case Details screen$")
    public void iAssertThatCaseDescriptionIsEqualToOnCaseDetailsScreen(String expectedDescription) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getDescription()).isEqualTo(expectedDescription);
    }

    @When("^I create disclosure with following data on Create Disclosure screen:$")
    public void iCreateDisclosureWithFollowingDataOnCreateDisclosureScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateOrEditDisclosure(dataTable.asMaps(String.class, String.class));
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        disclosureNarrativePage.createOrEditDisclosure(simpleSupport.getCreateOrEditDisclosure());
    }

    @Then("^I assert that I cannot see \"(.*)\" button in Key Actions sections on Case Details screen$")
    public void iAssertThatICannotSeeButtonInKeyActionsSectionsOnCaseDetailsScreen(String buttonText) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getKeyActionButtonsText()).doesNotContain(buttonText);
    }

    @Then("^I assert that I can see following data in disclosures tab on Case Details screen$")
    public void iAssertThatICanSeeFollowingDataInDisclosuresTabOnCaseDetailsScreen(DataTable dataTable) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(caseDetailsPage.getCommonRowsInDisclosuresTable(expected)).containsAllIn(expected);
    }

    @Then("^I assert that I can see following columns in disclosures table on Case Details screen$")
    public void iAssertThatICanSeeFollowingColumnsInDisclosuresTableOnCaseDetailsScreen(DataTable dataTable) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getDisclosuresTableColumns()).containsAllIn(dataTable.asList(String.class));
    }

    @When("^I cancel creation of disclosure on Create Disclosure screen$")
    public void iCancelCreationOfDisclosureOnCreateDisclosureScreen() {
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        disclosureNarrativePage.cancelCreation();
    }

    @Then("^I assert that I can see \"(.*)\" message in place of table on Case Details screen$")
    public void iAssertThatICanSeeMessageInPlaceOfTableOnCaseDetailsScreen(String message) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getNoRowsMessage()).isEqualTo(message);
    }

    @When("^I create disclosure with \"(.*)\" characters on Create Disclosure screen$")
    public void iCreateDisclosureWithCharactersOnCreateDisclosureScreen(int numberOfCharacters) {
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        disclosureNarrativePage.createDisclosure(numberOfCharacters);
    }

    @Then("^I assert that I see error message \"(.*)\"$")
    public void iAssertThatISeeErrorMessage(String message) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.getErrorText()).contains(message);
    }

    @Then("^I assert that I see the following values in the Script dropdown on Create Disclosure screen:$")
    public void iAssertThatISeeTheFollowingValuesInTheScriptDropdownOnCreateDisclosureScreen(DataTable dataTable) {
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        assertThat(disclosureNarrativePage.getScriptDropdownOptions()).containsAllIn(dataTable.asList(String.class));
    }

    @Then("^I assert that I see Explanation / Description text area on Create Disclosure screen$")
    public void iAssertThatISeeExplanationDescriptionTextAreaOnCreateDisclosureScreen() {
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        disclosureNarrativePage.isExplanationTextAreaVisible();
    }

    @Then("^I assert that I see button with label: \"(.*)\"$")
    public void iAssertThatISeeButtonWithLabel(String label) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.isButtonVisible(label)).isTrue();
    }

    @When("^I provide and submit a search criteria on EIM Search Disclosures screen:$")
    public void iProvideAndSubmitASearchCriteriaOnEimSearchDisclosuresScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setEimSearchDisclosures(dataTable.asMaps(String.class, String.class));
        eimSearchDisclosuresPage = EimSearchDisclosuresPage.initEimSearchDisclosuresPage();
        eimSearchDisclosuresPage.fillSearchForm(simpleSupport.getEimSearchDisclosures());
    }

    @When("^I open the first not locked case from matching disclosures on EIM Search Disclosures screen$")
    public void iOpenTheFirstNotLockedCaseFromMatchingDisclosuresOnEimSearchDisclosuresScreen() {
        eimSearchDisclosuresPage = EimSearchDisclosuresPage.initEimSearchDisclosuresPage();
        eimSearchDisclosuresPage.openFirstNotLockedCase();
    }

    @When("^I start to edit first disclosure in case on Case Details screen$")
    public void iStartToEditFirstDisclosureInCaseOnCaseDetailsScreen() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.editFirstDisclosure();
    }

    @When("^I edit disclosure with following values on Disclosure Narrative screen$")
    public void iEditDisclosureWithFollowingValuesOnDisclosureNarrativeScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateOrEditDisclosure(dataTable.asMaps(String.class, String.class));
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        disclosureNarrativePage.createOrEditDisclosure(simpleSupport.getCreateOrEditDisclosure());
    }

    @When("^I start editing the first not locked disclosure My Pending Disclosures screen$")
    public void iStartEditingTheFirstNotLockedDisclosureMyPendingDisclosuresScreen() {
        eimMyDisclosuresPage = EimMyDisclosuresPage.initEimMyDisclosuresPage();
        eimMyDisclosuresPage.startEditingFirstNotLockedDisclosure();
    }

    @When("^I save first editable disclosure ID on Case Details screen$")
    public void iSaveFirstEditableDisclosureIdOnCaseDetailsScreen() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.saveFirstEditableDisclosureId();
    }

    @When("^I click \"(.*)\" on key action section on Edit Disclosure screen$")
    public void iClickOnKeyActionSectionOnEditDisclosureScreen(String actionText) {
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        disclosureNarrativePage.clickKeyActionButton(actionText);
    }

    @Then("^I assert that the disclosure with saved ID is in status \"(.*)\" on Case Details screen$")
    public void iAssertThatICanSeeThatDisclosureWithSavedIdIsInStatusOnCaseDetailsScreen(String status)
            throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getDisclosureStatusById(
                caseDetailsPage.scenarioDataContainer.getValue(disclosureId))).isEqualTo(status);
    }

    @Then("^I assert that the disclosure with saved ID status changed in DB to \"(.*)\"$")
    public void iAssertThatTheDisclosureWithSavedIdStatusChangedInDbTo(String status) throws Exception {
        assertThat(new Queries().getDisclosureStatusById(ScenarioDataContainer.getInstance().getValue(disclosureId)))
                .isEqualTo(status);
    }

    @Then("^I assert that I can't see disclosure with saved id on Case Details screen$")
    public void iAssertThatICantSeeDisclosureWithSavedIdOnCaseDetailsScreen() throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.isDisclosureVisibleById(caseDetailsPage.scenarioDataContainer.getValue(disclosureId));
    }

    @Then("^I assert that I cannot see \"(.*)\" button in Key Actions section on Edit Disclosure screen$")
    public void iAssertThatICannotSeeButtonInKeyActionsSectionOnEditDisclosureScreen(String buttonText) {
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        assertThat(disclosureNarrativePage.isKeyActionButtonVisible(buttonText)).isFalse();
    }

    @Then("^I assert that all users in the Approver dropdown have MLRO group on EIM Submit Disclosure "
            + "for Approval screen$")
    public void iAssertThatAllUsersInTheApproverDropdownHaveMlroGroupOnEimSubmitDisclosureForApprovalScreen()
            throws SQLException {
        eimSubmitDisclosureForApprovalPage = EimSubmitDisclosureForApprovalPage.initPage();
        List<String> usernames = eimSubmitDisclosureForApprovalPage.getUsersFromApproverDropdown();
        Queries queries = new Queries();
        for (String username : usernames) {
            assertThat(queries.isUserInGroup(username, "MLRO")).isTrue();
        }
    }

    @When("^I fill approval form with following data on EIM Submit Disclosure for Approval screen:$")
    public void iFillApprovalFormWithFollowingDataOnEimSubmitDisclosureForApprovalScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setEimSubmitDisclosure(dataTable.asMaps(String.class, String.class));
        eimSubmitDisclosureForApprovalPage = EimSubmitDisclosureForApprovalPage.initPage();
        eimSubmitDisclosureForApprovalPage.fillActionCommentForm(simpleSupport.getEimSubmitDisclosure());
    }

    @Then("^I assert that I can see notification with following data on Notifications screen:$")
    public void iAssertThatICanSeeNotificationWithFollowingDataOnNotificationsScreen(DataTable dataTable) {
        inboxPage = InboxPage.initInboxPage();
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(inboxPage.getCommonRowsInInbox(expected)).containsAllIn(expected);
    }

    @When("^I save first editable disclosure ID on My Pending Disclosures screen$")
    public void iSaveFirstEditableDisclosureIdOnMyPendingDisclosuresScreen() {
        eimMyDisclosuresPage = EimMyDisclosuresPage.initEimMyDisclosuresPage();
        eimMyDisclosuresPage.saveIdOfFirstEditableDisclosure();
    }

    @When("^I fill rework form with following data on EIM Submit Disclosure for Rework screen:$")
    public void iFillReworkFormWithFollowingDataOnEimSubmitDisclosureForReworkScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setEimSubmitDisclosure(dataTable.asMaps(String.class, String.class));
        eimSubmitDisclosureForReworkPage = EimSubmitDisclosureForReworkPage.initEimSubmitDisclosureForReworkPage();
        eimSubmitDisclosureForReworkPage.fillActionCommentForm(simpleSupport.getEimSubmitDisclosure());
    }

    @When("^I open the case with saved disclosure id from matching disclosures on EIM Search Disclosures screen$")
    public void iOpenTheCaseWithSavedDisclosureIdFromMatchingDisclosuresOnEimSearchDisclosuresScreen()
            throws Exception {
        eimSearchDisclosuresPage = EimSearchDisclosuresPage.initEimSearchDisclosuresPage();
        eimSearchDisclosuresPage.openCaseByDisclosureId(
                eimSearchDisclosuresPage.scenarioDataContainer.getValue(disclosureId));
    }

    @When("^I fill decline form with following data on EIM Decline Disclosure screen:$")
    public void iFillDeclineFormWithFollowingDataOnEimDeclineDisclosureScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setEimSubmitDisclosure(dataTable.asMaps(String.class, String.class));
        eimDeclineDisclosurePage = EimDeclineDisclosurePage.initEimDeclineDisclosurePage();
        eimDeclineDisclosurePage.fillActionCommentForm(simpleSupport.getEimSubmitDisclosure());
    }

    @When("^I fill approve form with following data on EIM Decline Disclosure screen:$")
    public void iFillApproveFormWithFollowingDataOnEimDeclineDisclosureScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setEimSubmitDisclosure(dataTable.asMaps(String.class, String.class));
        eimApproveDisclosurePage = EimApproveDisclosurePage.initEimApproveDisclosurePage();
        eimApproveDisclosurePage.fillActionCommentForm(simpleSupport.getEimSubmitDisclosure());
    }

    @When("^I fill file form with following data on EIM File Disclosure screen:$")
    public void iFillFileFormWithFollowingDataOnEimFileDisclosureScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setEimSubmitDisclosure(dataTable.asMaps(String.class, String.class));
        eimFileDisclosurePage = EimFileDisclosurePage.initPage();
        eimFileDisclosurePage.fillActionCommentForm(simpleSupport.getEimSubmitDisclosure());
    }

    @Then("^I assert that script dropdown have following options on Edit Disclosure screen:$")
    public void iAssertThatScriptDropdownHaveFollowingOptionsOnEditDisclosureScreen(DataTable dataTable) {
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        assertThat(disclosureNarrativePage.getScriptDropdownOptions()).containsAllIn(dataTable.asList(String.class));
    }

    @Then("^I assert that I see Key Actions section on Edit Disclosure screen$")
    public void iAssertThatICanSeeKeyActionsSectionOnEditDisclosureScreen() {
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        assertThat(disclosureNarrativePage.isKeyActionSectionVisible()).isTrue();
    }

    @Then("^I assert that I can see Explanation / Description text area on Edit Disclosure screen$")
    public void iAssertThatICanSeeExplanationDescriptionTextAreaOnEditDisclosureScreen() {
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        assertThat(disclosureNarrativePage.isExplanationTextAreaVisible()).isTrue();
    }

    @Then("^I assert that I can see disclosure with saved id on My Pending Disclosure screen$")
    public void iAssertThatICanSeeDisclosureWithSavedIdOnMyPendingDisclosureScreen() throws Exception {
        eimMyDisclosuresPage = EimMyDisclosuresPage.initEimMyDisclosuresPage();
        assertThat(eimMyDisclosuresPage.getDisclosuresIds()).contains(
                eimMyDisclosuresPage.scenarioDataContainer.getValue(disclosureId));
    }

    @Then("^I assert that reason dropdown have following options on File Disclosure screen:$")
    public void iAssertThatReasonDropdownHaveFollowingOptionsOnFileDisclosureScreen(DataTable dataTable) {
        eimFileDisclosurePage = EimFileDisclosurePage.initPage();
        assertThat(eimFileDisclosurePage.getReasonDropdownOption()).containsAllIn(dataTable.asList(String.class));
    }

    @Then("^I assert that I see Comment text area on File Disclosure screen$")
    public void iAssertThatISeeCommentTextAreaOnFileDisclosureScreen() {
        eimFileDisclosurePage = EimFileDisclosurePage.initPage();
        assertThat(eimFileDisclosurePage.isCommentTextareaVisible()).isTrue();
    }

    @Then("^I assert that I can see label with text \"(.*)\"$")
    public void iAssertThatICanSeeLabelWithText(String labelText) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.isLabelVisible(labelText);
    }

    @Then("^I assert that reason dropdown have following options on Approve Disclosure screen:$")
    public void iAssertThatReasonDropdownHaveFollowingOptionsOnApproveDisclosureScreen(DataTable dataTable) {
        eimApproveDisclosurePage = EimApproveDisclosurePage.initEimApproveDisclosurePage();
        assertThat(eimApproveDisclosurePage.getReasonDropdownOptions()).containsAllIn(dataTable.asList(String.class));
    }

    @Then("^I assert that I see Comment text area on Approve Disclosure screen$")
    public void iAssertThatISeeCommentTextAreaOnApproveDisclosureScreen() {
        eimApproveDisclosurePage = EimApproveDisclosurePage.initEimApproveDisclosurePage();
        assertThat(eimApproveDisclosurePage.isCommentTextareaVisible()).isTrue();
    }

    @Then("^I assert that I can see following columns in Audit Log table on Audit Log screen:$")
    public void iAssertThatICanSeeFollowingColumnsInAuditLogTableOnAuditLogScreen(DataTable dataTable) {
        eimAuditLogSearchPage = EimAuditLogSearchPage.initPage();
        assertThat(eimAuditLogSearchPage.getAuditLogTableColumns()).containsAllIn(dataTable.asList(String.class));
    }

    @Then("^I assert that I can see Performed By input field on Audit Log screen$")
    public void iAssertThatICanSeePerformedByInputFieldOnAuditLogScreen() {
        eimAuditLogSearchPage = EimAuditLogSearchPage.initPage();
        assertThat(eimAuditLogSearchPage.isPerformedByInputFieldVisible()).isTrue();
    }

    @Then("^I assert that I can see Performed Between From input field on Audit Log screen$")
    public void iAssertThatICanSeePerformedBetweenFromInputFieldOnAuditLogScreen() {
        eimAuditLogSearchPage = EimAuditLogSearchPage.initPage();
        assertThat(eimAuditLogSearchPage.isPerformedBetweenFromInputFieldVisible()).isTrue();
    }

    @Then("^I assert that I can see Performed Between To input field on Audit Log screen$")
    public void iAssertThatICanSeePerformedBetweenToInputFieldOnAuditLogScreen() {
        eimAuditLogSearchPage = EimAuditLogSearchPage.initPage();
        assertThat(eimAuditLogSearchPage.isPerformedBetweenToInputFieldVisible()).isTrue();
    }

    @Then("^I assert that I can see Action dropdown on Audit Log screen$")
    public void iAssertThatICanSeeActionDropdownOnAuditLogScreen() {
        eimAuditLogSearchPage = EimAuditLogSearchPage.initPage();
        assertThat(eimAuditLogSearchPage.isActionDropdownVisible()).isTrue();
    }

    @Then("^I assert that I can see following actions in action dropdown on Audit Log screen:$")
    public void iAssertThatICanSeeFollowingActionsInActionDropdownOnAuditLogScreen(DataTable dataTable) {
        eimAuditLogSearchPage = EimAuditLogSearchPage.initPage();
        assertThat(eimAuditLogSearchPage.getActionDropdownOptions()).containsAllIn(dataTable.asList(String.class));
    }

    @Then("^I assert that I can see link with text \"(.*)\"$")
    public void iAssertThatICanSeeLinkWithText(String linkText) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.isLinkVisible(linkText)).isTrue();
    }

    @Then("^I assert that I see Comment text area on Decline Disclosure screen$")
    public void iAssertThatISeeCommentTextAreaOnDeclineDisclosureScreen() {
        eimDeclineDisclosurePage = EimDeclineDisclosurePage.initEimDeclineDisclosurePage();
        assertThat(eimDeclineDisclosurePage.isCommentTextAreaVisible()).isTrue();
    }

    @Then("^I assert that I don't see any link on \"(.*)\" column in Disclosure Table on Case Details screen$")
    public void iAssertThatIDontSeeAnyLinkOnColumnInDisclosureTableOnCaseDetailsScreen(String columnName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.isLinkVisibleInDisclosureTableColumn(columnName);
    }

    @Then("^I assert that I see Comment text area on Rework Disclosure screen$")
    public void iAssertThatISeeCommentTextAreaOnReworkDisclosureScreen() {
        eimSubmitDisclosureForReworkPage = EimSubmitDisclosureForReworkPage.initEimSubmitDisclosureForReworkPage();
        assertThat(eimSubmitDisclosureForReworkPage.isCommentTextareaVisible()).isTrue();
    }

    @Then("^I assert that I can see following columns in disclosures table on EIM My Disclosures screen:$")
    public void iAssertThatICanSeeFollowingColumnsInDisclosuresTableOnEimMyDisclosuresScreen(DataTable dataTable) {
        eimMyDisclosuresPage = EimMyDisclosuresPage.initEimMyDisclosuresPage();
        assertThat(eimMyDisclosuresPage.getDisclosureTableColumns()).containsAllIn(dataTable.asList(String.class));
    }

    @When("^I provide and submit a search criteria on EIM Audit Log Search screen:$")
    public void iProvideAndSubmitASearchCriteriaOnEimAuditLogSearchScreen(DataTable dataTable) {
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.setEimAuditLogSearch(dataTable.asMaps(String.class, String.class));
        eimAuditLogSearchPage = EimAuditLogSearchPage.initPage();
        eimAuditLogSearchPage.fillSearchForm(simpleSupport.getEimAuditLogSearch());
    }

    @When("^I linked customer as \"(.*)\" on Case Details screen$")
    public void iLinkedCustomerAsOnCaseDetailsScreen(String linkedAs) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.linkFirstCustomerAs(linkedAs);
    }

    @Then("^I assert that I can see saved customer ID in Main Subject column on Case Details screen$")
    public void iAssertThatICanSeeSavedCustomerIdInMainSubjectColumnOnCaseDetailsScreen() throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getMainSubjectsOfDisclosures())
                .contains(caseDetailsPage.scenarioDataContainer.getValue(customerName));
    }

    @When("^I open the first customer on Case Details screen$")
    public void iOpenTheFirstCustomerOnCaseDetailsScreen() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.openFirstLinkedCustomer();
    }

    @Then("^I assert that I can see following columns in disclosures table on Customer Details screen:$")
    public void iAssertThatICanSeeFollowingColumnsInDisclosuresTableOnCustomerDetailsScreen(DataTable dataTable) {
        customersPage = CustomersPage.initCustomersPage();
        assertThat(customersPage.getDisclosuresTableColumns()).containsAllIn(dataTable.asList(String.class));
    }

    @Then("^I assert that I can see following data in disclosures section on Customer Details screen:$")
    public void iAssertThatICanSeeFollowingDataInDisclosuresSectionOnCustomerDetailsScreen(DataTable dataTable) {
        customersPage = CustomersPage.initCustomersPage();
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(customersPage.getCommonRowsFromDisclosureTable(expected)).contains(expected);
    }

    @Then("^I assert that I don't see \"(.*)\" in the Approver dropdown on EIM Submit Disclosure for Approval screen$")
    public void iAssertThatIDontSeeInTheApproverDropdownOnEimSubmitDisclosureForApprovalScreen(String username) {
        eimSubmitDisclosureForApprovalPage = EimSubmitDisclosureForApprovalPage.initPage();
        assertThat(eimSubmitDisclosureForApprovalPage.getUsersFromApproverDropdown()).doesNotContain(username);
    }

    @Then("^I assert that I don't see following comments on EIM Audit Log Search screen:$")
    public void iAssertThatIDontSeeFollowingCommentsOnEimAuditLogSearchScreen(DataTable dataTable) {
        eimAuditLogSearchPage = EimAuditLogSearchPage.initPage();
        assertThat(eimAuditLogSearchPage.getComments()).containsNoneIn(dataTable.asList(String.class));
    }

    @When("^I save the first not locked case name on My Pending Disclosure screen$")
    public void iSaveTheFirstNotLockedCaseNameOnMyPendingDisclosureScreen() {
        eimMyDisclosuresPage = EimMyDisclosuresPage.initEimMyDisclosuresPage();
        eimMyDisclosuresPage.saveNameOfFirstEditableCase();
    }

    @When("^I open case with saved case name on My Pending Disclosure screen$")
    public void iOpenCaseWithSavedCaseNameOnMyPendingDisclosureScreen() throws Exception {
        eimMyDisclosuresPage = EimMyDisclosuresPage.initEimMyDisclosuresPage();
        eimMyDisclosuresPage.openCaseBySavedName();
    }

    @When("^I save first editable disclosure ID of \"(.*)\" on My Pending Disclosures screen$")
    public void iSaveFirstEditableDisclosureIdOfOnMyPendingDisclosuresScreen(String username) {
        eimMyDisclosuresPage = EimMyDisclosuresPage.initEimMyDisclosuresPage();
        eimMyDisclosuresPage.saveIdOfFirstEditableDisclosureOf(username);
    }

    @When("^I start editing the first not locked disclosure of \"(.*)\" on My Pending Disclosures screen$")
    public void iStartEditingTheFirstNotLockedDisclosureOfOnMyPendingDisclosuresScreen(String username) {
        eimMyDisclosuresPage = EimMyDisclosuresPage.initEimMyDisclosuresPage();
        eimMyDisclosuresPage.startEditingFirstNotLockedDisclosureOf(username);
    }

    @When("^I click on back button$")
    public void iClickOnBackButton() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.clickBackButton();
    }

    @When("^I open the first not locked case from the search results list on Search Disclosures screen$")
    public void iOpenTheFirstNotLockedCaseFromTheSearchResultsListOnSearchDisclosuresScreen() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        eimSearchDisclosuresPage.openFirstNotLockedCase();
    }

    @Then("^I assert that screen ID of the page contains: \"(.*)\"$")
    public void iAssertThatScreenIdOfThePageContains(String title) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.getPageFooter()).contains(title);
    }

    @Then("^I assert that screen ID of the page does not contain: \"(.*)\"$")
    public void iAssertThatScreenIdOfThePageDoesNotContain(String title) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.getPageFooter()).doesNotContain(title);
    }

    @Then("^I assert that workflow action is completed successfully on Common NetReveal screen$")
    public void iAssertThatWorkflowActionIsCompletedSuccessfullyOnCommonNetRevealScreen() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.getStatusOfWorkflowAction()).contains("success");
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the Customers screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheCustomersScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        customersPage = CustomersPage.initCustomersPage();
        customersPage.locateOrgUnitDropdown();
        assertThat(customersPage.getNumberOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList.size());
        for (String orgUnit : organizationUnitList) {
            customersPage.chooseElementFromOrgUnitDropdown(orgUnit);
        }
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the Counterparties"
            + " screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheCounterpartiesScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        counterpartiesPage = CounterpartiesPage.initCounterpartiesPage();
        counterpartiesPage.locateOrgUnitDropdown();
        assertThat(counterpartiesPage.getNumberOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList.size());
        for (String orgUnit : organizationUnitList) {
            counterpartiesPage.chooseElementFromOrgUnitDropdown(orgUnit);
        }
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the Accounts screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheAccountsScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        accountsPage = AccountsPage.initAccountsPage();
        accountsPage.locateOrgUnitDropdown();
        assertThat(accountsPage.getNumberOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList.size());
        for (String orgUnit : organizationUnitList) {
            accountsPage.chooseElementFromOrgUnitDropdown(orgUnit);
        }
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the Manage Queues"
            + " screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheManageQueuesScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        manageQueuesPage = ManageQueuesPage.initManageQueuesPage();
        assertThat(manageQueuesPage.getNumberOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList.size());
        for (String orgUnit : organizationUnitList) {
            manageQueuesPage.chooseElementFromOrgUnitDropdown(orgUnit);
        }
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the Manage Workflow"
            + " Rules screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheManageWorkflowRulesScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        manageWorkflowRulesPage = ManageWorkflowRulesPage.initManageWorkflowRulesPage();
        assertThat(manageWorkflowRulesPage.getNumberOfElementsFromOrgUnitDropdown())
                .isEqualTo(organizationUnitList.size());
        for (String orgUnit : organizationUnitList) {
            manageWorkflowRulesPage.chooseElementFromOrgUnitDropdown(orgUnit);
        }
    }

    @When("^I select the first User from the Users list on the Users screen$")
    public void iSelectTheFirstUserFromTheUsersListOnTheUsersScreen() {
        userPage = UserPage.initUserPage();
        userPage.selectFirstUserFromUsersList();
    }

    @Then("^I assert that the following values are present in the Org Unit dropdown in the Add New Role form on the"
            + " User Details screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrgUnitDropdownInTheAddNewRoleFormOnTheUserDetailsScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        userDetailsPage = UserDetailsPage.initUserDetailPage();
        for (String orgUnit : organizationUnitList) {
            userDetailsPage.chooseElementFromOrgUnitDropdown(orgUnit);
        }
    }

    @When("^I select the first Group from the Groups list on the Groups screen$")
    public void iSelectTheFirstGroupFromTheGroupsListOnTheGroupsScreen() {
        groupsPage = GroupsPage.initGroupsPage();
        groupsPage.selectFirstGroupFromGroupsList();
    }

    @Then("^I assert that the following values are present in the Org Unit dropdown in the Add New Role form on the"
            + " Group Details screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrgUnitDropdownInTheAddNewRoleFormOnTheGroupDetailsScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        groupDetailsPage = GroupDetailsPage.initGroupDetailsPage();
        for (String orgUnit : organizationUnitList) {
            groupDetailsPage.chooseElementFromOrgUnitDropdown(orgUnit);
        }
    }

    @When("^I go to the Add Channel screen$")
    public void iGoToTheAddChannelScreen() {
        configurationPage = ConfigurationPage.initConfigurationPage();
        configurationPage.goToAddChannelScreen();
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the Add Channel"
            + " screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheAddChannelScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        addChannelPage = AddChannelPage.initAddChannelPage();
        for (String orgUnit : organizationUnitList) {
            addChannelPage.chooseElementFromOrgUnitDropdown(orgUnit);
        }
    }

    @When("^I select the first Channel from the Channels list on the Configuration screen$")
    public void iSelectTheFirstChannelFromTheChannelsListOnTheConfigurationScreen() {
        configurationPage = ConfigurationPage.initConfigurationPage();
        configurationPage.selectFirstChannelFromChannelsList();
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the Edit Channel"
            + " screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheEditChannelScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        editChannelPage = EditChannelPage.initEditChannelPage();
        for (String orgUnit : organizationUnitList) {
            editChannelPage.chooseElementFromOrgUnitDropdown(orgUnit);
        }
    }

    @When("^I go to the Transaction Worklist Preferences screen$")
    public void iGoToTheTransactionWorklistPreferencesScreen() {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        transactionWorklistPage.goToTransactionWorklistPreferencesScreen();
    }

    @Then("^I assert that the following values are present in the Org Unit dropdown on the Transaction Worklist"
            + " Preferences screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrgUnitDropdownOnTheTransactionWorklistPreferencesScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        transactionWorklistPreferencesPage = TransactionWorklistPreferencesPage
                .initTransactionWorklistPreferencesPage();
        assertThat(transactionWorklistPreferencesPage.getNumberOfElementsFromOrgUnitDropdown())
                .isEqualTo(organizationUnitList.size());
        for (String orgUnit : organizationUnitList) {
            transactionWorklistPreferencesPage.chooseElementFromOrgUnitDropdown(orgUnit);
        }
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the Transaction"
            + " Worklist screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheTransactionWorklistScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        assertThat(transactionWorklistPage.getListOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList);
    }

    @Then("^I assert that the following values are present in the Organization Unit dropdown on the Alerts Dashboard"
            + " screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheOrganizationUnitDropdownOnTheAlertsDashboardScreen(
            DataTable dataTable) {
        List<String> organizationUnitList = dataTable.asList(String.class);
        alertsDashboardPage = AlertsDashboardPage.initAlertsDashboardPage();
        assertThat(alertsDashboardPage.getListOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList);
    }

    @Then("^I filter the search results by given Organization Unit and I see corresponding alerts on the All Alerts"
            + " screen:$")
    public void iFilterTheSearchResultsByGivenOrganizationUnitAndISeeCorrespondingAlertsOnTheAllAlertsScreen(
            DataTable dataTable) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.showOrgUnitColumn();
        for (String orgUnit : dataTable.asList(String.class)) {
            allAlertsPage.filterAlertsByOrgUnit(orgUnit);
            assertThat(allAlertsPage.doAllAlertsContainGivenOrgUnit(orgUnit)).isTrue();
        }
    }

    @Then("^I filter the search results by \"(.*)\" Message ID and I see corresponding alerts on the All Alerts"
            + " screen")
    public void iFilterTheSearchResultsByMessageIdAndISeeCorrespondingAlertsOnTheAllAlertsScreen(
            String string) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.filterAlertsByMessId(string);
    }

    @Then("^I filter the search results by given Organization Unit and I see corresponding alerts on the My Alerts"
            + " screen:$")
    public void iFilterTheSearchResultsByGivenOrganizationUnitAndISeeCorrespondingAlertsOnTheMyAlertsScreen(
            DataTable dataTable) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        myActiveAlertsPage.showOrgUnitColumn();
        for (String orgUnit : dataTable.asList(String.class)) {
            myActiveAlertsPage.filterAlertsByOrgUnit(orgUnit);
            assertThat(myActiveAlertsPage.doAllAlertsContainGivenOrgUnit(orgUnit)).isTrue();
        }
    }

    @Then("^I filter the search results by given Organization Unit and I see corresponding cases on the All Cases"
            + " screen:$")
    public void iFilterTheSearchResultsByGivenOrganizationUnitAndISeeCorrespondingCasesOnTheAllCasesScreen(
            DataTable dataTable) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.showOrgUnitColumn();
        for (String orgUnit : dataTable.asList(String.class)) {
            allCasesPage.filterCasesByOrgUnit(orgUnit);
            assertThat(allCasesPage.doAllCasesContainGivenOrgUnit(orgUnit)).isTrue();
        }
    }

    @Then("^I filter the search results by given Organization Unit and I see corresponding cases on the My Cases"
            + " screen:$")
    public void iFilterTheSearchResultsByGivenOrganizationUnitAndISeeCorrespondingCasesOnTheMyCasesScreen(
            DataTable dataTable) {
        myActiveCasesPage = MyActiveCasesPage.initMyActiveCasesPage();
        myActiveCasesPage.showOrgUnitColumn();
        for (String orgUnit : dataTable.asList(String.class)) {
            myActiveCasesPage.filterCasesByOrgUnit(orgUnit);
            assertThat(myActiveCasesPage.doAllCasesContainGivenOrgUnit(orgUnit)).isTrue();
        }
    }

    @When("^I search transactions by alert date from: \"(.*)\" on the Transaction Worklist screen$")
    public void iSearchTransactionsByAlertDateFromOnTheTransactionWorklistScreen(String date) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        transactionWorklistPage.searchTransactionsByAlertDateFrom(date);
    }

    @Then("^I filter the search results by given Organization Unit and I see corresponding entries on the"
            + " Transaction Worklist screen:$")
    public void iFilterTheSearchResultsByGivenOrganizationUnitAndISeeCorrespondingEntriesOnTheTransactionWorklistScreen(
            DataTable dataTable) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        transactionWorklistPage.showOrgUnitColumn();
        for (String orgUnit : dataTable.asList(String.class)) {
            transactionWorklistPage.filterTransactionsByOrgUnit(orgUnit);
            assertThat(transactionWorklistPage.doAllTransactionsContainGivenOrgUnit(orgUnit)).isTrue();
        }
    }

    @Then("^I filter the search results by given Organization Unit and I see corresponding subjects on the Alerting"
            + " Subjects screen:$")
    public void iFilterTheSearchResultsByGivenOrganizationUnitAndISeeCorrespondingSubjectsOnTheAlertingSubjectsScreen(
            DataTable dataTable) {
        alertingSubjectsPage = AlertingSubjectsPage.initAlertingSubjectsPage();
        alertingSubjectsPage.showOrgUnitColumn();
        for (String orgUnit : dataTable.asList(String.class)) {
            alertingSubjectsPage.filterAlertingSubjectsByOrgUnit(orgUnit);
            assertThat(alertingSubjectsPage.doAllAlertingSubjectsContainGivenOrgUnit(orgUnit)).isTrue();
        }
    }

    @When("^I search batches from all data sources$")
    public void iSearchBatchesFromAllDataSources() {
        allScreeningBatchesPage = AllScreeningBatchesPage.initAllScreeningBatchesPage();
        allScreeningBatchesPage.chooseAllDataSources();
        SimpleSupport simpleSupport = new SimpleSupport();
        allScreeningBatchesPage.setYesterdayDateAsStartDate(simpleSupport.getDateString(simpleSupport.dateYesterday()));
        allScreeningBatchesPage.clickSubmitButton();
    }

    @Then("^I filter the search results by given Organization Unit and I see corresponding batches on the All Screening"
            + " Batches screen:$")
    public void iFilterTheSearchResultsByGivenOrganizationUnitAndISeeCorrespondingBatchesOnTheAllScreeningBatchesScreen(
            DataTable dataTable) {
        allScreeningBatchesPage = AllScreeningBatchesPage.initAllScreeningBatchesPage();
        allScreeningBatchesPage.showOrgUnitColumn();
        for (String orgUnit : dataTable.asList(String.class)) {
            allScreeningBatchesPage.filterBatchesByOrgUnit(orgUnit);
            assertThat(allScreeningBatchesPage.doAllBatchesContainGivenOrgUnit(orgUnit)).isTrue();
        }
    }

    @When("^I select an user with login: \"(.*)\" on the Users screen$")
    public void iSelectAnUserWithLoginOnTheUsersScreen(String login) {
        userPage = UserPage.initUserPage();
        userPage.selectUserWithLogin(login);
    }

    @Then("^I filter the search results by given Organization Unit and I see corresponding roles on the User Details"
            + " screen:$")
    public void iFilterTheSearchResultsByGivenOrganizationUnitAndISeeCorrespondingRolesOnTheUserDetailsScreen(
            DataTable dataTable) {
        userDetailsPage = UserDetailsPage.initUserDetailPage();
        userDetailsPage.goToRolesTab();
        userDetailsPage.showOrgUnitColumn();
        for (String orgUnit : dataTable.asList(String.class)) {
            userDetailsPage.filterRolesByOrgUnit(orgUnit);
            assertThat(userDetailsPage.doAllRolesContainGivenOrgUnit(orgUnit)).isTrue();
        }
    }

    @When("^I select a group with name: \"(.*)\" on the Groups screen$")
    public void iSelectAGroupWithNameOnTheGroupsScreen(String groupName) {
        groupsPage = GroupsPage.initGroupsPage();
        groupsPage.selectGroupWithName(groupName);
    }

    @Then("^I filter the search results by given Organization Unit and I see corresponding roles on the Group Details"
            + " screen:$")
    public void iFilterTheSearchResultsByGivenOrganizationUnitAndISeeCorrespondingRolesOnTheGroupDetailsScreen(
            DataTable dataTable) {
        groupDetailsPage = GroupDetailsPage.initGroupDetailsPage();
        groupDetailsPage.goToRolesTab();
        groupDetailsPage.showOrgUnitColumn();
        for (String orgUnit : dataTable.asList(String.class)) {
            groupDetailsPage.filterRolesByOrgUnit(orgUnit);
            assertThat(groupDetailsPage.doAllRolesContainGivenOrgUnit(orgUnit)).isTrue();
        }
    }

    @When("^I set the Organization Unit dropdown value to: \"(.*)\" on the All Alerts screen$")
    public void iSetTheOrganizationUnitDropdownValueToOnTheAllAlertsScreen(String orgUnit) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.locateOrgUnitDropdown();
        allAlertsPage.chooseElementFromOrgUnit(orgUnit);
    }

    @Then("^I assert that the Organization Unit value is: \"(.*)\" on the SM Alert Details screen$")
    public void iAssertThatTheOrganizationUnitValueIsOnTheSmAlertDetailsScreen(String orgUnit) {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        assertThat(alertDetailsAmlPage.getOrgUnitValue()).isEqualTo(orgUnit);
    }

    @Then("^I assert that the following roles are present in the Roles tab on the Group Details screen:$")
    public void iAssertThatTheFollowingRolesArePresentInTheRolesTabOnTheGroupDetailsScreen(DataTable dataTable) {
        groupDetailsPage = GroupDetailsPage.initGroupDetailsPage();
        groupDetailsPage.goToRolesTab();
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(groupDetailsPage.getCommonRowsInRolesTable(expected)).containsAllIn(expected);
    }

    @Then("^I assert that toolbar contains button with name \"(.*)\" on My Disclosures screen$")
    public void iAssertThatToolbarContainsButtonWithNameOnMyDisclosuresScreen(String button) {
        myDisclosuresPage = MyDisclosuresPage.initMyDisclosuresPage();
        assertThat(myDisclosuresPage.getListOfToolbarButtons()).contains(button);
    }

    @Then("^I assert that toolbar contains button with label \"(.*)\" on My Disclosures screen$")
    public void iAssertThatToolbarContainsButtonWithLabelOnMyDisclosuresScreen(String label) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(myDisclosuresPage.getListOfToolbarButtonsLabels()).contains(label);
    }

    @When("^I go to tab \"(.*)\" on My Disclosures screen$")
    public void iGoToTabOnMyDisclosuresScreen(String tabName) {
        myDisclosuresPage = MyDisclosuresPage.initMyDisclosuresPage();
        myDisclosuresPage.goToTab(tabName);
    }

    @Then("^I assert that Pending Disclosures List contains column with name \"(.*)\" on My Disclosures screen$")
    public void iAssertThatPendingDisclosuresListContainsColumnWithNameOnMyDisclosuresScreen(String columnName) {
        myDisclosuresPage = MyDisclosuresPage.initMyDisclosuresPage();
        assertThat(myDisclosuresPage.getListOfTableColumns()).contains(columnName);
    }

    @Then("^I assert that Pending Disclosures List contains two columns with name \"(.*)\" on My Disclosures screen$")
    public void iAssertThatPendingDisclosuresListContainsTwoColumnsWithNameOnMyDisclosuresScreen(String columnsName) {
        myDisclosuresPage = MyDisclosuresPage.initMyDisclosuresPage();
        int occurrences = Collections.frequency(myDisclosuresPage.getListOfTableColumns(), columnsName);
        assertThat(occurrences).isEqualTo(2);
    }

    @Then("^I assert that table contains hyperlink in cell for \"(.*)\" column on My Disclosures screen$")
    public void iAssertThatTableContainsHyperlinkInCellForColumnOnMyDisclosuresScreen(String columnName) {
        myDisclosuresPage = MyDisclosuresPage.initMyDisclosuresPage();
        assertThat(myDisclosuresPage.isHyperlinkPresent(columnName)).isTrue();
    }

    @When("^I click on hyperlink from \"(.*)\" column on My Disclosures screen$")
    public void iClickOnHyperlinkFromColumnOnMyDisclosuresScreen(String columnName) {
        myDisclosuresPage = MyDisclosuresPage.initMyDisclosuresPage();
        myDisclosuresPage.clickOnLinkFromColumn(columnName);
    }

    @When("^I click on Back button on Common NetReveal screen$")
    public void iClickOnBackButtonOnCommonNetRevealScreen() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.getBackButton().click();
    }

    @When("^I save Disclosure ID values for first \"(.*)\" not locked disclosures on My Disclosures screen$")
    public void iSaveDisclosureIdValuesForFirstNotLockedDisclosuresOnMyDisclosuresScreen(int number) {
        myDisclosuresPage = MyDisclosuresPage.initMyDisclosuresPage();
        myDisclosuresPage.saveFirstNotLockedDisclosureIds(number);
    }

    @When("^I select check boxes for saved disclosures on My Pending Disclosures screen$")
    public void iSelectCheckBoxesForSavedDisclosuresOnMyPendingDisclosuresScreen() throws Exception {
        myDisclosuresPage.selectCheckBoxesForSavedDisclosures();
    }

    @When("^I click on \"(.*)\" action button on My Pending Disclosures screen$")
    public void iClickOnActionButtonOnMyPendingDisclosuresScreen(String buttonName) {
        myDisclosuresPage = MyDisclosuresPage.initMyDisclosuresPage();
        myDisclosuresPage.clickActionButton(buttonName);
    }

    @When("^I select \"(.*)\" from Reason dropdown on Submit Disclosure For Rework screen$")
    public void iSelectFromReasonDropdownOnSubmitDisclosureForReworkScreen(String option) {
        eimSubmitDisclosureForReworkPage = EimSubmitDisclosureForReworkPage.initEimSubmitDisclosureForReworkPage();
        eimSubmitDisclosureForReworkPage.selectReason(option);
    }

    @When("^I enter a comment \"(.*)\" and submit on Submit Disclosure For Rework screen$")
    public void iEnterACommentAndSubmitOnSubmitDisclosureForReworkScreen(String text) {
        eimSubmitDisclosureForReworkPage = EimSubmitDisclosureForReworkPage.initEimSubmitDisclosureForReworkPage();
        eimSubmitDisclosureForReworkPage.enterCommentAndSubmit(text);
    }

    @Then("^I assert that saved Disclosure Ids are not present anymore on My Pending Disclosures screen$")
    public void iAssertThatSavedDisclosureIdsAreNotPresentAnymoreOnMyPendingDisclosuresScreen() throws Exception {
        for (Object disclosureId : ScenarioDataContainer.getInstance().getValues(disclosureIds)) {
            assertThat(myDisclosuresPage.getDisclosuresIds()).doesNotContain(disclosureId.toString());
        }
    }

    @When("^I select \"(.*)\" from Reason dropdown on Decline Disclosure screen$")
    public void iSelectFromReasonDropdownOnDeclineDisclosureScreen(String option) {
        eimDeclineDisclosurePage = EimDeclineDisclosurePage.initEimDeclineDisclosurePage();
        eimDeclineDisclosurePage.selectReason(option);
    }

    @When("^I enter a comment \"(.*)\" and submit on Decline Disclosure screen$")
    public void iEnterACommentAndSubmitOnDeclineDisclosureScreen(String text) {
        eimDeclineDisclosurePage = EimDeclineDisclosurePage.initEimDeclineDisclosurePage();
        eimDeclineDisclosurePage.enterCommentAndSubmit(text);
    }

    @When("^I save case name values for first \"(.*)\" not locked disclosures on My Disclosures screen$")
    public void iSaveCaseNameValuesForFirstNotLockedDisclosuresOnMyDisclosuresScreen(int number) {
        myDisclosuresPage = MyDisclosuresPage.initMyDisclosuresPage();
        myDisclosuresPage.saveFirstNotLockedCasesNames(number);
    }

    @When("^I click on Search Disclosures button on My Pending Disclosures screen$")
    public void iClickOnSearchDisclosuresButtonOnMyPendingDisclosuresScreen() {
        myDisclosuresPage = MyDisclosuresPage.initMyDisclosuresPage();
        myDisclosuresPage.clickSearchDisclosuresButton();
    }

    @Then("^I assert that saved disclosures statuses are \"(.*)\" on Search Disclosures screen$")
    public void iAssertThatSavedDisclosuresIDsStatusesAreOnSearchDisclosuresScreen(
            String status) throws Exception {
        eimSearchDisclosuresPage = EimSearchDisclosuresPage.initEimSearchDisclosuresPage();
        for (Object caseName : ScenarioDataContainer.getInstance().getValues(casesNames)) {
            eimSearchDisclosuresPage.searchForSavedCase(caseName.toString());
            for (Object disclosureId : ScenarioDataContainer.getInstance().getValues(disclosureIds)) {
                assertThat(eimSearchDisclosuresPage.getDisclosuresIds()).contains(disclosureId.toString());
                assertThat(eimSearchDisclosuresPage.getStatusOfDisclosure(disclosureId.toString())).isEqualTo(status);
            }
        }
    }

    @Then("^I assert that cases statuses of saved disclosures are \"(.*)\" on Search Disclosures screen$")
    public void iAssertThatCasesStatusesOfSavedDisclosuresAreOnSearchDisclosuresScreen(String status)
            throws Exception {
        eimSearchDisclosuresPage = EimSearchDisclosuresPage.initEimSearchDisclosuresPage();
        for (Object caseName : ScenarioDataContainer.getInstance().getValues(casesNames)) {
            eimSearchDisclosuresPage.searchForSavedCase(caseName.toString());
            for (Object disclosureId : ScenarioDataContainer.getInstance().getValues(disclosureIds)) {
                assertThat(eimSearchDisclosuresPage.getDisclosuresIds()).contains(disclosureId.toString());
                eimSearchDisclosuresPage.openCase(disclosureId.toString());
                assertThat(eimSearchDisclosuresPage.getPageFooter()).contains("CaseDetails");
                caseDetailsAmlPage = CaseDetailsAmlPage.initCaseDetailsAmlPage();
                assertThat(caseDetailsAmlPage.getStatus()).isEqualTo(status);
                commonNetRevealPage.getBackButton().click();
            }
        }
    }

    @When("^I save user credentials for current disclosure on Search Disclosures screen$")
    public void iSaveUserCredentialsForCurrentDisclosureOnSearchDisclosuresScreen() {
        eimSearchDisclosuresPage = EimSearchDisclosuresPage.initEimSearchDisclosuresPage();
        eimSearchDisclosuresPage.saveCreatedByValue();
    }

    @When("^I click on \"(.*)\" button on Search Disclosures screen$")
    public void iClickOnButtonOnSearchDisclosuresScreen(String buttonName) {
        eimSearchDisclosuresPage = EimSearchDisclosuresPage.initEimSearchDisclosuresPage();
        eimSearchDisclosuresPage.clickButton(buttonName);
    }

    @When("^I click on \"(.*)\" button on My Notifications screen$")
    public void iClickOnButtonOnMyNotificationsScreen(String buttonName) {
        myNotificationsPage = MyNotificationsPage.initMyNotificationsPage();
        myNotificationsPage.clickButton(buttonName);
    }

    @Then("^I assert that notification was sent to saved user on Sent Notifications screen$")
    public void iAssertThatNotificationWasSentToSavedUserOnSentNotificationsScreen() throws Exception {
        sentNotificationsPage = SentNotificationsPage.initSentNotificationsPage();
        assertThat(sentNotificationsPage.getValuesFromToUserColumn())
                .contains(ScenarioDataContainer.getInstance().getValue(disclosureCreator));
    }

    @Then("^I assert that sent notification contains \"(.*)\" text on Sent Notifications screen$")
    public void iAssertThatSentNotificationContainsTextOnSentNotificationsScreen(String text) {
        sentNotificationsPage = SentNotificationsPage.initSentNotificationsPage();
        assertThat(sentNotificationsPage.getValuesFromFirstLineOfNotificationTextColumn()).contains(text);
    }

    @When("^I select \"(.*)\" from Reason dropdown on Approve Disclosure screen$")
    public void iSelectFromReasonDropdownOnApproveDisclosureScreen(String option) {
        eimApproveDisclosurePage = EimApproveDisclosurePage.initEimApproveDisclosurePage();
        eimApproveDisclosurePage.selectReason(option);
    }

    @When("^I enter a comment \"(.*)\" and submit on Approve Disclosure screen$")
    public void iEnterACommentAndSubmitOnApproveDisclosureScreen(String text) {
        eimApproveDisclosurePage = EimApproveDisclosurePage.initEimApproveDisclosurePage();
        eimApproveDisclosurePage.enterCommentAndSubmit(text);
    }

    @Then("^I assert that disclosures table contains columns with following names on My Disclosures screen:$")
    public void iAssertThatDisclosuresTableContainsColumnsWithFollowingNamesOnMyDisclosuresScreen(DataTable dataTable) {
        myDisclosuresPage = MyDisclosuresPage.initMyDisclosuresPage();
        List<String> columns = dataTable.asList(String.class);
        columns.forEach(column -> assertThat(myDisclosuresPage.getListOfTableColumns()).contains(column));
    }

    @Then("^I assert that toolbar contains buttons with following names on My Disclosures screen:$")
    public void iAssertThatToolbarContainsButtonsWithFollowingNamesOnMyDisclosuresScreen(DataTable dataTable) {
        myDisclosuresPage = MyDisclosuresPage.initMyDisclosuresPage();
        List<String> buttons = dataTable.asList(String.class);
        buttons.forEach(button -> assertThat(myDisclosuresPage.getListOfToolbarButtons()).contains(button));
    }

    @Then("^I assert that table contains hyperlinks in cells for following columns on My Disclosures screen:$")
    public void iAssertThatTableContainsHyperlinksInCellsForFollowingColumnsOnMyDisclosuresScreen(DataTable dataTable) {
        myDisclosuresPage = MyDisclosuresPage.initMyDisclosuresPage();
        List<String> columnNames = dataTable.asList(String.class);
        columnNames.forEach(column -> assertThat(myDisclosuresPage.isHyperlinkPresent(column)).isTrue());
    }

    @When("^I update status of created alert to \"(.*)\" in DB$")
    public void iUpdateStatusOfCreatedAlertToInDb(String status) throws Exception {
        Queries queries = new Queries();
        ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
        System.out.println(scenarioDataContainer.getValue(alertId));
        queries.updateAlertStatusByAlertIdentifier(status, scenarioDataContainer.getValue(alertId));
        assertThat(queries.getAlertsStatusByAlertIdentifier(scenarioDataContainer.getValue(alertId))).isEqualTo(status);
    }

    @Then("^I assert that previously linked alerts are in status \"(.*)\" in current alerts section on Case Details"
            + " screen$")
    public void iAssertThatPreviouslyLinkedAlertsAreInStatusInCurrentAlertsSectionOnCaseDetailsScreen(String status)
            throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        for (Object alertId : allAlertsPage.scenarioDataContainer.getValues(alertsIds)) {
            assertThat(caseDetailsPage.getAlertsStatusFromCurrentAlertsSection(alertId.toString())).isEqualTo(status);
        }
    }

    @When("^I choose first matched user on EIM Search User screen$")
    public void iChooseFirstMatchedUserOnEimSearchUserScreen() {
        searchEimUserPage = SearchEimUserPage.initSearchEimUser();
        searchEimUserPage.chooseFirstMatchedUser();
    }

    @When("^I open audit log on Case Details screen$")
    public void iOpenAuditLogOnCaseDetailsScreen() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.openAuditLog();
    }

    @Then("^I assert that elements are displayed on list table on Case Audit Log page:$")
    public void iAssertThatElementsAreDisplayedOnListTableOnCaseAuditLogPage(DataTable dataTable) {
        caseAuditLogPage = CaseAuditLogPage.initCaseAuditLogPage();
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCaseAuditLog(list);
        assertThat(caseAuditLogPage.hasAuditLogEntrySpecifiedData(simpleSupport.getCaseAuditLog(), list)).isTrue();
    }

    @When("^I select \"(.*)\" applications from the list and click Export on Base Platform Configuration Export "
            + "screen$")
    public void iSelectApplicationsFromTheListAndClickExportOnBasePlatformConfigurationExportScren(
            int numberOfApplicationsToExport) {
        exportConfigurationPage = ExportConfigurationPage.initExportConfigurationPage();
        exportConfigurationPage.selectApplicationsFromTheList(numberOfApplicationsToExport);
        exportConfigurationPage.exportConfiguration();
    }

    @When("^I check 'Export All The Configuration:' and click Next on Export WLM Config screen$")
    public void iCheckExportAllTheConfigurationAndClickNextOnExportWlmConfigScreen() {
        exportWlmConfigPage = ExportWlmConfigPage.initExportWlmConfigPage();
        exportWlmConfigPage.checkExportAllConfigurations();
        exportWlmConfigPage.clickNextButton();
    }

    @When("^I click Next on Export WLM Config screen$")
    public void iClickNextOnExportWlmConfigScreen() {
        exportWlmConfigPage = ExportWlmConfigPage.initExportWlmConfigPage();
        exportWlmConfigPage.clickNextButton();
    }

    @When("^I select \"(.*)\" data sources from the list and click Next on Export WLM Config screen$")
    public void iSelectDataSourcesFromTheListAndClickNextOnExportWlmConfigScreen(int numberOfDataSourcesToExport) {
        exportWlmConfigPage = ExportWlmConfigPage.initExportWlmConfigPage();
        exportWlmConfigPage.selectDataSourcesFromTheListAndClickExportButton(numberOfDataSourcesToExport);
        exportWlmConfigPage.clickNextButton();
    }

    @When("^I select \"(.*)\" lists from the list and click Export on Export WLM Config screen$")
    public void iSelectListsFromTheListAndClickExportOnExportWlmConfigScreen(int numberOfListsToExport) {
        exportWlmConfigPage = ExportWlmConfigPage.initExportWlmConfigPage();
        exportWlmConfigPage.selectListDataFromTheList(numberOfListsToExport);
        exportWlmConfigPage.exportConfiguration();
    }

    @When("^I select \"(.*)\" rules from the list and click Export on Export Match Exclusion Configuration screen$")
    public void iSelectRulesFromTheListAndClickExportOnExportMatchExclusionConfigurationScreen(
            int numberOfRulesToExport) {
        exportMatchExclusionConfigurationPage = ExportMatchExclusionConfigurationPage
                .initExportMatchExclusionConfigurationPage();
        exportMatchExclusionConfigurationPage.selectRulesToExport(numberOfRulesToExport);
        exportMatchExclusionConfigurationPage.exportConfiguration();
    }

    @Given("^Following checks don't exists in database:$")
    public void followingChecksDontExistsInDatabase(DataTable dataTable) throws SQLException {
        List<String> checks = dataTable.asList(String.class);
        List<String> dbChecks = Queries.getChecksDefinitionsByCheckNames(checks);
        assertThat(dbChecks).isEmpty();
    }

    @Then("^I execute mass close query for alert type: \"(.*)\" and matched name: \"(.*)\":$")
    public void iExecuteMassCloseQueryForAlertTypeAndMatchedName(String type, String matchedName) throws Exception {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        if (type.equals("CSS")) {
            alertDetailsWlmSepaPage.openTab("Alert Management");
            ScenarioDataContainer.getInstance().putValue(watchlistId, alertDetailsWlmSepaPage.getWatchlistIdKey());
            Queries.executeMassCloseLowQualityCss(ScenarioDataContainer.getInstance().getValue(watchlistId),
                    alertDetailsWlmSepaPage.getCreatedOn(), matchedName);
        } else if (type.equals("TSS")) {
            ScenarioDataContainer.getInstance().putValue(watchlistId, alertDetailsWlmSepaPage.getWatchlistId());
            Queries.executeMassCloseLowQualityTss(alertDetailsWlmSepaPage.getWatchlistId(),
                    alertDetailsWlmSepaPage.getCreatedOnTss(), matchedName);
        }
    }

    @When("^I create CFTM checks:$")
    public void iCreateCftmChecks(DataTable dataTable) throws SQLException {
        List<Map<String, String>> maps = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> map : maps) {
            assertThat(map.containsValue(null)).isFalse();
            Queries.createCheck(map.get("Check Name"), map.get("Description Key"), map.get("Field Name"));
        }
    }

    @When("^I rebuild FACTIVA PFA indexes$")
    public void iRebuildFactivaPfaIndexes() throws SQLException {
        Queries.rebuildFactivaIndexes();
    }

    @When("^I update WLM cache state$")
    public void iUpdateWlmCacheState() throws SQLException {
        Queries.updateWlmCache();
    }

    @Then("^Following checks exist in database:$")
    public void followingChecksExistInDatabase(DataTable dataTable) throws SQLException {
        List<String> checks = dataTable.asList(String.class);
        List<String> dbChecks = Queries.getChecksDefinitionsByCheckNames(checks);
        assertThat(dbChecks).containsAllIn(checks);
    }

    @Then("^I see a match in All Matches section with Check Name \"(.*)\" that Match Data column contains \"(.*)\" "
            + "on Alert Details screen$")
    public void iSeeAMatchInAllMatchesSectionWithCheckNameThatMatchDataColumnContainsOnAlertDetailsScreen(
            String checkName, String match) {
        AlertDetailsWlmSwiftPage alertDetails = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        alertDetails.maximizeSection("All Matches Section");
        List<Map<String, String>> data = new Utils().getMapsFromTable(alertDetails.getAllMatchesTable(),
                alertDetails.getAllMatchesTableHead());
        boolean anyMatch = data.stream().anyMatch(row -> row.get("Match Data").contains(match)
                && row.get("Check Name").equals(checkName));
        assertThat(anyMatch).isTrue();
    }

    @Then("^I see a match in All Matches section with Check Name \"(.*)\" that Match Exclusion column equals \"(.*)\" "
            + "on Alert Details screen$")
    public void iSeeAMatchInAllMatchesSectionWithCheckNameThatMatchExclusionColumnEqualsOnAlertDetailsScreen(
            String checkName, String matchExclusion) {
        AlertDetailsWlmSwiftPage alertDetails = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        List<Map<String, String>> data = new Utils().getMapsFromTable(alertDetails.getAllMatchesTable(),
                alertDetails.getAllMatchesTableHead());
        boolean anyMatch = data.stream().anyMatch(row -> row.get("Match Exclusions").equals(matchExclusion)
                && row.get("Check Name").equals(checkName));
        assertThat(anyMatch).isTrue();
    }

    @Then("^I see a match in All Matches section with Check Name \"([^\"]*)\" that Score column equals \"([^\"]*)\""
            + " on Alert Details screen$")
    public void iSeeAMatchInAllMatchesSectionWithCheckNameThatScoreColumnEqualsOnAlertDetailsScreen(
            String checkName, String score) {
        AlertDetailsWlmSwiftPage alertDetails = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        List<Map<String, String>> data = new Utils().getMapsFromTable(alertDetails.getAllMatchesTable(),
                alertDetails.getAllMatchesTableHead());
        boolean anyMatch = data.stream().anyMatch(row -> row.get("Score").equals(score)
                && row.get("Check Name").equals(checkName));
        assertThat(anyMatch).isTrue();
    }

    @Then("^I see a match in All Matches section with Check Name \"([^\"]*)\" that Match Reason column "
            + "equals \"([^\"]*)\" on Alert Details screen$")
    public void iSeeAMatchInAllMatchesSectionWithCheckNameThatMatchReasonColumnEqualsOnAlertDetailsScreen(
            String checkName, String matchReason) {
        AlertDetailsWlmSwiftPage alertDetails = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        List<Map<String, String>> data = new Utils().getMapsFromTable(alertDetails.getAllMatchesTable(),
                alertDetails.getAllMatchesTableHead());
        boolean anyMatch = data.stream().anyMatch(row -> row.get("Match Reason").equals(matchReason)
                && row.get("Check Name").equals(checkName));
        assertThat(anyMatch).isTrue();
    }

    @Then("^I see that alert match score is equal to \"(.*)\" in the database:$")
    public void iSeeThatAlertMatchScoreIsEqualToInTheDatabase(String matchScore, DataTable dataTable)
            throws SQLException {
        List<Map<String, String>> queryArgs = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> args : queryArgs) {
            double alertScore = Queries.getWlmAlertMatchScore(args.get("Message Id"),
                    args.get("Check Name"), args.get("Match Data"));
            assertThat(alertScore).isEqualTo(Double.valueOf(matchScore));
        }
    }

    @Then("^I don't see a match in All Matches section with Check Name \"(.*)\""
            + " that Match Data column contains \"(.*)\" on Alert Details screen$")
    public void iDontSeeAMatchInAllMatchesSectionWithCheckNameThatMatchDataColumnContainsOnAlertDetailsScreen(
            String checkName, String matchData) {
        AlertDetailsWlmSwiftPage alertDetails = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        List<Map<String, String>> data = new Utils().getMapsFromTable(alertDetails.getAllMatchesTable(),
                alertDetails.getAllMatchesTableHead());
        boolean noneMatch = data.stream().noneMatch(row -> row.get("Match Data").equals(matchData)
                && row.get("Check Name").equals(checkName));
        assertThat(noneMatch).isTrue();
    }

    @When("^I create match exclusion rule set and save its name on Match Exclusion Rules screen:$")
    public void iCreateMatchExclusionRuleSetAndSaveItsNameOnMatchExclusionRulesScreen(DataTable dataTable) {
        matchExclusionRulesPage = MatchExclusionRulesPage.initMatchExclusionRulesPage();
        simpleSupport = new SimpleSupport();
        simpleSupport.setMatchExclusionRuleSet(dataTable.asMaps(String.class, String.class));
        MatchExclusionRuleSet meRuleSet = simpleSupport.getMatchExclusionRuleSet();
        matchExclusionRulesPage.createNewRuleSet(meRuleSet);
        ScenarioDataContainer.getInstance().putValue(meRuleSetName, meRuleSet.getName());
    }

    @When("^I add new rule to previously created match exclusion rule set on Match Exclusion Rules screen:$")
    public void iAddNewRuleToPreviouslyCreatedMatchExclusionRuleSetOnMatchExclusionRulesScreen(DataTable dataTable)
            throws Exception {
        matchExclusionRulesPage = MatchExclusionRulesPage.initMatchExclusionRulesPage();
        matchExclusionRulesPage.selectRuleSetByName(ScenarioDataContainer.getInstance().getValue(meRuleSetName));
        simpleSupport.setMatchExclusionRule(dataTable.asMaps(String.class, String.class));
        matchExclusionRulesPage.createNewRule(simpleSupport.getMatchExclusionRule());
    }

    @Then("^I reload match exclusion configuration on Reload Match Exclusion Configuration screen$")
    public void iReloadMatchExclusionConfigurationOnReloadMatchExclusionConfigurationScreen() {
        reloadMatchExclusionConfigurationPage =
                ReloadMatchExclusionConfigurationPage.initReloadMatchExclusionConfigurationPage();
        reloadMatchExclusionConfigurationPage.reloadConfiguration();
    }

    @Then("^I assert that following data is in All Matches section on Alert Details screen:$")
    public void iAssertThatFollowingDataIsInAllMatchesSectionOnAlertDetailsScreen(DataTable dataTable) {
        AlertDetailsWlmSwiftPage alertDetails = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        alertDetails.maximizeSection("all matches section");
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(alertDetails.getCommonRowsInMatchTable(expected)).containsAllIn(expected);
    }

    @Then("^I assert that following data is in All Matches section on Alert Details screen \"(.*)\"$")
    public void iAssertThatFollowingDataIsInAllMatchesSectionOnAlertDetailsScreen(String strinifiedJson) {
        Gson gson = new Gson();
        Type type = new TypeToken<List<Map<String, String>>>() {
        }.getType();
        AlertDetailsWlmSwiftPage alertDetails = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        alertDetails.maximizeSection("all matches section");
        List<Map<String, String>> expected = gson.fromJson(strinifiedJson, type);
        assertThat(alertDetails.getCommonRowsInMatchTable(expected)).containsAllIn(expected);
    }

    @When("^I edit previously created match exclusion rule set on Match Exclusion Rules screen:$")
    public void iEditPreviouslyCreatedMatchExclusionRuleSetOnMatchExclusionRulesScreen(DataTable dataTable) {
        matchExclusionRulesPage = MatchExclusionRulesPage.initMatchExclusionRulesPage();
        for (Map<String, String> aList : dataTable.asMaps(String.class, String.class)) {
            String field = aList.get("field");
            String value = aList.get("value");
            simpleSupport.getMatchExclusionRuleSet().setValues(field, value);
        }
        matchExclusionRulesPage.editRuleSet(simpleSupport.getMatchExclusionRuleSet());
    }

    @Then("^I assert that following data is displayed in Match Exclusion Rules Sets section "
            + "on Match Exclusion Rules screen:$")
    public void iAssertThatFollowingDataIsDisplayedInMatchExclusionRulesSetsSectionOnMatchExclusionRulesScreen(
            DataTable dataTable) {
        matchExclusionRulesPage = MatchExclusionRulesPage.initMatchExclusionRulesPage();
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(matchExclusionRulesPage.getCommonRowsInMatchExclusionRuleSetTable(expected)).containsAllIn(expected);
    }

    @When("^I edit rule in match exclusion rule set on Match Exclusion Rules screen:$")
    public void iEditRuleInMatchExclusionRuleSetOnMatchExclusionRulesScreen(DataTable dataTable) throws Exception {
        matchExclusionRulesPage = MatchExclusionRulesPage.initMatchExclusionRulesPage();
        simpleSupport = new SimpleSupport();
        simpleSupport.setMatchExclusionRule(dataTable.asMaps(String.class, String.class));
        matchExclusionRulesPage.editRule(simpleSupport.getMatchExclusionRule());
    }

    @Then("^I assert that following data is displayed in Match Exclusion Rules section "
            + "on Match Exclusion Rules screen:$")
    public void iAssertThatFollowingDataIsDisplayedInMatchExclusionRulesSectionOnMatchExclusionRulesScreen(
            DataTable dataTable) {
        matchExclusionRulesPage = MatchExclusionRulesPage.initMatchExclusionRulesPage();
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(matchExclusionRulesPage.getCommonRowsInMatchExclusionRuleTable(expected)).containsAllIn(expected);
    }

    @When("^I open first match exclusion popup on SWIFT alert details screen$")
    public void iOpenFirstMatchExclusionPopupOnSwiftAlertDetailsScreen() {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        alertDetailsWlmSwiftPage.openFirstMatchExclusionPopup();
    }

    @When("^I close the match exclusion popup on SWIFT alert details screen$")
    public void iCloseMatchExclusionPopupOnSwiftAlertDetailsScreen() {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        alertDetailsWlmSwiftPage.closeMatchExclusionPopup();
    }

    @Then("^I assert that following data is displayed in popup on SWIFT alert details screen$")
    public void iAssertThatFollowingDataIsDisplayedInPopupOnSwiftAlertDetailsScreen(DataTable dataTable) 
            throws InterruptedException {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(alertDetailsWlmSwiftPage.getCommonRowsInMatchExclusionPopup(expected)).containsAllIn(expected);
    }

    @Then("^I assert that I can select first displayed configuration and I save its name on AML Scenario Manager"
            + " screen$")
    public void iAssertThatICanSelectFirstDisplayedConfigurationAndISaveItsNameOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.selectFirstDisplayedConfigurationAndSaveItsName();
        assertThat(amlScenarioManagerPage.isAnyConfigurationSelected()).isTrue();
    }

    @Then("^I assert I can select configuration that is in production and save its name on + "
            + "AML Scenario Manager screen$")
    public void iAssertThatICanSelectConfigurationThatIsInProductionAndISaveItsNameOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.selectConfigurationThatIsCurrentlyInProductionAndSaveItsName();
        assertThat(amlScenarioManagerPage.isAnyConfigurationSelected()).isTrue();
    }

    @Then("^I assert that the configuration was downloaded successfully on AML Scenario Manager screen$")
    public void iAssertThatTheConfigurationWasDownloadedSuccessfullyOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        assertThat(amlScenarioManagerPage.getAlertMessage()).contains("download requested");
    }

    @When("^I upload previously downloaded configuration on AML Scenario Manager screen$")
    public void iUploadPreviouslyDownloadedConfigurationOnAmlScenarioManagerScreen() throws Exception {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.uploadPreviouslyDownloadedConfiguration();
    }

    @Then("^I assert that the configuration was uploaded successfully and I save its new name on AML Scenario "
            + "Manager screen$")
    public void iAssertThatTheConfigurationWasUploadedSuccessfullyAndISaveTtsNewNameOnAmlScenarioManagerScreen()
            throws Exception {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        assertThat(amlScenarioManagerPage.getAlertMessage()).contains(amlScenarioManagerPage
                .getDownloadedConfigurationArchiveName() + " imported as");
        amlScenarioManagerPage.saveUploadedConfigurationName();
        assertThat(amlScenarioManagerPage.isSavedConfigurationNamePresentInConfigurationsTable()).isTrue();
    }

    @Then("^I assert that uploaded configuration's status does not contain \"(.*)\"$")
    public void iAssertThatUploadedConfigurationsStatusDoesNotContain(String status) throws Exception {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        assertThat(amlScenarioManagerPage.getSavedConfigurationStatus()).doesNotContain(status);
    }

    @When("^I select latest configuration on AML Scenario Manager screen$")
    public void iSelectLatestConfigurationOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.selectLatestConfiguration();
    }

    @Then("^I assert that new configuration was created successfully and it is in edit mode on AML Scenario "
            + "Manager screen$")
    public void iAssertThatNewConfigurationWasCreatedSuccessfullyAndItIsInEditModeOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        assertThat(amlScenarioManagerPage.getAlertMessage()).contains("You are now editing this configuration");
    }

    @When("^I note down opened configuration name on AML Scenario Manager screen$")
    public void iNoteDownOpenedConfigurationNameOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.saveOpenedConfigurationName();
    }

    @Then("^I assert that created configuration is visible in configurations table on AML Scenario Manager screen$")
    public void iAssertThatCreatedConfigurationIsVisibleInConfigurationsTableOnAmlScenarioManagerScreen()
            throws Exception {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        assertThat(amlScenarioManagerPage.isSavedConfigurationNamePresentInConfigurationsTable()).isTrue();
    }

    @Then("^I assert that \"(.*)\" button is enabled on AML Scenario Manager screen$")
    public void iAssertThatButtonIsEnabledOnAmlScenarioManagerScreen(String buttonText) {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        assertThat(amlScenarioManagerPage.isButtonDisabled(buttonText)).isFalse();
    }

    @Then("^I assert that the configuration was copied successfully on AML Scenario Manager screen$")
    public void iAssertThatTheConfigurationWasCopiedSuccessfullyOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        assertThat(amlScenarioManagerPage.getAlertMessage()).isEqualTo("Configuration Copied Successfully");
    }

    @When("^I copy selected configuration on AML Scenario Manager screen$")
    public void iCopySelectedConfigurationOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.copySelectedConfiguration();
    }

    @When("^I create a new configuration on AML Scenario Manager screen$")
    public void iCreateANewConfigurationOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.createNewConfiguration();
    }

    @When("^I download selected configuration on AML Scenario Manager screen$")
    public void iDownloadSelectedConfigurationOnAmlScenarioManagerScreen() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.downloadSelectedConfiguration();
    }

    @Then("^I assert that currently displayed view equals \"(.*)\" on All Alerts screen$")
    public void iAssertThatCurrentlyDisplayedViewEqualsOnAllAlertsScreen(String viewName) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.getActualViewName()).isEqualTo("View: " + viewName);
    }

    @Then("^I assert that there is at least one alert with \"(.*)\" Detection Check displayed in Matching Alerts "
            + "section on All Alerts screen$")
    public void iAssertThatThereIsAtLeastOneAlertWithDetectionCheckDisplayedInMatchingAlertsSectionOnAllAlertsScreen(
            String check) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAnyAlertWithGivenDetectionCheckPresent(check)).isTrue();
    }

    @Then("^I assert that general data fields are visible in Watch Record Information Entry section on WLM SEPA Alert"
            + " Details screen$")
    public void iAssertThatGeneralDataFieldsAreVisibleInWatchRecordInformationEntrySectionOnWlmSepaAlertDetailsScreen(
            DataTable dataTable) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        List<String> expectedSectionElements = dataTable.asList(String.class);
        List<String> sectionElements = alertDetailsWlmSepaPage
                .getListOfWatchRecordInformationEntrySectionGeneralDataFields();
        assertThat(sectionElements).containsAllIn(expectedSectionElements);
    }

    @Then("^I assert that specific data fields are visible in Watch Record Information Entry section on WLM SEPA Alert"
            + " Details screen$")
    public void iAssertThatSpecificDataFieldsAreVisibleInWatchRecordInformationEntrySectionOnWlmSepaAlertDetailsScreen(
            DataTable dataTable) {
        List<String> sectionElementsList = dataTable.asList(String.class);
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        List<String> actualSectionElementsList = alertDetailsWlmSepaPage
                .getListOfWatchRecordInformationEntrySectionSpecificDataFields();
        assertThat(actualSectionElementsList).containsAllIn(sectionElementsList);
    }

    @Then("^I assert that bottom Key Actions section is the same as primary Key Actions section on WLM SEPA Alert "
            + "Details screen$")
    public void iAssertThatBottomKeyActionsSectionIsTheSameAsPrimaryKeyActionsSectionOnWlmSepaAlertDetailsScreen() {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.getListOfBottomKeyActions().size())
                .isEqualTo(alertDetailsWlmSepaPage.getListOfPrimaryKeyActions().size());
        List<String> primary = alertDetailsWlmSepaPage.getListOfPrimaryKeyActions();
        List<String> bottom = alertDetailsWlmSepaPage.getListOfBottomKeyActions();
        assertThat(bottom).containsAllIn(primary);
    }

    @Then("^I will remember alerts count string on All Alerts screen")
    public void iWillRememberAlertsCountStringOnAllAlertsScreen() {
        allAlertsPage.rememberedAlertsCount();
    }

    @Then("^I assert that remembered alerts count has changed on All Alerts screen")
    public void iAssertThatRememberedAlertsCountHasChangedOnAllAlertsScreen() throws Exception {
        assertThat(allAlertsPage.checkAlertsCount()).isTrue();
    }

    @Given("^There is an alert with \"(.*)\" ID in the database$")
    public void thereIsAnAlertWithIdInTheDatabase(String alertId) throws SQLException {
        assertThat(new Queries().isAlertWithGivenIdPresent(alertId)).isTrue();
    }

    @When("^I open last closed alert on Customers page")
    public void iOpenLastClosedAlertOnCustomersPage() {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.openLastOpenedAlert();
    }

    @Then("^I assert that 'About NetReveal' window is displayed and I am able to close it by clicking 'Ok'$")
    public void iAssertThatAboutNetRevealWindowIsDisplayedAndIAmAbleToCloseItByClickingOk() {
        homePage = HomePage.initHomePage();
        assertThat(homePage.getPopupWindowTitle()).isEqualTo("About NetReveal");
        homePage.clickOkButton();
        assertThat(homePage.isPopupWindowVisible()).isFalse();
    }

    @Then("^I assert that \"(.*)\" is visible in Complete SEPA Message section on WLM SEPA Alert Details screen$")
    public void iAssertThatIsVisibleInCompleteSepaMessageSectionOnWlmSepaAlertDetailsScreen(String message) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.getCompleteSwiftMessage()).contains(message);
    }

    @Then("^I assert that Outcome section contains following buttons on WLM SEPA Alert Details screen$")
    public void iAssertThatOutcomeSectionContainsFollowingButtonsOnWlmSepaAlertDetailsScreen(DataTable dataTable) {
        List<String> sectionButtonsList = dataTable.asList(String.class);
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        List<String> buttons = alertDetailsWlmSepaPage.getListOfOutcomeSectionButtons();
        assertThat(buttons).containsAllIn(sectionButtonsList);
    }

    @Then("^I assert that Outcome section contains \"(.*)\" dropdown on WLM SEPA Alert Details screen$")
    public void iAssertThatOutcomeSectionContainsDropdownOnWlmSepaAlertDetailsScreen(int numberOfElements) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.getListOfOutcomeSectionDropdowns().size()).isEqualTo(numberOfElements);
    }

    @Then("^I assert that Outcome section contains \"(.*)\" text area on WLM SEPA Alert Details screen$")
    public void iAssertThatOutcomeSectionContainsTextAreaOnWlmSepaAlertDetailsScreen(int numberOfElements) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.getListOfOutcomeSectionTextareas().size()).isEqualTo(numberOfElements);
    }

    @Then("^I assert that \"(.*)\" section is present on Alert Details screen$")
    public void iAssertThatSectionIsPresentOnAlertDetailsScreen(String sectionName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isSectionPresent(sectionName)).isTrue();
    }

    @Then("^I assert that \"(.*)\" section is maximized is by default on Alert Details screen$")
    public void iAssertThatSectionIsMaximizedByDefaultOnAlertDetailsScreen(String sectionName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isSectionMaximized(sectionName)).isTrue();
    }

    @Then("^I assert that \"(.*)\" section is minimized by default on Alert Details screen$")
    public void iAssertThatSectionIsMinimizedByDefaultOnAlertDetailsScreen(String sectionName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isSectionMaximized(sectionName)).isFalse();
    }

    @Then("^I assert that \"(.*)\" column is not visible in All Matches sections on WLM SEPA Alert Details screen$")
    public void iAssertThatColumnIsNotVisibleInAllMatchesSectionsOnWlmSepaAlertDetailsScreen(String columnName) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.isColumnPresentInAllMatchesTable(columnName)).isFalse();
    }

    @Then("^I assert that \"(.*)\" column is visible in All Matches sections on WLM SEPA Alert Details screen$")
    public void iAssertThatColumnIsVisibleInAllMatchesSectionsOnWlmSepaAlertDetailsScreen(String columnName) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.isColumnPresentInAllMatchesTable(columnName)).isTrue();
    }

    @Then("^I assert that following fields are visible in Parsed Fields section on WLM SEPA Alert Details screen:$")
    public void iAssertThatFollowingFieldsAreVisibleInParsedFieldsSectionOnWlmSepaAlertDetailsScreen(
            DataTable dataTable) {
        List<String> parsedFieldList = dataTable.asList(String.class);
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        for (String field : alertDetailsWlmSepaPage.getListOfParsedFieldKeys()) {
            assertThat(field.toLowerCase()).isIn(parsedFieldList);
        }
    }

    @When("^I send \"(.*)\" file from SVN to queue \"(.*)\"$")
    public void iSendFileFromSvnToQueue(String filename, String qName)
            throws Throwable {
        SvnClient svnClient = new SvnClient();
        new Utils().putMsgToQueue(qName, svnClient.getMessageFromFileFromSvn(filename));
    }

    @Then("^I assert that content of message with id \"(.*)\" contains \"(.*)\"$")
    public void iAssertThatContentOfMessageWithIdContains(String txnId, List<String> contentFields)
            throws SQLException {
        await().atMost(5, TimeUnit.MINUTES)
                .pollDelay(100, TimeUnit.MILLISECONDS)
                .pollInterval(1, TimeUnit.SECONDS)
                .until(() -> !Queries.getTransactionContentByTxnId(txnId).isEmpty());
        String content = Queries.getTransactionContentByTxnId(txnId);
        for (String fieldValue : contentFields) {
            assertThat(content).contains(fieldValue);
        }
    }

    @Then("^I assert that content of message that was send via \"(.*)\" queue with id \"(.*)\" contains \"(.*)\"$")
    public void iAssertThatContentOfMessageThatWasSendViaQueueWithIdContains(String queue, String txnId,
                                                                             List<String> contentFields)
            throws SQLException {
        System.out.println("Waiting for query not to be empty");
        await().atMost(5, TimeUnit.MINUTES)
                .pollDelay(100, TimeUnit.MILLISECONDS)
                .pollInterval(1, TimeUnit.SECONDS)
                .until(() -> !Queries.getTransactionContentByTxnIdAndQueue(txnId, queue).isEmpty());
        String content = Queries.getTransactionContentByTxnIdAndQueue(txnId, queue);
        SoftAssert sa = new SoftAssert();
        for (String fieldValue : contentFields) {
            sa.assertTrue(content.contains(fieldValue), String.format("Expected to find '%s'", fieldValue));
        }
        sa.assertAll();
    }

    @Given("^SEPA message with id \"(.*)\" was sent and have created an alert within \"(.*)\" seconds$")
    public void sepaMessageWithIdWasSentAndHaveCreatedAnAlertWithinSeconds(String txnId, int timeout) {
        await().atMost(timeout, TimeUnit.SECONDS)
                .pollDelay(100, TimeUnit.MILLISECONDS)
                .pollInterval(1, TimeUnit.SECONDS)
                .until(() -> Queries.hasTheTransactionGeneratedAnAlert(txnId));
    }

    @Given("^SEPA message with id \"(.*)\" was sent and have created an alert within \"(.*)\" seconds with prefix set "
            + "\"(.*)\"$")
    public void sepaMessageWithIdWasSentAndHaveCreatedAnAlertWithinSecondsWithPrefixSet(String txnId, int timeout,
                                                                                        String prefixSensitive) {
        await().atMost(timeout, TimeUnit.SECONDS)
                .pollDelay(100, TimeUnit.MILLISECONDS)
                .pollInterval(1, TimeUnit.SECONDS)
                .until(() -> Queries.hasTheTransactionGeneratedAnAlert(txnId, prefixSensitive));
    }

    @Given("^Batch SEPA message with id \"(.*)\" have created an alert$")
    public void batchSepaMessageWithIdHaveCreatedAnAlert(String txnId) throws SQLException {
        assertThat(Queries.hasTheBatchTransactionGeneratedAnAlert(txnId)).isTrue();
    }

    @Then("^I assert that SEPA message \"(.*)\" hit \"(.*)\" check on \"(.*)\" index with prefix set \"(.*)\"$")
    public void iAssertThatSepaMessageHitCheckOnIndexWithPrefixSet(String txnId, String check, String index,
                                                                   String prefixSensitive)
            throws SQLException {
        Map<String, String> expectedRow = new HashMap<>();
        expectedRow.put("CHECK_NAME", check);
        expectedRow.put("INDEX_NAME", index);
        System.out.println("expected row: " + expectedRow);
        assertThat(Queries.getChecksWithIndexesByTxnId(txnId, prefixSensitive)).contains(expectedRow);
    }

    @Then("^I assert that batch SEPA message \"(.*)\" hit \"(.*)\" check on \"(.*)\" index$")
    public void iAssertThatBatchSepaMessageHitCheckOnIndex(String msgId, String check, String index)
            throws SQLException {
        Map<String, String> expectedRow = new HashMap<>();
        expectedRow.put("CHECK_NAME", check);
        expectedRow.put("INDEX_NAME", index);
        assertThat(Queries.getChecksWithIndexesByBatchMsgAlertContent(msgId)).contains(expectedRow);
    }

    @Then("^I assert that I can not see following columns in data source fields table on Data Source Manager screen:$")
    public void iAssertThatICanNotSeeFollowingColumnsInDataSourceFieldsTableOnDataSourceManagerScreen(
            DataTable dataTable) {
        dataSourceManagerPage = DataSourceManagerPage.initDataSourceManagerPage();
        assertThat(dataSourceManagerPage.getListOfTableColumns()).doesNotContain(dataTable.asList(String.class));
    }

    @Then("^I assert that transaction in batch message named \"(.*)\" contains \"(.*)\"$")
    public void iAssertThatTransactionInBatchMessageNamedContains(String msgId, List<String> contentFields)
            throws SQLException {
        String content = Queries.getBatchContentByMsgId(msgId);
        SoftAssert sa = new SoftAssert();
        for (String fieldValue : contentFields) {
            sa.assertTrue(content.contains(fieldValue), String.format("Expected to find '%s'", fieldValue));
        }
        sa.assertAll();
    }

    @Then("^I assert that \"(.*)\" options are available on Type/Sub-Type dropdown on My Cases screen$")
    public void iAssertThatOptionsAreAvailableOnTypeSubTypeDropdownOnMyCasesScreen(List<String> expectedOptions) {
        myActiveCasesPage = MyActiveCasesPage.initMyActiveCasesPage();
        assertThat(myActiveCasesPage.getTypeSubtypeOptions()).containsExactlyElementsIn(expectedOptions);
    }

    @Then("^I assert that \"(.*)\" options are available on Type/Sub-Type dropdown on Create Case screen$")
    public void iAssertThatOptionsAreAvailableOnTypeSubTypeDropdownOnCreateCaseScreen(List<String> expectedOptions) {
        createCasePage = CreateCasePage.initCreateCasePage();
        assertThat(createCasePage.getTypeSubtypeOptions()).containsExactlyElementsIn(expectedOptions);
    }

    @Then("^I assert that \"(.*)\" options are available on Type/Sub-Type dropdown on All Alerts screen$")
    public void iAssertThatOptionsAreAvailableOnTypeSubTypeDropdownOnAllAlertsScreen(List<String> expectedOptions) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.getTypeSubtypeOptions()).containsExactlyElementsIn(expectedOptions);
    }

    @Then("^I assert that \"(.*)\" options are available on Type/Sub-Type dropdown on All Cases screen$")
    public void iAssertThatOptionsAreAvailableOnTypeSubTypeDropdownOnAllCasesScreen(List<String> expectedOptions) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.getTypeSubtypeOptions()).containsExactlyElementsIn(expectedOptions);
    }

    @When("^I open the first not locked alert from the search results list on Transaction Worklist screen$")
    public void iOpenTheFirstNotLockedAlertFromTheSearchResultsListOnTransactionWorklistScreen() {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        transactionWorklistPage.openUnlockedAlert();
    }

    @When("^I select first matched associated party on EIM Search Subjects screen$")
    public void iSelectFirstMatchedAssociatedPartyOnEimSearchSubjectsScreen() {
        eimSearchSubjectsPage = EimSearchSubjectsPage.initEimSearchSubjectsPage();
        eimSearchSubjectsPage.selectFirstMatchedAssociatedParty();
    }

    @When("^I open new browser tab$")
    public void iOpenNewBrowserTab() {
        new Utils().openNewBrowserTab();
    }

    @When("^I switch to \"(.*)\" browser tab$")
    public void iSwitchToBrowserTab(int tab) {
        new Utils().switchToTab(tab);
    }

    @When("^I check first checkbox on Lock Manager screen$")
    public void iCheckFirstCheckboxOnLockManagerScreen() {
        lockManagerPage = LockManagerPage.initLockManagerPage();
        lockManagerPage.checkFirstRow();
    }

    @When("^I provide and submit a workflow on Lock Manager screen:$")
    public void iProvideAndSubmitAWorkflowOnLockManagerScreen(DataTable dataTable) {
        lockManagerPage = LockManagerPage.initLockManagerPage();
        simpleSupport = new SimpleSupport();
        simpleSupport.setLockManager(dataTable.asMaps(String.class, String.class));
        lockManagerPage.fillWorkflowForm(simpleSupport.getLockManager());
    }

    @When("^I close browser tab$")
    public void iCloseBrowserTab() {
        new Utils().closeTab();
    }

    @Then("^I assert that I see only \"(.*)\" options in org unit dropdown on My Alerts screen$")
    public void iAssertThatISeeOnlyOptionsInOrgUnitDropdownOnMyAlertsScreen(List<String> expected) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        assertThat(myActiveAlertsPage.getOrganizationUnitDropdownOptions()).containsExactlyElementsIn(expected);
    }

    @Then("^I assert that I see only \"(.*)\" options in org unit dropdown on All Alerts screen$")
    public void iAssertThatISeeOnlyOptionsInOrgUnitDropdownOnAllAlertsScreen(List<String> expected) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.getOrganizationUnitDropdownOptions()).containsExactlyElementsIn(expected);
    }

    @Then("^I assert that I see only \"(.*)\" options in org unit dropdown on All Cases screen$")
    public void iAssertThatISeeOnlyOptionsInOrgUnitDropdownOnAllCasesScreen(List<String> expected) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.getOrganizationUnitDropdownOptions()).containsExactlyElementsIn(expected);
    }

    @Then("^I assert that I see only \"(.*)\" options in org unit dropdown on Create Case screen$")
    public void iAssertThatISeeOnlyOptionsInOrgUnitDropdownOnCreateCaseScreen(List<String> expected) {
        createCasePage = CreateCasePage.initCreateCasePage();
        assertThat(createCasePage.getOrganizationUnitDropdownOptions()).containsExactlyElementsIn(expected);
    }

    @Then("^I assert that I see only \"(.*)\" options in org unit dropdown on Customer search screen$")
    public void iAssertThatISeeOnlyOptionsInOrgUnitDropdownOnCustomerSearchScreen(List<String> expected) {
        eimSearchSubjectsPage = EimSearchSubjectsPage.initEimSearchSubjectsPage();
        assertThat(eimSearchSubjectsPage.getOrganizationUnitDropdownOptions()).containsExactlyElementsIn(expected);
    }

    @Then("^I assert that I see only \"(.*)\" options in org unit dropdown on Transaction Worklist screen$")
    public void iAssertThatISeeOnlyOptionsInOrgUnitDropdownOnTransactionWorklistScreen(List<String> expected) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        assertThat(transactionWorklistPage.getListOfElementsFromOrgUnitDropdown()).containsExactlyElementsIn(expected);
    }

    @When("^I populate compose email section with following data on EIM: Create Alert screen$")
    public void iPopulateComposeEmailSectionWithFollowingDataOnEimCreateAlertScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setEimCreateEmail(dataTable.asMaps(String.class, String.class));
        eimCreateEmailPage = EimCreateEmailPage.initEimCreateEmailPage();
        eimCreateEmailPage.fillCreateEmailForm(simpleSupport.getEimCreateEmail());
    }

    @When("^I add check on Detection Check Manager screen:$")
    public void iAddCheckOnDetectionCheckManagerScreen(DataTable dataTable) {
        dataSourceManagerPage = DataSourceManagerPage.initDataSourceManagerPage();
        dataSourceManagerPage.clickAddCheckButton();
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.setDataSourceManagerCheck(dataTable.asMaps(String.class, String.class));
        dataSourceManagerPage.addCheck(simpleSupport.getDataSourceManagerCheck());
    }

    @When("^I add data source condition on Detection Check Manager screen:$")
    public void iAddDataSourceConditionOnDetectionCheckManagerScreen(DataTable dataTable) {
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.setDataSourceManagerCheckCondition(dataTable.asMaps(String.class, String.class));
        dataSourceManagerPage = DataSourceManagerPage.initDataSourceManagerPage();
        dataSourceManagerPage.addSourceCondition(simpleSupport.getDataSourceManagerCheckCondition());
    }

    @Then("^I assert that I can see following values in detection checks dropdown on All Alerts screen:$")
    public void iAssertThatIAssertThatICanSeeFollowingValuesInDetectionChecksDropdownOnAllAlertsScreen(
            DataTable dataTable) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.getDetectionChecksDropdownOptions()).containsAllIn(dataTable.asList(String.class));
    }

    @Then("^I assert that I see at least one alert in Matching Alerts section on My Alerts screen$")
    public void iAssertThatIAssertThatISeeAtLeastOneAlertInMatchingAlertsSectionOnMyAlertsScreen() {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        assertThat(myActiveAlertsPage.isAnyAlertDisplayed()).isTrue();
    }

    @Then("^I assert that I can see following values in detection checks dropdown on My Alerts screen:$")
    public void iAssertThatIAssertThatICanSeeFollowingValuesInDetectionChecksDropdownOnMyAlertsScreen(
            DataTable dataTable) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        assertThat(myActiveAlertsPage.getChecksDropdownOptions()).containsAllIn(dataTable.asList(String.class));
    }

    @When("^I save data source check on Detection Check Manager screen$")
    public void iSaveDataSourceCheckOnDetectionCheckManagerScreen() {
        dataSourceManagerPage = DataSourceManagerPage.initDataSourceManagerPage();
        dataSourceManagerPage.save();
    }

    @When("^I search for \"(.*)\" check on Detection Check Manager screen$")
    public void iSearchForCheckOnDetectionCheckManagerScreen(String searchCondition) {
        dataSourceManagerPage = DataSourceManagerPage.initDataSourceManagerPage();
        dataSourceManagerPage.filterByCheckName(searchCondition);
    }

    @When("^I delete first matched check$")
    public void iDeleteFirstMatchedCheck() {
        dataSourceManagerPage = DataSourceManagerPage.initDataSourceManagerPage();
        dataSourceManagerPage.deleteFirstMatchedCheck();
    }

    @Then("^I assert that I see \"(.*)\" on Detection Check Manager screen$")
    public void iAssertThatISeeOnDetectionCheckManagerScreen(String expectedText) {
        dataSourceManagerPage = DataSourceManagerPage.initDataSourceManagerPage();
        assertThat(dataSourceManagerPage.isTableContainingText(expectedText)).isTrue();
    }

    @Then("^I assert that I see \"(.*)\" on AML Alert Details screen$")
    public void iAssertThatISeeOnAmlAlertDetailsScreen(String expectedText) {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        assertThat(alertDetailsAmlPage.isTableContainingText(expectedText)).isTrue();
    }

    @Then("^I assert that I see \"(.*)\" on EIM Search Subjects screen$")
    public void iAssertThatISeeOnEimSearchSubjectsScreen(String expectedText) {
        eimSearchSubjectsPage = EimSearchSubjectsPage.initEimSearchSubjectsPage();
        assertThat(eimSearchSubjectsPage.isTableContainingText(expectedText)).isTrue();
    }

    @Then("^I check that \"(.*)\" column exists in \"(.*)\" list in \"(.*)\" folder$")
    public void iCheckThatColumnExistsInListInFolder(String columnName, String listName, String folderName)
            throws InterruptedException {
        sharedListManagementPage = SharedListManagementPage.initSharedListManagementPage();
        assertThat(sharedListManagementPage.isColumnInList(columnName, listName, folderName)).isTrue();
    }

    @Then("^I assert that I can see all disclosures in matching disclosures are filled by \"(.*)\" "
            + "on Eim Search Disclosures screen$")
    public void iAssertThatICanSeeAllDisclosuresInMatchingDisclosuresAreFilledByOnEimSearchDisclosuresScreen(
            String username) throws SQLException {
        eimSearchDisclosuresPage = EimSearchDisclosuresPage.initEimSearchDisclosuresPage();
        Queries queries = new Queries();
        for (String disclosureId : eimSearchDisclosuresPage.getDisclosuresIds()) {
            assertThat(queries.isDisclosureFilledByUser(disclosureId, username)).isTrue();
        }
    }

    @Then("^I assert that I see that disclosures are in asc order by \"(.*)\" column on My Pending Disclosures$")
    public void iAssertThatISeeThatDisclosuresAreInAscOrderByColumnOnMyPendingDisclosures(String columnName) {
        eimMyDisclosuresPage = EimMyDisclosuresPage.initEimMyDisclosuresPage();
        assertThat(eimMyDisclosuresPage.isColumnAndValuesInAscOrder(columnName)).isTrue();
    }

    @Then("^I assert that I see that disclosures are in asc order by \"(.*)\" "
            + "column on My Previous Disclosures screen$")
    public void iAssertThatISeeThatDisclosuresAreInAscOrderByColumnOnMyPreviousDisclosuresScreen(String columnName) {
        eimMyDisclosuresPage = EimMyDisclosuresPage.initEimMyDisclosuresPage();
        assertThat(eimMyDisclosuresPage.isColumnAndValuesInAscOrder(columnName)).isTrue();
    }

    @Then("^I assert that I see the following values in the SAR types dropdown on Create Disclosure screen:$")
    public void iAssertThatISeeTheFollowingValuesInTheSarTypesDropdownOnCreateDisclosureScreen(DataTable dataTable) {
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        assertThat(disclosureNarrativePage.getSarTypesOptions())
                .containsExactlyElementsIn(dataTable.asList(String.class));
    }

    @When("^I select first matched customer and save its name on EIM Search Subjects screen$")
    public void iSelectFirstMatchedCustomerAndSaveItsNameOnEimSearchSubjectsScreen() {
        eimSearchSubjectsPage = EimSearchSubjectsPage.initEimSearchSubjectsPage();
        eimSearchSubjectsPage.saveFirstMatchedCustomerName();
        eimSearchSubjectsPage.selectFirstMatchedCustomer();
    }

    @Then("^I assert that following fields are present on Transaction Worklist screen:$")
    public void iAssertThatFollowingFieldsArePresentOnTransactionWorklistScreen(DataTable dataTable) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        List<String> fields = dataTable.asList(String.class);
        fields.forEach(field -> assertThat(transactionWorklistPage.getListOfFields()).contains(field));
    }

    @Then("^I assert that following columns are present on Transaction Worklist screen:$")
    public void iAssertThatFollowingColumnsArePresentOnTransactionWorklistScreen(DataTable dataTable) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        List<String> columns = dataTable.asList(String.class);
        columns.forEach(column -> assertThat(transactionWorklistPage.getListOfColumns()).contains(column));
    }

    @When("^I click on \"(.*)\" button from toolbar on Home Page screen$")
    public void iClickOnButtonFromToolbarOnHomePageScreen(String button) {
        homePage = HomePage.initHomePage();
        homePage.clickToolbarButton(button);
    }

    @When("^I click on New Task button on My Tasks Daily View screen$")
    public void iClickOnNewTaskButtonOnMyTasksDailyViewScreen() {
        myTasksDailyViewPage = MyTasksDailyViewPage.initMyTasksDailyViewPage();
        myTasksDailyViewPage.clickButton("New Task");
    }

    @When("^I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:$")
    public void iEnterDescriptionDueDateTimeAndISetReminderAndSubmitOnCreateNewTaskScreen(DataTable dataTable) {
        eimCreateNewTask = EimCreateNewTask.initEimCreateNewTask();
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateTask(dataTable.asMap(String.class, String.class));
        eimCreateNewTask.performCreateNewTaskWorkflow(simpleSupport.getCreateTask());
    }

    @Then("^I assert that amount of listed tasks is equal to \"(.*)\" on Home Page screen$")
    public void iAssertThatAmountOfListedTasksIsEqualToOnHomePageScreen(int number) {
        homePage = HomePage.initHomePage();
        assertThat(homePage.getAmountOfListedTasks()).isEqualTo(number);
    }

    @Then("^I assert that toolbar does not contain My Tasks button on Common NetReveal screen$")
    public void iAssertThatToolbarDoesNotContainMyTasksButtonOnCommonNetRevealScreen() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.isToolbarButtonPresent("My Tasks")).isFalse();
    }

    @When("^I enter \"(.*)\" in notification field and click Send button on EIM Notifications New screen$")
    public void iEnterInNotificationFieldAndClickSendButtonOnEIMNotificationsNewScreen(String text) {
        eimNotificationsNew = EimNotificationsNew.initEimNotificationsNew();
        eimNotificationsNew.enterNotificationMessage(text);
        eimNotificationsNew.clickSendButton();
    }

    @Then("^I assert that amount of listed notifications is equal to \"(.*)\" on Home Page screen$")
    public void iAssertThatAmountOfListedNotificationsIsEqualToOnHomePageScreen(int number) {
        homePage = HomePage.initHomePage();
        assertThat(homePage.getAmountOfListedNotifications()).isEqualTo(number);
    }

    @When("^I remove notifications with title \"(.*)\" if there are any on My Notifications screen$")
    public void iRemoveNotificationsWithTitleIfThereAreAnyOnMyNotificationsScreen(String text) {
        myNotificationsPage = MyNotificationsPage.initMyNotificationsPage();
        myNotificationsPage.deleteNotifications(text);
    }

    @Then("^I assert that there is notification with title \"(.*)\" on My Notifications screen$")
    public void iAssertThatThereIsNotificationWithTitleOnMyNotificationsScreen(String text) {
        myNotificationsPage = MyNotificationsPage.initMyNotificationsPage();
        assertThat(myNotificationsPage.isNotificationPresent(text)).isTrue();
    }

    @Then("^I assert that amount of listed tasks is greater than \"(.*)\" on Home Page screen$")
    public void iAssertThatAmountOfListedTasksIsGreaterThanOnHomePageScreen(int number) {
        homePage = HomePage.initHomePage();
        assertThat(homePage.getAmountOfListedTasks()).isGreaterThan(number);
    }

    @Then("^I assert that workflow action is not completed successfully on Common NetReveal screen$")
    public void iAssertThatWorkflowActionIsNotCompletedSuccessfullyOnCommonNetRevealScreen() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.getStatusOfWorkflowAction()).doesNotContainMatch("success");
    }

    @Then("^I assert that amount of listed notifications is greater than \"(.*)\" on Home Page screen$")
    public void iAssertThatAmountOfListedNotificationsIsGreaterThanOnHomePageScreen(int number) {
        homePage = HomePage.initHomePage();
        assertThat(homePage.getAmountOfListedNotifications()).isGreaterThan(number);
    }

    @When("^I click button with label New Task in All Matches section on Alert Details screen$")
    public void iClickButtonWithLabelNewTaskInAllMatchesSectionOnAlertDetailsScreen() throws InterruptedException {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        alertDetailsWlmSepaPage.clickNewTaskButton();
    }

    @Then("^I assert that button with label \"(.*)\" is not present on Common NetReveal screen$")
    public void iAssertThatButtonWithLabelIsNotPresentOnCommonNetRevealScreen(String label) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.isButtonVisible(label)).isFalse();
    }

    @When("^I open details of first task with description \"(.*)\" on My Tasks screen$")
    public void iOpenDetailsOfFirstTaskWithDescriptionOnMyTasksScreen(String description) {
        myTasksDailyViewPage = MyTasksDailyViewPage.initMyTasksDailyViewPage();
        myTasksDailyViewPage.openFirstTaskWithDescription(description);
    }

    @Then("^I assert that tasks with description \"(.*)\" are present on My Home Page screen$")
    public void iAssertThatTasksWithDescriptionArePresentOnMyHomePageScreen(String description) {
        homePage = HomePage.initHomePage();
        assertThat(homePage.getAmountOfListedTasksWithDescription(description)).isGreaterThan(0);
    }

    @When("^I set status of all listed tasks from To Do to Done on My Tasks screen$")
    public void iSetStatusOfAllListedTasksFromToDoToDoneOnMyTasksScreen() {
        myTasksDailyViewPage = MyTasksDailyViewPage.initMyTasksDailyViewPage();
        myTasksDailyViewPage.markAllTasksAsDone();
    }

    @Then("^I assert that tasks with status \"(.*)\" are not present on My Tasks screen$")
    public void iAssertThatTasksWithStatusAreNotPresentOnMyTasksScreen(String status) {
        myTasksDailyViewPage = MyTasksDailyViewPage.initMyTasksDailyViewPage();
        assertThat(myTasksDailyViewPage.getAmountOfTasksWithStatus(status)).isEqualTo(0);
    }

    @Then("^I assert that tasks with description \"(.*)\" are not present on My Home Page screen$")
    public void iAssertThatTasksWithDescriptionAreNotPresentOnMyHomePageScreen(String description) {
        homePage = HomePage.initHomePage();
        assertThat(homePage.getAmountOfListedTasksWithDescription(description)).isEqualTo(0);
    }

    @When("^I wait here for until new minute starts on Common NetReveal screen$")
    public void iWaitHereForUntilNewMinuteStartsOnCommonNetRevealScreen() throws InterruptedException {
        commonNetRevealPage.waitUntilNewMinuteStarts();
    }

    @Then("^I assert that notification with text \"(.*)\" is present on my Home Page screen$")
    public void iAssertThatNotificationWithTextIsPresentOnMyHomePageScreen(String text) {
        homePage = HomePage.initHomePage();
        assertThat(homePage.getAmountOfListedNotificationsWithDescription(text)).isGreaterThan(0);
    }

    @When("^I go to details of notification with text \"(.*)\" on my Home Page screen$")
    public void iGoToDetailsOfNotificationWithTextOnMyHomePageScreen(String text) {
        homePage = HomePage.initHomePage();
        homePage.openNotificationContainsText(text);
    }

    @Then("^I assert that status of the notification is \"(.*)\" on Notification Details screen$")
    public void iAssertThatStatusOfTheNotificationIsNotificationStatusOnNotificationDetailsScreen() {
        notificationDetailsPage = NotificationDetailsPage.initNotificationDetailsPage();
        assertThat(notificationDetailsPage.getNotificationStatus()).isEqualTo("Unread");
    }

    @When("^I click on notification with text \"(.*)\" on My Notifications screen$")
    public void iClickOnNotificationWithTextOnMyNotificationsScreen(String text) {
        myNotificationsPage = MyNotificationsPage.initMyNotificationsPage();
        myNotificationsPage.openFirstNotificationThatContainsText(text);
    }

    @Then("^I assert that status of notification with text \"(.*)\" is \"(.*)\" on Notification Details screen$")
    public void iAssertThatStatusOfNotificationWithTextIsOnNotificationDetailsScreen(String text, String status) {
        notificationDetailsPage = NotificationDetailsPage.initNotificationDetailsPage();
        assertThat(notificationDetailsPage.getStatusOfFirstNotificationWithText(text)).isEqualTo(status);
    }

    @When("^I select all notifications and click on Delete button on My Notifications screen$")
    public void iSelectAllNotificationsAndClickOnDeleteButtonOnMyNotificationsScreen() {
        myNotificationsPage = MyNotificationsPage.initMyNotificationsPage();
        myNotificationsPage.deleteAllNotifications();
    }

    @Then("^I assert that I do not see any notifications displayed on my Home Page screen$")
    public void iAssertThatIDoNotSeeAnyNotificationsDisplayedOnMyHomePageScreen() {
        homePage = HomePage.initHomePage();
        assertThat(homePage.isNoRowsFoundMessagePresent()).isTrue();
    }

    @When("^I check all deleted notifications and click on button with label \"(.*)\" on Deleted Notifications screen$")
    public void iCheckAllDeletedNotificationsAndClickOnButtonWithLabelOnDeletedNotificationsScreen(String label) {
        deletedNotificationsPage = DeletedNotificationsPage.initDeletedNotificationsPage();
        deletedNotificationsPage.selectAllDeletedNotificationsAndClickOnButtonWithLabel(label);
    }

    @Then("^I assert that I can see at least one notification on my Home Page screen$")
    public void iAssertThatICanSeeAtLeastOneNotificationOnMyHomePageScreen() {
        homePage = HomePage.initHomePage();
        assertThat(homePage.getAmountOfListedNotifications()).isAtLeast(1);
    }

    @Then("^I assert that task with description \"(.*)\" is present on My Tasks screen$")
    public void iAssertThatTaskWithDescriptionIsPresentOnMyTasksScreen(String description) {
        myTasksDailyViewPage = MyTasksDailyViewPage.initMyTasksDailyViewPage();
        myTasksDailyViewPage.isTaskWithDescriptionPresent(description);
    }

    @When("^I save alert ID on Alert Details WLM SEPA screen$")
    public void iSaveAlertIdOnAlertDetailsWlmSepaScreen() {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        alertDetailsWlmSepaPage.saveAlertsId();
    }

    @Then("^I assert that column Alert Identifier contains saved alert ID on Task Details screen$")
    public void iAssertThatColumnAlertIdentifierContainsSavedAlertIdOnTaskDetailsScreen() throws Exception {
        taskDetailsPage = TaskDetailsPage.initTaskDetailsPage();
        assertThat(taskDetailsPage.getLinkedAlerts()).contains(ScenarioDataContainer.getInstance().getValue(alertId));
    }

    @Then("^I assert that column Alert Identifier contains at least one linked alert on Tasks Details screen$")
    public void iAssertThatColumnAlertIdentifierContainsAtLeastOneLinkedAlertOnTasksDetailsScreen() {
        taskDetailsPage = TaskDetailsPage.initTaskDetailsPage();
        assertThat(taskDetailsPage.getLinkedAlerts().size()).isAtLeast(1);
    }

    @When("^I open details of first task with description \"([^\"]*)\" on My Home Page screen$")
    public void iOpenDetailsOfFirstTaskWithDescriptionOnMyHomePageScreen(String description) {
        homePage = HomePage.initHomePage();
        homePage.openFirstTaskWithDescription(description);
    }

    @When("^I save first alert ID on All Alerts screen$")
    public void iSaveFirstAlertIdOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.saveFirstAlertIdFromMatchingAlertsTable();
    }

    @When("^I open first alert from search results list on All Alerts screen$")
    public void iOpenFirstAlertFromSearchResultsListOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickOnTheFirstVisibleAlertIdentifierInMatchingAlertsSection();
    }

    @Then("^I assert that notification with text \"(.*)\" is not present on my Home Page screen$")
    public void iAssertThatNotificationWithTextIsNotPresentOnMyHomePageScreen(String text) {
        homePage = HomePage.initHomePage();
        assertThat(homePage.getAmountOfListedNotificationsWithDescription(text)).isEqualTo(0);
    }

    @Then("^I assert that column Alert Identifier contains at least one linked alert on Notification Details screen$")
    public void iAssertThatColumnAlertIdentifierContainsAtLeastOneLinkedAlertOnNotificationDetailsScreen() {
        notificationDetailsPage = NotificationDetailsPage.initNotificationDetailsPage();
        assertThat(notificationDetailsPage.getLinkedAlerts().size()).isAtLeast(1);
    }

    @Then("^I assert that column Alert Identifier contains saved alert ID on Notification Details screen$")
    public void iAssertThatColumnAlertIdentifierContainsSavedAlertIDOnNotificationDetailsScreen() throws Exception {
        notificationDetailsPage = NotificationDetailsPage.initNotificationDetailsPage();
        assertThat(notificationDetailsPage.getLinkedAlerts())
                .contains(ScenarioDataContainer.getInstance().getValue(alertId));
    }

    @When("^I perform the \"(.*)\" key action on the WLM SEPA RT Alert Details screen$")
    public void iPerformTheKeyActionOnTheWlmSepaRtAlertDetailsScreen(String actionName) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        alertDetailsWlmSepaPage.selectKeyActionButton(actionName);
    }

    @Then("^I assert that the alert workflow status is \"(.*)\" on the WLM SEPA RT Alert Details screen$")
    public void iAssertThatTheAlertWorkflowStatusIsOnTheWlmSepaRtAlertDetailsScreen(String status) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.getKeyActionsSectionHeader()).contains(status);
    }

    @When("^I add a comment and save changes on the EIM Action Comment screen$")
    public void iAddACommentAndSaveChangesOnTheEimActionCommentScreen() {
        eimActionCommentPage = EimActionCommentPage.initEimActionCommentPage();
        eimActionCommentPage.addCommentAndSave("AutoTest");
    }

    @When("^I add a comment and select the Stay on this alert option on the EIM Action Comment screen$")
    public void iAddACommentAndSelectTheStayOnThisAlertOptionOnTheEimActionCommentScreen() {
        eimActionCommentPage = EimActionCommentPage.initEimActionCommentPage();
        eimActionCommentPage.addCommentAndStayOnAlert("AutoTest");
    }

    @When("^I add a comment and select the Don't Send Email option on the EIM Action Comment screen$")
    public void iAddACommentAndSelectTheDontSendEmailOptionOnTheEimActionCommentScreen() {
        eimActionCommentPage = EimActionCommentPage.initEimActionCommentPage();
        eimActionCommentPage.addCommentAndDontSendEmail("AutoTest");
    }

    @When("^I add a comment and select the Stay on this alert and Don't Send Email options on the EIM Action Comment"
            + " screen$")
    public void iAddACommentAndSelectTheStayOnThisAlertAndDontSendEmailOptionsOnTheEimActionCommentScreen() {
        eimActionCommentPage = EimActionCommentPage.initEimActionCommentPage();
        eimActionCommentPage.stayOnAlertAndDontSendEmail();
    }

    @When("^I confirm the review if the alert is in the Review Requested status"
            + " on the WLM SEPA RT Alert Details screen$")
    public void iConfirmTheReviewIfTheAlertIsInTheReviewRequestedStatusOnTheWlmSepaRtAlertDetailsScreen() {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        if (alertDetailsWlmSepaPage.getKeyActionsSectionHeader().contains("Review Requested")) {
            alertDetailsWlmSepaPage.confirmReviewForAllMatches();
        }
    }

    @Then("^I assert that the \"(.*)\" action button is not available in the Key Actions section"
            + " on the WLM SEPA RT Alert Details screen$")
    public void iAssertThatTheActionButtonIsNotAvailableInTheKeyActionsSectionOnTheWlmSepaRtAlertDetailsScreen(
            String actionButton) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.isKeyActionButtonDisplayed(actionButton)).isFalse();
    }

    @Then("^I assert that I can't see following values in data source dropdown on All Alerts screen:$")
    public void iAssertThatIAssertThatICantSeeFollowingValuesInDataSourceDropdownOnAllAlertsScreen(
            DataTable dataTable) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.getDataSourceDropdownOptions()).doesNotContain(dataTable.asList(String.class));
    }

    @Then("^I assert that I see an error or warning message$")
    public void iAssertThatISeeAnErrorOrWarningMessage() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.isWarningOrErrorMsgDisplayed()).isTrue();
    }

    @When("^I add \"(.*)\" and click Save on EIM Action Comment screen$")
    public void iAddAndClickSaveOnEimActionCommentScreen(String comment) {
        eimActionCommentPage = EimActionCommentPage.initEimActionCommentPage();
        eimActionCommentPage.addCommentAndSave(comment);
    }

    @When("^I select \"(.*)\" action and click Save on EIM Action Comment screen$")
    public void iSelectActionAndClickSaveOnEimActionCommentScreen(String labelName) {
        eimActionCommentPage = EimActionCommentPage.initEimActionCommentPage();
        eimActionCommentPage.selectActionOnSave(labelName);
        eimActionCommentPage.clickSaveButton();
    }

    @When("^I insert \"(.*)\" into comment box on Add Payment to CPL screen$")
    public void iInsertIntoCommentBoxOnAddPaymentToCplScreen(String comment) {
        addPaymentToCplPage = AddPaymentToCplPage.initAddPaymentToCplPage();
        addPaymentToCplPage.addRequestComment(comment);
    }

    @When("^I click on \"(.*)\" button on Add Payment to CPL screen$")
    public void iClickOnButtonOnAddPaymentToCplScreen(String button) {
        addPaymentToCplPage = AddPaymentToCplPage.initAddPaymentToCplPage();
        addPaymentToCplPage.clickButton(button);
    }

    @When("^I search for requests with \"(.*)\" status on CPL Requests screen$")
    public void iSearchForRequestsWithStatusOnCplRequestsScreen(String status) {
        cplRequestsPage = CplRequestsPage.initCplRequestsPage();
        cplRequestsPage.searchCplRequestsByStatus(status);
    }

    @Then("^I assert that I see at least one request in Selected Requests table on CPL Requests screen$")
    public void iAssertThatISeeAtLeastOneRequestInSelectedRequestsTableOnCplRequestsScreen() {
        cplRequestsPage = CplRequestsPage.initCplRequestsPage();
        assertThat(cplRequestsPage.isAtLeastOneRequestVisible()).isTrue();
    }

    @When("^I filter results by \"(.*)\" column with \"(.*)\" value$")
    public void iFilterResultsByColumnWithValueOnCplRequestsScreen(String columnName, String filterValue) {
        Utils utils = new Utils();
        utils.filterResultsByColumnAndValue(columnName, filterValue);
    }

    @When("^I filter results by Check Reason column with \"(.*)\" value$")
    public void iFilterResultsByCheckReasonColumnWithValue(String filterValue) {
        Utils utils = new Utils();
        utils.filterResultsByCheckReasonColumnWithValue(filterValue);
    }

    @When("^I perform \"(.*)\" action on CPL Requests screen$")
    public void iPerformActionOnCplRequestsScreen(String actionButton) {
        cplRequestsPage = CplRequestsPage.initCplRequestsPage();
        cplRequestsPage.perfomKeyAction(actionButton);
    }

    @When("^I select \"(.*)\" from Reason dropdown on EIM Action Comment screen$")
    public void iSelectFromReasonDropdownOnEimActionCommentScreen(String reason) {
        eimActionCommentPage = EimActionCommentPage.initEimActionCommentPage();
        eimActionCommentPage.selectReason(reason);
    }

    @When("^I add \"(.*)\" comment and click save button on EIM Action Comment screen$")
    public void iAddCommentAndClickSaveButtonOnEimActionCommentScreen(String comment) {
        eimActionCommentPage = EimActionCommentPage.initEimActionCommentPage();
        eimActionCommentPage.addCommentAndSave(comment);
    }

    @When("^I filter requests by already stored ID on CPL Requests screen$")
    public void iFilterRequestsByAlreadyStoredIdOnCplRequestsScreen() throws Exception {
        cplRequestsPage = CplRequestsPage.initCplRequestsPage();
        Utils utils = new Utils();
        utils.filterResultsByColumnAndValue("Request ID",
                cplRequestsPage.scenarioDataContainer.getValue(requestId));
    }

    @Then("^I assert that request in the \"(.*)\" row has \"(.*)\" in \"(.*)\" column on CPL Requests screen$")
    public void iAssertThatRequestInTheRowHasInColumnOnCplRequestsScreen(int rowNumber, String columnValue,
                                                                         String columnName) {
        cplRequestsPage = CplRequestsPage.initCplRequestsPage();
        assertThat(cplRequestsPage.getValueFromColumn(rowNumber, columnName)).isEqualTo(columnValue);
    }

    @Then("^I assert that the following values are present in the Status dropdown on CPL Requests screen:$")
    public void iAssertThatTheFollowingValuesArePresentInTheStatusDropdownOnCplRequestsScreen(DataTable dataTable) {
        List<String> statusList = dataTable.asList(String.class);
        cplRequestsPage = CplRequestsPage.initCplRequestsPage();
        assertThat(cplRequestsPage.getNumberOfElementsFromStatusDropdown()).isEqualTo(statusList.size());
        for (String status : statusList) {
            cplRequestsPage.chooseElementFromStatusDropdown(status);
        }
    }

    @Then("^I assert that following columns are visible in the results table on CPL Requests screen:$")
    public void iAssertThatFollowingColumnsAreVisibleInTheResultsTableOnCplRequestsScreen(DataTable dataTable) {
        List<String> columnList = dataTable.asList(String.class);
        cplRequestsPage = CplRequestsPage.initCplRequestsPage();
        List<String> actualColumnList = cplRequestsPage.getListOfSelectedRequestsTableColumns();
        assertThat(actualColumnList.size()).isEqualTo(columnList.size());
        assertThat(actualColumnList).containsAllIn(columnList);
    }

    @When("^I open request in the \"(.*)\" row on by clicking on its ID on CPL Requests screen$")
    public void iOpenRequestInTheRowOnByClickingOnItsIdOnCplRequestsScreen(int rowNumber) {
        cplRequestsPage = CplRequestsPage.initCplRequestsPage();
        cplRequestsPage.openRequestInRow(rowNumber);
    }

    @When("^I perform \"(.*)\" key action on Cancelled Payment List Entry screen$")
    public void iPerformKeyActionOnCancelledPaymentListEntryScreen(String actionButton) {
        cancelledPaymentListEntryPage = CancelledPaymentListEntryPage.initCancelledPaymentListEntryPage();
        cancelledPaymentListEntryPage.perfomAction(actionButton);
    }

    @When("^I select Request Adding to CPL action and Click Save on EIM Action Comment screen$")
    public void iSelectRequestAddingToCplActionAndClickSaveOnEimActionCommentScreen() {
        eimActionCommentPage = EimActionCommentPage.initEimActionCommentPage();
        eimActionCommentPage.selectRequestAddingToCpl();
        eimActionCommentPage.addCommentAndSave("AutoTest");
    }

    @When("^I add \"(.*)\" and click Save and submit on CPL Comment screen$")
    public void iAddAndClickSaveAndSubmitOnCplCommentScreen(String comment) {
        cplCommentPage = CplCommentPage.initCplCommentPage();
        cplCommentPage.addComment(comment);
        cplCommentPage.clickSaveButton();
    }

    @When("^I click \"(.*)\" button on CPL Comment screen$")
    public void iClickButtonOnCplCommentScreen(String buttonName) {
        cplCommentPage = CplCommentPage.initCplCommentPage();
        cplCommentPage.clickButton(buttonName);
    }

    @When("^I assert that comment \"(.*)\" from a requestor is present on Cancelled Payment List Entry screen$")
    public void iAssertThatCommentFromARequestorIsPresentOnCancelledPaymentListEntryScreen(String comment) {
        cancelledPaymentListEntryPage = CancelledPaymentListEntryPage.initCancelledPaymentListEntryPage();
        assertThat(cancelledPaymentListEntryPage.getComment()).isEqualTo(comment);
    }

    @Then("^I assert that \"(.*)\" section is not present on Alert Details screen$")
    public void iAssertThatSectionIsNotPresentOnAlertDetailsScreen(String sectionName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isSectionPresent(sectionName)).isFalse();
    }

    @When("^I note Complete SWIFT Message on Alert Details screen$")
    public void iNoteCompleteSwiftMessageOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.saveCompleteSwiftMessage();
    }

    @When("^I insert request message from SVN \"(.*)\" file into message box on Add Payment to CPL screen$")
    public void iInsertRequestMessageFromSvnFileIntoMessageBoxOnAddPaymentToCplScreen(String filename) {
        addPaymentToCplPage = AddPaymentToCplPage.initAddPaymentToCplPage();
        addPaymentToCplPage.addRequestMessageFromSvnFile(filename);
    }

    @Then("^I assert that created alert with \"(.*)\" message ID is not visible in the database$")
    public void iAssertThatCreatedAlertWithMessageIdIsNotVisibleInTheDatabase(String messageId) throws SQLException {
        assertThat(new Queries().getNumberOfAlertsWithGivenMessageIdFromAlertHeaderTable(messageId))
                .isEqualTo(0);
    }

    @When("^I note ID of the request in the \"(.*)\" row on CPL Requests screen$")
    public void iNoteIdOfTheRequestInTheRowOnCplRequestsScreen(int rowNumber) {
        cplRequestsPage = CplRequestsPage.initCplRequestsPage();
        cplRequestsPage.saveRequestsIdInRow(rowNumber);
    }

    @Then("^I assert that Originally blocked payment section contains \"(.*)\" comment on WLM SEPA Alert Details "
            + "screen$")
    public void iAssertThatOriginallyBlockedPaymentSectionContainsCommentOnWlmSepaAlertDetailsScreen(String comment) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.getOriginallyBlockedPaymentComment()).isEqualTo(comment);
    }

    @Then("^I assert that Originally blocked payment section contains parsed message on WLM SEPA Alert Details screen$")
    public void iAssertThatOriginallyBlockedPaymentSectionContainsParsedMessageOnWlmSepaAlertDetailsScreen(
            DataTable dataTable) {
        String parsedMessage = dataTable.toString().replaceAll("|", "");
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.getOriginallyBlockedPaymentMessage()).containsMatch(parsedMessage);
    }

    @Then("^I assert that original message is correctly mapped on Cancelled Payment List Entry screen$")
    public void iAssertThatOriginalMessageIsCorrectlyMappedOnCancelledPaymentListEntryScreen(DataTable dataTable) {
        Map<String, String> expected = dataTable.asMap(String.class, String.class);
        cancelledPaymentListEntryPage = CancelledPaymentListEntryPage.initCancelledPaymentListEntryPage();
        Map<String, String> actual = cancelledPaymentListEntryPage
                .getCancelledPaymentListEntryInfoMappedMessageWithoutAtIdAndValidToDate();
        assertThat(actual).containsExactlyEntriesIn(expected);
    }

    @Then("^I assert that original message contains expected entries on Cancelled Payment List Entry screen$")
    public void iAssertThatOriginalMessageContainsExpectedEntriesOnCancelledPaymentListEntryScreen(
            DataTable dataTable) {
        Map<String, String> expected = dataTable.asMap(String.class, String.class);
        cancelledPaymentListEntryPage = CancelledPaymentListEntryPage.initCancelledPaymentListEntryPage();
        Map<String, String> actual = cancelledPaymentListEntryPage
                .getCancelledPaymentListEntryInfoMappedMessageWithoutAtIdAndValidToDate();
        for (Map.Entry<String, String> entry : expected.entrySet()) {
            assertThat(actual).containsEntry(entry.getKey(), entry.getValue());
        }
    }

    @Then("^I assert that 'AT_ID' value equals already stored ID on Cancelled Payment List Entry screen$")
    public void iAssertThatAtIdValueEqualsAlreadyStoredIdOnCancelledPaymentListEntryScreen()
            throws Exception {
        cancelledPaymentListEntryPage = CancelledPaymentListEntryPage.initCancelledPaymentListEntryPage();
        assertThat(cancelledPaymentListEntryPage.getValueFromFieldFromCplEntryInfoSection("AT_ID"))
                .isEqualTo(cancelledPaymentListEntryPage.scenarioDataContainer.getValue(requestId));
    }

    @Then("^I assert that I can't see following values in data source dropdown on My Alerts screen:$")
    public void iAssertThatICantSeeFollowingValuesInDataSourceDropdownOnMyAlertsScreen(DataTable dataTable)
            throws InterruptedException {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        assertThat(myActiveAlertsPage.getDataSourceDropdownOptions()).doesNotContain(dataTable.asList(String.class));
    }

    @When("^I open list \"(.*)\" on Standard List Manager screen$")
    public void iOpenListOnStandardListManagerScreen(String listName) {
        standardListsPage = StandardListsPage.initStandardListsPage();
        standardListsPage.openListByName(listName);
    }

    @When("^I rebuild all indexes on Standard Lists Manager screen$")
    public void iRebuildAllIndexesOnStandardListsManagerScreen() {
        standardListsPage = StandardListsPage.initStandardListsPage();
        standardListsPage.rebuildAllIndexes();
    }

    @When("^I change Data Source to \"(.*)\" on Single Lookup screen$")
    public void iChangeDataSourceToOnSingleLookupScreen(String dataSource) {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        singleLookupPage.changeDataSourceTo(dataSource);
    }


    @When("^I change Processing Group to \"(.*)\" on Single Lookup screen$")
    public void iChangeProcessingGroupToOnSingleLookupScreen(String processingGroup) {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        singleLookupPage.changeProcessingGroupTo(processingGroup);
    }

    @When("^I provide following values to Datasource fields section on Single Lookup screen$")
    public void iProvideFollowingValuesToDatasourceFieldsSectionOnSingleLookupScreen(DataTable dataTable) {
        Map<String, String> dataSourceFields = dataTable.asMap(String.class, String.class);
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        dataSourceFields.forEach((k, v) -> singleLookupPage.insertValuesIntoDataSourceFields(k, v));
    }

    @When("^I process values without storing alerts on Single Lookup screen$")
    public void iProcessValuesWithoutStoringAlertsOnSingleLookupScreen() {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        singleLookupPage.selectNotToStoreAlertsAndPerform();
    }

    @When("^I process values with storing alerts on Single Lookup screen$")
    public void iProcessValuesWithStoringAlertsOnSingleLookupScreen() {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        singleLookupPage.selectToStoreAlertsAndPerform();
    }

    @Then("^I assert that alerts from following Units are available only in 'L3' statuses in the database$")
    public void iAssertThatAlertsFromFollowingUnitsAreAvailableOnlyInL3StatusesInTheDatabase(DataTable dataTable) {
        Queries queries = new Queries();
        List<String> units = dataTable.asList(String.class);
        for (String unit : units) {
            assertThat(queries.getNumberOfAlertsWithGivenUnitWithoutL3Status(unit)).isEqualTo(0);
        }
    }

    @When("^I store ID of the \"(.*)\" st/nd/rd/th created alert on Single Lookup screen$")
    public void iStoreIdOfTheStNdRdThCreatedAlertOnSingleLookupScreen(int rowNum) {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        singleLookupPage.storeIdOfCreatedAlertByListOrder(rowNum);
    }

    @Then("^I assert that at least one alert was created on Single Lookup screen$")
    public void iAssertThatAtLeastOneAlertWasCreatedOnSingleLookupScreen() {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        assertThat(singleLookupPage.getNumberOfCreatedAlerts()).isGreaterThan(0);
    }

    @Then("^I assert that alert with already stored ID is in status \"(.*)\" in the database$")
    public void iAssertThatAlertWithAlreadyStoredIdIsInStatusInTheDatabase(String status) throws Exception {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        await()
                .atMost(90, TimeUnit.SECONDS)
                .pollDelay(1, TimeUnit.SECONDS)
                .pollInterval(5, TimeUnit.SECONDS)
                .until(() -> Queries.isAlertWithGivenIdAndStatusPresent(singleLookupPage.scenarioDataContainer
                        .getValue(alertId), status));
        assertThat(Queries.isAlertWithGivenIdAndStatusPresent(singleLookupPage.scenarioDataContainer
                .getValue(alertId), status)).isTrue();
    }

    @When("^I filter the search results by stored alert ID on All Alerts screen$")
    public void iFilterTheSearchResultsByStoredAlertIdOnAllAlertsScreen() throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        Utils utils = new Utils();
        utils.filterResultsByColumnAndValue("Alert Identifier",
                allAlertsPage.scenarioDataContainer.getValue(alertId));
    }

    @When("^I open alert in the \"(.*)\" row on by clicking on its ID on All Alerts screen$")
    public void iOpenAlertInTheRowOnByClickingOnItsIdOnAllAlertsScreen(int rowNumber) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.openAlertInRow(rowNumber);
    }

    @Then("^I assert that match outcomes are empty on WLM SEPA Alert Details screen$")
    public void iAssertThatMatchOutcomesAreEmptyOnWlmSepaAlertDetailsScreen() {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.getListOfOutcomes()).isEmpty();
    }

    @Then("^I assert that audit log contains entry with following data on WLM SEPA Alert Details Screen$")
    public void iAssertThatAuditLogContainsEntryWithFollowingDataOnWlmSepaAlertDetailsScreen(DataTable dataTable) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(alertDetailsWlmSepaPage.getCommonRowsInAuditLogTable(expected)).containsAllIn(expected);
    }

    @Then("^I assert that I see following highlighted matches in parsed fields section "
            + "on Alert Details SEPA screen:$")
    public void iAssertThatISeeFollowingHighlightedMatchesInParsedFieldsSectionOnAlertDetailsSepaScreen(
            DataTable dataTable) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        Map<String, String> actualHighlightedMatches = alertDetailsWlmSepaPage.getHighlightedParsedFieldsAsMap();
        Map<String, String> expectedFieldsAsMap = Arrays.stream(dataTable.asList(String.class).get(0)
                        .split(",(?=\\w+=)"))
                .map(s -> s.split("=", 2))
                .collect(Collectors.toMap(s -> s[0], s -> s[1]));
        SoftAssert sa = new SoftAssert();
        for (String key : expectedFieldsAsMap.keySet()) {
            sa.assertEquals(actualHighlightedMatches.get(key), expectedFieldsAsMap.get(key),
                    String.format("Comparing key: [%s] ", key));
        }
        sa.assertAll();
    }

    @When("^I open \"(.*)\" tab on Alert Details screen$")
    public void iOpenTabOnAlertDetailsScreen(String tabName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.openTab(tabName);
    }

    @Then("^I assert that I see following highlighted matches in all matches section on Alert Details SEPA RT screen:$")
    public void iAssertThatISeeFollowingHighlightedMatchesInAllMatchesSectionOnAlertDetailsSepaRtScreen(
            DataTable dataTable) throws InterruptedException {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(dataTable.asList(String.class).get(0).split(",")).asList()
                .containsExactlyElementsIn(alertDetailsWlmSepaPage.getHighlightedAllMatches());
    }

    @Then("^I assert that I see following highlighted matches in complete SWIFT message section"
            + " on Alert Details SEPA RT screen$")
    public void iAssertThatISeeFollowingHighlightedMatchesInCompleteSwiftMessageSectionOnAlertDetailsSepaRtScreen(
            DataTable dataTable) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.getHighlightedTextInCompleteSwiftMessage())
                .containsExactlyElementsIn(dataTable.asList(String.class).get(0).split(","));
    }

    @When("^I open the \"(.*)\" tab on the WLM SEPA RT Alert Details screen$")
    public void iOpenTheTabOnTheWlmSepaRtAlertDetailsScreen(String tabName) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        alertDetailsWlmSepaPage.openTab(tabName);
    }

    @When("^I open the \"(.*)\" tab on the Alert Details screen$")
    public void iOpenTheTabOnTheAlertDetailsScreen(String tabName) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        alertDetailsWlmSepaPage.openTab(tabName);
    }

    @Then("^I assert that the latest entry in the Audit Log contains the following data"
            + " on the WLM SEPA RT Alert Details screen:$")
    public void iAssertThatTheLatestEntryInTheAuditLogContainsTheFollowingDataOnTheWlmSepaRtAlertDetailsScreen(
            DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        if (list.get(0).get("Action").isEmpty() || list.get(0).get("Action").equals(" ")) {
            assertThat((alertDetailsWlmSepaPage.getActionValueFromLatestAuditLogEntry().isEmpty()));
        } else {
            assertThat(list.get(0).get("Action").replace(" ", "")).isEqualTo(alertDetailsWlmSepaPage
                    .getActionValueFromLatestAuditLogEntry());
        }
        assertThat(list.get(0).get("From Status")).isEqualTo(alertDetailsWlmSepaPage
                .getFromStatusValueFromLatestAuditLogEntry());
        assertThat(list.get(0).get("To Status")).isEqualTo(alertDetailsWlmSepaPage
                .getToStatusValueFromLatestAuditLogEntry());
        assertThat(list.get(0).get("Reason")).isEqualTo(alertDetailsWlmSepaPage
                .getReasonValueFromLatestAuditLogEntry());
    }

    @Then("^I assert that the \"(.*)\" warning is displayed on the WLM SEPA RT Alert Details screen$")
    public void iAssertThatTheWarningIsDisplayedOnTheWlmSepaRtAlertDetailsScreen(String warning) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.getWarningText()).contains(warning);
    }

    @When("^I provide an outcome: \"(.*)\" and a comment: \"(.*)\" for the first match"
            + " with a given Watchlist Entry ID: \"(.*)\" on the WLM SEPA RT Alert Details screen$")
    public void iProvideAnOutcomeAndACommentForTheFirstMatchWithAGivenWatchlistEntryIdOnTheWlmSepaRtAlertDetailsScreen(
            String outcome, String comment, int id) throws InterruptedException {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        alertDetailsWlmSepaPage.maximizeSection("All Matches");
        alertDetailsWlmSepaPage.pickFirstMatchWithGivenWatchlistEntryId(id);
        alertDetailsWlmSepaPage.setOutcome(outcome, comment);
    }

    @When("^I confirm the review for the first match in the All Matches table on the WLM SEPA RT Alert Details screen$")
    public void iConfirmTheReviewForTheFirstMatchInTheAllMatchesTableOnTheWlmSepaRtAlertDetailsScreen() {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        alertDetailsWlmSepaPage.confirmReviewForFirstMatch();
    }

    @Then("^I assert that the following groups are not present in the Groups table on Group screen:$")
    public void iAssertThatTheFollowingGroupsAreNotPresentInTheGroupsTableOnGroupScreen(DataTable dataTable) {
        List<String> notExpectedGroups = dataTable.asList(String.class);
        groupsPage = GroupsPage.initGroupsPage();
        List<String> actualGroups = groupsPage.getListOfNamesOfAvailableGroups();
        assertThat(actualGroups).containsNoneIn(notExpectedGroups);
    }

    @Then("^I assert that the following groups are present in the Groups table on Group screen:$")
    public void iAssertThatTheFollowingGroupsArePresentInTheGroupsTableOnGroupScreen(DataTable dataTable) {
        List<String> expectedGroups = dataTable.asList(String.class);
        groupsPage = GroupsPage.initGroupsPage();
        List<String> actualGroups = groupsPage.getListOfNamesOfAvailableGroups();
        assertThat(actualGroups).containsAllIn(expectedGroups);
    }

    @Then("^I assert that the following roles are not present in the Roles table on Roles screen:$")
    public void iAssertThatTheFollowingRolesAreNotPresentInTheRolesTableOnRolesScreen(DataTable dataTable) {
        List<String> notExpectedRoles = dataTable.asList(String.class);
        rolesPage = RolesPage.initRolesPage();
        List<String> actualRoles = rolesPage.getListOfNamesOfAvailableRoles();
        assertThat(actualRoles).containsNoneIn(notExpectedRoles);
    }

    @Then("^I assert that the following roles are present in the Roles table on Roles screen:$")
    public void iAssertThatTheFollowingRolesArePresentInTheRolesTableOnRolesScreen(DataTable dataTable) {
        List<String> expectedRoles = dataTable.asList(String.class);
        rolesPage = RolesPage.initRolesPage();
        List<String> actualRoles = rolesPage.getListOfNamesOfAvailableRoles();
        assertThat(actualRoles).containsAllIn(expectedRoles);
    }

    @Then("^I assert that the following roles are present and enabled in the Roles table on Roles screen:$")
    public void iAssertThatTheFollowingRolesArePresentAndEnabledInTheRolesTableOnRolesScreen(DataTable dataTable) {
        List<String> expectedRoles = dataTable.asList(String.class);
        rolesPage = RolesPage.initRolesPage();
        List<String> actualRoles = rolesPage.getListOfNamesOfAvailableRoles();
        assertThat(actualRoles).containsAllIn(expectedRoles);
        expectedRoles.forEach(role -> assertThat(rolesPage.isRoleEnabled(role)).isTrue());
    }

    @Then("^I assert that the following roles are present and disabled in the Roles table on Roles screen:$")
    public void iAssertThatTheFollowingRolesArePresentAndDisabledInTheRolesTableOnRolesScreen(DataTable dataTable) {
        List<String> expectedRoles = dataTable.asList(String.class);
        rolesPage = RolesPage.initRolesPage();
        List<String> actualRoles = rolesPage.getListOfNamesOfAvailableRoles();
        assertThat(actualRoles).containsAllIn(expectedRoles);
        expectedRoles.forEach(role -> assertThat(rolesPage.isRoleDisabled(role)).isTrue());
    }

    @Given("^Transaction with transaction id \"(.*)\" was successfully processed$")
    public void transactionWithTransactionIdWasSuccessfullyProcessed(String msgId) throws SQLException {
        assertThat(Queries.getBatchContentByMsgId(msgId)).isNotEmpty();
    }

    @When("^I set Outcome to \"(.*)\" with comment \"(.*)\" and click Save button on Alert Details WLM SEPA screen$")
    public void iSetOutcomeToWithCommentAndClickSaveButtonOnAlertDetailsWlmSepaScreen(String option, String text) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        alertDetailsWlmSepaPage.setOutcome(option);
        alertDetailsWlmSepaPage.fillCommentField(text);
        alertDetailsWlmSepaPage.clickSaveButtonInOutcomeSection();
    }

    @When("^I fill fields in Compose Mail section on Request Transaction Info wizard screen$")
    public void iFillFieldsInComposeMailSectionOnRequestTransactionInfoWizardScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setEimCreateEmail(dataTable.asMaps(String.class, String.class));
        requestTransactionInfoWizardPage = RequestTransactionInfoWizardPage.initRequestTransactionInfoWizardPage();
        requestTransactionInfoWizardPage.fillCreateEmailForm(simpleSupport.getEimCreateEmail());
    }

    @When("^I set Include Match Information to \"(.*)\" on Request Transaction Info wizard screen$")
    public void iSetIncludeMatchInformationToOnRequestTransactionInfoWizardScreen(String option) {
        requestTransactionInfoWizardPage = RequestTransactionInfoWizardPage.initRequestTransactionInfoWizardPage();
        requestTransactionInfoWizardPage.setIncludeMatchInformation(option);
    }

    @When("^I check and save status for saved alert ID in database$")
    public void iCheckAndSaveStatusForSavedAlertIdOnDatabase() throws Exception {
        Queries queries = new Queries();
        ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
        scenarioDataContainer.putValue(
                alertStatus, queries.getAlertsStatusByAlertIdentifier(scenarioDataContainer.getValue(alertId)));
    }

    @Then("^I assert that saved alert status is unchanged in database$")
    public void iAssertThatSavedAlertStatusIsUnchangedInDatabase() throws Exception {
        Queries queries = new Queries();
        ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
        assertThat(scenarioDataContainer.getValue(alertStatus))
                .isEqualTo(queries.getAlertsStatusByAlertIdentifier(scenarioDataContainer.getValue(alertId)));
    }

    @Then("^I assert that \"(.*)\" dropdown does not contain any options on All Alerts screen$")
    public void iAssertThatDropdownDoesNotContainAnyOptionsOnAllAlertsScreen(String dropdown) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.getDropdownOptions(dropdown)).isEmpty();
    }

    @Then("^I assert that \"(.*)\" dropdown contains only options: \"(.*)\" on All Alerts screen$")
    public void iAssertThatDropdownContainsOnlyOptionsOnAllAlertsScreen(String dropdown, String options) {
        Utils utils = new Utils();
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.getDropdownOptions(dropdown))
                .containsExactlyElementsIn(utils.splitStringIntoListOfStrings(options, ", "));
    }

    @When("^I search for active alert ID in body of the emails without attachments and save it"
            + " on Lost Email Manager screen$")
    public void iSearchForActiveAlertIdInBodyOfTheEmailsWithoutAttachmentsAndSaveItOnLostEmailManagerScreen() {
        lostEmailManagerPage = LostEmailManagerPage.initLostEmailManagerPage();
        lostEmailManagerPage.saveActiveAlertIdOfFirstEmailWithoutAttachment();
    }

    @When("^I search for inactive alert ID in body of the emails without attachments and save it"
            + " on Lost Email Manager screen$")
    public void iSearchForInactiveAlertIdInBodyOfTheEmailsWithoutAttachmentsAndSaveItOnLostEmailManagerScreen() {
        lostEmailManagerPage = LostEmailManagerPage.initLostEmailManagerPage();
        lostEmailManagerPage.saveInactiveAlertIdOfFirstEmailWithoutAttachment();
    }

    @When("^I search for active alert ID in body of the emails with attachments and save it"
            + " on Lost Email Manager screen$")
    public void iSearchForActiveAlertIdInBodyOfTheEmailsWithAttachmentsAndSaveItOnLostEmailManagerScreen() {
        lostEmailManagerPage = LostEmailManagerPage.initLostEmailManagerPage();
        lostEmailManagerPage.saveActiveAlertIdOfFirstEmailWithAttachment();
    }

    @When("^I select saved email from Email Manager table on Lost Emails Manager screen$")
    public void iSelectSavedEmailFromEmailManagerTableOnLostEmailsManagerScreen() throws Exception {
        lostEmailManagerPage = LostEmailManagerPage.initLostEmailManagerPage();
        lostEmailManagerPage.selectCheckboxForSavedEmailId(ScenarioDataContainer.getInstance().getValue(emailDate));
    }

    @When("^I search for an alert by previously stored alert identifier on Lost Emails Manager Search Alerts screen$")
    public void iSearchForAnAlertByPreviouslyStoredAlertIdentifierOnLostEmailsManagerSearchAlertsScreen()
            throws Exception {
        lostEmailManagerSearchAlertsPage = LostEmailManagerSearchAlertsPage.initLostEmailManagerSearchAlertsPage();
        lostEmailManagerSearchAlertsPage.searchForAnAlertByAlreadyStoredId();
    }

    @When("^I open first alert from search results list on Lost Emails Manager Search Alerts screen$")
    public void iOpenFirstAlertFromSearchResultsListOnLostEmailsManagerSearchAlertsScreen() {
        lostEmailManagerSearchAlertsPage = LostEmailManagerSearchAlertsPage.initLostEmailManagerSearchAlertsPage();
        lostEmailManagerSearchAlertsPage.clickOnTheFirstVisibleAlertIdentifierInMatchingAlertsSection();
    }

    @Then("^I assert that email with saved email date is present on Alert Details screen$")
    public void iAssertThatEmailWithSavedEmailDateIsPresentOnAlertDetailsScreen() throws Exception {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.getListOfEmailDates())
                .contains(ScenarioDataContainer.getInstance().getValue(emailDate));
    }

    @When("^I assert that there are no email attachments on Alert Details screen$")
    public void iAssertThatThereAreNoEmailAttachmentsOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.areEmailAttachmentsPresent()).isFalse();
    }

    @Then("^I assert there is an audit log entry that contains comment \"(.*)\" on Alert Details screen$")
    public void iAssertThereIsAnAuditLogEntryThatContainsCommentOnAlertDetailsScreen(String text) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.getCommentsFromAuditLogEntries()).contains(text);
    }

    @Then("^I assert that there are email attachments on Alert Details screen$")
    public void iAssertThatThereAreEmailAttachmentsOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.getAttachmentsList().size()).isGreaterThan(0);
    }

    @Then("^I assert that following columns are present on Lost Email Manager screen:$")
    public void iAssertThatFollowingColumnsArePresentOnLostEmailManagerScreen(DataTable dataTable) {
        lostEmailManagerPage = LostEmailManagerPage.initLostEmailManagerPage();
        List<String> columns = dataTable.asList(String.class);
        assertThat(lostEmailManagerPage.getListOfColumns()).containsExactlyElementsIn(columns);
    }

    @Then("^I assert that Email Body column contains button View as a hyperlink on Lost Emails Manager screen$")
    public void iAssertThatEmailBodyColumnContainsButtonViewAsAHyperlinkOnLostEmailsManagerScreen() {
        lostEmailManagerPage = LostEmailManagerPage.initLostEmailManagerPage();
        assertThat(lostEmailManagerPage.doesEmailBodyColumnContainsHyperlink()).isTrue();
    }

    @Then("^I assert that Email Body column contains hyperlinks in Email URL column as a hyperlink"
            + " on Lost Emails Manager screen$")
    public void iAssertThatEmailBodyColumnContainsHyperlinksInEmailUrlColumnAsAHyperlinkOnLostEmailsManagerScreen() {
        lostEmailManagerPage = LostEmailManagerPage.initLostEmailManagerPage();
        assertThat(lostEmailManagerPage.isLinkVisible("Open email")).isTrue();
    }

    @When("^I maximize All Matches section on WLM SEPA Alert Details screen$")
    public void iMaximizeAllMatchesSectionOnWlmSepaAlertDetailsScreen() throws InterruptedException {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        alertDetailsWlmSepaPage.maximizeSection("All Matches");
    }

    @When("^I select \"(.*)\" from Entity dropdown on Manage Queues screen$")
    public void iSelectFromEntityDropdownOnManageQueuesScreen(String option) {
        manageQueuesPage = ManageQueuesPage.initManageQueuesPage();
        manageQueuesPage.selectOptionFromEntityDropdown(option);
    }

    @When("^I enter \"(.*)\" in the Queue Name field on Manage Queues screen$")
    public void iEnterInTheQueueNameFieldOnManageQueuesScreen(String text) {
        manageQueuesPage = ManageQueuesPage.initManageQueuesPage();
        manageQueuesPage.enterTextInQueueNameField(text);
    }

    @Then("^I assert that Matching Queues section contains \"(.*)\" entry on Manage Queues screen$")
    public void iAssertThatMatchingQueuesSectionContainsOneEntryOnManageQueuesScreen(int number) {
        manageQueuesPage = ManageQueuesPage.initManageQueuesPage();
        assertThat(manageQueuesPage.getListOfMatchingQueues().size()).isEqualTo(number);
    }

    @When("^I click on Queue Size hyperlink for first matching queue on Manage Queues screen$")
    public void iClickOnQueueSizeHyperlinkForFirstMatchingQueueOnManageQueuesScreen() {
        manageQueuesPage = ManageQueuesPage.initManageQueuesPage();
        manageQueuesPage.clickOnQueueSizeHyperlinkForFirstMatch();
    }

    @Then("^I assert that first matching queue size is not equal to \"(.*)\" on Manage Queues screen$")
    public void iAssertThatFirstMatchingQueueSizeIsNotEqualToOnManageQueuesScreen(int number) {
        manageQueuesPage = ManageQueuesPage.initManageQueuesPage();
        assertThat(manageQueuesPage.getSizeOfFirstMatchingQueue()).isNotEqualTo(number);
    }

    @When("^I save queue size from popup on Manage Queues screen$")
    public void iSaveQueueSizeFromPopupOnManageQueuesScreen() {
        manageQueuesPage = ManageQueuesPage.initManageQueuesPage();
        manageQueuesPage.saveFirstQueueSize();
    }

    @Then("^I assert that first matching queue size is equal to saved queue size on Manage Queues screen$")
    public void iAssertThatFirstMatchingQueueSizeIsEqualToSavedQueueSizeOnManageQueuesScreen() throws Exception {
        manageQueuesPage = ManageQueuesPage.initManageQueuesPage();
        assertThat(manageQueuesPage.getSizeOfFirstMatchingQueue()).isEqualTo(Integer.parseInt(
                manageQueuesPage.scenarioDataContainer.getValue(queueSize)));
    }

    @When("^I close queue size popup on Manage Queues screen$")
    public void iCloseQueueSizePopupOnManageQueuesScreen() {
        manageQueuesPage = ManageQueuesPage.initManageQueuesPage();
        manageQueuesPage.closeQueueSizePopup();
    }

    @When("^I save amount of Logged On Subscribers to queue on Manage Queues screen$")
    public void iSaveAmountOfLoggedOnSubscribersToQueueOnManageQueuesScreen() {
        manageQueuesPage = ManageQueuesPage.initManageQueuesPage();
        manageQueuesPage.saveAmountOfSubscribers();
    }

    @When("^I search for user \"(.*)\" on Manage Subscribers screen$")
    public void iSearchForUserOnManageSubscribersScreen(String credentials) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        manageSubscribersPage.searchForUsersCredentials(credentials);
    }

    @When("^I sort ascending Queue Name column on Manage Subscribers screen$")
    public void iSortAscendingQueueNameColumnOnManageSubscribersScreen() {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        manageSubscribersPage.sortQueueNameColumnAscending();
    }

    @When("^I select \"(.*)\" from Candidate Queues on Manage Subscribers screen$")
    public void iSelectFromCandidateQueuesOnManageSubscribersScreen(String queueName) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        manageSubscribersPage.selectQueueToSubscribe(queueName);
    }

    @Then("^I assert that queue \"(.*)\" is subscribed to user on Manage Subscribers screen$")
    public void iAssertThatQueueIsSubscribedToUserOnManageSubscribersScreen(String queueName) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        assertThat(manageSubscribersPage.getSubscriptions()).contains(queueName);
    }

    @When("^I click on first hyperlink in Matching Users section on Manage Subscribers screen$")
    public void iClickOnFirstHyperlinkInMatchingUsersSectionOnManageSubscribersScreen() {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        manageSubscribersPage.clickFirstLinkFromMatchingUsersSection();
    }

    @Then("^I assert that Logged on Subscribers value is more by one than saved value on Manage Queues screen$")
    public void iAssertThatLoggedOnSubscribersValueIsMoreByOneThanSavedValueOnManageQueuesScreen() throws Exception {
        manageQueuesPage = ManageQueuesPage.initManageQueuesPage();
        assertThat(manageQueuesPage.getAmountOfSubscribersForFirstMatchingQueue()).isEqualTo(
                Integer.parseInt(manageQueuesPage.scenarioDataContainer.getValue(subscribersAmount)) + 1);
    }

    @Then("^I assert that first matching queue size is reduced by \"(.*)\" on Manage Queues screen$")
    public void iAssertThatFirstMatchingQueueSizeIsReducedByOnManageQueuesScreen(int number) throws Exception {
        manageQueuesPage = ManageQueuesPage.initManageQueuesPage();
        assertThat(manageQueuesPage.getSizeOfFirstMatchingQueue()).isEqualTo(
                Integer.parseInt(manageQueuesPage.scenarioDataContainer.getValue(queueSize)) - number);
    }

    @When("^I select \"(.*)\" from Watch List dropdown and submit on Text Normalization Watch List Rules screen$")
    public void iSelectFromWatchListDropdownAndSubmitOnTextNormalizationWatchListRulesScreen(String option) {
        textNormalizationWatchListRulesPage =
                TextNormalizationWatchListRulesPage.initTextNormalizationWatchListRulesPage();
        textNormalizationWatchListRulesPage.selectOptionFromWatchListDropdownAndSubmit(option);
    }

    @When("^I select \"(.*)\" from Select Data Source dropdown on Text Normalization Data Source Rules screen$")
    public void iSelectFromSelectDataSourceDropdownOnTextNormalizationDataSourceRulesScreen(String option) {
        textNormalizationDataSourceRulesPage =
                TextNormalizationDataSourceRulesPage.initTextNormalizationDataSourceRulesPage();
        textNormalizationDataSourceRulesPage.selectOptionFromSelectDataSourceDropdown(option);

    }

    @When("^I select \"(.*)\" from Domain dropdown on Rule Set Details screen$")
    public void iSelectFromDomainDropdownOnRuleSetDetailsScreen(String option) {
        ruleSetDetailsPage = RuleSetDetailsPage.initRuleSetDetailsPage();
        ruleSetDetailsPage.selectOptionFromDomainDropdown(option);
    }

    @Then("^I assert that Rule Name field is editable in Normalization Rules section on Rule Set Details screen$")
    public void iAssertThatRuleNameFieldIsEditableInNormalizationRulesSectionOnRuleSetDetailsScreen() {
        ruleSetDetailsPage = RuleSetDetailsPage.initRuleSetDetailsPage();
        assertThat(ruleSetDetailsPage.isRuleNameFieldClickable()).isTrue();
    }

    @Then("^I assert that checkbox is present in a Normalization Rules table row on Rule Set Details screen$")
    public void iAssertThatCheckboxIsPresentInANormalizationRulesTableRowOnRuleSetDetailsScreen() {
        ruleSetDetailsPage = RuleSetDetailsPage.initRuleSetDetailsPage();
        assertThat(ruleSetDetailsPage.isCheckboxPresentInNormalizationRulesTable()).isTrue();
    }

    @Then("^I assert that dropdown for Status column contains only following options on All Alerts screen:$")
    public void iAssertThatDropdownForStatusColumnContainsOnlyFollowingOptionsOnAllAlertsScreen(DataTable dataTable) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        List<String> listOfOptions = dataTable.asList(String.class);
        assertThat(allAlertsPage.getDropdownOptions("status filtering column"))
                .containsExactlyElementsIn(listOfOptions);
    }

    @Then("^I assert that dropdown for Status column contains only following options on My Alerts screen:$")
    public void iAssertThatDropdownForStatusColumnContainsOnlyFollowingOptionsOnMyAlertsScreen(DataTable dataTable) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        List<String> listOfOptions = dataTable.asList(String.class);
        assertThat(myActiveAlertsPage.getDropdownOptions("status filtering column"))
                .containsExactlyElementsIn(listOfOptions);
    }

    @Then("^I assert that listed queues in Matching Queues section do not contain hyperlinks on Manage Queues screen$")
    public void iAssertThatListedQueuesInMatchingQueuesSectionDoNotContainHyperlinksOnManageQueuesScreen() {
        manageQueuesPage = ManageQueuesPage.initManageQueuesPage();
        assertThat(manageQueuesPage.areMatchingQueuesContainHyperlinks()).isFalse();
    }

    @When("^I click on first hyperlink from Candidate Queues section on Manage Subscribers screen$")
    public void iClickOnFirstHyperlinkFromCandidateQueuesSectionOnManageSubscribersScreen() {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        manageSubscribersPage.clickFirstLinkFromCandidateQueuesSection();
    }

    @Then("^I assert that SEPA message \"(.*)\" hit \"(.*)\" check on \"(.*)\" on \"(.*)\" data$")
    public void iAssertThatSepaMessageHitCheckOnOnData(String txnId, String check, String index, String matchData)
            throws SQLException {
        Map<String, String> expectedRow = new HashMap<>();
        expectedRow.put("CHECK_NAME", check);
        expectedRow.put("INDEX_NAME", index);
        expectedRow.put("MATCH_DATA", matchData);
        assertThat(Queries.getChecksWithIndexesAndMatchDataByTxnId(txnId)).contains(expectedRow);
    }

    @When("^I open the first alert from the search results list on All Alerts screen$")
    public void iOpenTheFirstAlertFromTheSearchResultsListOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.openFirstAlert();
    }

    @Then("^I assert that there are following audit log comments: \"(.*)\"$")
    public void iAssertThatThereAreFollowingAuditLogComments(List<String> expectedComments) {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        assertThat(alertDetailsWlmSwiftPage.getAuditLogComments()).containsAllIn(expectedComments);
    }

    @Then("^I assert that \"(.*)\" column is present on Transaction Filtering MIS screen$")
    public void iAssertThatColumnIsPresentOnTransactionFilteringMisScreen(String columnName) {
        transactionFilteringMISPage = TransactionFilteringMISPage.initTransactionFilteringMISPage();
        assertThat(transactionFilteringMISPage.isColumnPresent(columnName)).isTrue();
    }

    @Then("^I assert that \"(.*)\" column is not present on Transaction Filtering MIS screen$")
    public void iAssertThatColumnIsNotPresentOnTransactionFilteringMisScreen(String columnName) {
        transactionFilteringMISPage = TransactionFilteringMISPage.initTransactionFilteringMISPage();
        assertThat(transactionFilteringMISPage.isColumnPresent(columnName)).isFalse();
    }

    @Then("^I assert that \"(.*)\" column is present on Transaction Filtering MIS Alerts screen$")
    public void iAssertThatColumnIsPresentOnTransactionFilteringMisAlertsScreen(String columnName) {
        transactionFilteringMISAlertsPage = TransactionFilteringMISAlertsPage.initTransactionFilteringMISAlertsPage();
        assertThat(transactionFilteringMISAlertsPage.isColumnPresent(columnName)).isTrue();
    }

    @When("^I set alert date between fields to now and ten days in the past on Transaction Filtering MIS screen$")
    public void iSetAlertDateBetweenFieldsToNowAndTenDaysInThePastOnTransactionFilteringMISScreen()
            throws ParseException {
        transactionFilteringMISPage = TransactionFilteringMISPage.initTransactionFilteringMISPage();
        transactionFilteringMISPage.setAlertDateFieldToFetchDataFromLastTenDays();
    }

    @Then("^I assert that 'VALID_TO_DATE' value equals today's date plus \"(.*)\" days on Cancelled Payment List Entry "
            + "screen$")
    public void iAssertThatValidToDateValueEqualsTodaysDatePlusDaysOnCancelledPaymentListEntryScreen(int days) {
        cancelledPaymentListEntryPage = CancelledPaymentListEntryPage.initCancelledPaymentListEntryPage();
        SimpleSupport simpleSupport = new SimpleSupport();
        assertThat(cancelledPaymentListEntryPage.getValueFromFieldFromCplEntryInfoSection("VALID_TO_DATE"))
                .isEqualTo(simpleSupport.getDateString(simpleSupport.dateTodayAfterDays(days)));
    }

    @Then("^I assert that 'Parsed Fields' section is displayed by default on WLM SEPA Alert Details screen$")
    public void iAssertThatParsedFieldsSectionIsDisplayedByDefaultOnWlmSepaAlertDetailsScreen() {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.isParsedFieldsSectionDisplayedAndMaximised()).isTrue();
    }

    @Given("^SEPA message with id \"(.*)\" was sent and have not created an alert within \"(.*)\" seconds$")
    public void sepaMessageWithIdWasSentAndHaveNotCreatedAnAlert(String txnId, int timeout) throws SQLException {
        try {
            await().atMost(timeout, TimeUnit.SECONDS)
                    .pollDelay(100, TimeUnit.MILLISECONDS)
                    .pollInterval(1, TimeUnit.SECONDS)
                    .until(() -> Queries.hasTheTransactionGeneratedAnAlert(txnId));
        } catch (Exception e) {
            System.out.println("Message with id '" + txnId + "' has not created any alerts");
        }
        assertThat(Queries.hasTheTransactionGeneratedAnAlert(txnId)).isFalse();
    }

    @When("^I click on Confirm Review for sanction match on WLM SEPA Alert Details screen$")
    public void iClickOnConfirmReviewForSanctionMatchOnWlmSepaAlertDetailsScreen() {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        alertDetailsWlmSepaPage.clickOnConfirmReviewForFirstSanctionMatch();
    }

    @When("^I click on Confirm Review for \"(.*)\" match on WLM SEPA Alert Details screen$")
    public void iClickOnConfirmReviewForMatchOnWlmSepaAlertDetailsScreen(String matchType) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        alertDetailsWlmSepaPage.clickOnConfirmReviewForFirstTypeMatch(matchType);
    }

    @When("^I click on Confirm Review for fraud match on WLM SEPA Alert Details screen$")
    public void iClickOnConfirmReviewForFraudMatchOnWlmSepaAlertDetailsScreen() {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        alertDetailsWlmSepaPage.clickOnConfirmReviewForFirstFraudMatch();
    }

    @Then("^I assert that hyperlinks in subscribed or candidate queues are not present on Manage Subscribers screen$")
    public void iAssertThatHyperlinksInSubscribedOrCandidateQueuesAreNotPresentOnManageSubscribersScreen() {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        assertThat(manageSubscribersPage.doSubscribedOrCandidateQueuesContainHyperlinks()).isFalse();
    }

    @When("^I search for alerts from last \"(.*)\" days on MIS Report: Transaction Filtering screen$")
    public void iSearchForAlertsFromLastDaysOnMisReportTransactionFilteringScreen(int numberOfDays)
            throws ParseException {
        transactionFilteringMISPage = TransactionFilteringMISPage.initTransactionFilteringMISPage();
        transactionFilteringMISPage.setAlertDateFieldToFetchDataFromLastDaysAndSubmit(numberOfDays);
    }

    @Then("^I assert that values from following columns do not contain \"(.*)\" on MIS Report: Transaction Filtering "
            + "screen$")
    public void iAssertThatValuesFromFollowingColumnsDoNotContainOnMisReportTransactionFilteringScreen(
            String expression, DataTable dataTable) {
        List<String> columns = dataTable.asList(String.class);
        transactionFilteringMISPage = TransactionFilteringMISPage.initTransactionFilteringMISPage();
        SoftAssert sa = new SoftAssert();
        for (String column : columns) {
            List<String> values = transactionFilteringMISPage.getValuesFromColumn(column);
            System.out.println(values);
            for (String value : values) {
                sa.assertFalse(value.contains(expression));
            }
        }
        sa.assertAll();
    }

    @When("^I assert that values of parsed fields do not contain the name of fields on WLM SEPA Alert Details screen$")
    public void iAssertThatValuesOfParsedFieldsDoNotContainTheNameOfFieldsOnWlmSepaAlertDetailsScreen() {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        alertDetailsWlmSepaPage.getParsedFieldsAndValues().forEach((k, v) -> assertThat(v).doesNotContain(k));
    }

    @Then("^I assert that in \"(.*)\" column I can see \"(.*)\" values in All Matches tab"
            + " on the WLM SEPA RT Alert Details screen$")
    public void iAssertThatInColumnICanSeeValuesInAllMatchesTabOnTheWlmSepaRtAlertDetailsScreen(
            String columnName, List<String> columnValues) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        List<String> actualValues = alertDetailsWlmSepaPage.getListOfAllMatchesValuesFromColumn(columnName);
        assertThat(actualValues).containsAllIn(columnValues);
    }

    @Then("^I assert that following options are not displayed on the EIM Action Comment screen$")
    public void iAssertThatFollowingOptionsAreNotDisplayedOnTheEimActionCommentScreen(DataTable dataTable) {
        List<String> options = dataTable.asList(String.class);
        eimActionCommentPage = EimActionCommentPage.initEimActionCommentPage();
        SoftAssert sa = new SoftAssert();
        for (String option : options) {
            sa.assertFalse(eimActionCommentPage.isActionLabelVisible(option));
        }
        sa.assertAll();
    }

    @Then("^I assert that following options are displayed on the EIM Action Comment screen$")
    public void iAssertThatFollowingOptionsAreDisplayedOnTheEimActionCommentScreen(DataTable dataTable) {
        List<String> options = dataTable.asList(String.class);
        eimActionCommentPage = EimActionCommentPage.initEimActionCommentPage();
        SoftAssert sa = new SoftAssert();
        for (String option : options) {
            sa.assertTrue(eimActionCommentPage.isActionLabelVisible(option));
        }
        sa.assertAll();
    }

    @Then("^I assert that SEPA message \"(.*)\" did not hit \"(.*)\" check on \"(.*)\" index with prefix set \"(.*)\"$")
    public void iAssertThatSepaMessageDidNotHitCheckOnIndexWithPrefixSet(String txnId, String check, String index,
                                                                         String prefixSensitive)
            throws SQLException {
        Map<String, String> expectedRow = new HashMap<>();
        expectedRow.put("CHECK_NAME", check);
        expectedRow.put("INDEX_NAME", index);
        assertThat(Queries.getChecksWithIndexesByTxnId(txnId, prefixSensitive)).doesNotContain(expectedRow);
    }

    @When("^I select \"(.*)\" from Data Source dropdown on Single Lookup screen$")
    public void iSelectFromDataSourceDropdownOnSingleLookupScreen(String option) {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        singleLookupPage.selectDataSourceDropdown(option);
    }

    @When("^I enter following values to datasource fields on Single Lookup screen:$")
    public void iEnterFollowingValuesToDatasourceFieldsOnSingleLookupScreen(DataTable dataTable) {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        Map<String, String> map = dataTable.asMap(String.class, String.class);
        singleLookupPage.enterValuesToDataSourceFields(map);
    }

    @When("^I enter following values to datasource fields on Single Lookup screen: \"(.*)\"$")
    public void iEnterFollowingValuesToDatasourceFieldsOnSingleLookupScreen(String sMap) {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        Map<String, String> fieldsValues = Splitter.on(",").withKeyValueSeparator(":").split(sMap);
        singleLookupPage.enterValuesToDataSourceFields(fieldsValues);
    }

    @When("^I open generated alert on Single Lookup screen$")
    public void iOpenGeneratedAlertOnSingleLookupScreen() {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        singleLookupPage.openGeneratedAlert();
    }

    @Then("^I assert that I can see following data message details tab on SEPA Alert Details screen:$")
    public void iAssertThatICanSeeFollowingDataMessageDetailsTabOnSepaAlertDetailsScreen(DataTable dataTable) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(alertDetailsWlmSepaPage.getCommonRowsInMessageDetails(expected)).containsAllIn(expected);
    }

    @Then("^I assert that that message id is equal to \"(.*)\" in Alert Details tab on SEPA Alert Details screen$")
    public void iAssertThatThatMessageIdIsEqualToInAlertDetailsTabOnSepaAlertDetailsScreen(String msgId) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.getAlertDetailsTabMessageId()).isEqualTo(msgId);
    }

    @Then("^I assert that all matching alerts have \"(.*)\" as message id on All Alerts screen$")
    public void iAssertThatAllMatchingAlertsHaveAsMessageIdOnAllAlertsScreen(String msgId) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        SoftAssert sa = new SoftAssert();
        for (String matchingAlertMsgId : allAlertsPage.getMatchingAlertsMsgIds()) {
            sa.assertTrue(matchingAlertMsgId.contains(msgId),
                    String.format("%s doesn't contain %s", matchingAlertMsgId, msgId));
        }
        sa.assertAll();
    }

    @When("^I provide and submit a search criteria on Transaction Worklist screen:$")
    public void iProvideAndSubmitASearchCriteriaOnTransactionWorklistScreen(DataTable dataTable)
            throws InterruptedException {
        simpleSupport = new SimpleSupport();
        simpleSupport.setTransactionWorklist(dataTable.asMaps(String.class, String.class));
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        transactionWorklistPage.fillSearchForm(simpleSupport.getTransactionWorklist());
    }

    @Then("^I assert that following data is in Selected Transactions section on Transaction Worklist screen$")
    public void iAssertThatFollowingDataIsInSelectedTransactionsSectionOnTransactionWorklistScreen(
            DataTable dataTable) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(transactionWorklistPage.getCommonRowsInSelectedTransactions(expected)).containsAllIn(expected);
    }

    @When("^I fill in the following search fields on the All Alerts screen:$")
    public void iFillInTheFollowingSearchFieldsOnTheAllAlertsScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(list);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillAllAlertsFields(simpleSupport.getAllAlerts());
    }

    @Then("^I assert that only the following values are present in the Status dropdown on the All Alerts screen:$")
    public void iAssertThatOnlyTheFollowingValuesArePresentInTheStatusDropdownOnTheAllAlertsScreen(
            DataTable dataTable) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        List<String> listOfValues = dataTable.asList(String.class);
        assertThat(allAlertsPage.getDropdownOptions("status")).containsExactlyElementsIn(listOfValues);
    }

    @When("^I clear value of \"(.*)\" field on Cancelled Payment List Entry screen$")
    public void iClearValueOfFieldOnCancelledPaymentListEntryScreen(String fieldCaption) {
        cancelledPaymentListEntryPage = CancelledPaymentListEntryPage.initCancelledPaymentListEntryPage();
        cancelledPaymentListEntryPage.clearField(fieldCaption);
    }

    @Then("^I assert that \"(.*)\" field is empty on Cancelled Payment List Entry screen$")
    public void iAssertThatFieldIsEmptyOnCancelledPaymentListEntryScreen(String fieldCaption) {
        cancelledPaymentListEntryPage = CancelledPaymentListEntryPage.initCancelledPaymentListEntryPage();
        assertThat(cancelledPaymentListEntryPage.getValueFromFieldFromCplEntryInfoSection(fieldCaption)).isEmpty();
    }

    @When("^I provide and submit a search criteria on the All Historical AML Alerts screen:$")
    public void iProvideAndSubmitASearchCriteriaOnTheAllHistoricalAmlAlertsScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllHistoricalAmlAlerts(list);
        allHistoricalAmlAlertsPage = AllHistoricalAmlAlertsPage.initAllHistoricalAmlAlertsPage();
        allHistoricalAmlAlertsPage.fillInSearchFields(simpleSupport.getAllHistoricalAmlAlerts());
        allHistoricalAmlAlertsPage.clickOnSearch();
    }

    @When("^I click on the first \"(.*)\" value in the alerts table on the All Historical AML Alerts screen$")
    public void iClickOnTheFirstValueInTheAlertsTableOnTheAllHistoricalAmlAlertsScreen(String value) {
        allHistoricalAmlAlertsPage = AllHistoricalAmlAlertsPage.initAllHistoricalAmlAlertsPage();
        allHistoricalAmlAlertsPage.clickOnFirstValueInAlertsTable(value);
    }

    @When("^I go to the \"(.*)\" screen from the Historical AML Alert Details screen$")
    public void iGoToTheScreenFromTheHistoricalAmlAlertDetailsScreen(String buttonName) {
        historicalAmlAlertDetailsPage = HistoricalAmlAlertDetailsPage.initHistoricalAmlAlertDetailsPage();
        historicalAmlAlertDetailsPage.clickOnButtonInAssembleAndViewAlertInformationSection(buttonName);
    }

    @When("^I go to the \"(.*)\" screen from the Historical AML Case Details screen$")
    public void iGoToTheScreenFromTheHistoricalAmlCaseDetailsScreen(String buttonName) {
        historicalAmlCaseDetailsPage = HistoricalAmlCaseDetailsPage.initHistoricalAmlCaseDetailsPage();
        historicalAmlCaseDetailsPage.clickOnButtonInAssembleAndViewCaseInformationSection(buttonName);
    }

    @When("^I open the \"(.*)\" tab on the Historical AML Alert Entities screen$")
    public void iOpenTheTabOnTheHistoricalAmlAlertEntitiesScreen(String tabName) {
        historicalAmlAlertEntitiesPage = HistoricalAmlAlertEntitiesPage.initHistoricalAmlAlertEntitiesPage();
        historicalAmlAlertEntitiesPage.openTab(tabName);
    }

    @When("^I open the \"(.*)\" tab on the Historical AML Case Entities screen$")
    public void iOpenTheTabOnTheHistoricalAmlCaseEntitiesScreen(String tabName) {
        historicalAmlCaseEntitiesPage = HistoricalAmlCaseEntitiesPage.initHistoricalAmlCaseEntitiesPage();
        historicalAmlCaseEntitiesPage.openTab(tabName);
    }

    @Then("^I assert that only the following columns are present in the alerts table"
            + " on the Historical AML Alert Entities screen:$")
    public void iAssertThatOnlyTheFollowingColumnsArePresentInTheAlertsTableOnTheHistoricalAmlAlertEntitiesScreen(
            DataTable dataTable) {
        List<String> columns = dataTable.asList(String.class);
        historicalAmlAlertEntitiesPage = HistoricalAmlAlertEntitiesPage.initHistoricalAmlAlertEntitiesPage();
        assertThat(historicalAmlAlertEntitiesPage.getColumnNamesFromResultsTable()).containsExactlyElementsIn(columns);
    }

    @Then("^I assert that only the following columns are present in the alerts table"
            + " on the Historical AML Case Entities screen:$")
    public void iAssertThatOnlyTheFollowingColumnsArePresentInTheAlertsTableOnTheHistoricalAmlCaseEntitiesScreen(
            DataTable dataTable) {
        List<String> columns = dataTable.asList(String.class);
        historicalAmlCaseEntitiesPage = HistoricalAmlCaseEntitiesPage.initHistoricalAmlCaseEntitiesPage();
        assertThat(historicalAmlCaseEntitiesPage.getColumnNamesFromResultsTable()).containsExactlyElementsIn(columns);
    }

    @When("^I open the \"(.*)\" tab on the Historical AML Alert Subjects screen$")
    public void iOpenTheTabOnTheHistoricalAmlAlertSubjectsScreen(String tabName) {
        historicalAmlAlertSubjectsPage = HistoricalAmlAlertSubjectsPage.initHistoricalAmlAlertSubjectsPage();
        historicalAmlAlertSubjectsPage.openTab(tabName);
    }

    @When("^I open the \"(.*)\" tab on the Historical AML Case Subjects screen$")
    public void iOpenTheTabOnTheHistoricalAmlCaseSubjectsScreen(String tabName) {
        historicalAmlCaseSubjectsPage = HistoricalAmlCaseSubjectsPage.initHistoricalAmlCaseSubjectsPage();
        historicalAmlCaseSubjectsPage.openTab(tabName);
    }

    @When("^I copy the first \"(.*)\" value from the customers table on the Historical AML Alert Subjects screen$")
    public void iCopyTheFirstValueFromTheCustomersTableOnTheHistoricalAmlAlertSubjectsScreen(String value) {
        historicalAmlAlertSubjectsPage = HistoricalAmlAlertSubjectsPage.initHistoricalAmlAlertSubjectsPage();
        historicalAmlAlertSubjectsPage.storeFirstValueFromCustomersTable(value);
    }

    @When("^I click on the first \"(.*)\" value in the customers table on the Historical AML Alert Subjects screen$")
    public void iClickOnTheFirstValueInTheCustomersTableOnTheHistoricalAmlAlertSubjectsScreen(String value) {
        historicalAmlAlertSubjectsPage = HistoricalAmlAlertSubjectsPage.initHistoricalAmlAlertSubjectsPage();
        historicalAmlAlertSubjectsPage.clickOnFirstValueInCustomersTable(value);
    }

    @When("^I copy the first \"(.*)\" value from the customers table on the Historical AML Case Subjects screen$")
    public void iCopyTheFirstValueFromTheCustomersTableOnTheHistoricalAmlCaseSubjectsScreen(String value) {
        historicalAmlCaseSubjectsPage = HistoricalAmlCaseSubjectsPage.initHistoricalAmlCaseSubjectsPage();
        historicalAmlCaseSubjectsPage.storeFirstValueFromCustomersTable(value);
    }

    @When("^I click on the first \"(.*)\" value in the customers table on the Historical AML Case Subjects screen$")
    public void iClickOnTheFirstValueInTheCustomersTableOnTheHistoricalAmlCaseSubjectsScreen(String value) {
        historicalAmlCaseSubjectsPage = HistoricalAmlCaseSubjectsPage.initHistoricalAmlCaseSubjectsPage();
        historicalAmlCaseSubjectsPage.clickOnFirstValueInCustomersTable(value);
    }

    @When("^I copy the first \"(.*)\" value from the results table on the Historical AML Alert Entities screen$")
    public void iCopyTheFirstValueFromTheResultsTableOnTheHistoricalAmlAlertEntitiesScreen(String value) {
        historicalAmlAlertEntitiesPage = HistoricalAmlAlertEntitiesPage.initHistoricalAmlAlertEntitiesPage();
        historicalAmlAlertEntitiesPage.storeFirstValueFromResultsTable(value);
    }

    @When("^I click on the first \"(.*)\" value in the results table on the Historical AML Alert Entities screen$")
    public void iClickOnTheFirstValueInTheResultsTableOnTheHistoricalAmlAlertEntitiesScreen(String value) {
        historicalAmlAlertEntitiesPage = HistoricalAmlAlertEntitiesPage.initHistoricalAmlAlertEntitiesPage();
        historicalAmlAlertEntitiesPage.clickOnFirstValueInResultsTable(value);
    }

    @When("^I copy the first \"(.*)\" value from the results table on the Historical AML Case Entities screen$")
    public void iCopyTheFirstValueFromTheResultsTableOnTheHistoricalAmlCaseEntitiesScreen(String value) {
        historicalAmlCaseEntitiesPage = HistoricalAmlCaseEntitiesPage.initHistoricalAmlCaseEntitiesPage();
        historicalAmlCaseEntitiesPage.storeFirstValueFromResultsTable(value);
    }

    @When("^I click on the first \"(.*)\" value in the results table on the Historical AML Case Entities screen$")
    public void iClickOnTheFirstValueInTheResultsTableOnTheHistoricalAmlCaseEntitiesScreen(String value) {
        historicalAmlCaseEntitiesPage = HistoricalAmlCaseEntitiesPage.initHistoricalAmlCaseEntitiesPage();
        historicalAmlCaseEntitiesPage.clickOnFirstValueInResultsTable(value);
    }

    @When("^I copy the \"(.*)\" value from the Alert Details section on the Historical AML Alert Details screen$")
    public void iCopyTheValueFromTheAlertDetailsSectionOnTheHistoricalAMLAlertDetailsScreen(String value) {
        historicalAmlAlertDetailsPage = HistoricalAmlAlertDetailsPage.initHistoricalAmlAlertDetailsPage();
        historicalAmlAlertDetailsPage.storeValueFromAlertDetailsSection(value);
    }

    @When("^I click on the \"(.*)\" value in the Alert Details section on the Historical AML Alert Details screen$")
    public void iClickOnTheValueInTheAlertDetailsSectionOnTheHistoricalAMLAlertDetailsScreen(String value) {
        historicalAmlAlertDetailsPage = HistoricalAmlAlertDetailsPage.initHistoricalAmlAlertDetailsPage();
        historicalAmlAlertDetailsPage.clickOnValueInAlertDetailsSection(value);
    }

    @Then("^I assert that the Historical Personal Customer Summary screen is displayed$")
    public void iAssertThatTheHistoricalPersonalCustomerSummaryScreenIsDisplayed() {
        historicalPersonalCustomerSummaryPage = HistoricalPersonalCustomerSummaryPage
                .initHistoricalPersonalCustomerSummaryPage();
        assertThat(historicalPersonalCustomerSummaryPage.isPageTitleCorrect()).isTrue();
        assertThat(historicalPersonalCustomerSummaryPage.isBiographicalSummarySectionPresent()).isTrue();
    }

    @Then("^I assert that the \"(.*)\" value is correct on the Historical Personal Customer Summary screen$")
    public void iAssertThatTheValueIsCorrectOnTheHistoricalPersonalCustomerSummaryScreen(String value)
            throws Exception {
        historicalPersonalCustomerSummaryPage = HistoricalPersonalCustomerSummaryPage
                .initHistoricalPersonalCustomerSummaryPage();
        assertThat(historicalPersonalCustomerSummaryPage.isStoredValueEqualToActualValue(value)).isTrue();
    }

    @Then("^I assert that the Historical Corporate Customer Summary screen is displayed$")
    public void iAssertThatTheHistoricalCorporateCustomerSummaryScreenIsDisplayed() {
        historicalCorporateCustomerSummaryPage = HistoricalCorporateCustomerSummaryPage
                .initHistoricalCorporateCustomerSummaryPage();
        assertThat(historicalCorporateCustomerSummaryPage.isPageTitleCorrect()).isTrue();
        assertThat(historicalCorporateCustomerSummaryPage.isCompanyOverviewSectionPresent()).isTrue();
    }

    @Then("^I assert that the \"(.*)\" value is correct on the Historical Corporate Customer Summary screen$")
    public void iAssertThatTheValueIsCorrectOnTheHistoricalCorporateCustomerSummaryScreen(String value)
            throws Exception {
        historicalCorporateCustomerSummaryPage = HistoricalCorporateCustomerSummaryPage
                .initHistoricalCorporateCustomerSummaryPage();
        assertThat(historicalCorporateCustomerSummaryPage.isStoredValueEqualToActualValue(value)).isTrue();
    }

    @Then("^I assert that the Historical AML Case Details screen is displayed$")
    public void iAssertThatTheHistoricalAmlCaseDetailsScreenIsDisplayed() {
        historicalAmlCaseDetailsPage = HistoricalAmlCaseDetailsPage.initHistoricalAmlCaseDetailsPage();
        assertThat(historicalAmlCaseDetailsPage.isPageTitleCorrect()).isTrue();
        assertThat(historicalAmlCaseDetailsPage.isSectionPresent("Case Details")).isTrue();
    }

    @Then("^I assert that the \"(.*)\" value is correct on the Historical AML Case Details screen$")
    public void iAssertThatTheValueIsCorrectOnTheHistoricalAmlCaseDetailsScreen(String value) throws Exception {
        historicalAmlCaseDetailsPage = HistoricalAmlCaseDetailsPage.initHistoricalAmlCaseDetailsPage();
        assertThat(historicalAmlCaseDetailsPage.isStoredValueEqualToActualValue(value)).isTrue();
    }

    @Then("^I assert that the Historical AML Alert Details screen is displayed$")
    public void iAssertThatTheHistoricalAmlAlertDetailsScreenIsDisplayed() {
        historicalAmlAlertDetailsPage = HistoricalAmlAlertDetailsPage.initHistoricalAmlAlertDetailsPage();
        assertThat(historicalAmlAlertDetailsPage.isPageTitleCorrect()).isTrue();
        assertThat(historicalAmlAlertDetailsPage.isSectionPresent("Alert Details")).isTrue();
    }

    @Then("^I assert that the \"(.*)\" value is correct on the Historical AML Alert Details screen$")
    public void iAssertThatTheValueIsCorrectOnTheHistoricalAmlAlertDetailsScreen(String value) throws Exception {
        historicalAmlAlertDetailsPage = HistoricalAmlAlertDetailsPage.initHistoricalAmlAlertDetailsPage();
        assertThat(historicalAmlAlertDetailsPage.isStoredValueEqualToActualValue(value)).isTrue();
    }

    @Then("^I assert that the Historical Account Summary screen is displayed$")
    public void iAssertThatTheHistoricalAccountSummaryScreenIsDisplayed() {
        historicalAccountSummaryPage = HistoricalAccountSummaryPage.initHistoricalAccountSummaryPage();
        assertThat(historicalAccountSummaryPage.isPageTitleCorrect()).isTrue();
        assertThat(historicalAccountSummaryPage.isHistoricalAccountSummarySectionPresent()).isTrue();
    }

    @Then("^I assert that the \"(.*)\" value is correct on the Historical Account Summary screen$")
    public void iAssertThatTheValueIsCorrectOnTheHistoricalAccountSummaryScreen(String value) throws Exception {
        historicalAccountSummaryPage = HistoricalAccountSummaryPage.initHistoricalAccountSummaryPage();
        assertThat(historicalAccountSummaryPage.isStoredValueEqualToActualValue(value)).isTrue();
    }

    @Then("^I assert that the \"(.*)\" value is present in the results table"
            + " on the Historical AML Case Entities screen$")
    public void iAssertThatTheValueIsPresentInTheResultsTableOnTheHistoricalAmlCaseEntitiesScreen(String value) {
        historicalAmlCaseEntitiesPage = HistoricalAmlCaseEntitiesPage.initHistoricalAmlCaseEntitiesPage();
        assertThat(historicalAmlCaseEntitiesPage.isValuePresentInResultsTable(value)).isTrue();
    }

    @When("^I provide following criteria on Report Builder screen:$")
    public void iProvideFollowingCriteriaOnReportBuilderScreen(DataTable dataTable) {
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.setReportBuilder(dataTable.asMaps(String.class, String.class));
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        reportBuilderPage.fillCurrentReportForm(simpleSupport.getReportBuilder());
    }

    @Then("^I assert that I can see following options in Category dropdown on Report Builder screen:$")
    public void iAssertThatICanSeeFollowingOptionsInCategoryDropdownOnReportBuilderScreen(DataTable dataTable) {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        assertThat(reportBuilderPage.getCategoryOptions())
                .containsExactlyElementsIn(Arrays.stream(dataTable.asList(String.class).get(0).split(","))
                        .filter(option -> !option.isEmpty())
                        .collect(Collectors.toList()));
    }

    @Then("^I assert that I can see following options in X-axis dropdown on Report Builder screen:$")
    public void iAssertThatICanSeeFollowingOptionsInXAxisDropdownOnReportBuilderScreen(DataTable dataTable) {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        assertThat(reportBuilderPage.getXAxisOptions())
                .containsExactlyElementsIn(dataTable.asList(String.class).get(0).split(","));
    }

    @Then("^I assert that I can see following options in Y-axis dropdown on Report Builder screen:$")
    public void iAssertThatICanSeeFollowingOptionsInYAxisDropdownOnReportBuilderScreen(DataTable dataTable) {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        assertThat(reportBuilderPage.getYAxisOptions())
                .containsExactlyElementsIn(dataTable.asList(String.class).get(0).split(","));
    }

    @Then("^I assert that I can see following options in Series dropdown on Report Builder screen:$")
    public void iAssertThatICanSeeFollowingOptionsInSeriesDropdownOnReportBuilderScreen(DataTable dataTable) {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        assertThat(reportBuilderPage.getSeriesOptions())
                .containsExactlyElementsIn(dataTable.asList(String.class).get(0).split(","));
    }

    @Then("^I assert that I can see following options in Channel dropdown on Report Builder screen:$")
    public void iAssertThatICanSeeFollowingOptionsInChannelDropdownOnReportBuilderScreen(DataTable dataTable) {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        assertThat(reportBuilderPage.getChannelOptions())
                .containsExactlyElementsIn(dataTable.asList(String.class).get(0).split(","));
    }

    @Then("^I assert that I can see following options in Data Source dropdown on Report Builder screen$")
    public void iAssertThatICanSeeFollowingOptionsInDataSourceDropdownOnReportBuilderScreen(DataTable dataTable) {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        assertThat(reportBuilderPage.getDataSourceOptions())
                .containsExactlyElementsIn(dataTable.asList(String.class).get(0).split(","));
    }

    @When("^I provide and save following criteria on Report Builder screen:$")
    public void iProvideAndSaveFollowingCriteriaOnReportBuilderScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setReportBuilder(dataTable.asMaps(String.class, String.class));
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        reportBuilderPage.fillCurrentReportForm(simpleSupport.getReportBuilder());
        ScenarioDataContainer.getInstance().putValue(reportBuilder, simpleSupport.getReportBuilder());
    }

    @Then("^I assert that I can see following columns in table Detailed View on Report Builder screen:$")
    public void iAssertThatICanSeeFollowingColumnsInTableDetailedViewOnReportBuilderScreen(DataTable dataTable) {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        assertThat(reportBuilderPage.getDetailedViewColumns())
                .containsExactlyElementsIn(dataTable.asList(String.class).get(0).split(","));
    }

    @When("^I provide and submit a search criteria on Report Builder saved reports screen:$")
    public void iProvideAndSubmitASearchCriteriaOnReportBuilderSavedReportsScreen(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setReportBuilder(dataTable.asMaps(String.class, String.class));
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        reportBuilderPage.fillSavedReportsForm(simpleSupport.getReportBuilder());
    }

    @Then("^I assert that I can open following saved reports:$")
    public void iAssertThatICanOpenFollowingSavedReports(DataTable dataTable) {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        String[] savedReportsToOpen = dataTable.asList(String.class).get(0).split(",");
        for (String report : savedReportsToOpen) {
            reportBuilderPage.openSavedReport(report.trim());
            assertThat(reportBuilderPage.isWarningOrErrorMsgDisplayed()).isFalse();
            reportBuilderPage.openSavedReportSection();
        }
    }

    @Then("^I assert that I can see following values in data sources table on Command and Control "
            + "configuration screen:$")
    public void iAssertThatICanSeeFollowingValuesInDataSourcesTableOnCommandAndControlConfigurationScreen(
            DataTable dataTable) {
        configurationPage = ConfigurationPage.initConfigurationPage();
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(configurationPage.getCommonRowsInDataSourcesTable(expected)).containsAllIn(expected);
    }

    @Then("^I assert that I can see following fields as tabular view fields on Command and Control "
            + "configuration screen:$")
    public void iAssertThatICanSeeFollowingFieldsAsTabularViewFieldsOnCommandAndControlConfigurationScreen(
            DataTable dataTable) {
        configurationPage = ConfigurationPage.initConfigurationPage();
        assertThat(configurationPage.getTabularViewFields())
                .containsExactlyElementsIn(dataTable.asList(String.class).get(0).split(","));
    }

    @Then("^I assert that Summary View table contains correct data on Report Builder screen$")
    public void iAssertThatSummaryViewTableContainsCorrectDataOnReportBuilderScreen() {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        SoftAssert sa = new SoftAssert();
        sa.assertTrue(reportBuilderPage.isTextInHeader("Total"), "There is no 'Total' in header");
        sa.assertTrue(reportBuilderPage.isTextInRow("Total"), "There is no 'Total' row");
        sa.assertTrue(reportBuilderPage.isHeaderFilledWithValue(), "There is only 'Total' row in the header");
        ReportBuilder rb = simpleSupport.getReportBuilder();
        if (!rb.getXAxis().isEmpty()) {
            sa.assertFalse(reportBuilderPage.isThereEmptyFieldInTotalRow(), "There is empty field in 'Total' row");
            sa.assertTrue(reportBuilderPage.getFirstHeaderText().contains(rb.getXAxis()),
                    String.format("First header row doesn't contain %s", rb.getXAxis()));
        }
        if (!rb.getSeries().isEmpty()) {
            sa.assertTrue(reportBuilderPage.isTextInHeader(rb.getSeries()),
                    String.format("There is no '%s' in header", rb.getSeries()));
        }
        sa.assertAll();
    }

    @Given("^There is an alert with \"(.*)\" status present in the database$")
    public void thereIsAnAlertWithStatusPresentInTheDatabase(String status) throws SQLException {
        assertThat(Queries.isAlertWithGivenStatusPresent(status)).isTrue();
    }

    @Then("^I assert that there are only \"(.*)\" alerts in Matching Alerts section on All Alerts screen$")
    public void iAssertThatThereAreOnlyAlertsInMatchingAlertsSectionOnAllAlertsScreen(String status) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        Utils utils = new Utils();
        utils.sortByColumnInOrder("Status", "DESC");
        allAlertsPage.getAllMatchingAlertsStatuses().forEach(row -> assertThat(row).contains(status));
        utils.sortByColumnInOrder("Status", "ASC");
        allAlertsPage.getAllMatchingAlertsStatuses().forEach(row -> assertThat(row).contains(status));
    }

    @Then("^I assert that there are only alerts with \"(.*)\" check reason in Matching Alerts section"
            + " on All Alerts screen$")
    public void iAssertThatThereAreOnlyAlertsWithCheckReasonInMatchingAlertsSectionOnAllAlertsScreen(String reason) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        Utils utils = new Utils();
        utils.sortByColumnInOrder("Check Reason", "DESC");
        allAlertsPage.getAllMatchingAlertsCheckReasons().forEach(row -> assertThat(row).contains(reason));
        utils.sortByColumnInOrder("Check Reason", "ASC");
        allAlertsPage.getAllMatchingAlertsCheckReasons().forEach(row -> assertThat(row).contains(reason));
    }

    @Then("^I assert that Outcome dropdown contains following options on WLM SEPA Alert Details screen:$")
    public void iAssertThatOutcomeDropdownContainsFollowingOptionsOnWlmSepaAlertDetailsScreen(DataTable dataTable) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        List<String> expectedOptions = dataTable.asList(String.class);
        for (String expectedOption : expectedOptions) {
            assertThat(alertDetailsWlmSepaPage.getListOfOutcomeDropdownOptions())
                    .contains(expectedOption);
        }
    }

    @Then("^I assert that Key Actions section contains only following key actions on Alert Details screen:$")
    public void iAssertThatKeyActionsSectionContainsOnlyFollowingKeyActionsOnAlertDetailsScreen(DataTable dataTable) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.getListOfPrimaryKeyActions())
                .containsExactly(dataTable.asList(String.class));
    }

    @Then("^I assert that Outcome dropdown does not contain following options on WLM SEPA Alert Details screen:$")
    public void iAssertThatOutcomeDropdownDoesNotContainFollowingOptionsOnWlmSepaAlertDetailsScreen(
            DataTable dataTable) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        List<String> unexpectedOptions = dataTable.asList(String.class);
        assertThat(alertDetailsWlmSepaPage.getListOfOutcomeDropdownOptions()).containsNoneIn(unexpectedOptions);
    }

    @Then("^I assert that \"(No|Yes)\" option is checked on Single Lookup screen$")
    public void iAssertThatOptionIsCheckedOnSingleLookupScreen(String option) {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        if (option.equals("Yes")) {
            assertThat(singleLookupPage.isStoreAlertTurnedOn()).isTrue();
        } else {
            assertThat(singleLookupPage.isStoreAlertTurnedOn()).isFalse();
        }
    }

    @Then("^I assert that checks where alerts are generated are displayed at the top on Single Lookup screen$")
    public void iAssertThatChecksWhereAlertsAreGeneratedAreDisplayedAtTheTopOnSingleLookupScreen() {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        List<Integer> indexesOfAlertedChecks = singleLookupPage.getIndexesOfAlertedChecks();
        assertThat(indexesOfAlertedChecks).isNotEmpty();
        assertThat(indexesOfAlertedChecks.get(0)).isEqualTo(0);
        assertThat(indexesOfAlertedChecks).isOrdered();
    }

    @When("^I delete all cookies from browser$")
    public void iDeleteAllCookiesFromBrowser() {
        new Utils().deleteAllCookies();
    }

    @Then("^I assert that following values are highlighted in content field on Single Lookup screen \"(.*)\"$")
    public void iAssertThatFollowingValuesAreHighlightedInContentFieldOnSingleLookupScreen(
            List<String> expectedHighlightedValues) {
        assertThat(singleLookupPage.getHighlightedValuesFromContentColumn()).containsExactlyElementsIn(
                expectedHighlightedValues);
    }

    @Then("^I assert that I see following actions on EIM Audit Log screen:$")
    public void iAssertThatISeeFollowingActionsOnEimAuditLogScreen(DataTable dataTable) {
        eimAuditLogSearchPage = EimAuditLogSearchPage.initPage();
        assertThat(eimAuditLogSearchPage.getActions()).containsAllIn(dataTable.asList(String.class));
    }

    @When("^I filter the search results on Recorded Match Exclusions:$")
    public void iFilterTheSearchResultsOnRecordedMatchExclusions(DataTable dataTable) {
        recordedMatchExclusionsPage = RecordedMatchExclusionsPage.initRecordedMatchExclusionsPage();
        simpleSupport = new SimpleSupport();
        simpleSupport.setRecordedMatchExclusionFilter(dataTable.asMaps(String.class, String.class));
        recordedMatchExclusionsPage.filterSearchResults(simpleSupport.getRecordedMatchExclusionFilter());
    }

    @Then("^I assert that I see following data on Recorded Match Exclusions screen:$")
    public void iAssertThatISeeFollowingDataOnRecordedMatchExclusionsScreen(DataTable dataTable) {
        recordedMatchExclusionsPage = RecordedMatchExclusionsPage.initRecordedMatchExclusionsPage();
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(recordedMatchExclusionsPage.getCommonRecordedMatchExclusionRows(expected)).containsAllIn(expected);
    }

    @Then("^I assert that \"(.*)\" column contains \"(.*)\" on Recorded Match Exclusions screen$")
    public void iAssertThatColumnContainsOnRecordedMatchExclusionsScreen(String columnName, String expectedMatch) {
        recordedMatchExclusionsPage = RecordedMatchExclusionsPage.initRecordedMatchExclusionsPage();
        List<String> columnValues = recordedMatchExclusionsPage.getValuesFromColumn(columnName);
        SoftAssert sa = new SoftAssert();
        for (String actualValue : columnValues) {
            sa.assertTrue(actualValue.matches(expectedMatch));
        }
        sa.assertAll();
    }

    @Then("^I assert that none of the comments contain \"(.*)\" on WLM SEPA RT Alert Details screen$")
    public void iAssertThatNoneOfTheCommentsContainOnWlmSepaRtAlertDetailsScreen(String comment) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.getCommentsFromAuditLogEntries()).doesNotContain(comment);
    }

    @Then("^I assert that I see the \"(.*)\" button in the Matching Alerts section on the All Alerts screen$")
    public void iAssertThatISeeTheButtonInTheMatchingAlertsSectionOnTheAllAlertsScreen(String actionButton) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.checkIfElementIsPresentInMatchingAlertsSection(actionButton)).isTrue();
    }

    @Then("^I assert that I see the \"(.*)\" button in the My Alerts section on the My Alerts screen$")
    public void iAssertThatISeeTheButtonInTheMyAlertsSectionOnTheMyAlertsScreen(String actionButton) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        assertThat(myActiveAlertsPage.checkIfElementIsPresent(actionButton)).isTrue();
    }

    @Then("^I assert that following fields are visible in order on Parsed Fields section "
            + "on WLM SEPA Alert Details screen: \"(.*)\"$")
    public void iAssertThatFollowingFieldsAreVisibleInOrderOnParsedFieldsSectionOnWlmSepaAlertDetailsScreen(
            List<String> expectedParsedFields) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        List<String> actual = alertDetailsWlmSepaPage.getListOfParsedFieldKeys();
        assertThat(actual).containsExactlyElementsIn(expectedParsedFields).inOrder();
    }

    @Then("^I assert that I can see \"(.*)\" in for the data labels on Aml Sa Scenario Manager screen$")
    public void iAssertThatICanSeeInForTheDataLabelsOnAmlSaScenarioManagerScreen(String dataLabelCondition) {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        assertThat(amlScenarioManagerPage.getForTheDataLabel()).isEqualTo(dataLabelCondition);
    }

    @When("^I perform the Rebuild Indexes action on the Text Normalization Rule Sets screen$")
    public void iPerformTheRebuildIndexesActionOnTheTextNormalizationRuleSetsScreen() {
        textNormalizationRuleSetsPage = TextNormalizationRuleSetsPage.initTextNormalizationRuleSetsPage();
        textNormalizationRuleSetsPage.clickButton("Rebuild Indexes");
        textNormalizationRuleSetsPage.clickButton("Rebuild");
    }

    @Then("^I assert that I see the \"(.*)\" action button on the Text Normalization Rule Sets screen$")
    public void iAssertThatISeeTheActionButtonOnTheTextNormalizationRuleSetsScreen(String actionButton) {
        textNormalizationRuleSetsPage = TextNormalizationRuleSetsPage.initTextNormalizationRuleSetsPage();
        assertThat(textNormalizationRuleSetsPage.isButtonVisible(actionButton)).isTrue();
    }

    @Then("^I assert that I can't see link with text \"(.*)\"$")
    public void iAssertThatICantSeeLinkWithText(String linkText) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.isLinkVisible(linkText)).isFalse();
    }

    @Then("^I assert that amount value in Original SWIFT Message section is equal to \"(.*)\" on Cancelled "
            + "Payment List Entry screen$")
    public void iAssertThatAmountValueInOriginalSwiftMessageSectionIsEqualToOnCancelledPaymentListEntryScreen(
            String value) {
        cancelledPaymentListEntryPage = CancelledPaymentListEntryPage.initCancelledPaymentListEntryPage();
        assertThat(cancelledPaymentListEntryPage.getAmountFromOriginalMessageSection()).isEqualTo(value);
    }

    @When("^I open first customer from search results list on EIM Search Subjects screen$")
    public void iOpenFirstCustomerFromSearchResultsListOnEimSearchSubjectsScreen() {
        eimSearchSubjectsPage = EimSearchSubjectsPage.initEimSearchSubjectsPage();
        eimSearchSubjectsPage.selectFirstMatchedCustomer();
    }

    @When("^I open the \"(.*)\" tab on the Associated Party Details screen$")
    public void iOpenTheTabOnTheAssociatedPartyDetailsScreen(String tabName) {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.openTab(tabName);
    }

    @When("^I switch the CDD view to: \"(.*)\" on the Associated Party Details screen$")
    public void iSwitchTheCddViewToOnTheAssociatedPartyDetailsScreen(String viewName) {
        associatedPartyDetailsPage = AssociatedPartyDetailsPage.initAssociatedPartyDetailsPage();
        associatedPartyDetailsPage.switchCddView(viewName);
    }

    @Then("^I assert that only the following columns are present in the Historical AML Alerts table"
            + " on the AML Alert Details screen:$")
    public void iAssertThatOnlyTheFollowingColumnsArePresentInTheHistoricalAmlAlertsTableOnTheAmlAlertDetailsScreen(
            DataTable dataTable) {
        List<String> columns = dataTable.asList(String.class);
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.getColumnNamesFromHistoricalAmlAlertsTable()).containsExactlyElementsIn(columns);
    }

    @When("^I copy the first \"(.*)\" value from the Historical AML Alerts table on the AML Alert Details screen$")
    public void iCopyTheFirstValueFromTheHistoricalAmlAlertsTableOnTheAmlAlertDetailsScreen(String value) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.storeFirstValueFromHistoricalAmlAlertsTable(value);
    }

    @When("^I click on the first \"(.*)\" value in the Historical AML Alerts table on the AML Alert Details screen$")
    public void iClickOnTheFirstValueInTheHistoricalAmlAlertsTableOnTheAmlAlertDetailsScreen(String value) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.clickOnFirstValueInHistoricalAmlAlertsTable(value);
    }

    @Then("^I assert that correct alert values are present in the Historical AML Alerts table"
            + " on the AML Alert Details screen:$")
    public void iAssertThatCorrectAlertValuesArePresentInTheHistoricalAmlAlertsTableOnTheAmlAlertDetailsScreen(
            DataTable dataTable) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(alertDetailsPage.getCommonRowsFromHistoricalAmlAlertsTable(expected)).containsAllIn(expected);
    }

    @When("^I provide and submit a search criteria on the Transactions screen:$")
    public void iProvideAndSubmitASearchCriteriaOnTheTransactionsScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setTransactions(list);
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.fillInSearchFields(simpleSupport.getTransactions());
        transactionsPage.clickOnSearch();
    }

    @When("^I click on the first \"(.*)\" value in the transactions table on the Transactions screen$")
    public void iClickOnTheFirstValueInTheTransactionsTableOnTheTransactionsScreen(String value) {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.clickOnFirstValueInTransactionsTable(value);
    }

    @When("^I open the \"(.*)\" tab on the Transaction Details screen$")
    public void iOpenTheTabOnTheTransactionDetailsScreen(String tabName) {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        transactionDetailsPage.openTab(tabName);
    }

    @Then("^I assert that the \"(.*)\" action is unavailable on the Transaction Details screen$")
    public void iAssertThatTheActionIsUnavailableOnTheTransactionDetailsScreen(String actionName) {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        assertThat(transactionDetailsPage.isActionAvailable(actionName)).isFalse();
    }

    @When("^I click on the \"(.*)\" action button on the My Tasks Daily View screen$")
    public void iClickOnTheActionButtonOnTheMyTasksDailyViewScreen(String actionName) {
        myTasksDailyViewPage = MyTasksDailyViewPage.initMyTasksDailyViewPage();
        myTasksDailyViewPage.clickOnActionButton(actionName);
    }

    @When("^I click on the \"(.*)\" action button in the \"(.*)\" section on the My Tasks Weekly View screen$")
    public void iClickOnTheActionButtonInTheSectionOnTheMyTasksWeeklyViewScreen(String actionName, String sectionName) {
        myTasksWeeklyViewPage = MyTasksWeeklyViewPage.initMyTasksWeeklyViewPage();
        myTasksWeeklyViewPage.clickOnActionButtonInSection(actionName, sectionName);
    }

    @When("^I click on the \"(.*)\" action button on the My Tasks Overdue screen$")
    public void iClickOnTheActionButtonOnTheMyTasksOverdueScreen(String actionName) {
        myTasksOverduePage = MyTasksOverduePage.initMyTasksOverduePage();
        myTasksOverduePage.clickOnActionButton(actionName);
    }

    @When("^I click on the \"(.*)\" action button on the My Delegated Tasks Daily View screen$")
    public void iClickOnTheActionButtonOnTheMyDelegatedTasksDailyViewScreen(String actionName) {
        myDelegatedTasksDailyViewPage = MyDelegatedTasksDailyViewPage.initMyDelegatedTasksDailyViewPage();
        myDelegatedTasksDailyViewPage.clickOnActionButton(actionName);
    }

    @When("^I click on the \"(.*)\" action button in the \"(.*)\" section"
            + " on the My Delegated Tasks Weekly View screen$")
    public void iClickOnTheActionButtonInTheSectionOnTheMyDelegatedTasksWeeklyViewScreen(
            String actionName, String sectionName) {
        myDelegatedTasksWeeklyViewPage = MyDelegatedTasksWeeklyViewPage.initMyDelegatedTasksWeeklyViewPage();
        myDelegatedTasksWeeklyViewPage.clickOnActionButtonInSection(actionName, sectionName);
    }

    @When("^I click on the \"(.*)\" action button on the My Delegated Tasks Overdue screen$")
    public void iClickOnTheActionButtonOnTheMyDelegatedTasksOverdueScreen(String actionName) {
        myDelegatedTasksOverduePage = MyDelegatedTasksOverduePage.initMyDelegatedTasksOverduePage();
        myDelegatedTasksOverduePage.clickOnActionButton(actionName);
    }

    @When("^I search for a user with name: \"(.*)\" on the Delegate Task To screen$")
    public void iSearchForAUserWithNameOnTheDelegateTaskToScreen(String userName) {
        delegateTaskToPage = DelegateTaskToPage.initDelegateTaskToPage();
        delegateTaskToPage.searchByUserName(userName);
    }

    @When("^I select the first user in the Matching Users section on the Delegate Task To screen$")
    public void iSelectTheFirstUserInTheMatchingUsersSectionOnTheDelegateTaskToScreen() {
        delegateTaskToPage = DelegateTaskToPage.initDelegateTaskToPage();
        delegateTaskToPage.selectFirstMatchedUser();
    }

    @Then("^I assert that Rebuild Indexes button is present on DowJones PFA screen$")
    public void iAssertThatRebuildIndexesButtonIsPresentOnDowJonesPfaScreen() {
        dowJonesPFAPage = DowJonesPFAPage.initDowJonesPFAPage();
        assertThat(dowJonesPFAPage.isRebuildIndexesButtonPresent()).isTrue();
    }

    @Then("^I assert that Rebuild Indexes button is present on Standard Lists screen$")
    public void iAssertThatRebuildIndexesButtonIsPresentOnStandardListsScreen() {
        standardListsPage = StandardListsPage.initStandardListsPage();
        assertThat(standardListsPage.isRebuildIndexesButtonPresent()).isTrue();
    }

    @When("^I add comment: \"(.*)\" in Action Comment Section with \"(.*)\" action and click Save button "
            + "on Eim Action Screen$")
    public void iAddCommentInActionCommentSectionWithActionAndClickSaveButtonOnEimActionScreen(
            String comment, String saveAction) {
        eimActionCommentPage = EimActionCommentPage.initEimActionCommentPage();
        eimActionCommentPage.addCommentWithSaveAction(comment, saveAction);
    }

    @Then("^I assert that audit log contains following data on Eim Audit Log Search screen:$")
    public void iAssertThatAuditLogContainsFollowingDataOnEimAuditLogSearchScreen(DataTable dataTable) {
        eimAuditLogSearchPage = EimAuditLogSearchPage.initPage();
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(eimAuditLogSearchPage.getCommonRowsInAuditLogTable(expected)).containsAllIn(expected);
    }

    @Then("^I assert that \"(.*)\" column contains \"(.*)\" on \"(.*)\" tab on AML Alerts Details screen$")
    public void iAssertThatColumnContainsOnTabOnAmlAlertsDetailsScreen(String column, String value, String tab) {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        assertThat(alertDetailsAmlPage.getValuesFromColumnOnTab(column, tab)).contains(value);
    }

    @When("^I open \"(.*)\" tab without maximizing section on Alert Details screen$")
    public void iOpenTabWithoutMaximizingSectionOnAlertDetailsScreen(String tab) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.openTabWithoutMaximizing(tab);
    }

    @Then("^I assert that \"(.*)\" as \"(.*)\" is present on Free Text Search screen$")
    public void iAssertThatAsIsPresentOnFreeTextSearchScreen(String name, String type) {
        freeTextSearchPage = FreeTextSearchPage.initFreeTextSearchPage();
        Map<String, String> expectedMap = new HashMap<>();
        expectedMap.put("name", name);
        expectedMap.put("type", type);
        List<Map<String, String>> results = freeTextSearchPage.getNameAndTypeMapFromSearchResults();
        assertThat(results).contains(expectedMap);
    }

    @When("^I search for all recorded logs on Audit Log Search screen$")
    public void iSearchForAllRecordedLogsOnAuditLogSearchScreen() {
        auditLogSearchPage = AuditLogSearchPage.initAuditLogSearchPage();
        auditLogSearchPage.selectCurrentDateAndTimeForDateTimeRangeField();
        auditLogSearchPage.clickOnSearchButton();
    }

    @Then("^I assert that results are found in User Activity table on Audit Log Search screen$")
    public void iAssertThatResultsAreFoundInUserActivityTableOnAuditLogSearchScreen() {
        auditLogSearchPage = AuditLogSearchPage.initAuditLogSearchPage();
        assertThat(auditLogSearchPage.isAnyRowFoundInUserActivityTable()).isTrue();
    }

    @When("^I click on Edit hyperlink for saved Case Name on My Disclosures screen$")
    public void iClickOnEditHyperlinkForSavedCaseNameOnMyDisclosuresScreen() throws Exception {
        myDisclosuresPage = MyDisclosuresPage.initMyDisclosuresPage();
        myDisclosuresPage.clickOnEditActionForSavedCaseName(
                myDisclosuresPage.scenarioDataContainer.getValue(caseName));
    }

    @Then("^I assert that Disclosures table contains at least \"(.*)\" row on EIM Case Content screen$")
    public void iAssertThatDisclosuresTableContainsAtLeastRowOnEimCaseContentScreen(int number) {
        eimCaseContentPage = EimCaseContentPage.initEimCaseContentPage();
        assertThat(eimCaseContentPage.getRowsFromDisclosuresTable()).isAtLeast(number);
    }

    @When("^I click on Edit hyperlink for first Disclosure on My Disclosures screen$")
    public void iClickOnEditHyperlinkForFirstDisclosureOnMyDisclosuresScreen() {
        myDisclosuresPage = MyDisclosuresPage.initMyDisclosuresPage();
        myDisclosuresPage.clickOnEditActionForFirstDisclosure();
    }

    @When("^I click on Edit or Remove Action on EIM Case Content screen$")
    public void iClickOnEditOrRemoveActionOnEimCaseContentScreen() {
        eimCaseContentPage = EimCaseContentPage.initEimCaseContentPage();
        eimCaseContentPage.clickOnEditOrReworkAction();
    }

    @Then("^I assert that there are no subscribed queues on the Manage Subscribers screen$")
    public void iAssertThatThereAreNoSubscribedQueuesOnTheManageSubscribersScreen() {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        assertThat(manageSubscribersPage.isSubscribedQueuesSectionEmpty()).isTrue();
    }

    @Then("^I assert that there are no candidate queues on the Manage Subscribers screen$")
    public void iAssertThatThereAreNoCandidateQueuesOnTheManageSubscribersScreen() {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        assertThat(manageSubscribersPage.isCandidateQueuesSectionEmpty()).isTrue();
    }

    @Then("^I assert that the \"(.*)\" user is present on the Approver list"
            + " on the EIM: Submit Disclosure for Approval screen$")
    public void iAssertThatTheUserIsPresentOnTheApproverListOnTheEimSubmitDisclosureForApprovalScreen(String userName) {
        eimSubmitDisclosureForApprovalPage = EimSubmitDisclosureForApprovalPage.initPage();
        assertThat(eimSubmitDisclosureForApprovalPage.getUsersFromApproverDropdown()).contains(userName);
    }

    @When("^I filter locked entities by user login: \"(.*)\" on the Lock Manager screen$")
    public void iFilterLockedEntitiesByUserLoginOnTheLockManagerScreen(String userLogin) {
        lockManagerPage = LockManagerPage.initLockManagerPage();
        lockManagerPage.searchForUser(userLogin);
    }

    @Then("^I assert that all locked entities contain the \"(.*)\" value in the Locked by User column"
            + " on the Lock Manager screen$")
    public void iAssertThatAllLockedEntitiesContainTheValueInTheLockedByUserColumnOnTheLockManagerScreen(
            String lockedByUserValue) {
        lockManagerPage = LockManagerPage.initLockManagerPage();
        assertThat(lockManagerPage.doAllEntitiesContainGivenLockedByUserValue(lockedByUserValue)).isTrue();
    }

    @When("^I select all locked entities on the Lock Manager screen$")
    public void iSelectAllLockedEntitiesOnTheLockManagerScreen() {
        lockManagerPage = LockManagerPage.initLockManagerPage();
        lockManagerPage.selectAllLocks();
    }

    @When("^I click on the \"(.*)\" button on the User Details screen$")
    public void iClickOnTheButtonOnTheUserDetailsScreen(String buttonName) {
        userDetailsPage = UserDetailsPage.initUserDetailPage();
        userDetailsPage.clickOnButton(buttonName);
    }

    @When("^I click on the \"(.*)\" button on the Group Details screen$")
    public void iClickOnTheButtonOnTheGroupDetailsScreen(String buttonName) {
        groupDetailsPage = GroupDetailsPage.initGroupDetailsPage();
        groupDetailsPage.clickOnButton(buttonName);
    }

    @Then("^I assert that I cannot see the \"(.*)\" action button on the My Tasks Daily View screen$")
    public void iAssertThatICannotSeeTheActionButtonOnTheMyTasksDailyViewScreen(String actionName) {
        myTasksDailyViewPage = MyTasksDailyViewPage.initMyTasksDailyViewPage();
        assertThat(myTasksDailyViewPage.isActionButtonPresent(actionName)).isFalse();
    }

    @Then("^I assert that I cannot see the \"(.*)\" action button in the \"(.*)\" section"
            + " on the My Tasks Weekly View screen$")
    public void iAssertThatICannotSeeTheActionButtonInTheSectionOnTheMyTasksWeeklyViewScreen(
            String actionName, String sectionName) {
        myTasksWeeklyViewPage = MyTasksWeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(myTasksWeeklyViewPage.isActionButtonPresentInSection(actionName, sectionName)).isFalse();
    }

    @Then("^I assert that I cannot see the \"(.*)\" action button on the My Tasks Overdue screen$")
    public void iAssertThatICannotSeeTheActionButtonOnTheMyTasksOverdueScreen(String actionName) {
        myTasksOverduePage = MyTasksOverduePage.initMyTasksOverduePage();
        assertThat(myTasksOverduePage.isActionButtonPresent(actionName)).isFalse();
    }

    @Then("^I assert that I cannot see the \"(.*)\" action button on the My Delegated Tasks Daily View screen$")
    public void iAssertThatICannotSeeTheActionButtonOnTheMyDelegatedTasksDailyViewScreen(String actionName) {
        myDelegatedTasksDailyViewPage = MyDelegatedTasksDailyViewPage.initMyDelegatedTasksDailyViewPage();
        assertThat(myDelegatedTasksDailyViewPage.isActionButtonPresent(actionName)).isFalse();
    }

    @Then("^I assert that I cannot see the \"(.*)\" action button in the \"(.*)\" section"
            + " on the My Delegated Tasks Weekly View screen$")
    public void iAssertThatICannotSeeTheActionButtonInTheSectionOnTheMyDelegatedTasksWeeklyViewScreen(
            String actionName, String sectionName) {
        myDelegatedTasksWeeklyViewPage = MyDelegatedTasksWeeklyViewPage.initMyDelegatedTasksWeeklyViewPage();
        assertThat(myDelegatedTasksWeeklyViewPage.isActionButtonPresentInSection(actionName, sectionName)).isFalse();
    }

    @Then("^I assert that I cannot see the \"(.*)\" action button on the My Delegated Tasks Overdue screen$")
    public void iAssertThatICannotSeeTheActionButtonOnTheMyDelegatedTasksOverdueScreen(String actionName) {
        myDelegatedTasksOverduePage = MyDelegatedTasksOverduePage.initMyDelegatedTasksOverduePage();
        assertThat(myDelegatedTasksOverduePage.isActionButtonPresent(actionName)).isFalse();
    }

    @Then("^I assert that I cannot see the \"(.*)\" action button on the AML Alert Details screen$")
    public void iAssertThatICannotSeeTheActionButtonOnTheAmlAlertDetailsScreen(String actionName) {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        assertThat(alertDetailsAmlPage.isElementPresent(actionName)).isFalse();
    }

    @When("^I select the first alert under the AML Alerts tab on the AML Alert Details screen$")
    public void iSelectTheFirstAlertUnderTheAMLAlertsTabOnTheAmlAlertDetailsScreen() {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        alertDetailsAmlPage.selectFirstAlertInAmlAlertsTable();
    }

    @Then("^I assert that I cannot see the Save button in the Add Note pop-up window on the AML Alert Details screen$")
    public void iAssertThatICannotSeeTheSaveButtonInTheAddNotePopUpWindowOnTheAmlAlertDetailsScreen() {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        assertThat(alertDetailsAmlPage.isElementPresent("Save [Add Note pop-up window]")).isFalse();
    }

    @When("^I click on the Cancel button in the Add Note pop-up window on the AML Alert Details screen$")
    public void iClickOnTheCancelButtonInTheAddNotePopUpWindowOnTheAmlAlertDetailsScreen() {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        alertDetailsAmlPage.clickOnActionButton("Cancel [Add Note pop-up window]");
    }

    @Then("^I assert that I cannot save the alert's details on the SM AML Alert Details screen$")
    public void iAssertThatICannotSaveTheAlertsDetailsOnTheSmAmlAlertDetailsScreen() {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        assertThat(alertDetailsAmlPage.isElementPresent("Save [Alert Management tab]")).isFalse();
    }

    @When("^I select the first match in the Alert Detection table on the SM AML Alert Details screen$")
    public void iSelectTheFirstMatchInTheAlertDetectionTableOnTheSmAmlAlertDetailsScreen() {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        alertDetailsAmlPage.selectFirstMatchInAlertDetectionTable();
    }

    @Then("^I assert that I cannot see the Save button in the False Positive pop-up window"
            + " on the SM AML Alert Details screen$")
    public void iAssertThatICannotSeeTheSaveButtonInTheFalsePositivePopUpWindowOnTheSmAmlAlertDetailsScreen() {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        assertThat(alertDetailsAmlPage.isElementPresent("Save [False Positive pop-up window]")).isFalse();
    }

    @When("^I click on the Cancel button in the False Positive pop-up window on the SM AML Alert Details screen$")
    public void iClickOnTheCancelButtonInTheFalsePositivePopUpWindowOnTheSmAmlAlertDetailsScreen() {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        alertDetailsAmlPage.clickOnActionButton("Cancel [False Positive pop-up window]");
    }

    @Then("^I assert that I cannot see the Save button in the Invest Comment section"
            + " on the SM AML Alert Details screen$")
    public void iAssertThatICannotSeeTheSaveButtonInTheInvestCommentSectionOnTheSmAmlAlertDetailsScreen() {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        assertThat(alertDetailsAmlPage.isElementPresent("Save [Invest. Comment section]")).isFalse();
    }

    @Then("^I assert that I cannot see the \"(.*)\" action button on the AML Case Details screen$")
    public void iAssertThatICannotSeeTheActionButtonOnTheAmlCaseDetailsScreen(String actionName) {
        caseDetailsAmlPage = CaseDetailsAmlPage.initCaseDetailsAmlPage();
        assertThat(caseDetailsAmlPage.isActionButtonPresent(actionName)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" action button is inactive on the AML Case Details screen$")
    public void iAssertThatTheActionButtonIsInactiveOnTheAmlCaseDetailsScreen(String actionName) {
        caseDetailsAmlPage = CaseDetailsAmlPage.initCaseDetailsAmlPage();
        assertThat(caseDetailsAmlPage.isActionButtonActive(actionName)).isFalse();
    }

    @When("^I click on the Add Note action button in the Assemble and View Case Information section"
            + " on the AML Case Details screen$")
    public void iClickOnTheAddNoteActionButtonInTheAssembleAndViewCaseInformationSectionOnTheAmlCaseDetailsScreen() {
        caseDetailsAmlPage = CaseDetailsAmlPage.initCaseDetailsAmlPage();
        caseDetailsAmlPage.clickOnActionButton("Add Note [Assemble and View Case Information section]");
    }

    @When("^I click on the Add Note action button under the Notes tab on the AML Case Details screen$")
    public void iClickOnTheAddNoteActionButtonUnderTheNotesTabOnTheAmlCaseDetailsScreen() {
        caseDetailsAmlPage = CaseDetailsAmlPage.initCaseDetailsAmlPage();
        caseDetailsAmlPage.clickOnActionButton("Add Note [Notes tab]");
    }

    @Then("^I assert that I cannot see the Save button in the Add Note pop-up window on the AML Case Details screen$")
    public void iAssertThatICannotSeeTheSaveButtonInTheAddNotePopUpWindowOnTheAmlCaseDetailsScreen() {
        caseDetailsAmlPage = CaseDetailsAmlPage.initCaseDetailsAmlPage();
        assertThat(caseDetailsAmlPage.isActionButtonPresent("Save [Add Note pop-up window]")).isFalse();
    }

    @When("^I click on the Cancel button in the Add Note pop-up window on the AML Case Details screen$")
    public void iClickOnTheCancelButtonInTheAddNotePopUpWindowOnTheAmlCaseDetailsScreen() {
        caseDetailsAmlPage = CaseDetailsAmlPage.initCaseDetailsAmlPage();
        caseDetailsAmlPage.clickOnActionButton("Cancel [Add Note pop-up window]");
    }

    @When("^I click on the \"(.*)\" action button on the AML Case Details screen$")
    public void iClickOnTheActionButtonOnTheAmlCaseDetailsScreen(String actionName) {
        caseDetailsAmlPage = CaseDetailsAmlPage.initCaseDetailsAmlPage();
        caseDetailsAmlPage.clickOnActionButton(actionName);
    }

    @When("^I click on the Cancel button in the New Associated Party pop-up window on the AML Case Details screen$")
    public void iClickOnTheCancelButtonInTheNewAssociatedPartyPopUpWindowOnTheAmlCaseDetailsScreen() {
        caseDetailsAmlPage = CaseDetailsAmlPage.initCaseDetailsAmlPage();
        caseDetailsAmlPage.clickOnActionButton("Cancel [New Associated Party pop-up window]");
    }

    @Then("^I assert that I cannot see the \"(.*)\" action button on the AML Alert Tasks screen$")
    public void iAssertThatICannotSeeTheActionButtonOnTheAmlAlertTasksScreen(String actionName) {
        amlAlertTasksPage = AmlAlertTasksPage.initAmlAlertTasksPage();
        assertThat(amlAlertTasksPage.isActionButtonPresent(actionName)).isFalse();
    }

    @Then("^I assert that I cannot see the \"(.*)\" action button on the AML Alert Subjects screen$")
    public void iAssertThatICannotSeeTheActionButtonOnTheAmlAlertSubjectsScreen(String actionName) {
        amlAlertSubjectsPage = AmlAlertSubjectsPage.initAmlAlertSubjectsPage();
        assertThat(amlAlertSubjectsPage.isActionButtonPresent(actionName)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" action button is inactive on the AML Alert Subjects screen$")
    public void iAssertThatTheActionButtonIsInactiveOnTheAmlAlertSubjectsScreen(String actionName) {
        amlAlertSubjectsPage = AmlAlertSubjectsPage.initAmlAlertSubjectsPage();
        assertThat(amlAlertSubjectsPage.isActionButtonActive(actionName)).isFalse();
    }

    @When("^I click on the \"(.*)\" action button on the AML Alert Subjects screen$")
    public void iClickOnTheActionButtonOnTheAmlAlertSubjectsScreen(String actionName) {
        amlAlertSubjectsPage = AmlAlertSubjectsPage.initAmlAlertSubjectsPage();
        amlAlertSubjectsPage.clickOnActionButton(actionName);
    }

    @Then("^I assert that I cannot see the \"(.*)\" action button on the AML Alert Entities screen$")
    public void iAssertThatICannotSeeTheActionButtonOnTheAmlAlertEntitiesScreen(String actionName) {
        amlAlertEntitiesPage = AmlAlertEntitiesPage.initAmlAlertEntitiesPage();
        assertThat(amlAlertEntitiesPage.isActionButtonPresent(actionName)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" action button is inactive on the AML Alert Entities screen$")
    public void iAssertThatTheActionButtonIsInactiveOnTheAmlAlertEntitiesScreen(String actionName) {
        amlAlertEntitiesPage = AmlAlertEntitiesPage.initAmlAlertEntitiesPage();
        assertThat(amlAlertEntitiesPage.isActionButtonActive(actionName)).isFalse();
    }

    @When("^I click on the \"(.*)\" action button on the AML Alert Entities screen$")
    public void iClickOnTheActionButtonOnTheAmlAlertEntitiesScreen(String actionName) {
        amlAlertEntitiesPage = AmlAlertEntitiesPage.initAmlAlertEntitiesPage();
        amlAlertEntitiesPage.clickOnActionButton(actionName);
    }

    @When("^I select the first alert under the Related Alerts tab on the AML Alert Entities screen$")
    public void iSelectTheFirstAlertUnderTheRelatedAlertsTabOnTheAmlAlertEntitiesScreen() {
        amlAlertEntitiesPage = AmlAlertEntitiesPage.initAmlAlertEntitiesPage();
        amlAlertEntitiesPage.selectFirstAlertInRelatedAlertsTable();
    }

    @Then("^I assert that I cannot see the \"(.*)\" action button on the AML Alert Content screen$")
    public void iAssertThatICannotSeeTheActionButtonOnTheAmlAlertContentScreen(String actionName) {
        amlAlertContentPage = AmlAlertContentPage.initAmlAlertContentPage();
        assertThat(amlAlertContentPage.isActionButtonPresent(actionName)).isFalse();
    }

    @When("^I click on the \"(.*)\" action button on the AML Alert Content screen$")
    public void iClickOnTheActionButtonOnTheAmlAlertContentScreen(String actionName) {
        amlAlertContentPage = AmlAlertContentPage.initAmlAlertContentPage();
        amlAlertContentPage.clickOnActionButton(actionName);
    }

    @Then("^I assert that I cannot see the \"(.*)\" action button on the AML Case Tasks screen$")
    public void iAssertThatICannotSeeTheActionButtonOnTheAmlCaseTasksScreen(String actionName) {
        amlCaseTasksPage = AmlCaseTasksPage.initAmlCaseTasksPage();
        assertThat(amlCaseTasksPage.isActionButtonPresent(actionName)).isFalse();
    }

    @Then("^I assert that I cannot see the \"(.*)\" action button on the AML Case Content screen$")
    public void iAssertThatICannotSeeTheActionButtonOnTheAmlCaseContentScreen(String actionName) {
        amlCaseContentPage = AmlCaseContentPage.initAmlCaseContentPage();
        assertThat(amlCaseContentPage.isActionButtonPresent(actionName)).isFalse();
    }

    @When("^I click on the \"(.*)\" action button on the AML Case Content screen$")
    public void iClickOnTheActionButtonOnTheAmlCaseContentScreen(String actionName) {
        amlCaseContentPage = AmlCaseContentPage.initAmlCaseContentPage();
        amlCaseContentPage.clickOnActionButton(actionName);
    }

    @Then("^I assert that the Save action button is inactive on the AML Case Narrative screen$")
    public void iAssertThatTheSaveActionButtonIsInactiveOnTheAmlCaseNarrativeScreen() {
        amlCaseNarrativePage = AmlCaseNarrativePage.initAmlCaseNarrativePage();
        assertThat(amlCaseNarrativePage.isSaveButtonActive()).isFalse();
    }

    @Then("^I assert that I cannot see any active workflow action button under the \"(.*)\" tab"
            + " on the AML Case Entities screen$")
    public void iAssertThatICannotSeeAnyActiveWorkflowActionButtonUnderTheTabOnTheAmlCaseEntitiesScreen(String tab) {
        amlCaseEntitiesPage = AmlCaseEntitiesPage.initAmlCaseEntitiesPage();
        assertThat(amlCaseEntitiesPage.isAnyActiveWorkflowActionButtonPresentInTab(tab)).isFalse();
    }

    @Then("^I assert that I cannot see any active workflow action button under the \"(.*)\" tab"
            + " on the AML Case Subjects screen$")
    public void iAssertThatICannotSeeAnyActiveWorkflowActionButtonUnderTheTabOnTheAmlCaseSubjectsScreen(String tab) {
        amlCaseSubjectsPage = AmlCaseSubjectsPage.initAmlCaseSubjectsPage();
        assertThat(amlCaseSubjectsPage.isAnyActiveWorkflowActionButtonPresentInTab(tab)).isFalse();
    }

    @Then("^I assert that I cannot see the \"(.*)\" action button on the AML Case Subjects screen$")
    public void iAssertThatICannotSeeTheActionButtonOnTheAmlCaseSubjectsScreen(String actionName) {
        amlCaseSubjectsPage = AmlCaseSubjectsPage.initAmlCaseSubjectsPage();
        assertThat(amlCaseSubjectsPage.isActionButtonPresent(actionName)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" action button is inactive on the AML Case Subjects screen$")
    public void iAssertThatTheActionButtonIsInactiveOnTheAmlCaseSubjectsScreen(String actionName) {
        amlCaseSubjectsPage = AmlCaseSubjectsPage.initAmlCaseSubjectsPage();
        assertThat(amlCaseSubjectsPage.isActionButtonActive(actionName)).isFalse();
    }

    @When("^I click on the \"(.*)\" action button on the AML Case Subjects screen$")
    public void iClickOnTheActionButtonOnTheAmlCaseSubjectsScreen(String actionName) {
        amlCaseSubjectsPage = AmlCaseSubjectsPage.initAmlCaseSubjectsPage();
        amlCaseSubjectsPage.clickOnActionButton(actionName);
    }

    @When("^I click on the first name in the \"(.*)\" table on the AML Case Subjects screen$")
    public void iClickOnTheFirstNameInTheTableOnTheAmlCaseSubjectsScreen(String subjectsTable) {
        amlCaseSubjectsPage = AmlCaseSubjectsPage.initAmlCaseSubjectsPage();
        amlCaseSubjectsPage.clickOnFirstNameInSubjectsTable(subjectsTable);
    }

    @When("^I click on the first name in the \"(.*)\" table on the AML Alert Subjects screen$")
    public void iClickOnTheFirstNameInTheTableOnTheAmlAlertSubjectsScreen(String subjectsTable) {
        amlAlertSubjectsPage = AmlAlertSubjectsPage.initAmlAlertSubjectsPage();
        amlAlertSubjectsPage.clickOnFirstNameInSubjectsTable(subjectsTable);
    }

    @When("^I click on the first \"(.*)\" value in the results table on the AML Alert Entities screen$")
    public void iClickOnTheFirstValueInTheResultsTableOnTheAmlAlertEntitiesScreen(String value) {
        amlAlertEntitiesPage = AmlAlertEntitiesPage.initAmlAlertEntitiesPage();
        amlAlertEntitiesPage.clickOnFirstValueInResultsTable(value);
    }

    @Then("^I assert that the Unlink action button is inactive on the AML Case Entities screen$")
    public void iAssertThatTheUnlinkActionButtonIsInactiveOnTheAmlCaseEntitiesScreen() {
        amlCaseEntitiesPage = AmlCaseEntitiesPage.initAmlCaseEntitiesPage();
        assertThat(amlCaseEntitiesPage.isUnlinkActionButtonActive()).isFalse();
    }

    @When("^I click on the first \"(.*)\" value in the results table on the AML Case Entities screen$")
    public void iClickOnTheFirstValueInTheResultsTableOnTheAmlCaseEntitiesScreen(String value) {
        amlCaseEntitiesPage = AmlCaseEntitiesPage.initAmlCaseEntitiesPage();
        amlCaseEntitiesPage.clickOnFirstValueInResultsTable(value);
    }

    @When("^I perform the \"(.*)\" key action on the WLM SEPA Batch Alert Details screen$")
    public void iPerformTheKeyActionOnTheWlmSepaBatchAlertDetailsScreen(String actionName) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        alertDetailsWlmSepaPage.selectKeyActionButton(actionName);
    }

    @Then("^I assert that the alert workflow status is \"(.*)\" on the WLM SEPA Batch Alert Details screen$")
    public void iAssertThatTheAlertWorkflowStatusIsOnTheWlmSepaBatchAlertDetailsScreen(String status) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.getKeyActionsSectionHeader()).contains(status);
    }

    @When("^I confirm the review for all matches on the WLM SEPA Batch Alert Details screen$")
    public void iConfirmTheReviewForAllMatchesOnTheWlmSepaBatchAlertDetailsScreen() {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        alertDetailsWlmSepaPage.confirmReviewForAllMatches();
    }

    @Then("^I assert that I cannot see the \"(.*)\" key action button on the WLM SEPA Batch Alert Details screen$")
    public void iAssertThatICannotSeeTheKeyActionButtonOnTheWlmSepaBatchAlertDetailsScreen(String actionName) {
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(alertDetailsWlmSepaPage.isKeyActionButtonDisplayed(actionName)).isFalse();
    }

    @When("^I perform the \"(.*)\" key action on the WLM SWIFT Alert Details screen$")
    public void iPerformTheKeyActionOnTheWlmSwiftAlertDetailsScreen(String actionName) {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        alertDetailsWlmSwiftPage.selectKeyActionButton(actionName);
    }

    @Then("^I assert that the alert workflow status is \"(.*)\" on the WLM SWIFT Alert Details screen$")
    public void iAssertThatTheAlertWorkflowStatusIsOnTheWlmSwiftAlertDetailsScreen(String status) {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        assertThat(alertDetailsWlmSwiftPage.getKeyActionsSectionHeader()).contains(status);
    }

    @When("^I confirm the review for all matches on the WLM SWIFT Alert Details screen$")
    public void iConfirmTheReviewForAllMatchesOnTheWlmSwiftAlertDetailsScreen() {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        alertDetailsWlmSwiftPage.confirmReviewForAllMatches();
    }

    @Then("^I assert that I cannot see the \"(.*)\" key action button on the WLM SWIFT Alert Details screen$")
    public void iAssertThatICannotSeeTheKeyActionButtonOnTheWlmSwiftAlertDetailsScreen(String actionName) {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        assertThat(alertDetailsWlmSwiftPage.isKeyActionButtonDisplayed(actionName)).isFalse();
    }

    @Then("^I assert that match outcomes are empty on WLM SWIFT Alert Details screen$")
    public void iAssertThatMatchOutcomesAreEmptyOnWlmSwiftAlertDetailsScreen() {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        assertThat(alertDetailsWlmSwiftPage.getListOfOutcomes()).isEmpty();
    }

    @Then("^I assert that audit log contains entry with following data on WLM SWIFT Alert Details Screen$")
    public void iAssertThatAuditLogContainsEntryWithFollowingDataOnWlmSwiftAlertDetailsScreen(DataTable dataTable) {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(alertDetailsWlmSwiftPage.getCommonRowsInAuditLogTable(expected)).containsAllIn(expected);
    }

    @Then("^I assert that Outcome dropdown contains following options on WLM SWIFT Alert Details screen:$")
    public void iAssertThatOutcomeDropdownContainsFollowingOptionsOnWlmSwiftAlertDetailsScreen(DataTable dataTable) {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        List<String> expectedOptions = dataTable.asList(String.class);
        for (String expectedOption : expectedOptions) {
            assertThat(alertDetailsWlmSwiftPage.getListOfOutcomeDropdownOptions())
                    .contains(expectedOption);
        }
    }

    @When("^I sort results by \"(.*)\" \"(.*)\" on All Alerts screen$")
    public void iSortResultsByOnAllAlertsScreen(String field, String filteringDirection) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.sortResults(field, filteringDirection);
    }

    @Then("^I assert that SWIFT message \"(.*)\" hit \"(.*)\" check on \"(.*)\" on \"(.*)\" data$")
    public void iAssertThatSwiftMessageHitCheckOnOnData(String txnId, String check, String index, String matchData)
            throws SQLException {
        Map<String, String> expectedRow = new HashMap<>();
        expectedRow.put("CHECK_NAME", check);
        expectedRow.put("INDEX_NAME", index);
        expectedRow.put("MATCH_DATA", matchData);
        assertThat(Queries.getChecksWithIndexesAndMatchDataByTxnId(txnId)).contains(expectedRow);
    }

    @When("^I select the Datasource \"(.*)\" on Add Payment to CPL screen$")
    public void iSelectTheDatasourceOnAddPaymentToCPLScreen(String datasource) {
        addPaymentToCplPage = AddPaymentToCplPage.initAddPaymentToCplPage();
        addPaymentToCplPage.selectDatasource(datasource);
    }

    @Then("^I assert that Request created successfully on Add Payment to CPL screen$")
    public void iAssertThatRequestCreatedSuccessfullyOnAddPaymentToCPLScreen() {
        addPaymentToCplPage = AddPaymentToCplPage.initAddPaymentToCplPage();
        assertThat(addPaymentToCplPage.isRequestCreatedSuccessfully()).isTrue();
    }

    @When("^I delete every row with country name equal to \"(.*)\" on Standard Lists screen$")
    public void iDeleteEveryRowWithCountryNameEqualToOnStandardListsScreen(String phrase) throws Throwable {
        standardListsPage = StandardListsPage.initStandardListsPage();
        standardListsPage.deleteEveryRowWithCountryNameEqualToPhrase(phrase);
    }

    @Given("^I have a real time SWIFT message named \"(.*)\" with IDs:$")
    public void iHaveARealTimeSWIFTMessageNamedWithIDs(String name, DataTable dataTable) {
        SvnClient svnClient = new SvnClient();
        List<String> filenames = dataTable.asList(String.class).stream()
                .map(id -> {
                    svnClient.checkIfAtMessageFromSvnIsNotEmpty(name + id + ".xml");
                    return name + id;
                })
                .collect(Collectors.toList());
        norkomlogUtils.setMessagesFilesNames(filenames);
        norkomlogUtils.setMessageName(name);
    }

    @Given("^I have a real time SWIFT message named \"(.*)\" with IDs: \"(.*)\" as string$")
    public void iHaveARealTimeSWIFTMessageNamedWithIDsAsString(String name, String ids) {
        SvnClient svnClient = new SvnClient();
        List<String> filenames = Arrays.asList(ids.split(",")).stream()
                .map(id -> {
                    svnClient.checkIfAtMessageFromSvnIsNotEmpty(name + id + ".txt");
                    return name + id;
                })
                .collect(Collectors.toList());
        norkomlogUtils.setMessagesFilesNames(filenames);
        norkomlogUtils.setMessageName(name);
    }

    @Then("^I am sending the real time SWIFT messages to MQ server$")
    public void iAmSendingTheRealTimeSwiftMessageToMQServer() throws Throwable {
        Utils utils = new Utils();
        SvnClient svnClient = new SvnClient();
        List<MqMessage> list = svnClient.getAtMessagesFromFileFromSvn(norkomlogUtils.getMessagesFilesNames());
        utils.putMsgsInQueue(getMqRtQueueName(), list);
    }

    @Given("^Norkomlog file is downloaded and saved as \"(.*)\"$")
    public void norkomlogFileIsDownloadedAndSavedAs(String filename) throws IOException {
        norkomlogUtils.getLogFromServer(filename);
    }

    @When("^Transformed messages are stored in \"(.*)\" file$")
    public void transformedMessagesAreStoredInFile(String filename) {
        Path tempPath = Paths.get(filename);
        Path path = Paths.get(tempPath.getParent() + "/" + LocalDate.now() + "/" + tempPath.getFileName());
        File logFile = new File(String.valueOf(path));
        norkomlogUtils.setLogFileName(String.valueOf(path));
        assertThat(logFile.exists()).isTrue();
    }

    @Then("^Messages are parsed into a list$")
    public void messagesAreParsedIntoAList() throws IOException {
        norkomlogUtils.setTransformedSwiftMessagesFromFile();
    }

    @Then("^Following data is stored in data source fields of message:$")
    public void followingDataIsStoredInDataSourceFieldsOfMessage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        assertThat(norkomlogUtils.checkTransformationOfMessage(list)).isTrue();
    }

    @Then("^I check that search result contains multiple alerts on All Alerts page$")
    public void iCheckThatSearchResultContainsMultipleAlertsOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.checkMultipleSearchResults()).isTrue();
    }

    @When("^I select the Complete SWIFT message tab$")
    public void iSelectTheCompleteSwiftMessageTab() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.selectCompleteSwiftMessageTab();
    }

    @Then("^I count the Alerts with \"(.*)\" ID after sending test message on All Alerts Page$")
    public void iCountTheAlertsWithIdAfterSendingTestMessageOnAllAlertsPage(String id) throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.countElementsWithID(id)).isTrue();
    }

    @Then("^I count the Alerts with \"(.*)\" ID before sending test message on All Alerts Page$")
    public void iCountTheAlertsWithIdBeforeSendingTestMessageOnAllAlertsPage(String id) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.countAlertsBeforeMsg(id);
    }

    @When("^I take \"(.*)\" action on Action Comment Section and staying on the current alert$")
    public void iTakeActionOnActionCommentSectionAndStayingOnTheCurrentAlert(String action) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.actionCommentSectionAction(action);
    }

    @When("^I switch to CSS Watchlist Manager view on All Alerts page$")
    public void iSwitchToCssWatchlistManagerViewOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.switchToCssWatchlistManagerView();
    }

    @When("^I provide and submit a search criteria on CSS Watchlist Manager search screen$")
    public void iProvideAndSubmitASearchCriteriaOnCssWatchlistManagerSearchScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(list);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillAllAlertsFields(simpleSupport.getAllAlerts());
    }

    @When("^I provide \"(.*)\" outcome and outcome comment on Alert Details Screen$")
    public void iProvideOutcomeAndOutcomeCommentOnAlertDetailsScreen(String outcome) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.selectOutcomeAndAddComment(outcome);
    }

    @When("^I perform the \"(.*)\" key action on the CSS Alert Details Screen$")
    public void iPerformTheKeyActionOnTheCssAlertDetailsScreen(String action) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.performKeyAction(action);
    }

    @Then("^I assert that the alert status is \"(.*)\" on the CSS Alert Details screen$")
    public void iAssertThatTheAlertStatusIsOnTheCssAlertDetailsScreen(String status) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.getCssAlertStatus()).contains(status);
    }

    @Then("^I assert that latest entry in the Audit Log contains the following data on the CSS Alert Details screen:$")
    public void iAssertThatLatestEntryInTheAuditLogContainsTheFollowingDataOnTheCssAlertDetailsScreen(
            DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        assertThat(list.get(0).get("Action")).isEqualTo(alertDetailsWlmSepaPage
                .getActionValueFromLatestAuditLogEntry());
        assertThat(list.get(0).get("From Status")).isEqualTo(alertDetailsWlmSepaPage
                .getFromStatusValueFromLatestAuditLogEntry());
        assertThat(list.get(0).get("To Status")).isEqualTo(alertDetailsWlmSepaPage
                .getToStatusValueFromLatestAuditLogEntry());
    }

    @When("^I filter results by selecting the \"(.*)\" value from \"(.*)\" column$")
    public void iFilterResultsBySelectingTheValueFromColumn(String value, String columnName) {
        Utils utils = new Utils();
        utils.selectResultFromTheColumnDropdown(columnName, value);
    }

    @Then("^I assert that Audit log contains following action, before and after statuses on Alert Details Page:$")
    public void iAssertThatAuditLogContainsFollowingActionAndBeforeAfterStatusesOnAlertDetailsPage(
            DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        if (alertDetailsWlmSepaPage.getFirstRowComment().contains("Autotest comment")) {
            assertThat(list.get(0).get("Action")).isEqualTo(alertDetailsWlmSepaPage
                    .getActionValueFromLatestAuditLogEntry());
            assertThat(list.get(0).get("From Status")).isEqualTo(alertDetailsWlmSepaPage
                    .getFromStatusValueFromLatestAuditLogEntry());
            assertThat(list.get(0).get("To Status")).isEqualTo(alertDetailsWlmSepaPage
                    .getToStatusValueFromLatestAuditLogEntry());
        } else {
            assertThat(list.get(0).get("Action")).isEqualTo(alertDetailsWlmSepaPage
                    .getActionValueFromLatestAuditLogEntry2());
            assertThat(list.get(0).get("From Status")).isEqualTo(alertDetailsWlmSepaPage
                    .getFromStatusValueFromLatestAuditLogEntry2());
            assertThat(list.get(0).get("To Status")).isEqualTo(alertDetailsWlmSepaPage
                    .getToStatusValueFromLatestAuditLogEntry2());
        }
    }

    @Then("^I assert that latest entry in the Audit Log contains following data on CSS Batch Alert Details screen:$")
    public void iAssertThatLatestEntryInTheAuditLogContainsFollowingDataOnCssBatchAlertDetailsScreen(
            DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        alertDetailsSaPepBatchPage = AlertDetailsSaPepBatchPage.initAlertDetailsSaPepBatchPage();
        alertDetailsSaPepBatchPage.openAuditLog();
        if (list.get(0).get("Action").isEmpty() || list.get(0).get("Action").equals(" ")) {
            assertThat((alertDetailsSaPepBatchPage.getActionValueFromLatestAuditLogEntry().isEmpty()));
        } else {
            assertThat(list.get(0).get("Action").replace(" ", "")).isEqualTo(alertDetailsSaPepBatchPage
                    .getActionValueFromLatestAuditLogEntry());
        }
        assertThat(list.get(0).get("From Status")).isEqualTo(alertDetailsSaPepBatchPage
                .getFromStatusValueFromLatestAuditLogEntry());
        assertThat(list.get(0).get("To Status")).isEqualTo(alertDetailsSaPepBatchPage
                .getToStatusValueFromLatestAuditLogEntry());
        assertThat(list.get(0).get("Reason")).isEqualTo(alertDetailsSaPepBatchPage
                .getReasonValueFromLatestAuditLogEntry());
    }

    @Then("^I assert that Audit log contains latest action, before and after statuses on Alert Details Page:$")
    public void iAssertThatAuditLogContainsLatestFollowingActionBeforeAndAfterStatusesOnAlertDetailsPage(
            DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        alertDetailsWlmSepaPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
        if (list.get(0).get("Action").isEmpty() || list.get(0).get("Action").equals(" ")) {
            assertThat((alertDetailsWlmSepaPage.getActionValueFromLatestAuditLogEntry().isEmpty()));
        } else {
            assertThat(list.get(0).get("Action").replace(" ", "")).isEqualTo(alertDetailsWlmSepaPage
                    .getActionValueFromLatestAuditLogEntry());
        }
        assertThat(list.get(0).get("From Status")).isEqualTo(alertDetailsWlmSepaPage
                .getFromStatusValueFromLatestAuditLogEntry());
        assertThat(list.get(0).get("To Status")).isEqualTo(alertDetailsWlmSepaPage
                .getToStatusValueFromLatestAuditLogEntry());
    }

    @When("^I search for alert with \"(.*)\" on All Alerts Page$")
    public void iSearchForAlertWithOnAllAlertsPage(String customerName) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.searchCssAlertWithCustomerName(customerName);
    }

    @Then("^I assert that Customer Unique Id is matching the \"(.*)\" on the Alert Details Page$")
    public void iAssertThatCustomerUniqueIdIsMatchingTheExpectedIdOnTheAlertDetailsPage(String expectedId) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.presentExpectedIdEquals(expectedId)).isTrue();
    }

    @Then("^I assert that match exclusion flags are correct for customer on Alert Details Page$")
    public void iAssertThatMatchExclusionFlagsAreCorrectForCustomerOnAlertDetailsPage() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.excludedFlagIs()).isTrue();
    }

    @Then("^I search for alert with \"(.*)\" on All Alert Page$")
    public void iSearchForAlertWithIdOnAllAlertPage(String customerId) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.searchCssAlertWithCustomerId(customerId);
    }

    @When("^I enter \"([^\"]*)\" into Alert Identifier filter field on Customer Details screen$")
    public void iEnterIntoAlertIdentifierFilterFieldOnCustomerDetailsScreen(String alertId) {
        customersPage = CustomersPage.initCustomersPage();
        customersPage.filterByAlertIdentifier(alertId);
    }

    @When("^I open Zeppelin auto test section$")
    public void iOpenZeppelinAutoTestSection() throws InterruptedException {
        zeppelinPage = ZeppelinPage.initZeppelinPage();
        zeppelinPage.openNote(" AT ");
    }

    @When("^I run all Zeppelin paragraphs$")
    public void iRunAllZeppelinParagraphs(DataTable dataTable) throws InterruptedException {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        zeppelinPage = ZeppelinPage.initZeppelinPage();
        for (Map<String, String> row : list) {
            zeppelinPage.updateIteration(row.get("Profile Key"), row.get("Profile Key Short"));
        }
        zeppelinPage.runAll();
    }

    @Then("^I assert that Zeppelin table row is correct:$")
    public void iAssertThatZeppelinTableRowIsCorrect(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        zeppelinPage = ZeppelinPage.initZeppelinPage();
        for (Map<String, String> row : list) {
            zeppelinPage.isRowCorrect(row.get("Profile Key"), row.get("col1"),row.get("col2"));
            System.out.println((row.get("Profile Key") + "," + row.get("col1") + "," + row.get("col2") + " Correct" ));
        }
    }

    @When("^I filter Contributing Transactions by ID \"(.*)\" on AML Alert Details screen$")
    public void iFilterContributingTransactionsByIdOnAmlAlertDetailsScreen(String id) {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        alertDetailsAmlPage.filterById(id);
    }
}