package com.netreveal.common.glue;

import com.netreveal.common.factory.NetRevealVersionFactory;
import com.netreveal.common.pages.*;
import com.netreveal.common.support.SimpleSupport;
import com.utilities.PropertyManager;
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

    private SimpleSupport simpleSupport;

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        String environment;
        String netRevealVersion = System.getProperty("NRversion");
        switch (netRevealVersion) {
            case "6.1":
                environment = PropertyManager.getInstance().getUrlV61();
                break;
            case "7.6":
                environment = PropertyManager.getInstance().getUrlV76();
                break;
            default:
                environment = PropertyManager.getInstance().getUrlDefault();
        }
        netRevealLoginPage = NetRevealVersionFactory.getLoginPage(netRevealVersion);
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

    @Then("^I am going to Users Section$")
    public void iAmGoingToUserSection() {
        netRevealUserPage = netRevealUserDetailPage.goToUsers();
    }

    @Then("^I am clicking on User Login from list")
    public void iAmClickingOnUserFromList() {
        netRevealUserDetailPage = netRevealUserPage.findUser(simpleSupport.getNetRevealUser().getLogin());
    }
}
