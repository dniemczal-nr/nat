package com.netreveal.glue;

import com.netreveal.pages.*;
import com.netreveal.pages.menuItems.watchlistManager.AdHocLookupPage;
import com.netreveal.support.*;
import com.netreveal.support.helperRecords.*;
import com.netreveal.support.pages.*;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.*;
import io.qameta.allure.Step;
import org.assertj.core.api.SoftAssertions;
import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.testng.Assert;
import org.testng.asserts.SoftAssert;

import java.util.*;
import java.util.stream.*;

import static com.google.common.truth.Truth.assertThat;
import static com.netreveal.support.helperRecords.EntityB2BCListCheckDetails.LIST_CHECKS;
import static com.netreveal.support.helperRecords.PaymentB2BCListCheckDetails.PAYMENT_B2BC_DATA_SOURCE_CONDITIONS;
import static com.netreveal.support.helperRecords.PaymentB2BCListCheckDetails.PAYMENT_B2BC_LIST_CHECKS;
import static com.util.Config.getLoginURL;

public class StepDefs {
    private CommonNetRevealPage<?> commonNetRevealPage;
    private HomePage homePage;
    private LoginPage loginPage;
    private MainMenuPage mainMenuPage;
    private SimpleSupport simpleSupport;
    private AdHocLookupPage adHocLookupPage;
    private Utils utils = new Utils();
    private Waits waits = new Waits();
    protected WebDriver driver;
    private ScenarioDataContainer scenarioDataContainer;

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
    public void iAssertThatMenuItemAvailable(String menuItem, String isOrIsNotAvailable) throws InterruptedException {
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

    @When("I click on import button on Detection List Page")
    public void iClickOnImportButtonOnDetectionListPage() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.clickImportButton();
    }

