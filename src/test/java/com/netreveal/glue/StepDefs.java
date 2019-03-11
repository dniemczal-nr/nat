package com.netreveal.glue;

import com.netreveal.pages.*;
import com.netreveal.pages.menuItems.BackOffice.AccountsPage;
import com.netreveal.pages.menuItems.BackOffice.CustomersPage;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.Utils;
import cucumber.api.DataTable;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;
import org.openqa.selenium.By;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;
import static com.util.Config.*;

public class StepDefs {

    private LoginPage loginPage;

    private HomePage homePage;

    private MainMenuPage mainMenuPage;

    private UserCreatePage userCreatePage;

    private UserDetailPage userDetailPage;

    private UserPage userPage;

    private RealTimeTransactionAlertsPage realTimeTransactionAlertsPage;

    private SendTestMessagePage sendTestMessagePage;

    private RealTimeAlertDetailsPage realTimeAlertDetailsPage;

    private AssignAlertPage assignAlertPage;

    private AllAlertsPage allAlertsPage;

    private SimpleSupport simpleSupport;

    private CommonNetRevealPage commonNetRevealPage;

    private CustomersPage customersPage;

    private AccountsPage accountsPage;

    private FreeTextSearchPage freeTextSearchPage;

    private CreateAlertPage createAlertPage;

    private AlertDetailsManualPage alertDetailsManualPage;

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

    @When("^I log into NetReveal application by login: \"(.*)\" and password: \"(.*)\"$")
    public void iLogIntoNetRevealApplicationByLoginAndPassword(String login, String password) {
        homePage = loginPage.loginToNetReveal(login, password);
    }

    @When("^I am on Main Menu")
    public void iAmOnMainMenu() {
        mainMenuPage = homePage.goToMainMenuSection();
    }

    @When("^I am logging out")
    public void iLogOut() {
        loginPage = mainMenuPage.clickOnLogout();
    }

    @When("^I am choosing User Create Section$")
    public void iAmChoosingUserCreateSection() {
        userCreatePage = mainMenuPage.goToUserCreateSection();
    }

    @When("^on the page User Create I filling fields with value and random id added to login:$")
    public void onThePageUserCreateIFillingFieldsWithValueAndRandomIdAddedToLogin(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setUser(list);
        userCreatePage.fillUserFields(simpleSupport.getUser());
    }

    @When("^I am saving User Create$")
    public void iAmSavingUserCreate() {
        userDetailPage = userCreatePage.saveCreatedUser();
    }

    @When("^I am going to User Create Role Tab$")
    public void iAmGoingToUserCreateRoleTab() {
        userDetailPage.goToRolesTab();
    }

    @When("^I am creating user role with values - Role: \"(.*)\", Domain: \"(.*)\", Organization Unit: \"(.*)\"$")
    public void iAmCreatingUserCreateRoleWithRoleDomainOrganizationUnit(String role, String domain, String unit) {
        userDetailPage.grantRole(role, domain, unit);
    }

    @Then("^I am choosing Users Section$")
    public void iAmChoosingUserSection() {
        userPage = mainMenuPage.goToUserSection();
    }

    @Then("^I am searching created User Login from list$")
    public void iAmSearchingCreatedUserLoginFromList() {
        userDetailPage = userPage.findUser(simpleSupport.getUser().getLogin());
    }

    @When("^I am going to WLM Investigator -> Search -> Real-Time Transaction Alerts$")
    public void iAmGoingToWLMInvestigatorSearchRealTimeTransactionAlerts() {
        realTimeTransactionAlertsPage = mainMenuPage.goToRealTimeTransactionAlerts();
    }

    @When("^I am providing and submitting a search criteria on Real-Time Transaction Alerts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnRealTimeTransactionAlerts(
            DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setRealTimeTransactionAlerts(list);
        realTimeTransactionAlertsPage.fillRealTimeTransactionAlerts(simpleSupport
                .getRealTimeTransactionAlerts());
    }

    @Then("^I have a list of alerts displayed on Real-Time Transaction Alerts$")
    public void iHaveAListOfAlertsDisplayedOnRealTimeTransactionAlerts() {
        realTimeTransactionAlertsPage.searchRealTimeTransactionAlerts();
    }

    @When("^I am choosing Send Test Message Section$")
    public void iAmChoosingSendTestMessageSection() {
        sendTestMessagePage = mainMenuPage.goToSendTestMessageSection();
    }

    @When("^on the page Send Real-Time Message I am filling Message Text field with message$")
    public void onThePageSendRealTimeMessageIAmFillingMessageTextFieldWithMessage() {
        sendTestMessagePage.fillMessageFieldHardcoded();
    }

    @When("^I am clicking Send on Send Real-Time Message page$")
    public void iAmClickingSendOnSendRealTimeMessagePage() {
        sendTestMessagePage.clickOnSend();
    }

    @Then("^I am checking success message on Send Real-Time Message page$")
    public void iAmCheckingSuccessMessageOnSendRealTimeMessagePage() {
        assertThat(sendTestMessagePage.getSuccessMessage())
                .contains("Action completed successfully");
    }

