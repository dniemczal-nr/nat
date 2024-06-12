package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.pages.*;
import com.netreveal.pages.caseDetailsPages.CaseDetailsPage;
import com.netreveal.pages.menuItems.administration.CreateUserPage;
import com.netreveal.pages.menuItems.administration.LockManagerPage;
import com.netreveal.pages.menuItems.administration.ManageSubscribersPage;
import com.netreveal.pages.menuItems.administration.UserListPage;
import com.netreveal.pages.menuItems.myWork.CreateCasePage;
import com.netreveal.pages.menuItems.watchlistManager.MatchExclusionRulesPage;
import com.netreveal.pages.userPages.UserDetailsPage;
import com.netreveal.support.QueriesForDataCreation;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import cucumber.api.DataTable;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.sql.SQLException;
import java.util.List;

import static com.google.common.truth.Truth.assertThat;

public class HelpersStepDefs extends BasePage<HelpersStepDefs> {
    public Utils utils = new Utils();
    StepDefs stepDefs = new StepDefs();
    GenericStepDefs genericStepDefs = new GenericStepDefs();
    Waits waits = new Waits();
    private CaseDetailsPage caseDetailsPage;
    private CommonNetRevealPage commonNetRevealPage;
    private CreateCasePage createCasePage;
    private CreateUserPage createUserPage;
    private DisclosureNarrativePage disclosureNarrativePage;
    private EimApproveDisclosurePage eimApproveDisclosurePage;
    private EimDeclineDisclosurePage eimDeclineDisclosurePage;
    private HomePage homePage;
    private LockManagerPage lockManagerPage;
    private LoginPage loginPage;
    private MainMenuPage mainMenuPage;
    private ManageSubscribersPage manageSubscribersPage;
    private MatchExclusionRulesPage matchExclusionRulesPage;
    private SimpleSupport simpleSupport;
    private TaskDetailsPage taskDetailsPage;
    private UserDetailsPage userDetailsPage;
    private UserListPage userListPage;

    @Then("^I create \"(.*)\" cases with disclosure in status new disclosure:$")
    public void iCreateCasesWithDisclosureInStatusNewDisclosure(int casesCount, DataTable dataTable) throws Throwable {
        for (int i = 0; i < casesCount; i++) {
            // Create Case
            stepDefs.iAmOnMainMenu();
            stepDefs.iOpenMenuItem("My Work->My Cases->Create Case");
            SimpleSupport simpleSupport = new SimpleSupport();
            simpleSupport.setCreateCase(dataTable.asMaps(String.class, String.class));
            createCasePage = CreateCasePage.initCreateCasePage();
            createCasePage.fillCreateNewCaseFields(simpleSupport.getCreateCase());
            // Create Disclosure
            caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
            caseDetailsPage.selectKeyActionButton("Create Disclosure");
            disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
            genericStepDefs.iClickOnLinkWithText("Continue");
            disclosureNarrativePage.createDisclosure(20);
        }
    }


    @Then("^I create \"(.*)\" cases with disclosure in status disclosure pending approval:$")
    public void iCreateCasesWithDisclosureInStatusDisclosurePendingApproval(int caseCount, DataTable dataTable)
            throws Throwable {
        for (int i = 0; i < caseCount; i++) {
            iCreateCasesWithDisclosureInStatusNewDisclosure(1, dataTable);
            caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
            genericStepDefs.iClickOnLinkWithText("Content");
            genericStepDefs.iClickOnLinkWithText("Disclosures");
            stepDefs.iStartToEditFirstDisclosureInCaseOnCaseDetailsScreen();
            SimpleSupport simpleSupport = new SimpleSupport();
            simpleSupport.setCreateOrEditDisclosure(dataTable.asMaps(String.class, String.class));
            stepDefs.iClickOnKeyActionSectionOnEditDisclosureScreen("Recommend for Approval");
            stepDefs.iFillApprovalFormWithFollowingDataOnEimSubmitDisclosureForApprovalScreen(dataTable);
        }
    }

    @Then("^I approve \"(.*)\" disclosures:$")
    public void iApproveDisclosures(int disclosuresCount, DataTable dataTable) throws Throwable {
        stepDefs.iAmOnMainMenu();
        stepDefs.iOpenMenuItem("My Work->My Disclosures->Pending");
        waits.waitForElementVisibility(By.xpath("//td/input[@type='checkbox']"));
        List<WebElement> checkboxes = driver.findElements(By.xpath("//td/input[@type='checkbox']"));
        for (int i = 0; i < disclosuresCount; i++) {
            checkboxes.get(i).click();
        }
        genericStepDefs.iClickOnLinkWithText("Approve");
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.setEimSubmitDisclosure(dataTable.asMaps(String.class, String.class));
        eimApproveDisclosurePage = EimApproveDisclosurePage.initPage();
        eimApproveDisclosurePage.fillActionCommentForm(simpleSupport.getEimSubmitDisclosure());
    }

