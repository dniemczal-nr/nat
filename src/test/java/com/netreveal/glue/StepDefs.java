package com.netreveal.glue;

import com.netreveal.pages.*;
import com.netreveal.pages.menuItems.Administration.CreateUserPage;
import com.netreveal.pages.menuItems.Administration.ManageSubscribersPage;
import com.netreveal.pages.menuItems.Administration.UserPage;
import com.netreveal.pages.menuItems.BackOffice.AccountsPage;
import com.netreveal.pages.menuItems.BackOffice.CustomersPage;
import com.netreveal.pages.menuItems.GroupWork.AllAlertsPage;
import com.netreveal.pages.menuItems.GroupWork.AllScreeningBatchesPage;
import com.netreveal.pages.menuItems.GroupWork.TransactionWorklistPage;
import com.netreveal.pages.menuItems.MyWork.CreateAlertPage;
import com.netreveal.pages.menuItems.MyWork.MyActiveAlertsPage;
import com.netreveal.pages.menuItems.ServicesManager.SendTestMessagePage;
import com.netreveal.pages.menuItems.WatchlistManager.DowJonesPFAPage;
import com.netreveal.support.*;
import com.util.Config;
import cucumber.api.DataTable;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

import static com.google.common.truth.Truth.assertThat;
import static com.util.Config.*;
import static org.awaitility.Awaitility.await;

