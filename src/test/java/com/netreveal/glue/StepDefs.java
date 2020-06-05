package com.netreveal.glue;

import com.netreveal.pages.*;
import com.netreveal.pages.alertDetailsPages.AlertDetailsAmlManualPage;
import com.netreveal.pages.alertDetailsPages.AlertDetailsAmlPage;
import com.netreveal.pages.alertDetailsPages.AlertDetailsPage;
import com.netreveal.pages.alertDetailsPages.AlertDetailsWlmSwiftPage;
import com.netreveal.pages.caseDetailsPages.CaseDetailsAmlPage;
import com.netreveal.pages.caseDetailsPages.CaseDetailsPage;
import com.netreveal.pages.menuItems.administration.*;
import com.netreveal.pages.menuItems.backOffice.AccountsPage;
import com.netreveal.pages.menuItems.backOffice.CounterpartiesPage;
import com.netreveal.pages.menuItems.backOffice.CustomersPage;
import com.netreveal.pages.menuItems.commandAndControl.ConfigurationPage;
import com.netreveal.pages.menuItems.dashboards.AlertsDashboardPage;
import com.netreveal.pages.menuItems.groupWork.*;
import com.netreveal.pages.menuItems.myWork.*;
import com.netreveal.pages.menuItems.scenarioManagerAMLSuspiciousActivity.AmlScenarioManagerPage;
import com.netreveal.pages.menuItems.servicesManager.SendTestMessagePage;
import com.netreveal.pages.menuItems.watchlistManager.BatchProcessingPage;
import com.netreveal.pages.menuItems.watchlistManager.DowJonesPFAPage;
import com.netreveal.pages.menuItems.watchlistManager.StandardListsPage;
import com.netreveal.pages.userPages.UserDetailsPage;
import com.netreveal.pages.userPages.UserGroupDetailsPage;
import com.netreveal.pages.userPages.UserRoleDetailsPage;
import com.netreveal.pages.workflowsRelatedPages.EimApproveDisclosurePage;
import com.netreveal.pages.workflowsRelatedPages.EimDeclineDisclosurePage;
import com.netreveal.pages.workflowsRelatedPages.EimSubmitDisclosureForReworkPage;
import com.netreveal.support.*;
import com.netreveal.support.pages.User;
import cucumber.api.DataTable;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardOpenOption;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.*;
import java.util.concurrent.TimeUnit;

import static com.google.common.truth.Truth.assertThat;
import static com.netreveal.support.ScenarioDataContainer.Property.*;
import static com.util.Config.*;
import static org.awaitility.Awaitility.await;

