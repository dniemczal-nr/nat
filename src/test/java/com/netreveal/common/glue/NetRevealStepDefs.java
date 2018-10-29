package com.netreveal.common.glue;

import com.netreveal.common.pages.*;
import com.netreveal.v6_1.pages.NetRevealLoginPageV6_1;
import com.netreveal.v7_6.pages.NetRevealLoginPageV7_6;
import cucumber.api.java.en.*;

import static com.google.common.truth.Truth.assertThat;

public class NetRevealStepDefs {

    private AbstractNetRevealLoginPage netRevealLoginPage;

    private AbstractNetRevealHomePage netRevealHomePage;

    private AbstractNetRevealMainMenuPage netRevealMainMenuPage;

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        String environment = System.getProperty("env");
        String netRevealVersion = System.getProperty("NRversion");
        if (netRevealVersion.equals("6.1")) {
            netRevealLoginPage = new NetRevealLoginPageV6_1().get().open(environment);
        } else {
            netRevealLoginPage = new NetRevealLoginPageV7_6().open(environment);
        }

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

}