    @When("I click on export button on Detection List Page")
    public void iClickOnExportButtonOnDetectionListPage() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.clickExportButton();
    }

    @When("I click on add a new row button on Detection List Page")
    public void iClickOnAddNewRowButtonOnDetectionListPage() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.clickAddRowButton();
    }

    @When("I click on edit row button of first row on Detection List Page")
    public void iClickOnEditFirstRowButtonOnDetectionListPage() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.clickEditButtonFirstRow();
    }

    @When("I clck on first cell on Detection List Page")
    public void iClickFirstCellOnDetectionListPage() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.clickEditFirstCell();
    }

    @When("I clck on second cell on Detection List Page")
    public void iClickSecondCellOnDetectionListPage() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.clickEditSecondCell();
    }

    @When("I clck on third cell on Detection List Page")
    public void iClickThirdCellOnDetectionListPage() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.clickEditThirdCell();
    }

    @When("I clck on fourth cell on Detection List Page")
    public void iClickFourthCellOnDetectionListPage() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.clickEditFourthCell();
    }

    @When("I clck on Yes button on confirmation Page")
    public void iClickYesOnConfirmationPage() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.clickYesButton();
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
        simpleSupport = new SimpleSupport();
        homePage = HomePage.initHomePage();
        mainMenuPage = MainMenuPage.initMainMenuPage();
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        if (scenarioDataContainer.getValue("alertId") == null) {
            mainMenuPage.goToMainMenuSection();
            commonNetRevealPage = mainMenuPage.goToPage("Watchlist Manager->Ad hoc Lookup");
            Map<String, String> fieldsValue = dataTable.asMap(String.class, String.class);
            adHocLookupPage.changeProcessingGroupTo(fieldsValue.get("Processing Group"));
            adHocLookupPage.changeDataSourceTo(fieldsValue.get("Data Source"));
            if (fieldsValue.containsKey("subject_name") && fieldsValue.get("subject_name") != null && !fieldsValue.get("subject_name").trim().isEmpty()) {
                adHocLookupPage.enterUniqueSubjectName(fieldsValue.get("subject_name"));
            }
            adHocLookupPage.enterValuesToDataSourceFields(fieldsValue);
            adHocLookupPage.selectStoreAlertOptionAndPerform("Yes");
            adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
            assertThat(adHocLookupPage.getNumberOfCreatedAlerts()).isGreaterThan(0);
            // adHocLookupPage.openFirstGeneratedAlertPopUp();
            // By locator = By.xpath("//td[contains(@class, 'AlertsListPopUp_AlertIdentifier')]/a");
            // String text = utils.getTextFromElement(locator);
            // adHocLookupPage.closeAlertIdPopUp();
            String text = getAlertIdWithRetry();
            scenarioDataContainer.putValue("alertId", text);
        }
    }

    private String getAlertIdWithRetry() {
        for (int i = 0; i < 5; i++) {
            try {
                adHocLookupPage.openFirstGeneratedAlertPopUp();
                By locator = By.xpath("//td[contains(@class, 'AlertsListPopUp_AlertIdentifier')]/a");
                String text = utils.getTextFromElement(locator);
                adHocLookupPage.closeAlertIdPopUp();
                if (text != null && !text.isEmpty()) {
                    return text;
                }
            } catch (Exception e) {
                // Alert ID not found, continue retry
            }
            if (i < 5 - 1) {
                try {
                    Thread.sleep(2000);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
        }
        throw new RuntimeException("Alert ID not found after " + 5 + " retries");
    }


    @When("^I perform the complete alert creation for \"(.*)\" alerts using adhoc lookup with the following fields:$")
    public void iPerformCompleteNetRevealAlertGenerationProcessMultipleAlerts(String numberofalerts, DataTable dataTable) throws Throwable {
        simpleSupport = new SimpleSupport();
        homePage = HomePage.initHomePage();
        mainMenuPage = MainMenuPage.initMainMenuPage();
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> adhocAlertIds = scenarioDataContainer.getList("adhocAlertIds");
        if (adhocAlertIds == null) {
            adhocAlertIds = new ArrayList<>();
            for (int i = 0; i < Integer.parseInt(numberofalerts); i++) {
                mainMenuPage.goToMainMenuSection();
                commonNetRevealPage = mainMenuPage.goToPage("Watchlist Manager->Ad hoc Lookup");
                Map<String, String> fieldsValue = dataTable.asMap(String.class, String.class);
                adHocLookupPage.changeProcessingGroupTo(fieldsValue.get("Processing Group"));
                adHocLookupPage.changeDataSourceTo(fieldsValue.get("Data Source"));
                adHocLookupPage.enterUniqueSubjectName(fieldsValue.get("subject_name"));
                adHocLookupPage.enterValuesToDataSourceFields(fieldsValue);
                adHocLookupPage.selectStoreAlertOptionAndPerform("Yes");
                adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
                assertThat(adHocLookupPage.getNumberOfCreatedAlerts()).isGreaterThan(0);
                String text = getAlertIdWithRetry();
                adhocAlertIds.add(text);
            }
            scenarioDataContainer.putList("adhocAlertIds", adhocAlertIds);
            System.out.println("adhocAlertIds: " + adhocAlertIds);
            scenarioDataContainer.putValue("alertStatus", "Ready");
            // Added code for closing the alert id popup, so that we can logout
            // By popupContainerCloseButton = By.xpath("//button[@title='Close']");
            // waits.waitForElementToBeClickableAndClick(popupContainerCloseButton);
        }
    }

    @Then("I assert that the detection check name contains {string}")
    public void iAssertThatTheDetectionCHeckNameContain(String title) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.getDetectionCheckName()).contains(title);
    }

    @Then("I assert that data source have following detection rules")
    public void iAssertThatDataSourceHaveFollowingDetectionRules(DataTable dataTable) {
        List<String> expectedRules = dataTable.asList(String.class);
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        List<String> actualRules = commonNetRevealPage.getAllDetectionCheckRuleName();
        Assert.assertTrue(actualRules.containsAll(expectedRules));
    }

    @When("I filter Status Column with {string} value")
    public void iFilterStatusColumnWithValue(String value) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.filterStatusColumnWithValue(value);
    }

    @Then("I assert that for each detection rule check Detail,data source conditions is expected")
    public void iAssertThatDetectionMangerPageIsAsExpectedForEntityB2bc() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        SoftAssert softAssert = new SoftAssert();
        String keywords = "None|Test|Reason 2|Reason 3|Sanction|PEP|Adverse Media|ASOP|Other";
        String regex = "Check Reason:(?:\\s*(?:" + keywords + "))*";
        List<String> actualRules = commonNetRevealPage.getAllDetectionCheckRuleName();
        for (String actualRule : actualRules) {
            commonNetRevealPage.clickOnDetectionCheckRuleName(actualRule);
            String expectedCheckName = commonNetRevealPage.getWlmDetectionCheckName();
            String actualDataSourceCondition = commonNetRevealPage.getDataSourceConditions();
            String actualListCheck = commonNetRevealPage.getListCheckConditions().replaceAll(regex, "").trim();
            String expectedListCheck = LIST_CHECKS.get(actualRule);
            softAssert.assertEquals(expectedCheckName, actualRule);
            softAssert.assertEquals(actualListCheck, expectedListCheck, actualRule);
            softAssert.assertEquals(actualDataSourceCondition, EntityB2BCListCheckDetails.RULE_TO_CONDITION.get(actualRule), actualRule);
            commonNetRevealPage.clickBackButton();
        }
        softAssert.assertAll();
    }

    @Then("I assert that for each detection rule check Detail,data source conditions for payment b2bc is expected")
    public void iAssertThatDetectionMangerPageIsAsExpectedForPaymentB2bc() {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        SoftAssert softAssert = new SoftAssert();
        String keywords = "None|Test|Reason 2|Reason 3|Sanction|PEP|Adverse Media|ASOP|Other";
        String regex = "Check Reason:(?:\\s*(?:" + keywords + "))*";
        List<String> actualRules = commonNetRevealPage.getAllDetectionCheckRuleName();
        for (String actualRule : actualRules) {
            commonNetRevealPage.clickOnDetectionCheckRuleName(actualRule);
            String expectedCheckName = commonNetRevealPage.getWlmDetectionCheckName();
            String actualDataSourceCondition = commonNetRevealPage.getDataSourceConditions();
            String actualListCheck = commonNetRevealPage.getListCheckConditions().replaceAll(regex, "").trim();
            String expectedListCheck = PAYMENT_B2BC_LIST_CHECKS.get(actualRule);
            String expectedDataSourceCondition = PAYMENT_B2BC_DATA_SOURCE_CONDITIONS.get(actualRule);
            softAssert.assertEquals(expectedCheckName, actualRule);
            softAssert.assertEquals(actualListCheck, expectedListCheck, actualRule);
            softAssert.assertEquals(actualDataSourceCondition, expectedDataSourceCondition, actualRule);
            commonNetRevealPage.clickBackButton();
        }
        softAssert.assertAll();
    }

    @Then("I assert the following menu items are accessible")
    public void iAssertTheFollowingMenuItemsAreAccessible(DataTable dataTable) throws InterruptedException {
        SoftAssertions softAssertions = new SoftAssertions();
        List<Map<String, String>> rows = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> row : rows) {
            String page = row.get("page");
            String title = row.get("title");
            String isItemAvailable = row.get("isItemAvailable");
            mainMenuPage = MainMenuPage.initMainMenuPage();
            mainMenuPage.goToMainMenuSection();
            if (isItemAvailable.equals("is not")) {
                softAssertions.assertThat(mainMenuPage.isMenuItemPresent(page)).as("Menu item should NOT be visible, but its visible: " + page).isFalse();
            } else {
                softAssertions.assertThat(mainMenuPage.isMenuItemPresent(page)).as("Menu item should be visible, but its not visible: " + page).isTrue();
            }
            String isStepActive = row.get("isStepActive");
            if (isStepActive.equals("is")) {
                commonNetRevealPage = mainMenuPage.goToPage(page);
                String actualHeader = commonNetRevealPage.getPageHeader();
                softAssertions.assertThat(actualHeader).as("Page header should contain '" + title + "' for menu item: " + page + " But it is: " + actualHeader).contains(title);
            }
        }
        softAssertions.assertAll();
    }
}