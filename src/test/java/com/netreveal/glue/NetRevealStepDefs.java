package com.netreveal.glue;

import com.netreveal.pages.NetRevealHomePage;
import com.netreveal.pages.NetRevealLoginPage;
import com.netreveal.pages.NetRevealMainMenuPage;
import cucumber.api.DataTable;
import cucumber.api.PendingException;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;
import org.awaitility.Awaitility;
import org.openqa.selenium.support.ui.Sleeper;

import java.sql.Time;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

import static com.google.common.truth.Truth.assertThat;
import static org.awaitility.Awaitility.await;

public class NetRevealStepDefs {

//    @Given("^User logged into NetReveal application by login: \"([^\"]*)\" and password: \"([^\"]*)\"$")
//    public void userLoggedIntoNetRevealApplicationByLoginAndPassword(String arg0, String arg1) throws Throwable {
//        NetRevealLoginPage.open();
//    }
//
//    @Given("^User goes to main menu section$")
//    public void userGoesToMainMenuSection() {
//        netRevealMainMenuPage = netRevealHomePage.navigateToMainMenu();
//    }
//
//    @Given("^User selects Group Work menu Item$")
//    public void userSelectsGroupWorkMenuItem() {
//        netRevealMainMenuPage.navigateToGroupWork();
//    }
//
//    @Given("^User selects All Alerts menu Item$")
//    public void userSelectsAllAlertsMenuItem() throws InterruptedException {
//        netRevealMainMenuPage.navigateToGroupWork();
//        netRevealSearchAlertsPage = netRevealMainMenuPage.navigateToGroupAllAlerts();
//    }
//
//    @Given("^User selects view Watch List Manager$")
//    public void userSelectsViewWatchListManager() throws InterruptedException {
//        netRevealSearchAlertsPage.navigateToWatchListManager();
//    }
//
//    @When("^User expands Supplementary Attributes and set parameters: <attribute>, <option>$")
//    public void userExpandsSupplementaryAttributesAndSetParameters(DataTable parameters) throws Throwable {
//        Thread.sleep(10000);
//        netRevealSearchAlertsPage.expandSupplementaryAttributes();
//        List<Map<String, String>> data = parameters.asMaps();
//        for(Map<String, String> element : data){
//            String attributeT = element.get("attribute");
//            String optionT = element.get("option");
//            netRevealSearchAlertsPage.setSupplementaryPageElements(attributeT, optionT);
//        }
//    }
//
//    @When("^User expands Core Attributes and set parameters: <attribute>, <option>$")
//    public void userExpandsCoreAttributesAndSetParameters(DataTable parameters) throws Throwable {
//        Thread.sleep(10000);
//        netRevealSearchAlertsPage.expandCoreAttirbutes();
//        List<Map<String, String>> data = parameters.asMaps();
//        for(Map<String, String> element : data) {
//            String attributeT = element.get("attribute");
//            String optionT = element.get("option");
//            netRevealSearchAlertsPage.setCorePageElements(attributeT, optionT);
//        }
//    }

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        String environment = System.getProperty("env");
        NetRevealLoginPage.open(environment);
    }

    @Given("^I am on the NetReveal LoginPage")
    public void iAmOnTheNetRevealLoginPage () throws InterruptedException {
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
    public void iCanClickOnLogout () {
        new NetRevealMainMenuPage().get().clickOnLogout();
    }

    @When("^I wait \"(.*)\" seconds")
    public void iWaitSeconds (int time) throws InterruptedException {
        time = time * 1000;
        Thread.sleep(time);
    }
}
