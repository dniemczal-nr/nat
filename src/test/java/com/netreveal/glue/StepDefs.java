package com.netreveal.glue;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import com.netreveal.pages.LoginPage;
import com.netreveal.pages.MainMenuPage;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.helperRecords.NrMenuItem;
import com.netreveal.support.pages.MenuItemHelper;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.qameta.allure.Step;

import java.util.HashSet;
import java.util.List;
import java.util.stream.Collectors;

import static com.google.common.truth.Truth.assertThat;
import static com.util.Config.getLoginURL;

public class StepDefs {
    private CommonNetRevealPage<?> commonNetRevealPage;
    private HomePage homePage;
    private LoginPage loginPage;
    private MainMenuPage mainMenuPage;

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        loginPage = LoginPage.open(getLoginURL());
    }
    
    @When("^I log in as \"(.*)\" and navigate to All alerts page$")
    public void iLogInAsAndNavigateToAllAlertsPage(String uname) {
        iLogIntoNetRevealAs(uname);
        iAmOnMainMenu();
        iOpenMenuItem("Group Work->All Alerts");
    }
    
    @Then("^I assert that I am on the NetReveal LoginPage$")
    public void iAssertThatIAmOnTheNetRevealLoginPage() {
        assertThat(loginPage.getLoginButtonText())
                .contains("Login");
    }

    @Then("I assert that Home header is available")
    public void iAssertThatHomeHeaderIsAvailable() {
        homePage = HomePage.initHomePage();
        assertThat(homePage.isHomeSpanAvailable()).isTrue();
    }

    @Step
    @When("^I log into NetReveal as \"(.*)\"$")
    public void iLogIntoNetRevealAs(String userType) {
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.getLoginHelper().iLogIntoNetRevealAs(userType, loginPage);
    }

    @When("Try adding note using genai")
    public void tryAddingNoteUsingGenai() {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.addNoteMalformed();
    }

    @Step
    @When("^I am on Main Menu")
    public void iAmOnMainMenu() {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToMainMenuSection();
    }
    
    @When("I click on menu button")
    public void iClickOnMenuButton() {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.clickOnMenuButton();
    }

    @Step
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
        mainMenuPage = MainMenuPage.initMainMenuPage();
        loginPage = mainMenuPage.clickOnLogout();
    }

    @When("^I open menu item: \"(.*)\"$")
    public void iOpenMenuItem(String pageName) {
        commonNetRevealPage = mainMenuPage.goToPage(pageName);
    }

    @When("^I open menu item: \"(.*)\" - step \"(.*)\" active")
    public void iOpenMenuItemStepActive(String pageName, String isOrIsNotActive) {
        if (isOrIsNotActive.equals("is")) {
            commonNetRevealPage = mainMenuPage.goToPage(pageName);
        }
    }

    @Then("^I assert that the title of the page contains: \"(.*)\"$")
    public void iAssertThatTheTitleOfThePageContains(String title) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.getPageHeader()).contains(title);
    }

    @Then("^I assert that the title of the page contains: \"(.*)\" - step \"(.*)\" active")
    public void iAssertThatTheTitleOfThePageContainsStepActive(String title, String isOrIsNotActive) {
        if (isOrIsNotActive.equals("is")) {
            commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
            assertThat(commonNetRevealPage.getPageHeader()).contains(title);
        }
    }

    @Then("^I assert that menu item: \"(.*)\" \"(.*)\" available$")
    public void iAssertThatMenuItemAvailable(String menuItem, String isOrIsNotAvailable) {
        if (isOrIsNotAvailable.startsWith("is not")) {
            assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isFalse();
        } else {
            assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isTrue();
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

    @When("I fetch and store all of the menu items available")
    public void iFetchAndStoreAllOfTheMenuItemsAvailable() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
    }

    @Then("I compare the actual menu items with expected")
    public void iCompareTheActualMenuItemsWithExpected(List<List<String>> givenMenuItems) {

        HashSet<NrMenuItem> expectedMenuItemsSet = givenMenuItems.stream()
                .filter(n -> Boolean.parseBoolean(n.get(1)))
                .map(NrMenuItem::new)
                .collect(Collectors.toCollection(HashSet::new));
        HashSet<NrMenuItem> unexpectedMenuItemsSet = givenMenuItems.stream()
                .filter(n -> !Boolean.parseBoolean(n.get(1)))
                .map(NrMenuItem::new)
                .collect(Collectors.toCollection(HashSet::new));

        MenuItemHelper menuHelper = MenuItemHelper.initMenuItemHelper();
        boolean areExpectedPresent = menuHelper.checkForMenuItemsPresence(expectedMenuItemsSet);
        boolean areUnexpectedAbsent = menuHelper.checkForMenuItemsAbsence(unexpectedMenuItemsSet);
        assertThat(areExpectedPresent && areUnexpectedAbsent).isTrue();
    }
}