package com.netreveal.glue;

import com.netreveal.pages.NetRevealHomePage;
import com.netreveal.pages.NetRevealLoginPage;
import com.netreveal.pages.NetRevealMainMenuPage;
import com.netreveal.pages.NetRevealSearchAlertsPage;
import cucumber.api.PendingException;
import cucumber.api.java.en.And;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.When;
import io.qameta.allure.Step;

import static com.google.common.truth.Truth.assertThat;

public class NetRevealStepDefs {

    @Step
    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        String environment = System.getProperty("env");
        NetRevealLoginPage.open(environment);
    }

    @Step
    @Given("^I am on the NetReveal LoginPage")
    public void iAmOnTheNetRevealLoginPage () {
        NetRevealLoginPage netRevealLoginPage = new NetRevealLoginPage().get();
        assertThat(netRevealLoginPage.getHeader())
                .contains("Login to NetReveal");
    }

    @Step
    @When("^I log into NetReveal application by login: \"(.*)\" and password: \"(.*)\"$")
    public void iLogIntoNetRevealApplicationByLoginAndPassword(String login, String password) {
        new NetRevealLoginPage().get().loginToNetReveal(login, password);
    }

    @Step
    @When("^I click on Main Menu$")
    public void iCanClickOnMainMenu() {
        new NetRevealHomePage().get().clickOnMainMenu();
    }

    @Step
    @When("^I click on Logout")
    public void iCanClickOnLogout () {
        new NetRevealMainMenuPage().get().clickOnLogout();
    }

    @Step
    @When("^I wait \"(.*)\" seconds")
    public void iWaitSeconds (int time) throws InterruptedException {
        Thread.sleep((time * 1000));
    }

    @Step
    @When("^I click on Group Work menu Item$")
    public void iClickOnGroupWorkMenuItem()  {
        new NetRevealMainMenuPage().get().clickOnGroupWork();
    }

    @Step
    @When("^I click on All Alerts menu Item$")
    public void iClickOnAllAlertsMenuItem()  {
        new NetRevealMainMenuPage().get().clickOnAllAlerts();
    }
}
