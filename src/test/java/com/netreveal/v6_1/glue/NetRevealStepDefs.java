package com.netreveal.v6_1.glue;

import com.netreveal.v6_1.pages.NetRevealLoginPage;
import com.netreveal.v6_1.pages.NetRevealMainMenuPage;
import cucumber.api.java.en.And;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.When;

import static com.google.common.truth.Truth.assertThat;

public class NetRevealStepDefs {

    @Given("^I open NetReveal 6.1 Environment$")
    public void iOpenNetRevealEnvironment() {
        String environment = System.getProperty("env");
        NetRevealLoginPage.open(environment);
    }

    @Given("^I am on the NetReveal 6.1 LoginPage$")
    public void iAmOnTheNetRevealLoginPage() {
        NetRevealLoginPage netRevealLoginPage = new NetRevealLoginPage().get();
        assertThat(netRevealLoginPage.getHeader())
                .contains("NordeaCM1 DEV");
    }

    @When("^I log into NetReveal 6.1 application by login: \"(.*)\" and password: \"(.*)\"$")
    public void iLogIntoNetRevealApplicationByLoginAndPassword(String login, String password)
            throws InterruptedException {
        new NetRevealLoginPage().get().loginToNetReveal(login, password);
    }

    @And("^I click on NetReveal 6.1 Logout$")
    public void iClickOnNetRevealLogout()  {
        new NetRevealMainMenuPage().get().clickOnLogout();
    }
}
