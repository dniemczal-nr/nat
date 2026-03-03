package com.netreveal.glue;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import com.netreveal.pages.LoginPage;
import com.netreveal.pages.MainMenuPage;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.Waits;
import com.netreveal.support.helperRecords.NrMenuItem;
import com.netreveal.support.pages.MenuItemHelper;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.qameta.allure.Step;
import org.openqa.selenium.WebDriver;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

import static com.google.common.truth.Truth.assertThat;
import static com.util.Config.getLoginURL;

public class StepDefs {
    private static final Logger logger = LoggerFactory.getLogger(StepDefs.class);

    private CommonNetRevealPage commonNetRevealPage;
    private HomePage homePage;
    private LoginPage loginPage;
    private MainMenuPage mainMenuPage;
    private SimpleSupport simpleSupport;
    private WebDriver driver;
    private Waits waits;

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        long startTime = System.currentTimeMillis();
        logger.info("=== PERFORMANCE: iOpenNetRevealEnvironment() started ===");

        long beforeGetLoginURL = System.currentTimeMillis();
        String loginURL = getLoginURL();
        long afterGetLoginURL = System.currentTimeMillis();
        logger.info("PERFORMANCE: getLoginURL() took {} ms, URL: {}", (afterGetLoginURL - beforeGetLoginURL), loginURL);

        long beforeLoginPageOpen = System.currentTimeMillis();
        loginPage = LoginPage.open(loginURL);
        long afterLoginPageOpen = System.currentTimeMillis();
        logger.info("PERFORMANCE: LoginPage.open() took {} ms", (afterLoginPageOpen - beforeLoginPageOpen));

        long endTime = System.currentTimeMillis();
        long totalTime = endTime - startTime;
        logger.info("=== PERFORMANCE: iOpenNetRevealEnvironment() completed in {} ms ({} seconds) ===", totalTime, totalTime / 1000.0);
    }

    @Then("^I assert that I am on the NetReveal LoginPage$")
    public void iAssertThatIAmOnTheNetRevealLoginPage() {
        assertThat(loginPage.getLoginButtonText())
                .contains("Login");
    }

    @Then("I assert that Home header is available")
    public void iAssertThatHomeHeaderIsAvailable() {
        homePage = HomePage.initHomePage();
        assertThat(homePage.isHomeSpanAvailable());
    }

    @Step
    @When("^I log into NetReveal as \"(.*)\"$")
    public void iLogIntoNetRevealAs(String userType) {
        if (simpleSupport == null) {
            simpleSupport = new SimpleSupport();
        }
        simpleSupport.getLoginHelper().iLogIntoNetRevealAs(userType, loginPage);
    }

    @Step
    @When("^I am on Main Menu")
    public void iAmOnMainMenu() {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToMainMenuSection();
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

    @When("^I open menu item \"(.*)\" and confirm the page name is: \"(.*)\"$")
    public void iOpenMenuItemAndConfirmPageName(String menuItemPath, String pageName) {
        // Initialize and navigate to the main menu
        mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToMainMenuSection();

        // Navigate to the page using the menu item path
        commonNetRevealPage = mainMenuPage.goToPage(menuItemPath);

        // Confirm the page name
        commonNetRevealPage.iSeePageWithName(pageName);
    }

    @When("I open menu item with following path:")
    public void iOpenMenuItemWithFollowingPath(io.cucumber.datatable.DataTable dataTable) {
        List<Map<String, String>> rows = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> row : rows) {
            String pathToMenuItem = row.get("PATH");
            commonNetRevealPage = mainMenuPage.goToPage(pathToMenuItem);
        }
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
        Set<NrMenuItem> expectedMenuItems = givenMenuItems.stream()
                .filter(n -> Boolean.parseBoolean(n.get(1)))
                .map(NrMenuItem::new)
                .collect(Collectors.toSet());
        Set<NrMenuItem> unexpectedMenuItems = givenMenuItems.stream()
                .filter(n -> !Boolean.parseBoolean(n.get(1)))
                .map(NrMenuItem::new)
                .collect(Collectors.toSet());

        MenuItemHelper menuHelper = MenuItemHelper.initMenuItemHelper();
        boolean allPresent = menuHelper.checkForMenuItemsPresence(new HashSet<>(expectedMenuItems));
        boolean allAbsent = menuHelper.checkForMenuItemsAbsence(new HashSet<>(unexpectedMenuItems));
        assertThat(allPresent && allAbsent).isTrue();
    }
}