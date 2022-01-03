package com.evoCTB.glue;

import com.evoCTB.pages.*;
import com.evoCTB.pages.other.*;
import com.evoCTB.support.SimpleSupport;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.qameta.allure.Step;

import static com.google.common.truth.Truth.assertThat;
import static com.util.Config.getLoginURL;

public class StepDefs {
    private CommonEvoCTBPage commonEvoCTBPage;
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

    @Given("^I open EvoCTB Environment$")
    public void iOpenCTBEnvironment() throws InterruptedException {
        loginPage = LoginPage.open(getLoginURL());
    }

    @Then("^I am on the EvoCTB LoginPage$")
    public void iAmOnTheEvoCTBLoginPage() {
        assertThat(loginPage.getLoginFormTitle())
                .contains("Login");
    }

    @Step
    @When("^I log into EvoCTB as \"(.*)\"$")
    public void iLogIntoCTBAs(String userType) {
        simpleSupport = new SimpleSupport();
        simpleSupport.getLoginHelper().iLogIntoEvoCTBAs(userType, loginPage);
    }

    @Then("^I am on CTB Main Menu")
    public void iAmOnCTBMainMenu() {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToMainMenuSection();
    }

    @Step
    @When("^I am logging out")
    public void iLogOut() {
        loginPage = mainMenuPage.clickOnLogout();
    }

    @When("^I open menu item: \"(.*)\"$")
    public void iOpenMenuItem(String pageName) {
        commonEvoCTBPage = mainMenuPage.goToPage(pageName);
    }

    @Then("^I assert that the title of the page contains: \"(.*)\"$")
    public void iAssertThatTheTitleOfThePageContains(String title) {
        commonEvoCTBPage = CommonEvoCTBPage.initCommonEvoCTBPage();
        assertThat(commonEvoCTBPage.getPageHeader()).contains(title);
    }

    @Then("^I assert that menu item: \"(.*)\" is \"(.*)\"$")
    public void iAssertThatMenuItemIs(String menuItem, String isVisible) {
        if (isVisible.startsWith("visible")) {
            assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isTrue();
        } else {
            assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isFalse();
        }
    }
}