package com.netreveal.common.glue;

import com.netreveal.NetRevealVersion;
import com.netreveal.common.factory.VersionFactory;
import com.netreveal.common.pages.*;
import com.netreveal.common.support.SimpleSupport;
import cucumber.api.DataTable;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.util.List;
import java.util.Map;
import java.util.Objects;

import static com.google.common.truth.Truth.assertThat;

public class StepDefs {

    private AbstractLoginPage loginPage;

    private AbstractHomePage homePage;

    private AbstractMainMenuPage mainMenuPage;

    private AbstractUserCreatePage userCreatePage;

    private AbstractUserDetailPage userDetailPage;

    private AbstractUserPage userPage;

    private AbstractRealTimeTransactionAlertsPage realTimeTransactionAlertsPage;

    private AbstractSendTestMessagePage sendTestMessagePage;

    private AbstractRealTimeAlertDetailsPage realTimeAlertDetailsPage;

    private AbstractAssignAlertPage assignAlertPage;

    private AbstractEmailReportsPage emailReportsPage;

    private AbstractEmailBodyPage emailBodyPage;

    private AbstractEmailAddressPage emailAddressPage;

    private AbstractShowMatchInformationPage showMatchInformationPage;

    private SimpleSupport simpleSupport;

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        String Version = System.getProperty("NRversion");
        String environment = VersionFactory.setEnvironment(Objects.requireNonNull(
                NetRevealVersion.fromString(Version)));
        loginPage = VersionFactory.getLoginPage(Objects.requireNonNull(
                NetRevealVersion.fromString(Version)));
        loginPage.get().open(environment);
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

    @Given("^I am selecting a Real Time WLM Alert by clicking on Alert ID$")
    public void iAmSelectingARealTimeWLMAlertByClickingOnAlertId() {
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
        if (realTimeAlertDetailsPage.verifySelectWorkflowAction().contains("Assign")) {
            assignAlertPage = realTimeAlertDetailsPage.goToAssignAlert();
        } else {
            emailReportsPage = realTimeAlertDetailsPage.goToEmailReports();
        }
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

    @When("^I am providing an Audit Comment$")
    public void iAmProvidingAnAuditComment() {
        realTimeAlertDetailsPage.populateAuditComment();
    }

    @When("^I am on Email Reports screen$")
    public void iAmOnEmailReportsScreen() {
        assertThat(emailReportsPage.getEmailReportsHeader())
                .contains("E-mail Reports");
    }

    @When("^I am selecting Report Template Name$")
    public void iAmSelectingReportTemplateName() {
        emailReportsPage.populateReportTemplateName();
    }

    @When("^I am clicking on Next button$")
    public void iAmClickingOnNextButton() {
        if (emailReportsPage.getEmailReportsHeader().contains("E-mail Reports")) {
            emailBodyPage = emailReportsPage.goToEmailBodyPage();
        } else if (emailBodyPage.getEmailBodyHeader().contains("Email Body")) {
            emailAddressPage = emailBodyPage.goToEmailAddressPage();
        } else {
            showMatchInformationPage = emailAddressPage.goToShowMatchInformationPage();
        }
    }

    @When("^I am on Email Body screen$")
    public void iAmOnEmailBodyScreen() {
        assertThat(emailBodyPage.getEmailBodyHeader())
                .contains("Email Body");
    }

    @When("^I am on Email Address screen$")
    public void iAmOnEmailAddressScreen() {
        assertThat(emailAddressPage.getEmailAddressHeader())
                .contains("Email Address");
    }

    @When("^I am on Show Match Information screen$")
    public void iAmOnShowMatchInformationScreen() {
        assertThat(showMatchInformationPage.getShowMatchInformationHeader())
                .contains("Show Match Information");
    }

    @When("^I am clicking on Send button$")
    public void iAmClickingOnSendButton() {
        realTimeAlertDetailsPage = showMatchInformationPage.goToRealTimeAlertDetailsPage();
    }

    @Then("^The alert's status is changed to Pending$")
    public void theAlertSStatusIsChangedToPending() {
        assertThat(realTimeAlertDetailsPage.verifyStatus())
                .contains("Pending");
    }
}