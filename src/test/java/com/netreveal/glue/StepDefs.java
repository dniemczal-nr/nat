package com.netreveal.glue;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import com.netreveal.pages.LoginPage;
import com.netreveal.pages.MainMenuPage;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.Waits;
import com.netreveal.support.helperRecords.NrMenuItem;
import com.netreveal.support.pages.MenuItemHelper;
import com.netreveal.support.pages.MenuItemHelper.MenuItemsSnapshot;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.qameta.allure.Step;
import org.openqa.selenium.WebDriver;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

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
        final long startTime = System.currentTimeMillis();
        logger.info("[PERF] iOpenNetRevealEnvironment() - START");

        final String loginURL = getLoginURL();
        logger.info("[PERF] URL: {}", loginURL);

        final long beforeOpen = System.currentTimeMillis();
        loginPage = LoginPage.open(loginURL);
        final long afterOpen = System.currentTimeMillis();

        final long totalTime = afterOpen - startTime;
        logger.info("[PERF] iOpenNetRevealEnvironment() - DONE in {} ms ({} sec) - LoginPage.open took {} ms",
                    totalTime, totalTime / 1000.0, (afterOpen - beforeOpen));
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
        CommonNetRevealPage commonPage = CommonNetRevealPage.initCommonNetRevealPage();

        // Capture the ENTIRE menu structure in ONE JavaScript call.
        // All subsequent checks are pure in-memory lookups – no more WebDriver
        // round-trips per item and no implicit-wait timeouts for absent items.
        MenuItemsSnapshot snapshot = commonPage.getMenuItemsSnapshot();

        List<String> missingItems    = menuHelper.findMissingItems(snapshot, expectedMenuItems);
        List<String> unexpectedItems = menuHelper.findUnexpectedItems(snapshot, unexpectedMenuItems);

        boolean passed = missingItems.isEmpty() && unexpectedItems.isEmpty();

        if (!passed) {
            StringBuilder failureMessage = new StringBuilder("\n=== MENU ITEMS CHECK FAILED ===\n");
            if (!missingItems.isEmpty()) {
                failureMessage.append("\n[MISSING - expected to be present (").append(missingItems.size()).append(")]:\n");
                missingItems.forEach(item -> failureMessage.append("  - ").append(item).append("\n"));
            }
            if (!unexpectedItems.isEmpty()) {
                failureMessage.append("\n[UNEXPECTED - expected to be absent (").append(unexpectedItems.size()).append(")]:\n");
                unexpectedItems.forEach(item -> failureMessage.append("  + ").append(item).append("\n"));
            }
            failureMessage.append("\nTotal failures: ").append(missingItems.size() + unexpectedItems.size());
            failureMessage.append("\n================================");
            throw new AssertionError(failureMessage.toString());
        }
    }
}