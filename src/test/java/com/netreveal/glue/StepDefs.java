package com.netreveal.glue;

import com.netreveal.pages.*;
import com.netreveal.support.*;
import com.netreveal.support.helperRecords.*;
import com.netreveal.support.pages.*;
import io.cucumber.java.en.*;
import io.qameta.allure.Allure;
import io.qameta.allure.Step;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.*;
import java.util.stream.*;

import static com.google.common.truth.Truth.assertThat;
import static com.util.Config.getLoginURL;
import static com.util.Config.getVersionURL;

public class StepDefs {
    private CommonNetRevealPage commonNetRevealPage;
    private HomePage homePage;
    private LoginPage loginPage;
    private VersionDetailsPage versionDetailsPage;
    private MainMenuPage mainMenuPage;
    private SimpleSupport simpleSupport;
    private DatabaseDataHandler databaseDataHandler = DatabaseDataHandler.getInstance();
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private RemoteServerOperations remoteServerOperations = RemoteServerOperations.getInstance();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private static final Logger logger = LogManager.getLogger();
    Utils utils = new Utils();

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        loginPage = LoginPage.open(getLoginURL());
        loginPage.refreshPage();
        loginPage.storePageTitle();
    }

    @Given("I open NetReveal Environment Version Details page")
    public void iOpenNetRevealEnvironmentVersionDetailsPage() {
        versionDetailsPage = VersionDetailsPage.open(getVersionURL());
        versionDetailsPage.refreshPage();
    }

    @Then("I assert that I am on the NetReveal LoginPage")
    public void iAssertThatIAmOnTheNetRevealLoginPage() {
        boolean isSsoEnabled = databaseDataHandler.checkIfSsoIsEnabled();
        if (!isSsoEnabled) {
            assertThat(loginPage.getLoginButtonText())
                    .contains("Login");
        } else {
            assertThat(loginPage.getSsoStartSingleSignOnButtonText())
                    .contains("single");
        }
    }

    @Given("I get and store in Scenario Container all currently NetReveal Version Details")
    public void iGetAndStoreAllCurrentlyUsedNetRevealVersionDetailsInLocalFileInTemporaryData() {
        versionDetailsPage = VersionDetailsPage.open(getVersionURL());
        versionDetailsPage = VersionDetailsPage.open(getVersionURL());
        versionDetailsPage = VersionDetailsPage.initVersionDetailsPage();
        versionDetailsPage.saveAllVersionDetailsToScenarioDataContainer();
    }

    @When("I store key {string} with value {string} in Scenario Data Container")
    public void iStoreKeyWithValueInScenarioDataContainer(String key, String value) {
        scenarioDataContainer.putValue(key, value);
    }

    @Then("I assert that Home header is available")
    public void iAssertThatHomeHeaderIsAvailable() {
        homePage = HomePage.initHomePage();
        assertThat(homePage.isHomeSpanAvailable());
    }

    @Step
    @When("I log into NetReveal as {string}")
    public void iLogIntoNetRevealAs(String userType) {
        boolean isSsoEnabled = databaseDataHandler.checkIfSsoIsEnabled();
        simpleSupport = new SimpleSupport();
        simpleSupport.getLoginHelper().iLogIntoNetRevealAs(userType, loginPage, isSsoEnabled);
    }

    @When("I check if SSO is enabled and store the info with 'ssoEnabled' key")
    public void iCheckIfSsoIsEnabled() {
        boolean isSsoEnabled = databaseDataHandler.checkIfSsoIsEnabled();
        scenarioDataContainer.putValue("ssoEnabled", String.valueOf(isSsoEnabled));
    }

    @When("I find and store the date of the last QA build")
    public void iFindAndStoreTheDateOfTheLastQaBuild() {
        String dbDate = databaseDataHandler.getDateTimeOfLastQaBuild().substring(0, 16);
        Map<String, String> versionData = scenarioDataContainer.getMap("NetRevealVersionDetails");
        String clientBuildDate = null;
        String coreBuildDate = null;
        String info;
        if (versionData == null || versionData.isEmpty()) {
            info = "NetRevealVersionData map is null or empty. Please use the step in Background Given section:"
                    + "\nBackground:\n"
                    + "    Given I get and store in Scenario Container all currently NetReveal Version Details";
            logger.error(info);
            throw new RuntimeException(info);
        } else {
            clientBuildDate = versionData.get("ClientBuildDate");
            coreBuildDate = versionData.get("CoreBuildDate");
            if (clientBuildDate == null) {
                info = "ClientBuildDate is missing in NetRevealVersionData map";
                logger.error(info);
                throw new RuntimeException(info);
            }
            if (coreBuildDate == null) {
                info = "CoreBuildDate is missing in NetRevealVersionData map";
                logger.error(info);
                throw new RuntimeException(info);
            }
            ArrayList<String> list = new ArrayList<>();
            list.add(dbDate);
            list.add(clientBuildDate);
            list.add(coreBuildDate);
            String theYoungestDate = utils.getYoungestDate(list).substring(0, 16);
            scenarioDataContainer.putValue("dateOfLastQaBuild", theYoungestDate);
            logger.info("Last NetReveal environment date build: " + theYoungestDate);
            Allure.addAttachment("Last NetReveal environment date build", theYoungestDate);
        }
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
}