public class StepDefs {
    private AccountsPage accountsPage;
    private AlertDetailsAmlPage alertDetailsAmlPage;
    private AlertDetailsAmlManualPage alertDetailsAmlManualPage;
    private AllAlertsPage allAlertsPage;
    private CommonNetRevealPage commonNetRevealPage;
    private CreateAlertPage createAlertPage;
    private CreateUserPage createUserPage;
    private CustomersPage customersPage;
    private DowJonesPFAPage dowJonesPFAPage;
    private FreeTextSearchPage freeTextSearchPage;
    private LoginPage loginPage;
    private MainMenuPage mainMenuPage;
    private SendTestMessagePage sendTestMessagePage;
    private SimpleSupport simpleSupport;
    private UserDetailPage userDetailPage;
    private UserPage userPage;
    private TransactionWorklistPage transactionWorklistPage;
    private AllScreeningBatchesPage allScreeningBatchesPage;
    private AlertDetailsWlmSwiftPage alertDetailsWlmSwiftPage;
    private EimActionEscalatePage eimActionEscalatePage;
    private SearchEimUserPage searchEimUserPage;
    private MyActiveAlertsPage myActiveAlertsPage;
    private AlertDetailsPage alertDetailsPage;
    private ManageSubscribersPage manageSubscribersPage;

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
        switch (userType) {
            case "admin":
                loginPage.loginToNetReveal(Config.getUserDataAdminUsername(),
                        Config.getUserDataAdminPassword());
                break;
            case "amlinvestigator":
                loginPage.loginToNetReveal(Config.getUserDataAmlInvestigatorUsername(),
                        Config.getUserDataAmlInvestigatorPassword());
                break;
            case "WLM Real-Time L1 Investigator (4-eyes ON)":
                loginPage.loginToNetReveal(Config.getUserDataWlmRtL1Investigator4EyesOnUsername(),
                        Config.getUserDataWlmRtL1Investigator4EyesOnPassword());
                break;
            case "WLM Real-Time L1 Investigator (4-eyes OFF)":
                loginPage.loginToNetReveal(Config.getUserDataWlmRtL1Investigator4EyesOffUsername(),
                        Config.getUserDataWlmRtL1Investigator4EyesOffPassword());
                break;
            case "WLM Real-Time L1 Investigator 4-eyes Required":
                loginPage.loginToNetReveal(Config.getUserDataWlmRtL1Investigator4EyesRequiredUsername(),
                        Config.getUserDataWlmRtL1Investigator4EyesRequiredPassword());
                break;
            case "WLM Real-Time L1 Supervisor":
                loginPage.loginToNetReveal(Config.getUserDataWlmRtL1SupervisorUsername(),
                        Config.getUserDataWlmRtL1SupervisorPassword());
                break;
            default:
                System.out.println("Enter the correct user type: [admin, amlinvestigator]");
                break;
        }
    }

    @When("^I am on Main Menu")
    public void iAmOnMainMenu() {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToMainMenuSection();
    }

    @When("^I log out")
    public void iLogOut() {
        loginPage = mainMenuPage.clickOnLogout();
    }

    @When("^I provide following values on Create User screen:$")
    public void iProvideFollowingValuesOnCreateUserScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setUser(list);
        createUserPage = CreateUserPage.initCreateUserPage();
        createUserPage.fillUserFields(simpleSupport.getUser());
    }

    @When("^I save user details$")
    public void iSaveUserDetails() {
        createUserPage.saveCreatedUser();
    }

    @When("^I open the Roles tab$")
    public void iOpenTheRolesTab() {
        userDetailPage = UserDetailPage.initUserDetailPage();
        userDetailPage.goToRolesTab();
    }

    @When("^I add user role with values - Role: \"(.*)\", Domain: \"(.*)\", Organization Unit: \"(.*)\"$")
    public void iAddUserRoleWithRoleDomainOrganizationUnit(String role, String domain, String unit) {
        userDetailPage.grantRole(role, domain, unit);
    }

    @Then("^I search for the created user on the Users list$")
    public void iSearchForTheCreatedUserOnTheUsersList() {
        userPage = UserPage.initUserPage();
        userDetailPage = userPage.findUser(simpleSupport.getUser().getLogin());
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

    @Then("^The Action completed successfully message is displayed$")
    public void theActionCompletedSuccessfullyMessageIsDisplayed() {
        assertThat(sendTestMessagePage.getSuccessMessage())
                .contains("Action completed successfully");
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

    @Then("^I see at least: \"(.*)\" rows in Matching Alerts section$")
    public void iSeeAtLeastRowsInMatchingAlertsSection(String rowNumber) {
        assertThat(allAlertsPage.getListOfAlertsSearchResults().size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    @Then("^I see at least one alert in Matching Alerts section$")
    public void iSeeAtLeastOneAlertInMatchingAlertsSection() {
        assertThat(allAlertsPage.isAnyAlertDisplayed()).isTrue();
    }

    @When("^I provide and submit a search criteria on All Alerts screen:$")
    public void iProvideAndSubmitASearchCriteriaOnAllAlertsScreen(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(list);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        switch (allAlertsPage.getActualViewName()) {
            case "View: Generic":
                allAlertsPage.fillAllAlertsFields(simpleSupport.getAllAlerts());
                break;
            case "View: Watch List Manager":
                allAlertsPage.fillAllAlertsFieldsWLM(simpleSupport.getAllAlerts());
                break;
            default:
                System.out.println("Could't find view name, using generic view");
                allAlertsPage.fillAllAlertsFields(simpleSupport.getAllAlerts());
                break;
        }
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
            mainMenuPage.closeMenu();
            assertThat((commonNetRevealPage.getFooter().getText().contains("NRK-HOM")));
        }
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
        Utils utils = new Utils();
        Path tempPath = Paths.get(filePath);
        Path path = Paths.get(tempPath.getParent() + "/" + LocalDate.now() + "/" + tempPath.getFileName());
        assertThat(utils.isWordInTheFile(word, path)).isFalse();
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
        for (WebElement tableRow : transactionWorklistPage.getListOfDisplayedAlerts()) {
            assertThat(tableRow.getText()).matches(transactionReference);
        }
    }

    @When("^I click on the hyperlink of the newest batch alert containing \"(.*)\"$")
    public void iClickOnTheHyperlinkOfTheNewestBatchAlertContaining(
            String transactionReference) throws SQLException {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        assertThat(new DatabaseConnection().getSwiftBatchAlertIdFromDb(transactionReference)).isNotEmpty();
        transactionWorklistPage.clickSearchedBatchAlertHyperlink(transactionReference);
    }

    @When("^I click on the hyperlink of the newest RT alert containing \"(.*)\"$")
    public void iClickOnTheHyperlinkOfTheNewestRtAlertContaining(
            String transactionReference) throws SQLException {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        assertThat(new DatabaseConnection().getSwiftRealTimeAlertIdFromDb(transactionReference)).isNotEmpty();
        transactionWorklistPage.clickSearchedRealTimeAlertHyperlink(transactionReference);
    }

    @Then("^I see a match in the All Matches section with \"(.*)\" in Check Name column$")
    public void iSeeAMatchInTheAllMatchesSectionWithInCheckNameColumn(String checkName) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        for (WebElement tableRow : transactionWorklistPage.getListOfCheckNameFieldValues()) {
            assertThat(tableRow.getText()).matches(checkName);
        }
    }

    @Then("^I see that \"(.*)\" is highlighted in yellow in the match's entry$")
    public void iSeeThatIsHighlightedInYellowInTheMatchsEntry(String matchText) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        for (WebElement highlitedText : transactionWorklistPage.getListOfMatchDataFieldValues()) {
            assertThat(highlitedText.getText()).containsMatch(matchText);
        }
    }

    @Then("^I find matching entry with transaction reference: \"(.*)\" and check name: \"(.*)\" in database$")
    public void iFindMatchingEntryWithTransactionReferenceAndCheckNameInDatabase(
            String transactionReference, String checkName) throws SQLException {
        DatabaseConnection databaseConnection = new DatabaseConnection();
        assertThat(databaseConnection.getSwiftAlertCheckNameFromDb(transactionReference, checkName)).isNotEmpty();
        assertThat(databaseConnection.getMessageContentFromDb(transactionReference, checkName)).isNotEmpty();
        for (String result : databaseConnection.getSwiftAlertCheckNameFromDb(transactionReference, checkName)) {
            assertThat(result).matches(checkName);
        }
        for (String result : databaseConnection.getMessageContentFromDb(transactionReference, checkName)) {
            assertThat(result).containsMatch(transactionReference);
        }
    }

    @Then("^I see that the match with transaction reference: \"(.*)\" was created against index: \"(.*)\"$")
    public void iSeeThatTheMatchWithTransactionReferenceWasCreatedAgainstIndex(
            String transactionReference, String indexName) throws SQLException {
        DatabaseConnection databaseConnection = new DatabaseConnection();
        assertThat(databaseConnection.getSwiftRealTimeAlertIndexNameFromDb(transactionReference)).isNotEmpty();
        for (String result : databaseConnection.getSwiftRealTimeAlertIndexNameFromDb(transactionReference)) {
            assertThat(result).matches(indexName);
        }
    }

    @When("^I put \"(.*)\" batch named \"(.*)\" from SVN dir \"(.*)\" with its corresponding flag file$")
    public void iPutBatchNamedFromSVNDirWithItsCorrespondingFlagFile(String messageType, String filename, String dir)
            throws IOException {
        String uploadDir = SimpleSupport.setUploadDir(messageType);
        SvnClient svnClient = new SvnClient();
        SshClient sshClient = new SshClient(getNordeaQaBatchHostname(), getNordeaQaUsername(), getNordeaQaPassword());
        Path localPath = Paths.get("TestFiles/" + messageType);
        svnClient.createTxtFileAndFillItFromSvn(filename, localPath, getSvnMessageDirectory() + dir);
        Files.createFile(Paths.get(localPath + "/" + filename + ".flag"));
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
        assertThat(new DatabaseConnection().getNumberOfAlertsGeneratedByOneBatchMessage(filename))
                .isEqualTo(numberOfAlerts);
    }

    @Then("^Searched batch has \"(.*)\" alerts and \"(.*)\" records assigned to it$")
    public void searchedBatchHasAlertsAndRecordsAssignedToIt(String numberOfAlerts, String numberOfRecords) {
        allScreeningBatchesPage = AllScreeningBatchesPage.initAllScreeningBatchesPage();
        allScreeningBatchesPage.waitForBatchStatusToChangeFromRunning();
        assertThat(allScreeningBatchesPage.getNumberOfAlertsFromGui()).matches(numberOfAlerts);
        assertThat(allScreeningBatchesPage.getNumberOfRecordsFromGui()).matches(numberOfRecords);
    }

    @Then("^In DB I find matches triggered by \"(.*)\" batch file against following checks using \"(.*)\" index:$")
    public void inDBIFindMatchesTriggeredByBatchFileAgainstFollowingChecksUsingIndex(
            String filename, String index, DataTable table) throws SQLException {
        DatabaseConnection databaseConnection = new DatabaseConnection();
        List<String> expectedChecks = table.asList(String.class);
        await()
                .atMost(1, TimeUnit.HOURS)
                .pollDelay(30, TimeUnit.SECONDS)
                .until(() -> !databaseConnection.getSepaBatchAlertIndexNameFromDb(filename).isEmpty());
        List<String> alertsChecks = databaseConnection.getSepaBatchAlertCheckNameFromDb(filename);
        for (String result : databaseConnection.getSepaBatchAlertIndexNameFromDb(filename)) {
            assertThat(result).matches(index);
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
        SvnClient svnClient = new SvnClient();
        SshClient sshClient = new SshClient(getNordeaSmbdHostname(), getNordeaSmbdUsername(), getNordeaSmbdPassword());
        svnClient.createTxtFileAndFillItFromSvn(filename, localPath, getSvnSmbdTestdataDirectory());
        sshClient.uploadFileToTheServer(filename, localPath.toString(), uploadDir);
    }

    @When("I run remote script \"(.*)\" from \"(.*)\" on SMBD server$")
    public void iRunRemoteScriptFromOnSMBDServer(String scriptName, String dir) throws IOException {
        dir = SimpleSupport.setUploadDir(dir);
        SshClient sshClient = new SshClient(getNordeaSmbdHostname(), getNordeaSmbdUsername(), getNordeaSmbdPassword());
        sshClient.loginToRemoteServerAndRunScript(scriptName, dir);
    }

    @Then("^Jobs are finished and I am able to see following detection in SMBD_detection DB table$")
    public void jobsAreFinishedAndIAmAbleToSeeFollowingDetectionInSmbdDetectionDbTable(DataTable table)
            throws SQLException {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        DatabaseConnection databaseConnection = new DatabaseConnection();
        int desiredNumberOfResults = 1;
        for (Map<String, String> element : data) {
            await()
                    .atMost(10, TimeUnit.MINUTES)
                    .pollDelay(30, TimeUnit.SECONDS)
                    .until(() -> databaseConnection
                            .getNumberOfDesiredSmbdDetections(element.get("CHECK_NAME"), element.get("VIEW_ID"),
                                    element.get("CHECK_TIME_PERIOD"), element.get("VALID")) == desiredNumberOfResults);
            assertThat(databaseConnection
                    .getNumberOfDesiredSmbdDetections(element.get("CHECK_NAME"), element.get("VIEW_ID"),
                            element.get("CHECK_TIME_PERIOD"), element.get("VALID"))).isEqualTo(desiredNumberOfResults);
        }
    }

    @When("^I search for the customer: \"(.*)\" and I click on the value in Name column to go to EIM: Customer screen$")
    public void iSearchForTheCustomerAndIClickOnTheValueInNameColumnToGoToEIMCustomerScreen(String customerID) {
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
    public void iHaveTheInformationAboutATransactionMadeOnAccountOfACustomerInTheDb(DataTable table)
            throws SQLException {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        List<String> customerSourceUniqueIdList = new ArrayList<>();
        List<String> accountSourceUniqueIdList = new ArrayList<>();
        for (Map<String, String> element : data) {
            customerSourceUniqueIdList.add(element.get("CUSTOMER_SOURCE_UNIQUE_ID"));
            accountSourceUniqueIdList.add(element.get("ACCOUNT_SOURCE_UNIQUE_ID"));
        }
        DatabaseConnection databaseConnection = new DatabaseConnection();
        for (String customer : customerSourceUniqueIdList) {
            databaseConnection.waitForCustomerWithSourceUniqueIdFromCustomersTable(customer);
            assertThat(databaseConnection.getNumberOfCustomersWithSourceUniqueIdFromCustomersTable(customer))
                    .isEqualTo(1);
        }
        for (String account : accountSourceUniqueIdList) {
            databaseConnection.waitForAccountWithSourceUniqueIdFromAccountsTable(account);
            assertThat(databaseConnection.getNumberOfAccountsWithSourceUniqueIdFromCustomersTable(account))
                    .isEqualTo(1);
        }
    }

    @Then("^I can see the following detection in Alert Score section:$")
    public void iCanSeeTheFollowingDetectionInAlertScoreSection(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        for (Map<String, String> element : data) {
            alertDetailsAmlPage.alertScoreTabInsertFilterCriteria(element.get("Time Period"),
                    element.get("Scenario Name"), element.get("Account ID"));
            assertThat(alertDetailsAmlPage.getFirstMatchingTimePeriod()).matches(element.get("Time Period"));
            assertThat(alertDetailsAmlPage.getFirstMatchingScenarioName()).matches(element.get("Scenario Name"));
            assertThat(alertDetailsAmlPage.getFirstMatchingAccountId()).matches(element.get("Account ID"));
        }
    }

    @When("^I click on view hyperlink in Contributing Transactions column next to detection details$")
    public void iClickOnViewHyperlinkInContributingTransactionsColumnNextToDetectionDetails() {
        alertDetailsAmlPage.clickOnTheFirstContributingTransactionsView();
    }

    @Then("^The Contributing Transactions section gets populated with following transactions:$")
    public void theContributingTransactionsSectionGetsPopulatedWithFollowingTransactions(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> element : data) {
            assertThat(alertDetailsAmlPage.getFirstMatchingIdFromContributingTransactions())
                    .matches(element.get("Transaction ID"));
            assertThat(alertDetailsAmlPage.getFirstMatchingLinkedAsFromContributingTransactions())
                    .matches(element.get("Linked As"));
            assertThat(alertDetailsAmlPage.getFirstMatchingUnlinkFromContributingTransactions())
                    .matches(element.get("Unlink"));
        }
    }

    @When("^I click on Link transactions to current alert icon$")
    public void iClickOnLinkTransactionsToCurrentAlertIcon() {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        alertDetailsAmlPage.clickFirstMatchingContributingTransactionsCheckbox();
        alertDetailsAmlPage.clickLinkTransactionsToCurrentAlert();
    }

    @Then("^The transaction is described by initial values$")
    public void theTransactionIsDescribedByInitialValues(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        for (Map<String, String> element : data) {
            assertThat(alertDetailsAmlPage.getFirstMatchingIdFromContributingTransactions())
                    .matches(element.get("Transaction ID"));
            assertThat(alertDetailsAmlPage.getFirstMatchingLinkedAsFromContributingTransactions())
                    .matches(element.get("Linked As"));
            assertThat(alertDetailsAmlPage.getFirstMatchingUnlinkFromContributingTransactions())
                    .matches(element.get("Unlink"));
        }
    }

    @Then("^Linked As value is changed to \"(.*)\"$")
    public void linkedAsValueIsChangedToEvidence(String linkedAs) {
        assertThat(alertDetailsAmlPage.getFirstMatchingLinkedAsFromContributingTransactions())
                .matches(linkedAs);
    }

    @When("^I click on Unlink Transaction From Alert icon$")
    public void iClickOnUnlinkTransactionFromAlertIcon() {
        alertDetailsAmlPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
        alertDetailsAmlPage.clickUnlinkTransactionFromAlertIcon();
    }

    @When("^I open the first not locked alert from the search results list$")
    public void iOpenTheFirstNotLockedAlertFromTheSearchResultsList() {
        allAlertsPage.openUnlockedAlertFromAllAlertsScreen();
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
    }

    @When("^I switch My Active Alerts screen view to \"(.*)\"$")
    public void iSwitchMyActiveAlertsScreenViewTo(String viewName) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        myActiveAlertsPage.changeView(viewName);
        assertThat(myActiveAlertsPage.getActualViewName()).containsMatch(viewName);
    }

    @Then("^On \"(.*)\" My Alerts screen I don't see \"(.*)\" button in Matching Alerts section$")
    public void onMyAlertsScreenIDonTSeeButtonInMatchingAlertsSection(String viewName, String actionButton) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        assertThat(myActiveAlertsPage.checkIfElementIsPresent(viewName, actionButton)).isFalse();
    }

    @Then("^On My Alerts screen I don't see \"(.*)\" button in Toolbar section$")
    public void onMyAlertsScreenIDonTSeeButtonInToolbarSection(String actionButton) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        assertThat(myActiveAlertsPage.checkIfElementIsPresent("", actionButton)).isFalse();
    }

    @When("^I switch All Alerts screen view to \"(.*)\"$")
    public void iSwitchAllAlertsScreenViewTo(String viewName) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.changeView(viewName);
    }

    @Then("^On Alert Details screen I see \"(.*)\" button in Key Actions section$")
    public void onAlertDetailsScreenISeeButtonInKeyActionsSection(String button) {
        assertThat(alertDetailsPage.isKeyActionButtonDisplayed(button)).isTrue();
    }

    @When("^I go to EIM: screen by clicking on \"(.*)\" button$")
    public void iGoToEIMScreenByClickingOnButton(String button) {
        alertDetailsPage.clickKeyActionButton(button);
    }

    @Then("^On the screen I don't see \"(.*)\" link in Matching Alerts section$")
    public void onTheScreenIDonTSeeLinkInMatchingAlertsSection(String actionLink) {
        Utils utils = new Utils();
        assertThat(utils.checkIfElementLocatedByLinkTextIsPresent(actionLink)).isFalse();
    }

    @Then("^On \"(.*)\" All Alerts screen I don't see \"(.*)\" button in Matching Alerts section$")
    public void onAllAlertsScreenIDonTSeeButtonInMatchingAlertsSection(String viewName, String actionButton) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.checkIfElementIsPresent(viewName, actionButton)).isFalse();
    }

    @Then("^On All Alerts screen I don't see \"(.*)\" button in Toolbar section$")
    public void onAllAlertsScreenIDonTSeeButtonInToolbarSection(String actionButton) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.checkIfElementIsPresent("", actionButton)).isFalse();
    }

    @Then("^On the screen I see \"(.*)\" link in Matching Alerts section$")
    public void onTheScreenISeeLinkInMatchingAlertsSection(String actionLink) {
        Utils utils = new Utils();
        assertThat(utils.checkIfElementLocatedByLinkTextIsPresent(actionLink)).isTrue();
    }

    @When("^I select \"(.*)\" unlocked alerts without \"(.*)\" value in Assigned to column$")
    public void iSelectUnlockedAlertsWithoutValueInAssignedToColumn(int numberOfAlerts, String assigneeName) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.checkAlertsUnlockedNotAssignedToGivenAssignee(assigneeName, numberOfAlerts);
    }

    @When("^I select an unlocked alert without \"(.*)\" value in Assigned to column$")
    public void iSelectAnUnlockedAlertWithoutValueInAssignedToColumn(String assigneeName) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.waitForProcessingToFinish();
        allAlertsPage.checkAlertUnlockedNotAssignedToGivenAssignee(assigneeName);
    }

    @Then("^I note down selected Alert's IDs$")
    public void iNoteDownSelectedAlertSIDs() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.saveCheckedAlertsId();
    }

    @When("^I click on \"(.*)\" mass action link$")
    public void iClickOnMassActionLink(String actionLinkName) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.massAssignClick(actionLinkName);
    }

    @When("^I search for \"(.*)\" Name in Find User section$")
    public void iSearchForNameInFindUserSection(String userName) {
        searchEimUserPage = SearchEimUserPage.initSearchEimUser();
        searchEimUserPage.searchByUserName(userName);
    }

    @When("^I select \"(.*)\" from search results list in Matching Users section$")
    public void iSelectFromSearchResultsListInMatchingUsersSection(String userName) {
        searchEimUserPage = SearchEimUserPage.initSearchEimUser();
        searchEimUserPage.chooseUserToAssignAlert(userName);
    }

    @When("^I populate mandatory fields on Action Comment Section$")
    public void iPopulateMandatoryFieldsOnActionCommentSection() {
        searchEimUserPage = SearchEimUserPage.initSearchEimUser();
        searchEimUserPage.insertMandatoryComment();
    }

    @When("^I go back to All Alerts screen by clicking Save on Action Comment Section$")
    public void iGoBackToAllAlertsScreenByClickingSaveOnActionCommentSection() {
        searchEimUserPage = SearchEimUserPage.initSearchEimUser();
        searchEimUserPage.clickSaveButton();
    }

    @When("^I go back to Alert Details screen by clicking on Save on Action Comment Section$")
    public void iGoBackToAlertDetailsScreenByClickingSaveOnActionCommentSection() {
        searchEimUserPage = SearchEimUserPage.initSearchEimUser();
        searchEimUserPage.clickSaveButton();
    }

    @Then("^Previously assigned alerts are assigned to \"(.*)\" in Assigned to column and they are in status \"(.*)\"$")
    public void previouslyAssignedAlertsAreAssignedToInAssignedToColumnAlertsAreStillInStatus(
            String userName, String status) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.waitForProcessingToFinish();
        int numberOfAlerts = Integer.parseInt(allAlertsPage.scenarioDataContainer.getValue("numberOfAlerts"));
        for (int i = 1; i <= numberOfAlerts; i++) {
            String alertID = allAlertsPage.scenarioDataContainer.getValue("checkedAlertId" + Integer.toString(i));
            assertThat(allAlertsPage.getAssignedAlertAssignee(alertID)).matches(userName);
            assertThat(allAlertsPage.getAssignedAlertStatus(alertID)).matches(status);
        }
    }

    @When("^I select Get next alert Action on Save and save changes$")
    public void iSelectGetNextAlertActionOnSaveAndSaveChanges() {
        eimActionEscalatePage = EimActionEscalatePage.initEimActionEscalatePage();
        eimActionEscalatePage.selectGetNextAlert();
    }

    @Then("^The alert I've changed the status for is in status \"(.*)\"$")
    public void theAlertIVeChangedTheStatusForIsInStatus(String status) throws SQLException {
        DatabaseConnection databaseConnection = new DatabaseConnection();
        assertThat(databaseConnection.getWLMRealTimeAlertStatusFromDb(alertDetailsPage.scenarioDataContainer
                .getValue("alertID"))).matches(status);
    }

    @When("^I go to Search EIM User screen by clicking on Assign button$")
    public void iGoToSearchEIMUserScreenByClickingOnAssignButton() {
        alertDetailsPage.clickKeyActionButton("Assign");
    }

    @When("^I go to Alert Details tab$")
    public void iGoToAlertDetailsTab() {
        alertDetailsPage.openTab("Alert Details");
    }

    @Then("^I see that \"(.*)\" is displayed in Assigned To field$")
    public void iSeeThatIsDisplayedInAssignedToField(String assignee) {
        assertThat(alertDetailsPage.getAssignedToValue().matches(assignee));
    }

    @Then("^The alert is still in status \"(.*)\"$")
    public void theAlertIsStillInStatus(String status) {
        assertThat(alertDetailsPage.scenarioDataContainer.getValue("alertStatus")).matches(status);
    }

    @When("^I go to Notes tab$")
    public void iGoToNotesTab() {
        alertDetailsPage.openTab("Notes");
    }

    @Then("^I can see the Add Note icon$")
    public void iCanSeeTheIcon() {
        assertThat(alertDetailsPage.isElementPresent("Add Note Icon")).isTrue();
    }

    @When("^I click on Add a note to alert icon, populate the text field with \"(.*)\" "
            + "value on Add Note pop-up and save changes$")
    public void iClickOnAddANoteToAlertIconPopulateTheTextFieldWithValueOnAddNotePopUpAndSaveChanges(String note) {
        alertDetailsPage.addNote(note);
    }

    @Then("^A record \"(.*)\" is added in the Notes tab$")
    public void aRecordIsAddedInTheNotesTab(String note) {
        assertThat(alertDetailsPage.findProvidedNotesText(note)).isTrue();
    }

    @When("^I select Assign to me option for an unlocked alert$")
    public void iSelectAssignToMeOptionForAnUnlockedAlert() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.assignAnAlertToMe();
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
    }

    @Then("^I can see logged user's \"(.*)\" in Assigned To field on Alert Details tab$")
    public void iCanSeeLoggedUserSAndInAssignedToFieldOnAlertDetailsTab(String name) {
        alertDetailsPage.openTab("Alert Details");
        assertThat(alertDetailsPage.getAssignedToValue().contains(name));
    }

    @Then("^On Alert Details screen I don't see \"(.*)\" on toolbar$")
    public void onAlertDetailsScreenIDonTSeeOnToolbar(String buttonName) {
        assertThat(alertDetailsPage.isButtonOnToolbarVisible(buttonName)).isFalse();
    }

    @When("^I note down opened alert status$")
    public void iNoteDownOpenedAlertStatus() {
        alertDetailsPage.saveAlertsStatus();
    }

    @When("^I note down opened alertID$")
    public void iNoteDownOpenedAlertID() {
        alertDetailsPage.saveAlertsId();
    }

    @Then("^On My Alerts screen I see TSS alert in status \"(.*)\"$")
    public void onMyAlertsScreenISeeTSSAlertInStatus(String status) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        assertThat(myActiveAlertsPage.isAnyAlertWithGivenStatusPresent(status)).isTrue();
    }

    @Then("^On All Alerts screen I see TSS alert in status \"(.*)\"$")
    public void onAllAlertsScreenISeeTSSAlertInStatus(String status) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAnyAlertWithGivenStatusPresent(status)).isTrue();
    }

    @Then("^On Alert Details screen I don't see \"(.*)\" button$")
    public void onAlertDetailsScreenIDonTSeeButton(String buttonName) {
        assertThat(alertDetailsPage.isElementPresent(buttonName)).isFalse();
    }

    @Then("^I can see Related Alerts tab$")
    public void iCanSeeRelatedAlertsTab() {
        assertThat(alertDetailsPage.isTabPresent("Related Alerts")).isTrue();
    }

    @When("^I go to Related Alerts tab$")
    public void iGoToRelatedAlertsTab() {
        alertDetailsPage.openTab("Related Alerts");
    }

    @Then("^I can see related alerts in the related alerts tab$")
    public void iCanSeeRelatedAlertsInTheRelatedAlertsTab() {
        assertThat(alertDetailsPage.getRelatedAlerts().size() > 1).isTrue();
    }

    @Then("^I can't see Related Alerts tab$")
    public void iCanTSeeRelatedAlertsTab() {
        assertThat(alertDetailsPage.isTabPresent("Related Alerts")).isFalse();
    }

    @Then("^I can open menu item: \"(.*)\"$")
    public void iCanOpenMenuItem(String menuItem) {
        assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isTrue();
    }

    @Then("^I cannot open menu item: \"(.*)\"$")
    public void iCannotOpenMenuItem(String menuItem) {
        assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isFalse();
    }

    @When("^I search for \"(.*)\" Name and \"(.*)\" in Search for Users section$")
    public void iSearchForNameAndInSearchForUsersSection(String userName, String userGroup) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        manageSubscribersPage.searchForUser(userName, userGroup);
    }

    @Then("^I see that \"(.*)\" is now visible in Subscribed Queues section$")
    public void iSeeThatIsNowVisibleInSubscribedQueuesSection(String queueName) {
        assertThat(manageSubscribersPage.isQueueSubscribed(queueName)).isTrue();
    }

    @Then("^I see that \"(.*)\" is now visible in Candidate Queues section$")
    public void iSeeThatIsNowVisibleInCandidateQueuesSection(String queueName) {
        assertThat(manageSubscribersPage.isQueueInCandidateQueues(queueName)).isTrue();
    }

    @When("^I choose \"(.*)\" from Candidate Queues section and click Subscribe button$")
    public void iChooseFromCandidateQueuesSectionAndClickSubscribeButton(String queueName) {
        manageSubscribersPage.subscribeUserToQueue(queueName);
    }

    @When("^I choose \"(.*)\" from Subscribed Queues section and click Unsubscribe button$")
    public void iChooseFromSubscribedQueuesSectionAndClickUnsubscribeButton(String queueName) {
        manageSubscribersPage.unsubscribeUserToQueue(queueName);
    }

    @Then("^I make sure \"(.*)\" is not already subscribed$")
    public void iMakeSureIsNotAlreadySubscribed(String queueName) {
        if (manageSubscribersPage.isQueueSubscribed(queueName)) {
            manageSubscribersPage.unsubscribeUserToQueue(queueName);
        }
        assertThat(manageSubscribersPage.isQueueSubscribed(queueName)).isFalse();
    }

    @Then("^I make sure \"(.*)\" is not already unsubscribed$")
    public void iMakeSureIsNotAlreadyUnsubscribed(String queueName) {
        if (manageSubscribersPage.isQueueInCandidateQueues(queueName)) {
            manageSubscribersPage.subscribeUserToQueue(queueName);
        }
        assertThat(manageSubscribersPage.isQueueInCandidateQueues(queueName)).isFalse();
    }

    @When("^On My Active Alerts screen I set Created Between From date to \"(.*)\"$")
    public void onMyActiveAlertsScreenISetCreatedBetweenFromDateTo(String date) {
        myActiveAlertsPage = MyActiveAlertsPage.initMyActiveAlertsPage();
        myActiveAlertsPage.enterSearchCriteria(date);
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
        alertDetailsWlmSwiftPage.waitForWlmProcessing();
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
        alertDetailsWlmSwiftPage.waitForWlmProcessing();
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
        alertDetailsWlmSwiftPage.waitForWlmProcessing();
        int numberOfMatches = alertDetailsWlmSwiftPage.getNumberOfMatches();
        for (int i = 0; i < numberOfMatches; i++) {
            alertDetailsWlmSwiftPage.pickWatchlistEntry(i);
            alertDetailsWlmSwiftPage.setOutcome(outcome, "Comment");
        }
    }

    @Then("^I cannot see \"(.*)\" button in Key Actions sections on Alert Details Screen$")
    public void iCannotSeeButtonInKeyActionsSectionsOnAlertDetailsScreen(String buttonText) {
        alertDetailsWlmSwiftPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
        alertDetailsWlmSwiftPage.maximizeSection("Top Key Section");
        if (alertDetailsWlmSwiftPage.isElementPresent("Bottom Key Action Section")) {
            assertThat(alertDetailsWlmSwiftPage.isKeyActionButtonDisplayed(buttonText)).isFalse();
        }
        assertThat(alertDetailsWlmSwiftPage.isKeyActionButtonDisplayedOnTopSection(buttonText)).isFalse();
    }

    @When("^I open the first not locked alert without provided outcomes from the search results list$")
    public void iOpenTheFirstNotLockedAlertWithoutProvidedOutcomesFromTheSearchResultsList() {
        allAlertsPage.openUnlockedAlertWithoutOutcome();
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
    }
}