    @Then("^I decline \"(.*)\" disclosures:$")
    public void iDeclineDisclosures(int disclosuresCount, DataTable dataTable) throws Throwable {
        stepDefs.iAmOnMainMenu();
        stepDefs.iOpenMenuItem("My Work->My Disclosures->Pending");
        waits.waitForElementVisibility(By.xpath("//td/input[@type='checkbox']"));
        List<WebElement> checkboxes = driver.findElements(By.xpath("//td/input[@type='checkbox']"));
        for (int i = 0; i < disclosuresCount; i++) {
            checkboxes.get(i).click();
        }
        genericStepDefs.iClickOnLinkWithText("Decline");
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.setEimSubmitDisclosure(dataTable.asMaps(String.class, String.class));
        eimDeclineDisclosurePage = EimDeclineDisclosurePage.initEimDeclineDisclosurePage();
        eimDeclineDisclosurePage.fillActionCommentForm(simpleSupport.getEimSubmitDisclosure());
    }

    @Then("^I disclose \"(.*)\" disclosures:$")
    public void iDiscloseDisclosures(int disclosureCount, DataTable dataTable) throws Throwable {
        for (int i = 0; i < disclosureCount; i++) {
            stepDefs.iAmOnMainMenu();
            stepDefs.iOpenMenuItem("Group Work->All Disclosures");
            stepDefs.iProvideAndSubmitASearchCriteriaOnEimSearchDisclosuresScreen(dataTable);
            stepDefs.iOpenTheFirstNotLockedCaseFromMatchingDisclosuresOnEimSearchDisclosuresScreen();
            genericStepDefs.iClickOnLinkWithText("Content");
            genericStepDefs.iClickOnLinkWithText("Disclosures");
            stepDefs.iStartToEditFirstDisclosureInCaseOnCaseDetailsScreen();
            stepDefs.iClickOnKeyActionSectionOnEditDisclosureScreen("File Disclosure");
            stepDefs.iFillFileFormWithFollowingDataOnEimFileDisclosureScreen(dataTable);
        }
    }

    @When("^I fill and submit fields on Create User page:$")
    public void iFillAndSubmitFieldsOnCreateUserPage(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setUser(dataTable.asMap(String.class, String.class));
        createUserPage = CreateUserPage.initCreateUserPage();
        createUserPage.fillUserFields(simpleSupport.getUser());
        createUserPage.checkNeverDisabledCheckbox();
        createUserPage.setEnglishLanguage();
        createUserPage.setPasswordExpiryPeriodToZero();
        createUserPage.chooseHomePage(simpleSupport.getUser().getHomePage());
        createUserPage.clickSaveButton();
    }

    @When("^I search and open user details for \"(.*)\" on User List page$")
    public void iSearchAndOpenUserDetailsForOnUserListPage(String username) {
        userListPage = UserListPage.initUserListPage();
        userListPage.searchAndEnterUserDetails(username);
    }

    @When("^I set priorities for queues on Manage Subscribers page$")
    public void iSetPrioritiesForQueuesOnManageSubscribersPage() {
        manageSubscribersPage.setPriorities();
    }

    @When("^I assert that priorities are set correctly on Manage Subscribers page$")
    public void iAssertThatPrioritiesAreSetCorrectlyOnManageSubscribersPage() {
        if (!manageSubscribersPage.getExpectedQueuesAndPrioritiesMap(simpleSupport.getUser().getUsername()).isEmpty()) {
            assertThat(manageSubscribersPage.getExpectedQueuesAndPrioritiesMap(
                    simpleSupport.getUser().getUsername())).isEqualTo(
                    manageSubscribersPage.getQueuesAndPrioritiesMap());
        }
    }

    @When("^I go to tab with label \"(.*)\" on User Details page$")
    public void iGoToTabWithLabelOnUserDetailsPage(String tabName) {
        userDetailsPage = UserDetailsPage.initUserDetailPage();
        userDetailsPage.goToTab(tabName);
    }

    @When("^I assign \"(.*)\" to user on User Details page$")
    public void iAssignToUserOnUserDetailsPage(String groups) {
        userDetailsPage = UserDetailsPage.initUserDetailPage();
        String[] listOfGroups = groups.split(", ");
        userDetailsPage.assignGroupsToUser(listOfGroups);
    }