    @Given("^I am selecting a Real Time WLM Alert in Status New by clicking on Alert ID$")
    public void iAmSelectingARealTimeWLMAlertInStatusNewByClickingOnAlertId() {
        realTimeAlertDetailsPage = realTimeTransactionAlertsPage
                .selectRealTimeTransactionAlertFromList();
    }

    @When("^I am on Real Time Alert Details screen$")
    public void iAmOnRealTimeAlertDetailsScreen() {
        assertThat(realTimeAlertDetailsPage.getRealTimeAlertDetailsHeader())
                .contains("Real Time Alert Details");
    }

    @When("^I am selecting the workflow action:$")
    public void iAmSelectingTheWorkflowAction(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setRealTimeAlertDetails(list);
        realTimeAlertDetailsPage.selectWorkflowAction(simpleSupport.getRealTimeAlertDetails());
    }

    @When("^I am clicking on Perform button$")
    public void iAmClickingOnPerformButton() {
        assignAlertPage = realTimeAlertDetailsPage.goToAssignAlert();
    }

    @When("^I am on Assign screen$")
    public void iAmOnAssignScreen() {
        assertThat(assignAlertPage.goToAssignToTab())
                .contains("Assign to");
    }

    @When("^I am selecting a user:$")
    public void iAmSelectingAUser(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAssignTo(list);
        assignAlertPage.selectAssignee(simpleSupport.getAssignTo());
    }

    @When("^I am clicking on Save button$")
    public void iAmClickingOnSaveButton() {
        realTimeAlertDetailsPage = assignAlertPage.assignAlertToUser();
    }

    @Then("^I am back on Real Time Alert Details screen$")
    public void iAmBackOnRealTimeAlertDetailsScreen() {
        assertThat(realTimeAlertDetailsPage.getRealTimeAlertDetailsHeader())
                .contains("Real Time Alert Details");
    }

    @Then("^The alert's status is changed to Assigned$")
    public void theAlertSStatusIsChangedToAssigned() {
        assertThat(realTimeAlertDetailsPage.verifyStatus())
                .contains("Assigned");
    }

    @Then("^The selected user \"(.*)\" is displayed in Assigned to: field$")
    public void theSelectedUserIsDisplayedInAssignedToField(String user) {
        assertThat(realTimeAlertDetailsPage.verifyAssignedUser())
                .contains(user);
    }

    @Then("^I am checking success message for all files in svn message directory")
    public void iAmCheckingSuccessMessageForAllFilesInSvnMessageDirectory() {
        sendTestMessagePage.checkSuccessMessageForAllFilesInSvnMessageDirectory();
    }

    @When("^I am searching default alerts$")
    public void iAmSearchingDefaultAlerts()   {
        allAlertsPage.clickSearch();
    }

    @Then("^I see at least: \"([^\"]*)\" rows in All Alerts section$")
    public void iSeeAtLeastRowsInAllAlertsSection(String rowNumber) {
        assertThat(allAlertsPage.getListOfAlertsSearchResults().size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    @When("^I am choosing Group Work -> All Alerts$")
    public void iAmChoosingGroupWorkAllAlerts() {
        allAlertsPage = mainMenuPage.goToAllAlerts();
    }

    @When("^I am providing and submitting a search criteria on All Alerts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnAllAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(list);
        allAlertsPage.fillAllAlertsFields(simpleSupport
                .getAllAlerts());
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
        assertThat(freeTextSearchPage.findRowMachingNameAndTypeInSearchResults(name, type) >= 0);
    }

    @Then("^I should be able to open and close the show more section of the free text search$")
    public void iShouldBeAbleToOpenAndCloseTheShowMoreSectionOfTheFreeTextSearch() {
        freeTextSearchPage.openAndCloseTheShowMoreSectionOfTheFreeTextSearch();
    }

    @Then("^I verify that the customer: \"(.*)\" exists$")
    public void iVerifyThatTheCustomerExists(String customerName) {
        iAmOnMainMenu();
        customersPage = CustomersPage.initCustomersPage();
        assertThat(customersPage.verifyCustomerExists(customerName));
    }

    @Then("^I verify that the account: \"(.*)\" exists$")
    public void iVerifyThatTheAccountExists(String accountName) {
        iAmOnMainMenu();
        accountsPage = AccountsPage.initAccountsPage();
        assertThat(accountsPage.verifyCustomerExists(accountName));
    }

    @Then("^I see multiple Organization Unit on Create Alert:$")
    public void iSeeMultipleOrganizationUnitOnCreateAlert(DataTable dataTable)  {
        List<String> organizationUnitOptionList = dataTable.asList(String.class);
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        for (String orgUnitOption : organizationUnitOptionList) {
            createAlertPage.chooseElementFromOrgUnit(orgUnitOption);
        }
    }

    @When("^I am providing and submitting a search criteria on Create Alert:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnCreateAlert(DataTable dataTable)  {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateAlert(list);
        createAlertPage.fillCreateAlertFirstFields(simpleSupport.getCreateAlert());
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        createAlertPage.fillCreateAlertSecondFields(simpleSupport.getCreateAlert());
        createAlertPage.saveCreateAlertWorkflow();
    }

    @Then("^I see successfully created Manual Alert with alert ID, status and description$")
    public void iSeeSuccessfullyCreatedManualAlertWithAlertIDStatusAndDescription() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.verifyAlertCreatedSuccessfully());
    }
}