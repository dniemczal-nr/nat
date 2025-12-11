package com.netreveal.glue;


import com.netreveal.pages.*;
import com.netreveal.pages.menuItems.watchlistManager.AdHocLookupPage;
import com.netreveal.support.*;
import com.netreveal.support.helperRecords.*;
import com.netreveal.support.pages.*;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.*;
import io.qameta.allure.Step;
import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import com.netreveal.support.*;
import java.util.*;
import java.util.stream.*;
import static com.google.common.truth.Truth.assertThat;
import static com.util.Config.getLoginURL;

public class StepDefs {
    private CommonNetRevealPage commonNetRevealPage;
    private HomePage homePage;
    private LoginPage loginPage;
    private MainMenuPage mainMenuPage;
    private SimpleSupport simpleSupport;
    private AdHocLookupPage  adHocLookupPage;
    private Utils utils = new Utils();
    private Waits waits = new Waits();
    protected WebDriver driver ;
    private  ScenarioDataContainer scenarioDataContainer;

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        loginPage = LoginPage.open(getLoginURL());
        loginPage.refreshPage();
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
        simpleSupport = new SimpleSupport();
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

    @When("^I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:$")
    public void iPerformCompleteNetRevealProcess(DataTable dataTable) throws Throwable {
        // Log into NetReveal
        simpleSupport = new SimpleSupport();
        homePage = HomePage.initHomePage();
        mainMenuPage = MainMenuPage.initMainMenuPage();
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        //simpleSupport.getLoginHelper().iLogIntoNetRevealAs(user, loginPage);
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        if (scenarioDataContainer.getValue("adhocAlertId") == null) {

            // Assert Home header is available
            assertThat(homePage.isHomeSpanAvailable());

            // Navigate to Main Menu
            mainMenuPage.goToMainMenuSection();

            // Open menu item
            commonNetRevealPage = mainMenuPage.goToPage("Watchlist Manager->Ad hoc Lookup");

            // Change Processing Group
            adHocLookupPage.changeProcessingGroupTo("WLM Processing Group");

            // Change Data Source
            adHocLookupPage.changeDataSourceTo("Subject");

            // Enter values to datasource fields

            //Map<String, String> fieldsValue = Splitter.on(",").withKeyValueSeparator(":").split(fieldsValues);

            Map<String, String> fieldsValue = dataTable.asMap(String.class, String.class);
            adHocLookupPage.enterValuesToDataSourceFields(fieldsValue);

            // Process values with storing alerts
            adHocLookupPage.selectStoreAlertOptionAndPerform("Yes");

            // Assert at least one alert was created
            adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
            assertThat(adHocLookupPage.getNumberOfCreatedAlerts()).isGreaterThan(0);

            // Click first Alert Icon in result table
            adHocLookupPage.openFirstGeneratedAlertPopUp();

            // Store text from element in variable
            By locator = By.xpath("//td[contains(@class, 'AlertsListPopUp_AlertIdentifier')]/a");
            String text = utils.getTextFromElement(locator);
            //System.out.println("Extracted Text: " + text);


            scenarioDataContainer.putValue("adhocAlertId", text);
            //scenarioDataContainer.getValue("adhocAlertId");

        }

    }

    // Example usage in a step definition
    @Then("^I use the alert ID$")
    public void iUseTheAlertId() {
        String alertId =  scenarioDataContainer.getValue("adhocAlertId");
        System.out.println("Using Alert ID: " + alertId);
    }
}