package com.netreveal.v7_6.glue;

import com.netreveal.v7_6.pages.*;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.When;

import static com.google.common.truth.Truth.assertThat;

public class NetRevealStepDefs {

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        String environment = System.getProperty("env");
        NetRevealLoginPage.open(environment);
    }

    @Given("^I am on the NetReveal LoginPage")
    public void iAmOnTheNetRevealLoginPage() {
        NetRevealLoginPage netRevealLoginPage = new NetRevealLoginPage().get();
        assertThat(netRevealLoginPage.getHeader())
                .contains("Login to NetReveal");
    }

    @When("^I log into NetReveal application by login: \"(.*)\" and password: \"(.*)\"$")
    public void iLogIntoNetRevealApplicationByLoginAndPassword(String login, String password) {
        new NetRevealLoginPage().get().loginToNetReveal(login, password);
    }

    @When("^I click on Main Menu$")
    public void iCanClickOnMainMenu() {
        new NetRevealHomePage().get().clickOnMainMenu();
    }

    @When("^I click on Logout")
    public void iCanClickOnLogout() {
        new NetRevealMainMenuPage().get().clickOnLogout();
    }

    @When("^I click on Group Work menu Item$")
    public void iClickOnGroupWorkMenuItem() {
        new NetRevealMainMenuPage().get().clickOnGroupWork();
    }

    @When("^I click on All Alerts menu Item$")
    public void iClickOnAllAlertsMenuItem() {
        new NetRevealMainMenuPage().get().clickOnAllAlerts();
    }
}
