package com.netreveal.glue;

import com.netreveal.pages.*;
import com.netreveal.pages.other.*;
import com.netreveal.support.SimpleSupport;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import static com.google.common.truth.Truth.assertThat;
import static com.util.Config.getLoginURL;
import static com.util.Config.getLogoutURL;

public class StepDefs {
    private CommonNetRevealPage commonNetRevealPage;
    private CounterpartsFSGsDetailPage counterpartsFSGsDetailPage;
    private EimCounterpartPage eimCounterpartPage;
    private FreeTextSearchPage freeTextSearchPage;
    private HomePage homePage;
    private LoginPage loginPage;
    private MainMenuPage mainMenuPage;
    private PersonalCustomerSummaryPage personalCustomerSummaryPage;
    private SearchCasePage searchCasePage;
    private SimpleSupport simpleSupport;
    private TransactionDetailsPage transactionDetailsPage;
    private TransactionSummaryDetailsPage transactionSummaryDetailsPage;

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        loginPage = LoginPage.initLoginPage();
        loginPage = loginPage.get().open(getLoginURL());
    }

    @When("^I log out using browser$")
    public void iLogOutUsingBrowser() {
        loginPage = LoginPage.initLoginPage();
        loginPage = loginPage.get().open(getLogoutURL());
    }

    @Then("^I am on the NetReveal LoginPage$")
    public void iAmOnTheNetRevealLoginPage() {
        assertThat(loginPage.getLoginFormTitle())
                .contains("Login");
    }

    @When("^I log into NetReveal as \"(.*)\"$")
    public void iLogIntoNetRevealAs(String userType) {
        simpleSupport = new SimpleSupport();
        simpleSupport.getLoginHelper().iLogIntoNetRevealAs(userType, loginPage);
    }

    @When("^I am on Main Menu")
    public void iAmOnMainMenu() {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToMainMenuSection();
    }

    @When("^I \"(.*)\" able to create a manual alert on the home page")
    public void iAbleToCreateManualAlertOnHomePage(String ableToDoSo) {
        try {
            homePage = HomePage.initHomePage();
            if (ableToDoSo.equals("am")) {
                assertThat(homePage.isCreateNewAlertOptionPresent()).isTrue();
            } else {
                assertThat(homePage.isCreateNewAlertOptionPresent()).isFalse();
            }
        } catch (Exception e) {
            assertThat(true).isFalse();
        }
    }

    @When("^I am logging out")
    public void iLogOut() {
        loginPage = mainMenuPage.clickOnLogout();
    }

    @When("^I open menu item: \"(.*)\"$")
    public void iOpenMenuItem(String pageName) {
        commonNetRevealPage = mainMenuPage.goToPage(pageName);
    }

    @Then("^I assert that the title of the page contains: \"(.*)\"$")
    public void iAssertThatTheTitleOfThePageContains(String title) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.getPageHeader()).contains(title);
    }

    @Then("^I assert that menu item: \"(.*)\" is \"(.*)\"$")
    public void iAssertThatMenuItemIs(String menuItem, String isVisible) {
        if (isVisible.startsWith("visible")) {
            assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isTrue();
        } else {
            assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isFalse();
        }
    }

    @Then("^I assert that case cannot be create$")
    public void iAssertThatCaseCannotBeCreate() {
        homePage = HomePage.initHomePage();
        assertThat(homePage.isCreateNewCaseOptionPresent()).isFalse();
    }

    @Then("^I am not able to access all cases as business group accessed from a Home Page$")
    public void iAmNotAbleToAccessAllCasesAsBusinessGroupAccessedFromAHomePage() {
        homePage = HomePage.initHomePage();
        assertThat(homePage.isAllCasesOptionPresent()).isFalse();
    }

    @When("^I log into NetReveal as \"(.*)\" - ISP$")
    public void iLogIntoNetRevealAsISP(String userType) {
        simpleSupport = new SimpleSupport();
        simpleSupport.getLoginHelper().iLogIntoNetRevealAsISP(userType, loginPage);
    }
}