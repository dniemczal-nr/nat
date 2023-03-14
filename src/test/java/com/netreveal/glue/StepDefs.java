package com.netreveal.glue;

import com.netreveal.pages.*;
import com.netreveal.support.*;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.qameta.allure.Step;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;
import static com.util.Config.getLoginURL;

public class StepDefs {
    private CommonNetRevealPage commonNetRevealPage;
    private HomePage homePage;
    private LoginPage loginPage;
    private MainMenuPage mainMenuPage;
    private SimpleSupport simpleSupport;
    private ScenarioDataContainer scenarioDataContainer;
    private DatabaseDataGetter databaseDataGetter;
    private TerminalCommandExecutor terminalCommandExecutor;
    private TestDataHandler testDataHandler;

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        loginPage = LoginPage.open(getLoginURL());
    }

    @Given("I get and store NetReveal users data from DB")
    //FORBEASTCORE
    public void iGetAndStoreNetRevealUsersDataFromDb() {
        databaseDataGetter = DatabaseDataGetter.initDatabaseDataGetter();
        databaseDataGetter.storeAllUsersData();
    }

    @Given("I get and store example WLM alerts from DB")
    //FORBEASTCORE
    public void iGetAndStoreExampleWlmAlertsFromDb() {
        databaseDataGetter = DatabaseDataGetter.initDatabaseDataGetter();
        databaseDataGetter.storeExampleWlmAlertsData();
    }

    @When("I search in DB and store an Alert Id that meets the following conditions:")
    //FORBEASTCORE
    public void iSearchInDbAndStoreAlertsThatMeetsTheFollowingConditions(DataTable dataTable) {
        List<Map<String, String>> listOfConditionMaps = dataTable.asMaps(String.class, String.class);
        databaseDataGetter = DatabaseDataGetter.initDatabaseDataGetter();
        databaseDataGetter.getAndStoreWlmAlertIdThatMeetsConditions(listOfConditionMaps);
    }

    @When("I run script that sends messages from file {string} on {string} testing environment via REST API"
            + "to generate new Real Time Alerts")
    //FORBEASTCORE
    public void iRunScriptThatSendsMessagesFromFileOnTestEnvViaRestApiToGenerateNewRealTimeAlerts(String messagesFile,
                                                                                                  String testingEnvironment) {
        terminalCommandExecutor = TerminalCommandExecutor.initTerminalCommandExecutor();
        terminalCommandExecutor.runCommand("cmd.exe /c (cd TestFiles/ExternalScripts) "
                + "&& (zurich_send_messages_via_rest.sh " + testingEnvironment + " " + messagesFile + ")");
    }

    @Then("^I am on the NetReveal LoginPage$")
    public void iAmOnTheNetRevealLoginPage() {
        assertThat(loginPage.getLoginFormTitle())
                .contains("Login");
    }

    @Step
    @When("^I log into NetReveal as \"(.*)\"$")
    public void iLogIntoNetRevealAs(String userType) {
        simpleSupport = new SimpleSupport();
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
        loginPage = mainMenuPage.clickOnLogout();
    }

    @When("^I open menu item: \"(.*)\"$")
    public void iOpenMenuItem(String pageName) {
        commonNetRevealPage = mainMenuPage.goToPage(pageName);
    }

    //FORBEASTCORE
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

    //FORBEASTCORE
    @Then("^I assert that the title of the page contains: \"(.*)\" - step \"(.*)\" active")
    public void iAssertThatTheTitleOfThePageContainsStepActive(String title, String isOrIsNotActive) {
        if (isOrIsNotActive.equals("is")) {
            commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
            assertThat(commonNetRevealPage.getPageHeader()).contains(title);
        }
    }

    //FORBEASTCORE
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

    @When("I send xml RT messages via REST API from file {string} and store Response Info")
    public void iSendXmlRtMessagesViaRestApiFromFileToGenerateRealTimeAlerts(String messagesFilePath) {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        restApiOperations.sendRtMessagesFileViaRestAndStoreResponseInfo(messagesFilePath);
    }

    @When("I get and store expected RT messages results from file {string}")
    public void iGetAndStoreExpectedRtMessagesResultsFromFile(String messagesFilePath) {
        TestDataHandler testDataHandler = new TestDataHandler();
        testDataHandler.getAndStoreExpectedRtMessagesResultsFromFile(messagesFilePath);
    }

    @When("I get from DB and store list of alerts that have just been generated from RT messages")
    public void iGetFromDbAndStoreListOfAlertsThatHaveJustBeenGeneratedFromRtMessages() {
        testDataHandler = new TestDataHandler();
        testDataHandler.getAndStoreListOfAtTransactionGroupIdsFromResponseInfo();
        databaseDataGetter = DatabaseDataGetter.initDatabaseDataGetter();
        databaseDataGetter.getFromDbAndStoreAlertsFromAtTransactionGroupIdList(
                scenarioDataContainer.getList("atTransactionGroupIdList"));
    }

    @Then("I assert that response to RT messages sent is as expected")
    public void iSendXmlRtMessagesViaRestApiFromFileAndIAssertThatResponseIsAsExpected(String messagesFilePath) {
        TestDataHandler testDataHandler = new TestDataHandler();
        assertThat(testDataHandler.isApiResponseOfProcessedRtMessagesAsExpected(
                scenarioDataContainer.getMapOfMaps("expectedRtMessagesResultsFromFile"),
                scenarioDataContainer.getMapOfMaps("responseInfo"))).isTrue();
    }

    //@Then("I assert that alerts created from file {} have proper parameters in DB")
    //public void iTest() {
    //    databaseDataGetter = DatabaseDataGetter.initDatabaseDataGetter();
    //    List<String> list = new ArrayList<>();
    //    list.add("423410188444241920");
    //    list.add("423423542961377281");
    //    databaseDataGetter.getFromDbAndStoreAlertsFromAtTransactionGroupIdList(list);
    //}
}