public class StepDefs {
    private AccountsPage accountsPage;
    private AddChannelPage addChannelPage;
    private AlertDetailsAmlManualPage alertDetailsAmlManualPage;
    private AlertDetailsAmlPage alertDetailsAmlPage;
    private AlertDetailsPage alertDetailsPage;
    private AlertDetailsWlmSwiftPage alertDetailsWlmSwiftPage;
    private AlertingSubjectsPage alertingSubjectsPage;
    private AlertsDashboardPage alertsDashboardPage;
    private AllAlertsPage allAlertsPage;
    private AllCasesPage allCasesPage;
    private AllDisclosuresPage allDisclosuresPage;
    private AllMinorGroupsPage allMinorGroupsPage;
    private AllScreeningBatchesPage allScreeningBatchesPage;
    private AmlScenarioManagerPage amlScenarioManagerPage;
    private BatchProcessingPage batchProcessingPage;
    private CaseDetailsAmlPage caseDetailsAmlPage;
    private CaseDetailsPage caseDetailsPage;
    private ChangePasswordPage changePasswordPage;
    private CommonNetRevealPage commonNetRevealPage;
    private ConfigurationPage configurationPage;
    private CounterpartiesPage counterpartiesPage;
    private CreateAlertPage createAlertPage;
    private CreateCasePage createCasePage;
    private CreateGroupsPage createGroupsPage;
    private CreateMyMinorGroupsPage createMyMinorGroupsPage;
    private CreateUserPage createUserPage;
    private CustomersPage customersPage;
    private DisclosureNarrativePage disclosureNarrativePage;
    private DowJonesPFAPage dowJonesPFAPage;
    private EditChannelPage editChannelPage;
    private EimActionCommentPage eimActionCommentPage;
    private EimActionEscalatePage eimActionEscalatePage;
    private EimApproveDisclosurePage eimApproveDisclosurePage;
    private EimAuditLogSearchPage eimAuditLogSearchPage;
    private EimDeclineDisclosurePage eimDeclineDisclosurePage;
    private EimFileDisclosurePage eimFileDisclosurePage;
    private EimMyDisclosuresPage eimMyDisclosuresPage;
    private EimSearchAccountsPage eimSearchAccountsPage;
    private EimSearchAlertsPage eimSearchAlertsPage;
    private EimSearchCasesPage eimSearchCasesPage;
    private EimSearchDisclosuresPage eimSearchDisclosuresPage;
    private EimSearchSubjectsPage eimSearchSubjectsPage;
    private EimSearchTransactionsPage eimSearchTransactionsPage;
    private EimSubmitDisclosureForApprovalPage eimSubmitDisclosureForApprovalPage;
    private EimSubmitDisclosureForReworkPage eimSubmitDisclosureForReworkPage;
    private FreeTextSearchPage freeTextSearchPage;
    private GroupDetailsPage groupDetailsPage;
    private GroupsPage groupsPage;
    private InboxPage inboxPage;
    private LoginPage loginPage;
    private MainMenuPage mainMenuPage;
    private ManageQueuesPage manageQueuesPage;
    private ManageSubscribersPage manageSubscribersPage;
    private ManageWorkflowRulesPage manageWorkflowRulesPage;
    private MinorGroupDetailsPage minorGroupDetailsPage;
    private MyActiveAlertsPage myActiveAlertsPage;
    private MyActiveCasesPage myActiveCasesPage;
    private MyDisclosuresPage myDisclosuresPage;
    private MyNotificationsPage myNotificationsPage;
    private RolesPage rolesPage;
    private SearchEimUserPage searchEimUserPage;
    private SendTestMessagePage sendTestMessagePage;
    private SentNotificationsPage sentNotificationsPage;
    private SimpleSupport simpleSupport;
    private StandardListsPage standardListsPage;
    private TransactionWorklistPage transactionWorklistPage;
    private TransactionWorklistPreferencesPage transactionWorklistPreferencesPage;
    private UserDetailsPage userDetailsPage;
    private UserGroupDetailsPage userGroupDetailsPage;
    private UserPage userPage;
    private UserRoleDetailsPage userRoleDetailsPage;

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        loginPage = LoginPage.initLoginPage();
        loginPage = loginPage.get().open(getLoginURL());
    }

    @Then("^I am on the NetReveal LoginPage$")
    public void iAmOnTheNetRevealLoginPage() {
        assertThat(loginPage.getLoginFormTitle()).contains("Login");
    }

    @When("^I log into NetReveal as \"(.*)\"$")
    public void iLogIntoNetRevealAs(String userName) {
        simpleSupport = new SimpleSupport();
        simpleSupport.getLoginHelper().loginAsUser(userName, loginPage);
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

    @Then("^I search for the created user on the Users list$")
    public void iSearchForTheCreatedUserOnTheUsersList() {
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

    @Then("^Success message is displayed$")
    public void successMessageIsDisplayed() {
        Utils utils = new Utils();
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(utils.isElementPresent(commonNetRevealPage.getSuccess())).isTrue();
    }

    @Then("^The Action completed successfully message is displayed for all files from the SVN directory")
    public void theActionCompletedSuccessfullyMessageIsDisplayedForAllFilesFromTheSvnDirectory() {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        sendTestMessagePage.checkSuccessMessageForAllFilesInSvnMessageDirectory();
    }

    @When("^I search for alerts using default search parameters$")
    public void iSearchForAlertsUsingDefaultSearchParameters() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickSearch();
    }

    @Then("^I see at least: \"(.*)\" rows in Matching Alerts section on All Alerts screen$")
    public void iSeeAtLeastRowsInMatchingAlertsSectionOnAllAlertsScreen(String rowNumber) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.getListOfAlertsSearchResults().size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    @Then("^I see at least one alert in Matching Alerts section on All Alerts screen$")
    public void iSeeAtLeastOneAlertInMatchingAlertsSectionOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAnyAlertDisplayed()).isTrue();
    }

    @Then("^I see at least one case in Matching Cases section on All Cases screen$")
    public void iSeeAtLeastOneCaseInMatchingCasesSectionOnAllCasesScreen() {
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

    @When("^I open menu item: \"(.*)\"$")
    public void iOpenMenuItem(String pageName) {
        commonNetRevealPage = mainMenuPage.goToPage(pageName);
    }

    @Then("^I assert that the title of the page contains: \"(.*)\"$")
    public void iAssertThatTheTitleOfThePageContains(String title) {
        Utils utils = new Utils();
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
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
            mainMenuPage = MainMenuPage.initMainMenuPage();
            mainMenuPage.closeMenu();
            assertThat((commonNetRevealPage.getFooter().getText()).contains("NRK-HOM"));
        }
        assertThat(utils.isElementPresent(commonNetRevealPage.getError())).isFalse();
    }

    @When("^I search for \"(.*)\" using free text search$")
    public void iSearchForUsingFreeTextSearch(String name) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.searchUsingFreeTextSearch(name);
    }

    @Then("^I see \"(.*)\" as \"(.*)\" on search results$")
    public void iSeeAsOnSearchResults(String name, String type) {
        freeTextSearchPage = FreeTextSearchPage.initFreeTextSearchPage();
        assertThat(freeTextSearchPage.findRowMachingNameAndTypeInSearchResults(name, type) >= 0);
    }

    @Then("^I am able to open and close the show more section of the free text search$")
    public void iAmAbleToOpenAndCloseTheShowMoreSectionOfTheFreeTextSearch() {
        freeTextSearchPage = FreeTextSearchPage.initFreeTextSearchPage();
        freeTextSearchPage.openAndCloseTheShowMoreSectionOfTheFreeTextSearch();
    }

    @Then("^I verify that the customer: \"(.*)\" exists$")
    public void iVerifyThatTheCustomerExists(String customerName) {
        customersPage = CustomersPage.initCustomersPage();
        assertThat(customersPage.verifyCustomerExists(customerName));
    }

    @Then("^I verify that the account: \"(.*)\" exists$")
    public void iVerifyThatTheAccountExists(String accountName) {
        accountsPage = AccountsPage.initAccountsPage();
        assertThat(accountsPage.verifyCustomerExists(accountName));
    }

    @Then("^I see multiple Organization Unit on Create Alert screen:$")
    public void iSeeMultipleOrganizationUnitOnCreateAlertScreen(DataTable dataTable) {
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

    @Then("^I see successfully created Manual Alert with alert ID, status and description$")
    public void iSeeSuccessfullyCreatedManualAlertWithAlertIDStatusAndDescription() {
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
        utils.scpDownload(getNordeaQaBatchWatchlistDirectory(), getNordeaQaBatchHostname(), path.toString());
        utils.unzip(path.toString(), unzipPath);
    }

    @Then("^The Dow Jones list is imported successfully$")
    public void theDowJonesListIsImportedSuccessfully() {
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

    @Then("^I check if there is a word \"(.*)\" in the file \"(.*)\"$")
    public void iCheckIfThereIsAWordInTheFile(String word, String filePath) throws IOException {
        Path tempPath = Paths.get(filePath);
        Path path = Paths.get(tempPath.getParent() + "/" + LocalDate.now() + "/" + tempPath.getFileName());
        assertThat(new Utils().isWordInTheFile(word, path)).isFalse();
    }

    @Given("^I have file \"(.*)\" available in SVN$")
    public void iHaveFileAvailableInSVN(String filename) {
        assertThat(new SvnClient().getMessageFromFileFromSvn(filename)).isNotEmpty();
    }

    @Given("^I have file \"(.*)\" available in SVN testBox directory$")
    public void iHaveFileAvailableInSVNTestBoxDirectory(String filename) {
        assertThat(new SvnClient().getMessageFromFileFromSvn(filename, getSvnMessageDirectory() + "/testBox"))
                .isNotEmpty();
    }

    @Given("^I have file \"(.*)\" available in SVN directory \"(.*)\"$")
    public void iHaveFileAvailableInSVNDirectory(String filename, String directory) {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        assertThat(sendTestMessagePage.getMessageFromFileFromSvn(filename,
                getSvnMessageDirectory() + "/" + directory)).isNotEmpty();
    }

    @When("^I send this \"(.*)\" through NetReveal SVN$")
    public void iSendThisThroughNetRevealSVN(String filename) {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        sendTestMessagePage.sendRealTimeMessageFromFileFromSvn(filename);
    }

    @When("^The message gets successfully processed$")
    public void theMessageGetsSuccessfullyProcessed() {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        sendTestMessagePage.checkIfMessageWasSuccessfullySent();
    }

    @When("^I search for an alert with the Transaction Reference: \"(.*)\"$")
    public void iSearchForAnAlertWithTheTransactionReference(String transactionReference) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        transactionWorklistPage.filterAlertsByTransactionReference(transactionReference);
    }

    @Then("^Searched alert \"(.*)\" is displayed in Selected Transactions section$")
    public void searchedAlertIsDisplayedInSelectedTransactionsSection(String transactionReference) {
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

    @Then("^I see a match in the All Matches section with \"(.*)\" in Check Name column$")
    public void iSeeAMatchInTheAllMatchesSectionWithInCheckNameColumn(String checkName) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        for (String tableRow : transactionWorklistPage.getListOfCheckNameFieldValues()) {
            assertThat(tableRow).isEqualTo(checkName);
        }
    }

    @Then("^I see that \"(.*)\" is highlighted in yellow in the match's entry$")
    public void iSeeThatIsHighlightedInYellowInTheMatchsEntry(String matchText) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        for (String highlitedText : transactionWorklistPage.getListOfMatchDataFieldValues()) {
            assertThat(highlitedText).containsMatch(matchText);
        }
    }

    @Then("^I find matching entry with transaction reference: \"(.*)\" and check name: \"(.*)\" in database$")
    public void iFindMatchingEntryWithTransactionReferenceAndCheckNameInDatabase(
            String transactionReference, String checkName) throws SQLException {
        Queries queries = new Queries();
        await()
                .atMost(1, TimeUnit.MINUTES)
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

    @Then("^I see that the match with transaction reference: \"(.*)\" was created against index: \"(.*)\"$")
    public void iSeeThatTheMatchWithTransactionReferenceWasCreatedAgainstIndex(
            String transactionReference, String indexName) throws SQLException {
        Queries queries = new Queries();
        assertThat(queries.getSwiftRealTimeAlertIndexNameFromDb(transactionReference)).isNotEmpty();
        for (String result : queries.getSwiftRealTimeAlertIndexNameFromDb(transactionReference)) {
            assertThat(result).isEqualTo(indexName);
        }
    }

    @When("^I put \"(.*)\" batch named \"(.*)\" from SVN dir \"(.*)\" with its corresponding flag file$")
    public void iPutBatchNamedFromSVNDirWithItsCorrespondingFlagFile(String messageType, String filename, String dir)
            throws IOException {
        String uploadDir = SimpleSupport.setUploadDir(messageType);
        SshClient sshClient = new SshClient(getNordeaQaBatchHostname(), getNordeaQaUsername(), getNordeaQaPassword());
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

    @Then("^I find \"(.*)\" alerts generated by \"(.*)\" in database$")
    public void iFindAlertsGeneratedByInDatabase(Long numberOfAlerts, String filename) throws SQLException {
        assertThat(new Queries().getNumberOfAlertsGeneratedByOneBatchMessage(filename))
                .isEqualTo(numberOfAlerts);
    }

    @Then("^Searched batch has \"(.*)\" alerts and \"(.*)\" records assigned to it$")
    public void searchedBatchHasAlertsAndRecordsAssignedToIt(String numberOfAlerts, String numberOfRecords) {
        allScreeningBatchesPage = AllScreeningBatchesPage.initAllScreeningBatchesPage();
        allScreeningBatchesPage.waitForBatchStatusToChangeFromRunning();
        assertThat(allScreeningBatchesPage.getNumberOfAlertsFromGui()).isEqualTo(numberOfAlerts);
        assertThat(allScreeningBatchesPage.getNumberOfRecordsFromGui()).isEqualTo(numberOfRecords);
    }

    @Then("^In DB I find matches triggered by \"(.*)\" batch file against following checks using \"(.*)\" index:$")
    public void inDbIFindMatchesTriggeredByBatchFileAgainstFollowingChecksUsingIndex(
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

    @Then("^Jobs are finished and I am able to see following detection in SMBD_detection DB table$")
    public void jobsAreFinishedAndIAmAbleToSeeFollowingDetectionInSmbdDetectionDbTable(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> element : data) {
            await()
                    .atMost(10, TimeUnit.MINUTES)
                    .pollDelay(100, TimeUnit.MILLISECONDS)
                    .pollInterval(1, TimeUnit.MINUTES)
                    .until(() -> new Queries()
                            .getNumberOfDesiredSmbdDetections(element.get("CHECK_NAME"), element.get("VIEW_ID"),
                                    element.get("CHECK_TIME_PERIOD"), element.get("VALID")) == 1);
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
    public void iClickOnTheAlertIdentifierValueWithDescriptionToOpenAlertDisplayedOnTheList(String description) {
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

    @Then("^I can see the following detection in Alert Score section on AML Alert Details screen:$")
    public void iCanSeeTheFollowingDetectionInAlertScoreSectionOnAmlAlertDetailsScreen(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        for (Map<String, String> element : data) {
            alertDetailsAmlPage.alertScoreTabInsertFilterCriteria(element.get("Time Period"),
                    element.get("Scenario Name"), element.get("Account ID"));
            assertThat(alertDetailsAmlPage.getFirstMatchingTimePeriod()).isEqualTo(element.get("Time Period"));
            assertThat(alertDetailsAmlPage.getFirstMatchingScenarioName()).isEqualTo(element.get("Scenario Name"));
            assertThat(alertDetailsAmlPage.getFirstMatchingAccountId()).isEqualTo(element.get("Account ID"));
        }
    }

    @When("^I click on view hyperlink in Contributing Transactions column next to detection details on AML Alert "
            + "Details screen$")
    public void iClickOnViewHyperlinkInContributingTransactionsColumnNextToDetectionDetailsOnAmlAlertDetailsScreen() {
        alertDetailsAmlPage.clickOnTheFirstContributingTransactionsView();
    }

    @Then("^The Contributing Transactions section gets populated with following transactions on AML Alert "
            + "Details screen:$")
    public void theContributingTransactionsSectionGetsPopulatedWithFollowingTransactionsOnAmlAlertDetailsScreen(
            DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> element : data) {
            assertThat(alertDetailsAmlPage.getFirstMatchingIdFromContributingTransactions())
                    .isEqualTo(element.get("Transaction ID"));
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

    @Then("^The transaction is described by initial values on AML Alert Details screen$")
    public void theTransactionIsDescribedByInitialValuesOnAmlAlertDetailsScreen(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        for (Map<String, String> element : data) {
            assertThat(alertDetailsAmlPage.getFirstMatchingIdFromContributingTransactions())
                    .isEqualTo(element.get("Transaction ID"));
            assertThat(alertDetailsAmlPage.getFirstMatchingLinkedAsFromContributingTransactions())
                    .isEqualTo(element.get("Linked As"));
            assertThat(alertDetailsAmlPage.getFirstMatchingUnlinkFromContributingTransactions())
                    .isEqualTo(element.get("Unlink"));
        }
    }

    @Then("^Linked As value is changed to \"(.*)\" on AML Alert Details screen$")
    public void linkedAsValueIsChangedToOnAmlAlertDetailsScreen(String linkedAs) {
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
        allAlertsPage.openUnlockedAlertFromAllAlertsScreen();
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
    }

    @When("^I switch My Alerts screen view to \"(.*)\"$")
    public void iSwitchMyAlertsScreenViewTo(String viewName) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        myActiveAlertsPage.changeView(viewName);
        assertThat(myActiveAlertsPage.getActualViewName()).containsMatch(viewName);
    }

    @Then("^I don't see \"(.*)\" button in Matching Alerts section on \"(.*)\" view on My Alerts screen$")
    public void iDontSeeButtonInMatchingAlertsSectionOnViewOnMyAlertsScreen(String actionButton) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        assertThat(myActiveAlertsPage.checkIfElementIsPresent(actionButton)).isFalse();
    }

    @Then("^I don't see \"(.*)\" button in Toolbar section on My Alerts screen$")
    public void iDontSeeButtonInToolbarSectionOnMyAlertsScreen(String actionButton) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        assertThat(myActiveAlertsPage.checkIfElementIsPresent(actionButton)).isFalse();
    }

    @When("^I switch All Alerts screen view to \"(.*)\"$")
    public void iSwitchAllAlertsScreenViewTo(String viewName) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.changeView(viewName);
    }

    @Then("^I see \"(.*)\" button in Key Actions section on Alert Details screen$")
    public void iSeeButtonInKeyActionsSectionOnAlertDetailsScreen(String button) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isKeyActionButtonDisplayed(button)).isTrue();
    }

    @When("^I go to EIM: screen by clicking on \"(.*)\" button on Alert Details screen$")
    public void iGoToEimScreenByClickingOnButtonOnAlertDetailsScreen(String button) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.clickKeyActionButton(button);
    }

    @Then("^I don't see \"(.*)\" link in Matching Alerts section$")
    public void iDontSeeLinkInMatchingAlertsSection(String actionLink) {
        assertThat(new Utils().checkIfElementLocatedByLinkTextIsPresent(actionLink)).isFalse();
    }

    @Then("^I see \"(.*)\" link in Matching Alerts section$")
    public void iSeeLinkInMatchingAlertsSection(String actionLink) {
        assertThat(new Utils().checkIfElementLocatedByLinkTextIsPresent(actionLink)).isTrue();
    }

    @Then("^I don't see \"(.*)\" button in Matching Alerts section on All Alerts screen$")
    public void iDontSeeButtonInMatchingAlertsSectionOnAllAlertsScreen(String actionButton) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.checkIfElementIsPresentInMatchingAlertsSection(actionButton)).isFalse();
    }

    @Then("^I don't see \"(.*)\" button in Toolbar section on All Alerts screen$")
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
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.waitForProcessingToFinish();
        allAlertsPage.checkAlertUnlockedNotAssignedToGivenAssignee(assigneeName);
    }

    @Then("^I note down selected Alerts IDs on All Alerts screen$")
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

    @Then("^Previously assigned alerts are assigned to \"(.*)\" in Assigned to column and they are in status \"(.*)\""
            + " on All Alerts screen$")
    public void previouslyAssignedAlertsAreAssignedToInAssignedToColumnAlertsAreInStatusOnAllAlertsScreen(
            String userName, String status) throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.waitForProcessingToFinish();
        for (Object alertId : allAlertsPage.scenarioDataContainer.getValues(alertsIds)) {
            assertThat(allAlertsPage.getUserAssignedToAlert(alertId.toString())).isEqualTo(userName);
            assertThat(allAlertsPage.getAssignedAlertStatus(alertId.toString())).isEqualTo(status);
        }
    }

    @Then("^Previously selected alerts are in status \"(.*)\" on All Alerts screen$")
    public void previouslySelectedAlertsAreInStatusOnAllAlertsScreen(String status) throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.waitForProcessingToFinish();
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

    @When("^I go to Alert Details tab on Alert Details screen$")
    public void iGoToAlertDetailsTabOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.openTab("Alert Details");
    }

    @Then("^I see that \"(.*)\" is displayed in Assigned To field on Alert Details screen$")
    public void iSeeThatIsDisplayedInAssignedToFieldOnAlertDetailsScreen(String assignee) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.getAssignedToValue()).isEqualTo(assignee);
    }

    @Then("^The alert is still in status \"(.*)\" on Alert Details screen$")
    public void theAlertIsStillInStatusOnAlertDetailsScreen(String status) throws Exception {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.scenarioDataContainer.getValue(alertStatus)).isEqualTo(status);
    }

    @When("^I go to Notes tab on Alert Details screen$")
    public void iGoToNotesTabOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.openTab("Notes");
    }

    @Then("^I can see the Add Note icon on Alert Details screen$")
    public void iCanSeeTheIconOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isElementPresent("Add Note Icon")).isTrue();
    }

    @When("^I click on Add a note to alert icon, populate text field with \"(.*)\" "
            + "value on Add Note pop-up and save changes on Alert Details screen$")
    public void iClickOnAddANoteToAlertIconPopulateTextFieldWithValueOnAddNotePopUpAndSaveChangesOnAlertDetailsScreen(
            String note) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.addNote(note);
    }

    @Then("^A record \"(.*)\" is added in the Notes tab on Alert Details screen$")
    public void aRecordIsAddedInTheNotesTabOnAlertDetailsScreen(String note) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.findProvidedNotesText(note)).isTrue();
    }

    @When("^I select Assign to me option for an unlocked alert on All Alerts screen$")
    public void iSelectAssignToMeOptionForAnUnlockedAlertOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.assignAnAlertToMe();
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
    }

    @Then("^I can see logged user's \"(.*)\" in Assigned To field on Alert Details tab on Alert Details screen$")
    public void iCanSeeLoggedUserSAndInAssignedToFieldOnAlertDetailsTabOnAlertDetailsScreen(String name) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.openTab("Alert Details");
        assertThat(alertDetailsPage.getAssignedToValue()).contains(name);
    }

    @Then("^I don't see \"(.*)\" on toolbar on Alert Details screen$")
    public void iDontSeeOnToolbarOnAlertDetailsScreen(String buttonName) {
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

    @Then("^I see alert in status \"(.*)\" on All Alerts screen$")
    public void iSeeAlertInStatusOnAllAlertsScreen(String status) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAnyAlertWithGivenStatusPresent(status)).isTrue();
    }

    @Then("^I see alert in status \"(.*)\" on My Alerts screen$")
    public void iSeeAlertInStatusOnMyAlertsScreen(String status) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        assertThat(myActiveAlertsPage.isAnyAlertWithGivenStatusPresent(status)).isTrue();
    }

    @Then("^I don't see \"(.*)\" button on Alert Details screen$")
    public void iDontSeeButtonOnAlertDetailsScreen(String buttonName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isElementPresent(buttonName)).isFalse();
    }

    @Then("^I can see Related Alerts tab on Alert Details screen$")
    public void iCanSeeRelatedAlertsTabOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isTabPresent("Related Alerts")).isTrue();
    }

    @When("^I go to Related Alerts tab on Alert Details screen$")
    public void iGoToRelatedAlertsTabOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.openTab("Related Alerts");
    }

    @Then("^I can see related alerts in the related alerts tab on Alert Details screen$")
    public void iCanSeeRelatedAlertsInTheRelatedAlertsTabOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.getRelatedAlerts().size() > 1).isTrue();
    }

    @Then("^I can't see Related Alerts tab on Alert Details screen$")
    public void iCanTSeeRelatedAlertsTabOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isTabPresent("Related Alerts")).isFalse();
    }

    @Then("^I can open menu item: \"(.*)\"$")
    public void iCanOpenMenuItem(String menuItem) {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isTrue();
    }

    @Then("^I cannot open menu item: \"(.*)\"$")
    public void iCannotOpenMenuItem(String menuItem) {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isFalse();
    }

    @When("^I search for \"(.*)\" Name and \"(.*)\" in Search for Users section on Manage Subscribers screen$")
    public void iSearchForNameAndInSearchForUsersSectionOnManageSubscribersScreen(String userName, String userGroup) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        manageSubscribersPage.searchForUser(userName, userGroup);
    }

    @Then("^I see that \"(.*)\" is now visible in Subscribed Queues section on Manage Subscribers screen$")
    public void iSeeThatIsNowVisibleInSubscribedQueuesSectionOnManageSubscribersScreen(String queueName) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        assertThat(manageSubscribersPage.isQueueSubscribed(queueName)).isTrue();
    }

    @Then("^I see that \"(.*)\" is now visible in Candidate Queues section on Manage Subscribers screen$")
    public void iSeeThatIsNowVisibleInCandidateQueuesSectionOnManageSubscribersScreen(String queueName) {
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

    @Then("^I make sure \"(.*)\" is not already subscribed on Manage Subscribers screen$")
    public void iMakeSureIsNotAlreadySubscribedOnManageSubscribersScreen(String queueName) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        if (manageSubscribersPage.isQueueSubscribed(queueName)) {
            manageSubscribersPage.unsubscribeUserToQueue(queueName);
        }
        assertThat(manageSubscribersPage.isQueueSubscribed(queueName)).isFalse();
    }

    @Then("^I make sure \"(.*)\" is not already unsubscribed on Manage Subscribers screen$")
    public void iMakeSureIsNotAlreadyUnsubscribedOnManageSubscribersScreen(String queueName) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        if (manageSubscribersPage.isQueueInCandidateQueues(queueName)) {
            manageSubscribersPage.subscribeUserToQueue(queueName);
        }
        assertThat(manageSubscribersPage.isQueueInCandidateQueues(queueName)).isFalse();
    }

    @Then("^I can see Outcome section on Alert Details screen$")
    public void iCanSeeOutcomeSectionOnAlertDetailsScreen() {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        assertThat(alertDetailsWlmSwiftPage.isElementPresent("Outcome Section")).isTrue();
    }

    @Then("^I can see that outcome content contains only following entries:$")
    public void iCanSeeThatOutcomeContentContainsOnlyFollowingEntries(DataTable dataTable) {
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
        alertDetailsWlmSwiftPage.maximizeSection("All Matches Section");
        new Utils().sortByColumnInOrder("Watchlist Entry ID", "asc");
        List<String> outcomesList = Arrays.asList(outcomes.split(", "));
        for (int i = 0; i < outcomesList.size(); i++) {
            alertDetailsWlmSwiftPage.pickWatchlistEntry(i);
            alertDetailsWlmSwiftPage.setOutcome(outcomesList.get(i), comment);
        }
        assertThat(alertDetailsWlmSwiftPage.isElementPresent("Bottom Key Action Section")).isTrue();
    }

    @When("^I go to Audit Log tab$")
    public void iGoToAuditLogTab() {
        alertDetailsPage.openTab("Audit Log");
    }

    @Then("^I can see Outcomes: \"(.*)\" in all matches section on alert details screen$")
    public void iCanSeeOutcomesInAllMatchesSectionOnAlertDetailsScreen(String outcomes) {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        List<String> outcomesList = Arrays.asList(outcomes.split(", "));
        alertDetailsWlmSwiftPage.maximizeSection("All Matches Section");
        assertThat(alertDetailsWlmSwiftPage.areOutcomesInAllMatches(outcomesList)).isTrue();
    }

    @Then("^I can see following Outcomes: \"(.*)\" in Reason column on alert details screen$")
    public void iCanSeeFollowingOutcomesInReasonColumn(String outcomes) {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        List<String> outcomesList = Arrays.asList(outcomes.split(", "));
        assertThat(alertDetailsWlmSwiftPage.areReasonInAuditLog(outcomesList)).isTrue();
    }

    @When("^I provide outcome \"(.*)\" for all matches$")
    public void iProvideOutcomeForAllMatches(String outcome) {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        alertDetailsWlmSwiftPage.maximizeSection("All Matches Section");
        new Utils().sortByColumnInOrder("Watchlist Entry ID", "asc");
        int numberOfMatches = alertDetailsWlmSwiftPage.getNumberOfMatches();
        for (int i = 0; i < numberOfMatches; i++) {
            alertDetailsWlmSwiftPage.pickWatchlistEntry(i);
            alertDetailsWlmSwiftPage.setOutcome(outcome, "Comment");
        }
    }

    @Then("^I cannot see \"(.*)\" button in Key Actions sections on SWIFT Alert Details screen$")
    public void iCannotSeeButtonInKeyActionsSectionsOnSwiftAlertDetailsScreen(String buttonText) {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        alertDetailsWlmSwiftPage.maximizeSection("Top Key Section");
        assertThat(alertDetailsWlmSwiftPage.isKeyActionButtonDisplayed(buttonText)).isFalse();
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
        eimActionCommentPage.workflowAddComment("AutoTest");
    }

    @When("^I store alert identifier on Alert Details screen$")
    public void iStoreAlertIdentifierOnAlertDetailsScreen() {
        alertDetailsPage.saveAlertsId();
    }

    @When("^I search for an alert by previously stored alert identifier on All Alerts screen$")
    public void iSearchForAnAlertByPreviouslyStoredAlertIdentifierOnAllAlertsScreen() throws Exception {
        allAlertsPage.searchForAnAlertByAlreadyStoredId();
    }

    @Then("^Customer with ID \"(.*)\" have following alert:$")
    public void customerWithIdHaveAnSMAlert(String customerId, DataTable dataTable) {
        Map<String, String> parameters = dataTable.asMaps(String.class, String.class).get(0);
        new Queries().waitForAlertGenerationForCustomer(customerId, parameters);
    }

    @When("^I provide and submit a search criteria on All Cases screen:$")
    public void iProvideAndSubmitASearchCriteriaOnAllCasesScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllCases(list);
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.fillAllCasesFields(simpleSupport.getAllCases());
        allCasesPage.clickSearch();
    }

    @When("^I open the first not locked case from the search results list on All Cases screen$")
    public void iOpenTheFirstNotLockedCaseFromTheSearchResultsListOnAllCasesScreen() {
        allCasesPage.openUnlockedCaseFromAllCasesScreen();
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
    }

    @Then("^I assert that Case is assigned to \"(.*)\"$")
    public void iAssertThatCaseIsAssignedTo(String userName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getAssignedToValue()).isEqualTo(userName);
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

    @Then("^I see \"(.*)\" link in Matching Matching Minor Groups section$")
    public void iSeeLinkInMatchingMinorGroupsSection(String actionLink) {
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
        caseDetailsPage.clickKeyActionButton(actionButton);
    }

    @Then("^I am on Case Details screen and I see case is in status \"(.*)\"$")
    public void iAmOnCaseDetailsScreenAndISeeCaseIsInStatus(String status) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getStatus()).isEqualTo(status);
    }

    @Then("^I see alert in status \"(.*)\" on Alert Details screen$")
    public void iSeeAlertInStatusOnAlertDetailsScreen(String status) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.getAlertsStatus()).isEqualTo(status);
    }

    @When("^I note case name on Case Details screen$")
    public void iNoteCaseNameOnCaseDetailsScreen() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.saveCaseName();
    }

    @When("^I open case with saved case name on My Active Cases screen$")
    public void iOpenCaseWithSavedCaseNameOnMyActiveCasesScreen() throws Exception {
        myActiveCasesPage = MyActiveCasesPage.initMyActiveCasesPage();
        myActiveCasesPage.openCaseByName(ScenarioDataContainer.getInstance().getValue(caseName));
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
    public void iSelectFirstAlertAndSaveItSIdentifierOnEimSearchAlertsScreen() {
        eimSearchAlertsPage = EimSearchAlertsPage.initEimSearchAlertsPage();
        eimSearchAlertsPage.selectFirstAlertAndSaveItsId();
    }

    @Then("^I can see selected alert in Current Alerts tab on Case Details screen$")
    public void iCanSeeSelectedAlertInCurrentAlertsTabOnCaseDetailsScreen() throws Exception {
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
    public void iSelectFirstCaseAndSaveItSIdentifierOnEimSearchCasesScreen() {
        eimSearchCasesPage = EimSearchCasesPage.initEimSearchCasesPage();
        eimSearchCasesPage.selectFirstCaseAndSaveItsId();
    }

    @When("^I select first case on Eim Search Cases screen$")
    public void iSelectFirstCaseOnEimSearchCasesScreen() {
        eimSearchCasesPage = EimSearchCasesPage.initEimSearchCasesPage();
        eimSearchCasesPage.selectFirstCase();
    }

    @Then("^I can see selected case name on Manual Alert Details screen$")
    public void iCanSeeSelectedCaseNameOnManualAlertDetailsScreen() throws Exception {
        alertDetailsAmlManualPage = AlertDetailsAmlManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsAmlManualPage.getCaseNameText()).isEqualTo(ScenarioDataContainer.getInstance()
                .getValue(caseName));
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

    @Then("^I see case with saved identifier in Matching cases on Minor Group Details screen$")
    public void iSeeCaseWithSavedIdentifierInMatchingCasesOnMinorGroupDetailsScreen() throws Exception {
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

    @Then("^I see that role with name \"(.*)\" is disabled$")
    public void iSeeThatRoleWithNameIsDisabled(String roleName) {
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

    @Then("^I see user \"(.*)\" in Member Of list$")
    public void iSeeUserInMemberOfList(String userName) {
        userGroupDetailsPage = UserGroupDetailsPage.initUserGroupDetailsPage();
        assertThat(userGroupDetailsPage.getMembersOfGroup()).contains(userName);
    }

    @When("^I add remarks \"(.*)\" to first entry on Standard lists screen$")
    public void iAddRemarksToFirstEntryOnStandardListsScreen(String remarks) {
        standardListsPage = StandardListsPage.initStandardListsPage();
        standardListsPage.startEditingFirstEntry();
        standardListsPage.editRemarks(remarks);
    }

    @Then("^I can see \"(.*)\" remarks on the first entry on Standard Lists screen$")
    public void iCanSeeRemarksOnTheFirstEntryOnStandardListsScreen(String remarks) {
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

    @Then("^I can see row with Country Name \"(.*)\" on Standard Lists screen$")
    public void iCanSeeRowWithCountryNameOnStandardListsScreen(String countryName) {
        standardListsPage = StandardListsPage.initStandardListsPage();
        assertThat(standardListsPage.getAllCountryNames()).contains(countryName);
    }

    @When("^I delete row with Country Name \"(.*)\" on Standard Lists screen$")
    public void iDeleteRowWithCountryNameOnStandardListsScreen(String countryName) {
        standardListsPage = StandardListsPage.initStandardListsPage();
        standardListsPage.deleteRowByCountryName(countryName);
    }

    @Then("^I can't see row with Country Name \"(.*)\" on Standard Lists screen$")
    public void iCanTSeeRowWithCountryNameOnStandardListsScreen(String countryName) {
        standardListsPage = StandardListsPage.initStandardListsPage();
        assertThat(standardListsPage.getAllCountryNames()).doesNotContain(countryName);
    }

    @When("^I rebuild \"(.*)\" index on Standard Lists screen$")
    public void iRebuildIndexOnStandardListsScreen(String indexName) {
        standardListsPage = StandardListsPage.initStandardListsPage();
        standardListsPage.rebuildIndex(indexName);
    }

    @Then("^I see that last build time for \"(.*)\" index correspond with today's date on Standard Lists screen$")
    public void iSeeThatLastBuildTimeForIndexCorrespondWithTodaySDateOnStandardListsScreen(String indexName) {
        standardListsPage = StandardListsPage.initStandardListsPage();
        LocalDateTime now = LocalDateTime.now().minusHours(1);
        await().atMost(5, TimeUnit.MINUTES)
                .pollDelay(1, TimeUnit.SECONDS)
                .pollInterval(20, TimeUnit.SECONDS)
                .until(() -> standardListsPage.getLastBuildTimeOfIndex(indexName).isAfter(now));
    }

    @Then("^I can't see any alerts in Matching Alerts section on All Alerts screen$")
    public void iCanTSeeAnyAlertsInMatchingAlertsSectionOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAnyAlertDisplayed()).isFalse();
    }

    @When("^I download \"(.*)\" file from SVN into \"(.*)\" directory$")
    public void iDownloadFileFromSVNIntoDirectory(String filename, String localDir) throws IOException {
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

    @Then("^I see \"(.*)\" success message$")
    public void iSeeSuccessMessage(String message) {
        assertThat(commonNetRevealPage.getSuccessText()).contains(message);
    }

    @Then("^I can see \"(.*)\" in hovered for the data labels on Aml Sa Scenario Manager screen$")
    public void iCanSeeInHoveredForTheDataLabelsOnAmlSaScenarioManagerScreen(String dataLabelCondition) {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        assertThat(amlScenarioManagerPage.getHoveredForTheDataLabel()).isEqualTo(dataLabelCondition);
    }

    @When("^I open production configuration on Aml Scenario Manager page$")
    public void iOpenProductionConfigurationOnAmlScenarioManagerPage() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.openConfigurationInProduction();
    }

    @Then("^I see \"(.*)\" status message on Aml Scenario Manager page$")
    public void iSeeStatusMessageOnAmlScenarioManagerPage(String statusMessage) {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        assertThat(amlScenarioManagerPage.getSmStatusMessage()).isEqualTo(statusMessage);
    }

    @When("^I go to \"(.*)\" tab on Aml Scenario Manager page$")
    public void iGoToTabOnAmlScenarioManagerPage(String tab) {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.openTab(tab);
    }

    @When("^I select \"(.*)\" from Fetr tab on Aml Scenario Manager page$")
    public void iSelectFromFetrTabOnAmlScenarioManagerPage(String field) {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.selectFetrField(field);
    }

    @When("^I hover over For the data labels on Aml Scenario Manager page$")
    public void iHoverOverForTheDataLabelsOnAmlScenarioManagerPage() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.hoverOverForTheDataLabels();
    }

    @When("^I select \"(.*)\" from \"(.*)\" panel on \"(.*)\" tab on Aml Scenario Manager page$")
    public void iSelectFromPanelOnTabOnAmlScenarioManagerPage(String field, String panel, String tab) {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.selectFieldFromPanel(field, panel, tab);
    }

    @When("^I open \"(.*)\" panel on \"(.*)\" tab on Aml Scenario Manager page$")
    public void iOpenPanelOnTabOnAmlScenarioManagerPage(String panel, String tab) {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.openPanelOnTab(panel, tab);
    }

    @Then("^I can see \"(.*)\" in scenario applies to data labels on Aml Sa Scenario Manager screen$")
    public void iCanSeeInScenarioAppliesToDataLabelsOnAmlSaScenarioManagerScreen(String dataLabelCondition) {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        assertThat(amlScenarioManagerPage.getScenarioAppliesToDataLabels()).isEqualTo(dataLabelCondition);
    }

    @When("^I open latest configuration on Aml Scenario Manager page$")
    public void iOpenLatestConfigurationOnAmlScenarioManagerPage() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.openLatestConfiguration();
    }

    @When("^I start editing configuration on Aml Scenario Manager page$")
    public void iStartEditingConfigurationOnAmlScenarioManagerPage() {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        amlScenarioManagerPage.startEditing();
    }

    @Then("^I can see \"(.*)\" in for the data labels on Aml Sa Scenario Manager screen$")
    public void iCanSeeInForTheDataLabelsOnAmlSaScenarioManagerScreen(String dataLabelCondition) {
        amlScenarioManagerPage = AmlScenarioManagerPage.initScenarioManagerPage();
        assertThat(amlScenarioManagerPage.getForTheDataLabel()).isEqualTo(dataLabelCondition);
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

    @Then("^Key Actions section is empty on Alert Details screen$")
    public void keyActionsSectionIsEmptyOnAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.getListOfVisibleKeyActions()).isEmpty();
    }

    @Then("^Key Actions section is empty on Case Details screen$")
    public void keyActionsSectionIsEmptyOnCaseDetailsScreen() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getListOfVisibleKeyActions()).isEmpty();
    }

    @Then("^I cannot use 'Assign to me' on any alert on All Alerts screen$")
    public void iCannotUseAssignToMeOnAnyAlertOnAllAlertsScreen() {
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

    @Then("^I see alert's \"(.*)\" field value equals \"(.*)\" on Manual AML Alert Details Screen$")
    public void iSeeAlertsFieldValueEqualsOnManualAmlAlertDetailsScreen(String field, String fieldValue) {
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

    @Given("^I have \"(.*)\" \"(.*)\" alert in status \"(.*)\" in DB$")
    public void iHaveAlertInStatusInDb(String domain, String source, String desiredStatus) throws SQLException {
        Queries queries = new Queries();
        queries.updateAlertsStatusIfThereAreNoAlertsInDesiredStatus(domain, source, "Triage", desiredStatus);
        assertThat(queries.getNumberOfAlerts(domain, source, desiredStatus)).isAtLeast(1);
    }

    @Then("^I assert that I am back on the same Alert Details screen$")
    public void iAssertThatIAmBackOnTheSameAlertDetailsScreen() throws Exception {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.getAlertsId()).isEqualTo(alertDetailsPage.scenarioDataContainer.getValue(alertId));
    }

    @Then("^I am not able to open Alert Details screen by clicking on alert identifier due to role permissions on "
            + "All Alerts screen$")
    public void iAmNotAbleToOpenAlertDetailsScreenByClickingOnAlertIdentifierDueToRolePermissionsOnAllAlertsScreen() {
        allAlertsPage.clickOnTheFirstVisibleAlertIdentifierInMatchingAlertsSection();
        assertThat(allAlertsPage.getWarningMessageText())
                .isEqualTo("CFG-10038 - Your privileges do not allow you to view this screen.");
    }

    @When("^I refresh page$")
    public void iRefreshPage() {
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

    @When("^I click on the first not locked alert from the search results list on the My Alerts screen$")
    public void iClickOnTheFirstNotLockedAlertFromTheSearchResultsListOnTheMyAlertsScreen() {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        myActiveAlertsPage.checkAlertUnlocked();
    }

    @Then("^The success message is displayed on the My Alerts screen$")
    public void theSuccessMessageIsDisplayedOnTheMyAlertsScreen() {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        myActiveAlertsPage.checkIfWorkflowActionWasSuccessfullyCompleted();
    }

    @Then("^I cannot edit the alert's details on the Manual Alert Details screen$")
    public void iCannotEditTheAlertSDetailsOnTheManualAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isSaveButtonEnabled()).isFalse();
    }

    @Then("^I see \"(.*)\" Key Actions which cannot move an alert into the 'Closed by Risk Event Triage' status$")
    public void iSeeKeyActionsWhichCannotMoveAnAlertIntoTheClosedByRiskEventTriageStatus(Integer numberOfActions) {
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

    @When("^I click on link customer to case icon on Case Details screen$")
    public void iClickOnLinkCustomerToCaseIconOnCaseDetailsScreen() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkCustomerToCaseIcon();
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

    @Then("^I can see that customer with saved name is linked to case on Case Details screen$")
    public void iCanSeeThatCustomerWithSavedNameIsLinkedToCaseOnCaseDetailsScreen() throws Exception {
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

    @Then("^I can see that transaction with saved id is linked to case on Case Details screen$")
    public void iCanSeeThatTransactionWithSavedIdIsLinkedToCaseOnCaseDetailsScreen() throws Exception {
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

    @Then("^I can see that account with saved name is linked to case$")
    public void iCanSeeThatAccountWithSavedNameIsLinkedToCase() throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getLinkedAccountsNames())
                .contains(caseDetailsPage.scenarioDataContainer.getValue(accountName));
    }

    @Then("^I can see that case is in status \"(.*)\" on Case Details screen$")
    public void iCanSeeThatCaseIsInStatusOnCaseDetailsScreen(String status) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getStatus()).contains(status);
    }

    @Then("^I can see that case description is equal to \"(.*)\" on Case Details screen$")
    public void iCanSeeThatCaseDescriptionIsEqualToOnCaseDetailsScreen(String expectedDescription) {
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

    @Then("^I cannot see \"(.*)\" button in Key Actions sections on Case Details screen$")
    public void iCannotSeeButtonInKeyActionsSectionsOnCaseDetailsScreen(String buttonText) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getKeyActionButtonsText()).doesNotContain(buttonText);
    }

    @Then("^I can see following data in disclosures tab on Case Details screen$")
    public void iCanSeeFollowingDataInDisclosuresTabOnCaseDetailsScreen(DataTable dataTable) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(caseDetailsPage.getCommonRowsInDisclosuresTable(expected)).containsAllIn(expected);
    }

    @Then("^I can see following columns in disclosures table on Case Details screen$")
    public void iCanSeeFollowingColumnsInDisclosuresTableOnCaseDetailsScreen(DataTable dataTable) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getDisclosuresTableColumns()).containsAllIn(dataTable.asList(String.class));
    }

    @When("^I cancel creation of disclosure on Create Disclosure screen$")
    public void iCancelCreationOfDisclosureOnCreateDisclosureScreen() {
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        disclosureNarrativePage.cancelCreation();
    }

    @Then("^I can see \"(.*)\" message in place of table on Case Details screen$")
    public void iCanSeeMessageInPlaceOfTableOnCaseDetailsScreen(String message) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getNoRowsMessage()).isEqualTo(message);
    }

    @When("^I create disclosure with \"(.*)\" characters on Create Disclosure screen$")
    public void iCreateDisclosureWithCharactersOnCreateDisclosureScreen(int numberOfCharacters) {
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        disclosureNarrativePage.createDisclosure(numberOfCharacters);
    }

    @Then("^I can see error message \"(.*)\"$")
    public void iCanSeeErrorMessage(String message) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.getErrorText()).contains(message);
    }

    @Then("^I see the following values in the Script dropdown on Create Disclosure screen:$")
    public void iSeeTheFollowingValuesInTheScriptDropdownOnCreateDisclosureScreen(DataTable dataTable) {
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        assertThat(disclosureNarrativePage.getScriptDropdownOptions()).containsAllIn(dataTable.asList(String.class));
    }

    @Then("^I see Explanation / Description text area on Create Disclosure screen$")
    public void iSeeExplanationDescriptionTextAreaOnCreateDisclosureScreen() {
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        disclosureNarrativePage.isExplanationTextAreaVisible();
    }

    @Then("^I see button with label: \"(.*)\"$")
    public void iSeeButtonWithLabel(String label) {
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

    @Then("^I can see that disclosure with saved id is in status \"(.*)\" on Case Details screen$")
    public void iCanSeeThatDisclosureWithSavedIdIsInStatusOnCaseDetailsScreen(String status) throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getDisclosureStatusById(
                caseDetailsPage.scenarioDataContainer.getValue(disclosureId))).isEqualTo(status);
    }

    @Then("^I can see that disclosure with saved id status changed in DB to \"(.*)\"$")
    public void iCanSeeThatDisclosureWithSavedIdStatusChangedInDbTo(String status) throws Exception {
        assertThat(new Queries().getDisclosureStatusById(ScenarioDataContainer.getInstance().getValue(disclosureId)))
                .isEqualTo(status);
    }

    @Then("^I can't see disclosure with saved id on Case Details screen$")
    public void iCanTSeeDisclosureWithSavedIdOnCaseDetailsScreen() throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.isDisclosureVisibleById(caseDetailsPage.scenarioDataContainer.getValue(disclosureId));
    }

    @Then("^I cannot see \"(.*)\" button in Key Actions section on Edit Disclosure screen$")
    public void iCannotSeeButtonInKeyActionsSectionOnEditDisclosureScreen(String buttonText) {
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        assertThat(disclosureNarrativePage.isKeyActionButtonVisible(buttonText)).isFalse();
    }

    @Then("^I check that all users in the Approver dropdown have MLRO group on EIM Submit Disclosure "
            + "for Approval screen$")
    public void iCheckThatAllUsersInTheApproverDropdownHaveMlroGroupOnEimSubmitDisclosureForApprovalScreen()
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

    @Then("^I can see notification with following data on Notifications screen:$")
    public void iCanSeeNotificationWithFollowingDataOnNotificationsScreen(DataTable dataTable) {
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

    @Then("^I can see Key Actions section on Edit Disclosure screen$")
    public void iCanSeeKeyActionsSectionOnEditDisclosureScreen() {
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        assertThat(disclosureNarrativePage.isKeyActionSectionVisible()).isTrue();
    }

    @Then("^I see Explanation / Description text area on Edit Disclosure screen$")
    public void iSeeExplanationDescriptionTextAreaOnEditDisclosureScreen() {
        disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
        assertThat(disclosureNarrativePage.isExplanationTextAreaVisible()).isTrue();
    }

    @Then("^I can see disclosure with saved id on My Pending Disclosure screen$")
    public void iCanSeeDisclosureWithSavedIdOnMyPendingDisclosureScreen() throws Exception {
        eimMyDisclosuresPage = EimMyDisclosuresPage.initEimMyDisclosuresPage();
        assertThat(eimMyDisclosuresPage.getDisclosuresIds()).contains(
                eimMyDisclosuresPage.scenarioDataContainer.getValue(disclosureId));
    }

    @Then("^I assert that reason dropdown have following options on File Disclosure screen:$")
    public void iAssertThatReasonDropdownHaveFollowingOptionsOnFileDisclosureScreen(DataTable dataTable) {
        eimFileDisclosurePage = EimFileDisclosurePage.initPage();
        assertThat(eimFileDisclosurePage.getReasonDropdownOption()).containsAllIn(dataTable.asList(String.class));
    }

    @Then("^I see Comment text area on File Disclosure screen$")
    public void iSeeCommentTextAreaOnFileDisclosureScreen() {
        eimFileDisclosurePage = EimFileDisclosurePage.initPage();
        assertThat(eimFileDisclosurePage.isCommentTextareaVisible()).isTrue();
    }

    @Then("^I can see label with text \"(.*)\"$")
    public void iCanSeeLabelWithText(String labelText) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.isLabelVisible(labelText);
    }

    @Then("^I assert that reason dropdown have following options on Approve Disclosure screen:$")
    public void iAssertThatReasonDropdownHaveFollowingOptionsOnApproveDisclosureScreen(DataTable dataTable) {
        eimApproveDisclosurePage = EimApproveDisclosurePage.initEimApproveDisclosurePage();
        assertThat(eimApproveDisclosurePage.getReasonDropdownOptions()).containsAllIn(dataTable.asList(String.class));
    }

    @Then("^I see Comment text area on Approve Disclosure screen$")
    public void iSeeCommentTextAreaOnApproveDisclosureScreen() {
        eimApproveDisclosurePage = EimApproveDisclosurePage.initEimApproveDisclosurePage();
        assertThat(eimApproveDisclosurePage.isCommentTextareaVisible()).isTrue();
    }

    @Then("^I can see following columns in Audit Log table on Audit Log screen:$")
    public void iCanSeeFollowingColumnsInAuditLogTableOnAuditLogScreen(DataTable dataTable) {
        eimAuditLogSearchPage = EimAuditLogSearchPage.initPage();
        assertThat(eimAuditLogSearchPage.getAuditLogTableColumns()).containsAllIn(dataTable.asList(String.class));
    }

    @Then("^I can see Performed By input field on Audit Log screen$")
    public void iCanSeePerformedByInputFieldOnAuditLogScreen() {
        eimAuditLogSearchPage = EimAuditLogSearchPage.initPage();
        assertThat(eimAuditLogSearchPage.isPerformedByInputFieldVisible()).isTrue();
    }

    @Then("^I can see Performed Between From input field on Audit Log screen$")
    public void iCanSeePerformedBetweenFromInputFieldOnAuditLogScreen() {
        eimAuditLogSearchPage = EimAuditLogSearchPage.initPage();
        assertThat(eimAuditLogSearchPage.isPerformedBetweenFromInputFieldVisible()).isTrue();
    }

    @Then("^I can see Performed Between To input field on Audit Log screen$")
    public void iCanSeePerformedBetweenToInputFieldOnAuditLogScreen() {
        eimAuditLogSearchPage = EimAuditLogSearchPage.initPage();
        assertThat(eimAuditLogSearchPage.isPerformedBetweenToInputFieldVisible()).isTrue();
    }

    @Then("^I can see Action dropdown on Audit Log screen$")
    public void iCanSeeActionDropdownOnAuditLogScreen() {
        eimAuditLogSearchPage = EimAuditLogSearchPage.initPage();
        assertThat(eimAuditLogSearchPage.isActionDropdownVisible()).isTrue();
    }

    @Then("^I can see following actions in action dropdown on Audit Log screen:$")
    public void iCanSeeFollowingActionsInActionDropdownOnAuditLogScreen(DataTable dataTable) {
        eimAuditLogSearchPage = EimAuditLogSearchPage.initPage();
        assertThat(eimAuditLogSearchPage.getActionDropdownOptions()).containsAllIn(dataTable.asList(String.class));
    }

    @Then("^I can see link with text \"(.*)\"$")
    public void iCanSeeLinkWithText(String linkText) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.isLinkVisible(linkText)).isTrue();
    }

    @Then("^I see Comment text area on Decline Disclosure screen$")
    public void iSeeCommentTextAreaOnDeclineDisclosureScreen() {
        eimDeclineDisclosurePage = EimDeclineDisclosurePage.initEimDeclineDisclosurePage();
        assertThat(eimDeclineDisclosurePage.isCommentTextareaVisible()).isTrue();
    }

    @Then("^I don't see any link on \"(.*)\" column in Disclosure Table on Case Details screen$")
    public void iDonTSeeAnyLinkOnColumnInDisclosureTableOnCaseDetailsScreen(String columnName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.isLinkVisibleInDisclosureTableColumn(columnName);
    }

    @Then("^I see Comment text area on Rework Disclosure screen$")
    public void iSeeCommentTextAreaOnReworkDisclosureScreen() {
        eimSubmitDisclosureForReworkPage = EimSubmitDisclosureForReworkPage.initEimSubmitDisclosureForReworkPage();
        assertThat(eimSubmitDisclosureForReworkPage.isCommentTextareaVisible()).isTrue();
    }

    @Then("^I can see following columns in disclosures table on EIM My Disclosures screen:$")
    public void iCanSeeFollowingColumnsInDisclosuresTableOnEimMyDisclosuresScreen(DataTable dataTable) {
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

    @Then("^I can see saved customer id in Main Subject column on Case Details screen$")
    public void iCanSeeSavedCustomerIdInMainSubjectColumnOnCaseDetailsScreen() throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getMainSubjectsOfDisclosures())
                .contains(caseDetailsPage.scenarioDataContainer.getValue(customerId));
    }

    @When("^I open the first customer on Case Details screen$")
    public void iOpenTheFirstCustomerOnCaseDetailsScreen() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.openFirstLinkedCustomer();
    }

    @Then("^I can see following columns in disclosures table on Customer Details screen:$")
    public void iCanSeeFollowingColumnsInDisclosuresTableOnCustomerDetailsScreen(DataTable dataTable) {
        customersPage = CustomersPage.initCustomersPage();
        assertThat(customersPage.getDisclosuresTableColumns()).containsAllIn(dataTable.asList(String.class));
    }

    @Then("^I can see following data in disclosures section on Customer Details screen:$")
    public void iCanSeeFollowingDataInDisclosuresSectionOnCustomerDetailsScreen(DataTable dataTable) {
        customersPage = CustomersPage.initCustomersPage();
        List<Map<String, String>> expected = dataTable.asMaps(String.class, String.class);
        assertThat(customersPage.getCommonRowsFromDisclosureTable(expected)).contains(expected);
    }

    @Then("^I don't see \"(.*)\" in the Approver dropdown on EIM Submit Disclosure for Approval screen$")
    public void iDonTSeeInTheApproverDropdownOnEimSubmitDisclosureForApprovalScreen(String username) {
        eimSubmitDisclosureForApprovalPage = EimSubmitDisclosureForApprovalPage.initPage();
        assertThat(eimSubmitDisclosureForApprovalPage.getUsersFromApproverDropdown()).doesNotContain(username);
    }

    @Then("^I don't see following comments on EIM Audit Log Search screen:$")
    public void iDonTSeeFollowingCommentsOnEimAuditLogSearchScreen(DataTable dataTable) {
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
        userDetailsPage.locateOrgUnitDropdown();
        assertThat(userDetailsPage.getNumberOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList.size());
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
        groupDetailsPage.locateOrgUnitDropdown();
        assertThat(groupDetailsPage.getNumberOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList.size());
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
        assertThat(addChannelPage.getNumberOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList.size());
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
        assertThat(editChannelPage.getNumberOfElementsFromOrgUnitDropdown()).isEqualTo(organizationUnitList.size());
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

    @When("^I select a user with login: \"(.*)\" on the Users screen$")
    public void iSelectAUserWithLoginOnTheUsersScreen(String login) {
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
        assertThat(groupDetailsPage.getNumberOfRolesFromRolesTable()).isEqualTo(expected.size());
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

    @Then("^I search and assert that saved disclosures statuses are \"(.*)\" on Search Disclosures screen$")
    public void iSearchAndAssertThatSavedDisclosuresIDsStatusesAreOnSearchDisclosuresScreen(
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

    @Then("^I search and assert that cases statuses of saved disclosures are \"(.*)\" on Search Disclosures screen$")
    public void iSearchAndAssertThatSavedDisclosuresIDsCasesStatusesAreOnSearchDisclosuresScreen(String status)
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
    public void iClickOnSentItemsButtonOnMyNotificationsScreen(String buttonName) {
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
}