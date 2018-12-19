package com.netreveal.common.glue;

import com.netreveal.NetRevealVersion;
import com.netreveal.common.factory.NetRevealVersionFactory;
import com.netreveal.common.pages.*;
import com.netreveal.common.support.SimpleSupport;
import cucumber.api.DataTable;
import cucumber.api.java.en.*;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class NetRevealStepDefs {

    private AbstractNetRevealLoginPage netRevealLoginPage;

    private AbstractNetRevealHomePage netRevealHomePage;

    private AbstractNetRevealMainMenuPage netRevealMainMenuPage;

    private AbstractNetRevealUserCreatePage netRevealUserCreatePage;

    private AbstractNetRevealUserDetailPage netRevealUserDetailPage;

    private AbstractNetRevealUserPage netRevealUserPage;

    private AbstractNetRevealRealTimeTransactionAlertsPage netRevealRealTimeTransactionAlertsPage;

    private AbstractNetRevealSendTestMessagePage netRevealSendTestMessagePage;

    private AbstractNetRevealRealTimeAlertDetailsPage netRevealRealTimeAlertDetailsPage;

    private AbstractNetRevealAssignAlertPage netRevealAssignAlertPage;

    private SimpleSupport simpleSupport;

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        String netRevealVersion = System.getProperty("NRversion");
        String environment = NetRevealVersionFactory.setEnvironment(NetRevealVersion.fromString(netRevealVersion));
        netRevealLoginPage = NetRevealVersionFactory.getLoginPage(NetRevealVersion.fromString(netRevealVersion));
        netRevealLoginPage.get().open(environment);
    }

    @Then("^I am on the NetReveal LoginPage$")
    public void iAmOnTheNetRevealLoginPage() {
        assertThat(netRevealLoginPage.getLoginFormTitle())
                .contains("Login");
    }

    @When("^I log into NetReveal application by login: \"(.*)\" and password: \"(.*)\"$")
    public void iLogIntoNetRevealApplicationByLoginAndPassword(String login, String password) {
        netRevealHomePage = netRevealLoginPage.loginToNetReveal(login, password);
    }

    @When("^I am on Main Menu")
    public void iAmOnMainMenu() {
        netRevealMainMenuPage = netRevealHomePage.goToMainMenuSection();
    }

    @When("^I am logging out")
    public void iLogOut() {
        netRevealLoginPage = netRevealMainMenuPage.clickOnLogout();
    }

    @When("^I am choosing User Create Section$")
    public void iAmChoosingUserCreateSection() {
        netRevealUserCreatePage = netRevealMainMenuPage.goToUserCreateSection();
    }

    @When("^on the page User Create I filling fields with value and random id added to login:$")
    public void onThePageUserCreateIFillingFieldsWithValueAndRandomIdAddedToLogin(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setNetRevealUser(list);
        netRevealUserCreatePage.fillUserFields(simpleSupport.getNetRevealUser());
    }

    @When("^I am saving User Create$")
    public void iAmSavingUserCreate() {
        netRevealUserDetailPage = netRevealUserCreatePage.saveCreatedUser();
    }

    @When("^I am going to User Create Role Tab$")
    public void iAmGoingToUserCreateRoleTab() {
        netRevealUserDetailPage.goToRolesTab();
    }

    @When("^I am creating user role with values - Role: \"(.*)\", Domain: \"(.*)\", Organization Unit: \"(.*)\"$")
    public void iAmCreatingUserCreateRoleWithRoleDomainOrganizationUnit(String role, String domain, String unit) {
        netRevealUserDetailPage.grantRole(role, domain, unit);
    }

    @Then("^I am choosing Users Section$")
    public void iAmChoosingUserSection() {
        netRevealUserPage = netRevealMainMenuPage.goToUserSection();
    }

    @Then("^I am searching created User Login from list$")
    public void iAmSearchingCreatedUserLoginFromList() {
        netRevealUserDetailPage = netRevealUserPage.findUser(simpleSupport.getNetRevealUser().getLogin());
    }

    @When("^I am going to WLM Investigator -> Search -> Real-Time Transaction Alerts$")
    public void iAmGoingToWLMInvestigatorSearchRealTimeTransactionAlerts() {
        netRevealRealTimeTransactionAlertsPage = netRevealMainMenuPage.goToRealTimeTransactionAlerts();
    }

    @When("^I am providing and submitting a search criteria on Real-Time Transaction Alerts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnRealTimeTransactionAlerts(
            DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setRealTimeTransactionAlerts(list);
        netRevealRealTimeTransactionAlertsPage.fillRealTimeTransactionAlerts(simpleSupport
                .getRealTimeTransactionAlerts());
    }

    @Then("^I have a list of alerts displayed on Real-Time Transaction Alerts$")
    public void iHaveAListOfAlertsDisplayedOnRealTimeTransactionAlerts() {
        netRevealRealTimeTransactionAlertsPage.searchRealTimeTransactionAlerts();
    }

    @When("^I am choosing Send Test Message Section$")
    public void iAmChoosingSendTestMessageSection() {
        netRevealSendTestMessagePage = netRevealMainMenuPage.goToSendTestMessageSection();
    }

    @When("^on the page Send Real-Time Message I am filling Message Text field with message$")
    public void onThePageSendRealTimeMessageIAmFillingMessageTextFieldWithMessage() {
        netRevealSendTestMessagePage.fillMessageFieldHardcoded();
    }

    @When("^I am clicking Send on Send Real-Time Message page$")
    public void iAmClickingSendOnSendRealTimeMessagePage() {
        netRevealSendTestMessagePage.clickOnSend();
    }

    @Then("^I am checking success message on Send Real-Time Message page$")
    public void iAmCheckingSuccessMessageOnSendRealTimeMessagePage() {
        assertThat(netRevealSendTestMessagePage.getSuccessMessage())
                .contains("Action completed successfully");
    }

    @Given("^I am selecting a Real Time WLM Alert in Status New by clicking on Alert ID$")
    public void iAmSelectingARealTimeWLMAlertInStatusNewByClickingOnAlertId() {
        netRevealRealTimeAlertDetailsPage = netRevealRealTimeTransactionAlertsPage
                .selectRealTimeTransactionAlertFromList();
    }

    @When("^I am on Real Time Alert Details screen$")
    public void iAmOnRealTimeAlertDetailsScreen() {
        assertThat(netRevealRealTimeAlertDetailsPage.getRealTimeAlertDetailsHeader())
                .contains("Real Time Alert Details");
    }

    @When("^I am selecting the workflow action:$")
    public void iAmSelectingTheWorkflowAction(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setRealTimeAlertDetails(list);
        netRevealRealTimeAlertDetailsPage.selectWorkflowAction(simpleSupport.getRealTimeAlertDetails());
    }

    @When("^I am clicking on Perform button$")
    public void iAmClickingOnPerformButton() {
        netRevealAssignAlertPage = netRevealRealTimeAlertDetailsPage.goToNetRevealAssignAlert();
    }

    @When("^I am on Assign screen$")
    public void iAmOnAssignScreen() {
        assertThat(netRevealAssignAlertPage.goToAssignToTab())
                .contains("Assign to");
    }

    @When("^I am selecting a user:$")
    public void iAmSelectingAUser(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAssignTo(list);
        netRevealAssignAlertPage.selectAssignee(simpleSupport.getAssignTo());
    }

    @When("^I am clicking on Save button$")
    public void iAmClickingOnSaveButton() {
        netRevealRealTimeAlertDetailsPage = netRevealAssignAlertPage.assignAlertToUser();
    }

    @Then("^I am back on Real Time Alert Details screen$")
    public void iAmBackOnRealTimeAlertDetailsScreen() {
        assertThat(netRevealRealTimeAlertDetailsPage.getRealTimeAlertDetailsHeader())
                .contains("Real Time Alert Details");
    }

    @Then("^The alert's status is changed to Assigned$")
    public void theAlertSStatusIsChangedToAssigned() {
        assertThat(netRevealRealTimeAlertDetailsPage.verifyStatus())
                .contains("Assigned");
    }

    @Then("^The selected user \"(.*)\" is displayed in Assigned to: field$")
    public void theSelectedUserIsDisplayedInAssignedToField(String user) {
        assertThat(netRevealRealTimeAlertDetailsPage.verifyAssignedUser())
                .contains(user);
    }

    @Then("^I am checking success message for all files in svn message directory")
    public void iAmCheckingSuccessMessageForAllFilesInSvnMessageDirectory() {
        netRevealSendTestMessagePage.checkSuccessMessageForAllFilesInSvnMessageDirectory();
    }
}