    @When("^I set user using fields:$")
    public void iSetUserUsingFields(DataTable dataTable) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setUser(dataTable.asMap(String.class, String.class));
    }

    @When("^I search for user and click search button on Manage Subscribers page$")
    public void iSearchForUserAndClickSearchButtonOnManageSubscribersPage() {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        manageSubscribersPage.searchForUsersCredentials(simpleSupport.getUser().getFirstName(),
                simpleSupport.getUser().getLastName());
    }

    @When("^I subscribe queues for \"(.*)\" user on Manage Subscribers page$")
    public void iSubscribeQueuesForUserOnManageSubscribersPage(String username) {
        manageSubscribersPage.subscribeUserToQueues(username);
    }

    @Then("^I assert that \"(.*)\" user is subscribed to correct queues on Manage Subscribers page$")
    public void iAssertThatUserIsSubscribedToCorrectQueuesOnManageSubscribersPage(String username) {
        List<String> subscriptionsList = manageSubscribersPage.getSubscriptions();
        List<String> expectedSubscriptionsList = manageSubscribersPage.getExpectedSubscriptions(username);

        assertThat(subscriptionsList).containsAllIn(expectedSubscriptionsList);
    }

    @When("^I reload queuing and routing configuration from Main Menu$")
    public void iReloadQueuingAndRoutingConfigurationFromMainMenu() {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToMainMenuSection();
        commonNetRevealPage = mainMenuPage.goToPage(
                "Administration->Queuing and Routing->Reload Configuration");
    }

    @Then("^I send all files from \"(.*)\" path to queue \"(.*)\"$")
    public void iSendAllFilesFromPathToQueue(String localPath, String queue) {
        File[] files = new File(localPath).listFiles();
        for (File file : files) {
            if (file.isFile()) {
                try {
                    byte[] encoded = Files.readAllBytes(Paths.get(file.getAbsolutePath()));
                    String content = new String(encoded, StandardCharsets.US_ASCII);

                    new Utils().putMsgToQueue(queue, content);
                } catch (IOException e) {
                    System.out.println("Could not read file" + file.getName());
                } catch (Throwable throwable) {
                    throwable.printStackTrace();
                }
            }
        }
    }

    @When("^I go to details of each listed task and I assert that it has status To Do on My Home Page screen$")
    public void iGoToDetailsOfEachListedTaskAndIAssertThatItHasStatusToDoOnMyHomePageScreen() {
        homePage = HomePage.initHomePage();
        int size = homePage.getAmountOfListedTasks();
        for (int i = 1; i <= size; i++) {
            By xpath = By.xpath("(//table[contains(@id, 'CombinedTasksSection')]"
                    + "//tr[not(contains(@class, 'Header'))])[" + i + "]//td[contains(@class, 'TaskDaily')]/a");
            utils.moveToElement(driver.findElement(xpath));
            waits.waitForElementToBeClickableAndClick(xpath);
            taskDetailsPage = TaskDetailsPage.initTaskDetailsPage();
            assertThat(taskDetailsPage.getTaskStatus()).isEqualTo("To Do");
            taskDetailsPage.clickBackButton();
        }
    }

    @Given("^I unlock all entities$")
    public void iUnlockAllEntities() {
        simpleSupport = new SimpleSupport();
        simpleSupport.getLoginHelper().loginAsUser("admin", loginPage);
        mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToMainMenuSection();
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage = mainMenuPage.goToPage("Administration->Operations->Lock Manager");
        LockManagerPage lockManagerPage = LockManagerPage.initLockManagerPage();
        lockManagerPage.selectAllLocks();
        lockManagerPage.unlockEntities();
        mainMenuPage.goToMainMenuSection();
        loginPage = LoginPage.initLoginPage();
        loginPage = mainMenuPage.clickOnLogout();
        assertThat(loginPage.isUserLoggedOut()).isTrue();
    }

    @When("^I change alert statuses with at_txn_identifier value like \"(.*)\"$")
    public void iChangeAlertStatusesWithAtTxnIdentifierValueLike(String value) throws SQLException {
        QueriesForDataCreation.updateQueriesToChangeAlertStatuses(value);
    }

    @When("^I open match exclusion rule set with name \"(.*)\" on Match Exclusion Rules screen$")
    public void iOpenMatchExclusionRuleSetWithNameOnMatchExclusionRulesScreen(String ruleSetName) {
        matchExclusionRulesPage = MatchExclusionRulesPage.initMatchExclusionRulesPage();
        matchExclusionRulesPage.selectRuleSetByName(ruleSetName);
    }

    @When("^I add new rule to selected match exclusion rule set on Match Exclusion Rules screen:$")
    public void iAddNewRuleToSelectedMatchExclusionRuleSetOnMatchExclusionRulesScreen(DataTable dataTable) {
        matchExclusionRulesPage = MatchExclusionRulesPage.initMatchExclusionRulesPage();
        simpleSupport = new SimpleSupport();
        simpleSupport.setMatchExclusionRule(dataTable.asMaps(String.class, String.class));
        matchExclusionRulesPage.createNewRule(simpleSupport.getMatchExclusionRule());
    }

    @When("^I open match exclusion rule with name \"(.*)\" on Match Exclusion Rules screen$")
    public void iOpenMatchExclusionRuleWithNameOnMatchExclusionRulesScreen(String ruleName) {
        matchExclusionRulesPage = MatchExclusionRulesPage.initMatchExclusionRulesPage();
        matchExclusionRulesPage.openRuleWithName(ruleName);
    }

    @Then("^I check if the \"(.*)\" is active$")
    public void iCheckIfTheUserIsActive(String user) throws InterruptedException {
        userListPage = UserListPage.initUserListPage();
        assertThat(userListPage.checkUserDisability(user)).isTrue();
    }
}