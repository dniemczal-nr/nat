package com.netreveal.v6_1.glue;

import com.netreveal.v6_1.pages.NetRevealLoginPage;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.When;

public class NetRevealStepDefs {

    @Given("^I open NetReveal 6.1 Environment$")
    public void iOpenNetRevealEnvironment() {
        String environment = System.getProperty("env");
        NetRevealLoginPage.open(environment);
    }

    @Given("^I am on the NetReveal 6.1 LoginPage$")
    public void iAmOnTheNetRevealLoginPage() {
        NetRevealLoginPage netRevealLoginPage = new NetRevealLoginPage().get();
        //        assertThat(netRevealLoginPage.getHeader())
        //                .contains("Login to NetReveal");
    }

    @When("^I log into NetReveal 6.1 application by login: \"(.*)\" and password: \"(.*)\"$")
    public void iLogIntoNetRevealApplicationByLoginAndPassword(String login, String password) {
        new NetRevealLoginPage().get().loginToNetReveal(login, password);
    }

}
