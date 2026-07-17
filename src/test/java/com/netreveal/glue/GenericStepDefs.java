package com.netreveal.glue;

import java.util.regex.Matcher;
import java.util.regex.Pattern;
import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.*;
import com.netreveal.support.glue.Generic;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.*;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.remote.LocalFileDetector;
import org.openqa.selenium.remote.RemoteWebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.testng.Assert;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;
import static org.junit.Assert.*;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

public class GenericStepDefs extends BasePage<GenericStepDefs> {
    public Utils utils;
    private Generic generic;
    private Waits waits = new Waits();
    private RemoteServerOperations remoteServerOperations = RemoteServerOperations.getInstance();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private GenericProjectWorkflowActions genericProjectWorkflowActions;
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private String tableContent;
    private String descriptionFromUI;
    private String extractedData;
    private List<String> extractedList;
    private String extractedRow;
    private DatabaseDataHandler databaseDataHandler = DatabaseDataHandler.getInstance();

    public GenericStepDefs(Utils utils) {
        this.utils = utils;
        this.generic = new Generic(utils);
        this.genericProjectWorkflowActions = new GenericProjectWorkflowActions(this);
        driver.manage().timeouts().pageLoadTimeout(10, TimeUnit.MINUTES);
    }

    @Given("^I open environment$")
    public void iOpenEnvironment() {
        String environment = System.getProperty("env");
        driver.get(environment);
    }

    @When("^I log into application by login: \"(.*)\" and password: \"(.*)\"$")
    public void iLogIntoApplicationByLoginAndPassword(String login, String password) throws Throwable {
        int loginAtempts = 0;
        do {
            loginAtempts++;
            iSetVariableWithValue("LOGGED_USER", utils.getOrConvertValue(login).toLowerCase());

            PreparedStatement stm = DatabaseOperations.connection
                    .prepareStatement(Queries.getQuery("SELECT_USER_FULLNAME"));
            stm.setString(1, utils.getOrConvertValue("[LOGGED_USER]"));

            ResultSet rs = stm.executeQuery();
            rs.next();
            iSetVariableWithValue("LOGGED_USER_FULLNAME", rs.getString(1));

            driver.findElement(By.xpath(utils.getLocatorPropValue("XPATH_LOGIN_USERNAME"))).clear();
            driver.findElement(By.xpath(utils.getLocatorPropValue("XPATH_LOGIN_USERNAME")))
                    .sendKeys(utils.getOrConvertValue(login));
            driver.findElement(By.xpath(utils.getLocatorPropValue("XPATH_LOGIN_PASSWORD"))).clear();
            driver.findElement(By.xpath(utils.getLocatorPropValue("XPATH_LOGIN_PASSWORD")))
                    .sendKeys(utils.getOrConvertValue(password));
            driver.findElement(By.xpath(utils.getLocatorPropValue("TEXT_SUBMIT_LOGIN"))).click();

            String xpath = ".//div[contains(.,'Login authentication failed.')]";
            if (driver.findElements(By.xpath(xpath)).size() == 0) {
                break;
            }
            iWaitHereForSeconds("2");
        }
        while (loginAtempts < 5);
        iWaitForProcessingEnd();
    }

    @When("^I can not log into application by login: \"(.*)\" and password: \"(.*)\"$")
    public void iCanNotLogIntoApplicationByLoginAndPassword(String login, String password) throws Throwable {
        String xpath = ".//div[contains(.,'Login authentication failed.')]";
        do {
            iSetVariableWithValue("LOGGED_USER", utils.getOrConvertValue(login));
            driver.findElement(By.xpath(utils.getLocatorPropValue("XPATH_LOGIN_USERNAME"))).clear();
            driver.findElement(By.xpath(utils.getLocatorPropValue("XPATH_LOGIN_USERNAME")))
                    .sendKeys(utils.getOrConvertValue(login));
            driver.findElement(By.xpath(utils.getLocatorPropValue("XPATH_LOGIN_PASSWORD"))).clear();
            driver.findElement(By.xpath(utils.getLocatorPropValue("XPATH_LOGIN_PASSWORD")))
                    .sendKeys(utils.getOrConvertValue(password));
            driver.findElement(By.xpath(utils.getLocatorPropValue("TEXT_SUBMIT_LOGIN"))).click();

            iWaitHereForSeconds("2");

        }
        while (driver.findElements(By.xpath(xpath)).size() == 0);
    }

    @When("^I search for dropdown called: \"([^\"]*)\"$")
    public void iSearchForDropdownField(String field) throws Throwable {
        String xpath = ".//select[@name='" + field + "']";
        waits.waitForElementVisibility(By.xpath(xpath));

        if (driver.findElements(By.xpath(xpath)).isEmpty()) {
            throw new Exception("Dropdown called " + field + " was not found.");
        }
    }

    @When("^I select menu option: \"([^\"]*)\" to call screen$")
    public void iSelectMenuOptionToCallPage(String menuItem) throws Throwable {
        utils.goToMainMenuSection();
        utils.callScreen(menuItem);
        iWaitForProcessingEnd();
    }

    @When("^I select message with ID: \"([^\"]*)\" from file: \"([^\"]*)\" and store in MESSAGE_CONTENT$")
    public void iReadMsgFromFileAndStoreInMessageContent(String fileName, String messageToFind) throws Throwable {
        utils.putVariable("MESSAGE_CONTENT", utils.findMessage(fileName, messageToFind, "id"));
    }

    @When("^I logout$")
    public void iLogout() throws Throwable {
        iHoveOverElementWithTitle("userMenu");
        iClickOnLinkWithText("Logout");

        iWaitForProcessingEnd();
    }

    @Then("^I logout from application$")
    public void iLogoutFromApplication() throws Throwable {
        try {
            try {
                iHoveOverElementWithTitle("userMenu");
                iClickOnLinkWithText("Logout");
            } catch (Exception e) {
                utils.goToMainMenuSection();
                utils.callScreen("Logout");
                iWaitForProcessingEnd();
            }
        } catch (Exception e) {
            utils.goToMainMenuSection();
            utils.callScreen("Home Page->Logout");
            iWaitForProcessingEnd();
        }

        waits.waitForElementVisibility(By.xpath(utils.getLocatorPropValue("XPATH_LOGINPAGE")));
        iWaitForProcessingEnd();
    }

    @Then("^I am on login page$")
    public void iAmOnLoginPage() {
        waits.waitForElementVisibility(By.xpath(utils.getLocatorPropValue("XPATH_LOGINPAGE")));
    }

    @When("^I see page with title: \"([^\"]*)\"$")
    public void iSeePageWithTitle(String title) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_SCREEN_TITLE"), title);
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getText()).contains(title);
    }


    @When("^I enter value: \"([^\"]*)\" to text field: \"([^\"]*)\"$")
    public void iEnterValueToTextField(String value, String fieldName) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_TEXT_FIELD"), fieldName);
        WebElement element = waits.getElementWithWaitForElementVisibility(By.xpath(xpath));
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].value='" + utils.getOrConvertValue(value)
                .replace("\n", "\\n")
                .replace("\r", "\\r")
                + "';", element);
    }

    @When("^I enter value: \"([^\"]*)\" to text field: \"([^\"]*)\" in popup section$")
    public void iEnterValueToPopUpTextField(String value, String fieldName) throws Throwable {
        WebElement section = utils.getPopupSectionByName("");
        By xpath = By.xpath(String.format(utils.getLocatorPropValue("XPATH_TEXT_FIELD"), fieldName));
        waits.waitForElementVisibility(xpath);
        WebElement element = section.findElement(xpath);
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].value='" + utils.getOrConvertValue(value)
                .replace("\n", "\\n")
                .replace("\r", "\\r")
                + "';", element);
    }

    @When("^I enter value: \"([^\"]*)\" to filter field: \"([^\"]*)\"$")
    public void iEnterValueToFilterField(String value, String shortFieldName) throws Throwable {
        String xpath = ".//input[contains(@title,'" + shortFieldName + "')][contains(@class, 'ui-autocomplete-input')]";
        WebElement element = waits.getElementWithWaitForElementVisibility(By.xpath(xpath));
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].value='" + utils.getOrConvertValue(value)
                .replace("\n", "\\n")
                .replace("\r", "\\r")
                + "';", element);

        WebElement textbox = driver.findElement(By.xpath(xpath));
        textbox.sendKeys(Keys.ENTER);
        iWaitForProcessingEnd();
    }

    @When("^I press ENTER in field: \"([^\"]*)\"$")
    public void iPressENTER(String fieldName) {
        String xpath = ".//input[contains(@id,'" + fieldName + "') and @placeholder='Type a value'] | "
                + ".//select[contains(@name,'" + fieldName + "')]/following-sibling::div/ul/li/input";
        WebElement textbox = driver.findElement(By.xpath(xpath));
        textbox.sendKeys(Keys.ENTER);
    }

    @When("^I wait for end of the processing$")
    public void iWaitForProcessingEnd() throws Throwable {
        iWaitHereForSeconds("2");
        List<WebElement> xpathToCheck = driver.findElements(By.xpath(
                utils.getLocatorPropValue("XPATH_PROCESSING_BLOCK")));
        if (!xpathToCheck.isEmpty()) {
            int counter = 0;
            while (!xpathToCheck.get(0).getAttribute("style").contains("display: none")) {
                if (logger.isDebugEnabled()) {
                    logger.debug(String.format("Generic.waitForProcessingEnd: counter - %d", counter));
                }
                counter++;
                iWaitHereForSeconds("3");
                if (counter == 10) {
                    logger.info("Generic.waitForProcessingEnd: Waited 30 seconds. Exit.");
                    break;
                }
            }
        }
    }

    @When("^I enter value: \"([^\"]*)\" to text field with Id: \"([^\"]*)\"$")
    public void iEnterValueToTextFieldWithId(String value, String fieldId) throws Throwable {
        waits.waitForElementVisibility(By.id(fieldId));
        driver.findElement(By.id(fieldId)).clear();
        driver.findElement(By.id(fieldId)).sendKeys(utils.getOrConvertValue(value));
        iWaitForProcessingEnd();
    }

    @When("^I enter test file: \"([^\"]*)\" to text field with Id: \"([^\"]*)\"$")
    public void enterTestFileToTextField(String file, String fieldId) throws Throwable {
        waits.waitForElementVisibility(By.id(fieldId));
        driver.findElement(By.id(fieldId)).clear();
        String template = new TestDataHandler().readLocalFile(file);
        driver.findElement(By.id(fieldId)).sendKeys(utils.getOrConvertValue(template));
        iWaitForProcessingEnd();
    }

    @When("^I click element by id: \"([^\"]*)\"$")
    public void iClickElementById(String elementId) throws Throwable {
        By locator = By.id(elementId);
        final String legacyWlmOutcomePrefix = "WLM_CustomerBatch_Result_ListMatches_EimIntWLM_AlertMatchOutcome";
        try {
            // Prefer clickability because this step immediately interacts with the element.
            waits.waitForElementToBeClickable(locator, 60);
            driver.findElement(locator).click();
        } catch (Exception firstAttempt) {
            logger.warn("Initial click failed for element id '{}', retrying after processing wait", elementId, firstAttempt);
            iWaitForProcessingEnd();
            try {
                waits.waitForElementToBeClickable(locator, 30);
                driver.findElement(locator).click();
            } catch (Exception retryFailed) {
                // VM QA 2.11 no longer exposes the legacy outcome id; use visible Matches-screen actions.
                if (elementId.startsWith(legacyWlmOutcomePrefix)) {
                    By outcomeLinkInAllMatchesTab = By.xpath("//div[contains(@id,'MatchResult')]//a[contains(@title,'Outcome')]");
                    By outcomeLinkInMatchesTable = By.xpath("//table[contains(@id,'ListMatches')]//a[contains(@title,'Outcome')]");
                    if (tryClickLegacyWlmOutcomeFallback(outcomeLinkInAllMatchesTab, 12)
                            || tryClickLegacyWlmOutcomeFallback(outcomeLinkInMatchesTable, 12)) {
                        iWaitForProcessingEnd();
                        return;
                    }

                    throw new NoSuchElementException(String.format(
                            "Legacy outcome control '%s' not found and no modern Outcome action link is available on page '%s' (%s). "
                                    + "This usually means all matches are already adjudicated for the selected alert.",
                            elementId,
                            driver.getTitle(),
                            driver.getCurrentUrl()));
                }
                WebElement element = new WebDriverWait(driver, 30)
                        .until(ExpectedConditions.presenceOfElementLocated(locator));
                ((JavascriptExecutor) driver).executeScript("arguments[0].click();", element);
            }
        }
        iWaitForProcessingEnd();
    }

    private boolean tryClickLegacyWlmOutcomeFallback(By locator, int timeoutInSeconds) {
        try {
            WebElement element = new WebDriverWait(driver, timeoutInSeconds)
                    .until(ExpectedConditions.elementToBeClickable(locator));
            ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView({block:'center'});", element);
            element.click();
            return true;
        } catch (Exception ignored) {
            return false;
        }
    }

    @When("^I click on link with text: \"([^\"]*)\"$")
    public void iClickOnLinkWithText(String linkText) throws Throwable {
        waits.waitForElementVisibility(By.partialLinkText(utils.getOrConvertValue(linkText)));
        try {
            try {
                driver.findElement(By.linkText(utils.getOrConvertValue(linkText))).click();
            } catch (StaleElementReferenceException ex) {
                driver.findElement(By.linkText(utils.getOrConvertValue(linkText))).click();
            }
        } catch (Exception e) {
            try {
                driver.findElement(By.partialLinkText(utils.getOrConvertValue(linkText))).click();
            } catch (StaleElementReferenceException ex) {
                driver.findElement(By.partialLinkText(utils.getOrConvertValue(linkText))).click();
            }
        }
        iWaitForProcessingEnd();
    }

    @When("^I select value: \"([^\"]*)\" from dropdown list with name: \"([^\"]*)\"$")
    public void iSelectValueFromDropdownListWithName(String value, String listName) throws Throwable {
        if (value.isEmpty()) {
            iSelectFirstValueFromDropdownListWithName(listName);
        } else {
            waits.waitForElementVisibility(By.name(listName));
            String xpath = String.format(utils.getLocatorPropValue("CSS_DROPDOWN_LIST"), listName);
            Select ddList = new Select(driver.findElement(By.cssSelector(xpath)));
            ddList.selectByVisibleText(utils.getOrConvertValue(value));
            iWaitForProcessingEnd();
        }
    }

    @When("I select value: {string} from WLM dropdown list with name: {string}")
    public void iSelectValueFromWlmDropdownListWithName(String value, String listName) throws Throwable {
        if (value.isEmpty()) {
            iSelectFirstValueFromDropdownListWithName(listName);
        } else {
            waits.waitForElementVisibility(By.name(listName));
            String xpath = String.format(String.valueOf(utils.getSectionById("WLM__ReasonCommentFlags__" + listName)));
            Select ddList = new Select(driver.findElement(By.cssSelector(xpath)));
            ddList.selectByVisibleText(utils.getOrConvertValue(value));
            iWaitForProcessingEnd();
        }
    }

    @When("^I select first value from dropdown list with name: \"([^\"]*)\"$")
    public void iSelectFirstValueFromDropdownListWithName(String listName) throws Throwable {
        waits.waitForElementVisibility(By.name(listName));
        String xpath = String.format(utils.getLocatorPropValue("CSS_DROPDOWN_LIST"), listName);
        Select ddList = new Select(driver.findElement(By.cssSelector(xpath)));
        ddList.selectByIndex(1);
        iWaitForProcessingEnd();
    }

    @When("^I select value: \"([^\"]*)\" from tokenized list with name: \"([^\"]*)\"$")
    public void iSelectValueFromTokenizedListWithName(String value, String listName) {
        By xpath = By.xpath(".//span[label[contains(text(),'" + listName
                + "')]]/following-sibling::span/div | .//span/div[@id='" + listName + "']");
        WebElement element = driver.findElement(xpath);
        element.click();
        xpath = By.xpath(".//li[text()='" + value + "']");
        WebElement list = waits.getElementWithWaitForElementVisibility(xpath);
        list.click();

    }

    @When("^I select values: \"([^\"]*)\" from multi-choice list with name: \"([^\"]*)\"$")
    public void iSelectValuesFromListWithName(String values, String listName) throws Throwable {
        waits.waitForElementVisibility(By.name(listName));
        List<String> valueList = new ArrayList<>(Arrays.asList(values.split("\\|")));
        String xpath = String.format(utils.getLocatorPropValue("CSS_DROPDOWN_LIST"), listName);
        Select List = new Select(driver.findElement(By.cssSelector(xpath)));
        for (String singleValue : valueList) {
            List.selectByVisibleText(utils.getOrConvertValue(singleValue));
        }
    }

    @When("^I hove over element with title: \"([^\"]*)\"$")
    public void iHoveOverElementWithTitle(String title) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ELEMENT_TITLE"), title);
        waits.waitForElementVisibility(By.xpath(xpath));
        WebElement element = driver.findElement(By.xpath(xpath));
        Actions action = new Actions(driver);
        action.moveToElement(element).pause(3000).perform();
    }

    @When("^I hove over Key Actions button$")
    public void iClickKeyActionsButton() {
        String xpath = utils.getLocatorPropValue("XPATH_KEY_ACTION_BUTTON");
        waits.waitForElementVisibility(By.xpath(xpath));
        WebElement element = driver.findElement(By.xpath(xpath));
        Actions action = new Actions(driver);
        action.moveToElement(element).pause(3000).perform();
    }

    @When("^I run action: \"([^\"]*)\"$")
    public void iRunWorkflowAction(String actionName) throws Throwable {
        iRunWorkflowActionWithReasonAndComment(actionName, "", "");
    }

    @When("^I run action: \"([^\"]*)\" with reason: \"([^\"]*)\"$")
    public void iRunWorkflowActionWithReason(String actionName, String reason) throws Throwable {
        iRunWorkflowActionWithReasonAndComment(actionName, reason, "");
    }

    @When("^I see workflow actions specified by configuration parameter: \"([^\"]*)\"$")
    public void iSeeWorkflowActionSpecifiedByConfParam(String statusParameterName) {
        String expectedWorkflowActions = utils.getConfiguration(statusParameterName);
        List<String> expectedWWActionsList = new LinkedList<>(Arrays.asList(expectedWorkflowActions.split(",")));

        By xpath = By.xpath(".//div[contains(@id,'Action')]//a[contains(@onclick,'Action')]/span");
        List<String> redundantWWActions = new LinkedList<>();
        for (WebElement element : driver.findElements(xpath)) {
            if (!expectedWWActionsList.contains(element.getText())) {
                redundantWWActions.add(element.getText());
            }
            expectedWWActionsList.remove(element.getText());
        }

        String redundantErrorMessage = "\nFollowing redundant workflow actions are visible:";
        String missingErrorMessage = "\nFollowing workflow actions are missing:";
        boolean testPassed = true;

        for (String redundantWWAction : redundantWWActions) {
            redundantErrorMessage += "\n  - " + redundantWWAction;
            testPassed = false;
        }

        for (String missingWWAction : expectedWWActionsList) {
            missingErrorMessage += "\n  - " + missingWWAction;
            testPassed = false;
        }

        if (!testPassed) {
            String expectedErrorMessage = "\n\nList of expected actions: " + expectedWorkflowActions;
            Assert.fail(redundantErrorMessage + missingErrorMessage + expectedErrorMessage);
        }
    }

    @When("^I see workflow action reasons specified by configuration parameter: \"([^\"]*)\"$")
    public void iSeeWorkflowActionReasonsSpecifiedByConfParam(String statusParameterName) {
        String expectedWorkflowActions = utils.getConfiguration(statusParameterName);

        List<String> expectedWWActionsList = new LinkedList<>(Arrays.asList(expectedWorkflowActions.split(",")));

        String listName = "REASON_CODE";
        waits.waitForElementVisibility(By.name(listName));
        Select ddList = new Select(driver.findElement(By.cssSelector(String.format(
                utils.getLocatorPropValue("CSS_DROPDOWN_LIST"), listName))));
        List<String> redundantWWActions = new LinkedList<>();
        for (WebElement element : ddList.getOptions()) {
            if (!element.getText().isEmpty()) {
                if (!expectedWWActionsList.contains(element.getText())) {
                    redundantWWActions.add(element.getText());
                }
                expectedWWActionsList.remove(element.getText());
            }
        }

        String redundantErrorMessage = "\nFollowing redundant workflow action reasons are visible:";
        String missingErrorMessage = "\nFollowing workflow action reasons are missing:";
        boolean testPassed = true;

        for (String redundantWWAction : redundantWWActions) {
            redundantErrorMessage += "\n  - " + redundantWWAction;
            testPassed = false;
        }

        for (String missingWWAction : expectedWWActionsList) {
            missingErrorMessage += "\n  - " + missingWWAction;
            testPassed = false;
        }

        if (!testPassed) {
            String expectedErrorMessage = "\n\nList of expected actions: " + expectedWorkflowActions;
            Assert.fail(redundantErrorMessage + missingErrorMessage + expectedErrorMessage);
        }
    }

    @When("^I run action: \"([^\"]*)\" with reason: \"([^\"]*)\" and comment: \"([^\"]*)\"$")
    public void iRunWorkflowActionWithReasonAndComment(String actionName, String reason, String comment)
            throws Throwable {
        iRunWorkflowActionWithReasonAndCommentAndAssigment(actionName, "", reason, comment, "");
    }

    @When("^I select current date for field: \"([^\"]*)\"$")
    public void iSelectCurrentDateInField(String fieldName) throws Throwable {
        iClickCalendarIconButtonWithHint(fieldName);
        iClickButtonWithLabel("Today");
    }

    @When("^I see that active workflow item has following status: \"([^\"]*)\"$")
    public void iSeeThatWorkflowItemHasFollowingStatus(String status) {
        By xpath = By.xpath(".//div[contains(@id,'KeyAction')]//a[contains(text(),'Key Actions')]");
        WebElement element = driver.findElement(xpath);
        String currentStatus = element.getText().split(":")[0];

        if (!currentStatus.equals(status)) {
            Assert.fail(String.format("Entity has wrong status. Current status: %s, expected: %s",
                    currentStatus, status));
        }
    }

    @When("^I run action: \"([^\"]*)\" with reason: \"([^\"]*)\" and comment: \"([^\"]*)\" and assign "
            + "to: \"([^\"]*)\". I check list of reasons: \"([^\"]*)\"$")
    public void iRunWorkflowActionWithReasonAndCommentAndAssigment(String actionName, String assignTo, String reason,
                                                                   String comment, String reasonList) throws Throwable {
        if (assignTo.isEmpty()) {
            assignTo = utils.getVariable("LOGGED_USER_FULLNAME");
        }

        if (!genericProjectWorkflowActions.checkIfActionIsProjectSpecific(actionName)) {
            if (comment.isEmpty()) {
                comment = "AT Comment";
            }

            if (driver.findElements(By.xpath(
                    utils.getLocatorPropValue("XPATH_WORKFLOW_ACTION_SECTION_HORIZONTAL"))).size() > 0) {
                iSelectValueFromDropdownListWithName(actionName, "workflowActionId");
                if (!reason.isEmpty()) {
                    iSelectValueFromDropdownListWithName(reason, "workflowReasonCode");
                }
                iEnterValueToTextField(comment, "workflowAuditComment");
                iClickButtonWithLabel("Perform");
            } else {
                // Click button - may be collapsed
                String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), actionName);
                WebElement element = waits.getElementWithWaitForElementVisibility(By.xpath(xpath));
                JavascriptExecutor executor = (JavascriptExecutor) driver;
                executor.executeScript("arguments[0].click();", element);

                String xpathSectionName = utils.getLocatorPropValue("XPATH_SECTION_NAME");
                if (driver.findElements(By.xpath(String.format(xpathSectionName, "Create Case"))).size() > 0) {
                    iGenerateRandomValueInVariableWithPrefix("CASE_NAME", "AT_CASE_NAME_");
                    iEnterValueToTextField("[CASE_NAME]", "CASE_NAME");
                    iEnterValueToTextField(utils.getOrConvertValue(comment), "CASE_DESCRIPTION");
                    iClickButtonWithLabel("Continue");
                    iSelectCurrentDateInField("Due Date Calendar Control");
                    iClickButtonWithLabel("Save");

                }
                if (driver.findElements(By.xpath(String.format(xpathSectionName, "Find User"))).size() > 0) {

                    iEnterValueToTextField(utils.getOrConvertValue(assignTo), "USER_NAME");
                    iClickButtonWithLabel("Search");
                    iClickOnLinkWithText(utils.getOrConvertValue(assignTo));
                }
                if (driver.findElements(By.xpath(
                        String.format(xpathSectionName, "Action Comment Section"))).size() > 0) {
                    if (!reasonList.isEmpty()) {
                        iSeeWorkflowActionReasonsSpecifiedByConfParam(reasonList);
                    }
                    if (reason.isEmpty()) {
                        iSelectFirstValueFromDropdownListWithName("REASON_CODE");
                    } else {
                        iSelectValueFromDropdownListWithName(reason, "REASON_CODE");
                    }
                    iEnterValueToTextField(comment, "COMMENT");
                    iClickButtonWithLabel("Save");
                }
            }
        } else {
            genericProjectWorkflowActions.iRunWorkflowActionWithReasonAndComment(actionName, reason, comment);
        }
    }

    @When("^I run action: \"([^\"]*)\" with reason: \"([^\"]*)\" and comment: \"([^\"]*)\" and assign "
            + "to: \"([^\"]*)\"$")
    public void iRunWorkflowActionWithReasonAndCommentAndAssigment(String actionName, String assignTo, String reason,
                                                                   String comment) throws Throwable {
        iRunWorkflowActionWithReasonAndCommentAndAssigment(actionName, assignTo, reason, comment, "");
    }

    @When("^I run action: \"([^\"]*)\". I check list of reasons: \"([^\"]*)\"$")
    public void iRunWorkflowActionWithReasonAndCommentAndAssigment(String actionName, String reasonListParam)
            throws Throwable {
        iRunWorkflowActionWithReasonAndCommentAndAssigment(actionName, "", "", "",
                reasonListParam);
    }

    @When("^I compare value: \"([^\"]*)\" with: \"([^\"]*)\"$")
    public void iCompareTwoValues(String value1, String value2) throws Throwable {
        assertThat(utils.getOrConvertValue(value1)).isEqualTo(utils.getOrConvertValue(value2));
    }

    @When("^I click button with label: \"([^\"]*)\"$")
    public void iClickButtonWithLabel(String label) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), label);
        waits.waitForElementVisibility(By.xpath(xpath));
        try {
            driver.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        } catch (StaleElementReferenceException e) {
            driver.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        }
        iWaitForProcessingEnd();
    }

    @When("I check if Workflow Action Name Hidden Attribute is marked as: \"([^\"]*)\"$")

    public void isElementValueN(String expectedValue) {
        String value = driver.findElement(By.xpath("//*[@id=\"sys_workflow_action_link_list_section__sys_workflow_link_deleted_field__0\"]")).getAttribute("value");
        Assert.assertEquals(expectedValue, value);
    }

    @When("^I enter unique value including: \"([^\"]*)\" to text field: \"([^\"]*)\"$")
    public void iEnterUniqueValueIncludingToTextField(String value, String fieldName) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_TEXT_FIELD"), fieldName);
        WebElement element = waits.getElementWithWaitForElementVisibility(By.xpath(xpath));
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].value='"
                + utils.getOrConvertValue(utils.getTextWithUniqueTimestamp(value))
                .replace("\n", "\\n")
                .replace("\r", "\\r")
                + "';", element);
    }

    @When("^I click popup field by id: \"([^\"]*)\"")
    public void iClickPopUpFieldById(String fieldId) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_LINK_CONTAINING_ID"), fieldId);
        WebDriverWait wait = new WebDriverWait(driver, 10);
        WebElement element = wait.until(ExpectedConditions.elementToBeClickable(By.xpath(xpath)));
        element.click();
    }

    @When("I click close button$")
    public void iClickCloseButton() {
        List<WebElement> elements = driver.findElements(By.className("ui-dialog-titlebar-close"));
        elements.get(0).click();
    }

    @When("I click save button$")
    public void iClickSaveButton() {
        List<WebElement> elements = driver.findElements(By.className("ui-dialog-titlebar-save"));
        elements.get(0).click();
    }

    @When("^I click button with label: \"([^\"]*)\" in popup section$")
    public void iClickButtonWithLabelinPopup(String label) throws Throwable {
        WebElement section = utils.getPopupSectionByName("");
        String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), label);
        waits.waitForElementVisibility(By.xpath(xpath));
        try {
            section.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        } catch (StaleElementReferenceException e) {
            section.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        }
        iWaitForProcessingEnd();
    }

    @When("^I do not see button with label: \"([^\"]*)\"$")
    public void iDoNotSeeButtonWithLabel(String label) throws Throwable {
        String xpath = ".//input[@value='" + label + "'] | .//button[text()='" + label + "'] | .//a[@title='"
                + label + "']/span[text()='" + label + "'] | .//span[text()='" + label + "']";
        if (!driver.findElements(By.xpath(xpath)).isEmpty()) {
            throw new Exception(label + " was found while it should not be available.");
        }
        iWaitForProcessingEnd();
    }

    @When("^I do not see icon button with hint: \"([^\"]*)\"$")
    public void iDoNotSeeIconButtonWithHint(String hint) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ICON_BUTTON_HINT"), hint);
        if (!driver.findElements(By.xpath(xpath)).isEmpty()) {
            throw new Exception(hint + " was found while it should not be available.");
        }
        iWaitForProcessingEnd();
    }

    @When("^I click browse button with name: \"([^\"]*)\" and upload file: \"([^\"]*)\"$")
    public void iClickBrowseButton(String buttonName, String fileName) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), buttonName);
        waits.waitForElementVisibility(By.xpath(xpath));
        String atFilesDir = utils.getPropertyValue("BROWSER_CONTAINER_DIRECTORY");
        String canonicalFileName = new File(atFilesDir + "/" + fileName).getCanonicalPath();
        WebElement fileElement = driver.findElement(By.xpath(xpath));
        fileElement.sendKeys(canonicalFileName);
    }


    @When("^I click browse button with id: \"([^\"]*)\" and upload file: \"([^\"]*)\"$")
    public void iClickBrowseButtonAndUploadTestsDataFile(String id, String fileName) throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, 30);
        wait.until(ExpectedConditions.presenceOfElementLocated(By.id(id)));

        LocalFileDetector detector = new LocalFileDetector();
        String path = new File(fileName).getAbsolutePath();
        File file = detector.getLocalFile(path);

        WebElement element = driver.findElement(By.id(id));
        ((RemoteWebElement) element).setFileDetector(detector);
        element.sendKeys(file.getAbsolutePath());
    }

    @When("^I clear filters on interactive section$")
    public void iClearFiltersOnInteractiveSection() throws Throwable {
        iClickButtonWithLabel(utils.getLocatorPropValue("STATIC_OPEN_FILTER_POPUP"));
        int counter = 0;
        while (driver.findElements(By.xpath(".//div[contains(@class,'DTTT_collection') "
                + "and contains(@style,'display: block')]")).size() == 0 && counter < 10) {
            iWaitHereForSeconds("3");
            counter++;
        }
        WebElement popup = driver.findElement(By.xpath(".//div[contains(@class,'DTTT_collection') "
                + "and contains(@style,'display: block')]"));
        iClickButtonWithLabel("Clear Filters");

        counter = 0;
        while (!popup.isDisplayed() && counter < 10) {
            iWaitHereForSeconds("3");
            counter++;
        }
        driver.switchTo();
        iWaitForProcessingEnd();
    }

    @When("^I click section with label: \"([^\"]*)\"$")
    public void iClickSectionWithLabel(String label) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ADD_INFO_SECTION"), label);
        String xpathCond = String.format(utils.getLocatorPropValue("XPATH_ADD_INFO_SECTION_CLICK_COND"),
                label);
        waits.waitForElementVisibility(By.xpath(xpath));
        if (driver.findElements(By.xpath(xpathCond)).size() > 0) {
            driver.findElement(By.xpath(xpath)).click();
            iWaitHereForSeconds("2");
        }
        iWaitForProcessingEnd();
    }

    @When("^I click element with label: \"([^\"]*)\"$")
    public void iClickElementWithLabel(String label) throws Throwable {
        try {
            String xpath = String.format(utils.getLocatorPropValue("XPATH_ELEMENT_LABEL"), label);
            WebElement element = waits.getElementWithWaitForElementVisibility(By.xpath(xpath));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", element);
        } catch (StaleElementReferenceException ex) {
            String xpath = String.format(utils.getLocatorPropValue("XPATH_ELEMENT_LABEL"), label);
            WebElement element = waits.getElementWithWaitForElementVisibility(By.xpath(xpath));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", element);
        }
        iWaitForProcessingEnd();
    }

    @When("^I click element with label: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iClickElementWithLabelInSectionName(String label, String sectionName) throws Throwable {
        try {
            String xpath = String.format(utils.getLocatorPropValue("XPATH_ELEMENT_LABEL"), label);
            WebElement section = utils.getSectionByName(sectionName);
            WebElement element = section.findElement(By.xpath(xpath));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", element);
        } catch (StaleElementReferenceException ex) {
            String xpath = String.format(utils.getLocatorPropValue("XPATH_ELEMENT_LABEL"), label);
            WebElement section = utils.getSectionByName(sectionName);
            WebElement element = section.findElement(By.xpath(xpath));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", element);
        }
        iWaitForProcessingEnd();
    }

    @Then("^I see at least: \"([^\"]*)\" rows in section: \"([^\"]*)\"$")
    public void iSeeAtLeastRowsInSection(String rowNumber, String sectionName) {
        String xpath = ".//table//div[@id='" + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))]"
                + "[not(contains(@id,'Limiter'))] | .//table[@id='" + sectionName + "'] | .//table[@id='"
                + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter')) "
                + "| .//h3/a[text()='" + sectionName + "']/ancestor::div";
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElements(By.xpath(xpath)).size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    @Then("^I see at least: \"([^\"]*)\" rows in section name: \"([^\"]*)\"$")
    public void iSeeAtLeastRowsInSectionName(String rowNumber, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    @Then("^I see warning background in row: \"([^\"]*)\" for field: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iSeeWarningInRowInColumnInSection(String rowNumber, String fieldName, String sectionName)
            throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        assertThat(row.findElement(By.xpath(String.format(
                        utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), fieldName)))
                .getAttribute("style")).contains("rgb(255, 117, 130)");
    }

    @Then("^I see no warning background in row: \"([^\"]*)\" for field: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iSeeNoWarningInRowInColumnInSection(String rowNumber, String fieldName, String sectionName)
            throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        // rgb(176, 255, 176) - green background
        assertThat(row.findElement(By.xpath(String.format(
                        utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), fieldName)))
                .getAttribute("style")).contains("rgb(176, 255, 176)");
    }

    @Then("^I see no rows in section name: \"([^\"]*)\"$")
    public void iSeeNoRowsInSectionWithName(String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_NO_RECORDS_FOUND");
        section.findElement(By.xpath(xpath));
    }

    @Then("^I see value: \"([^\"]*)\" in row: \"([^\"]*)\" in field with header: \"([^\"]*)\" in section "
            + "name: \"([^\"]*)\"$")
    public void iSeeValueInRowInFieldHeaderInSectionName(String expectedValue, String rowNumber, String fieldName,
                                                         String sectionName) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        int position = section.findElements(By.xpath(".//th[contains(text(),'" + fieldName + "')]/preceding-sibling::*"
                + " | .//th/a[contains(text(),'" + fieldName + "')]/preceding-sibling::* | .//th/div[contains(text(),'"
                + fieldName + "')]")).size();
        WebElement row = section.findElements(By.xpath(".//tr[not(contains(@id,'Header'))]")).get(finalRowNumber - 1);
        assertThat(row.findElement(By.xpath(".//td[" + (position + 1) + "]")).getText().trim()).contains(
                utils.getOrConvertValue(expectedValue));
    }

    @Then("^I see value: \"([^\"]*)\" in row: \"([^\"]*)\" in column with text: \"([^\"]*)\" in section "
            + "name: \"([^\"]*)\"$")
    public void iSeeValueInRowInColumnWithTextInSectionName(String expectedValue, String rowNumber, String fieldName,
                                                            String sectionName) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_COLUMN_NAME");
        String xpathNoHeader = utils.getLocatorPropValue("XPATH_COLUMN_NO_HEADER");
        int position = section.findElements(By.xpath(xpath)).size();
        WebElement row = section.findElements(By.xpath(xpathNoHeader)).get(finalRowNumber + 1);
        assertThat(row.findElement(By.xpath(".//td[" + (position + 1) + "]")).getText().trim())
                .contains(utils.getOrConvertValue(expectedValue));
    }

    @Then("^I see value: \"([^\"]*)\" in row: \"([^\"]*)\" with field name: \"([^\"]*)\" in specific table in section: "
            + "\"([^\"]*)\"$")
    public void iSeeValueInRowWithFieldNameInSpecificTableInSection(String expectedValue, String rowNumber,
                                                                    String fieldName, String sectionName)
            throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_SPECIFIC_COLUMN");
        String xpathNoHeader = utils.getLocatorPropValue("XPATH_COLUMN_NO_HEADER");
        int position = section.findElements(By.xpath(xpath)).size();
        WebElement row = section.findElements(By.xpath(xpathNoHeader)).get(finalRowNumber);
        assertThat(row.findElement(By.xpath(".//td[" + position + "]")).getText().trim()).contains(
                utils.getOrConvertValue(expectedValue));
    }

    @Then("^I click icon button with hint: \"([^\"]*)\", in row: \"([^\"]*)\" in field \"([^\"]*)\" in section "
            + "id: \"([^\"]*)\"$")
    public void iClickIconButtonWithHintInRowInFieldInSectionId(String hint, String rowNumber, String field,
                                                                String sectionId) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionById(sectionId);
        String xpathRows = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        waits.waitForElementVisibility(By.xpath(xpathRows));
        assertThat(section.findElements(By.xpath(xpathRows)).size()).isAtLeast(finalRowNumber);
        WebElement cell = section.findElement((By.xpath(String.format(
                utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), field))));
        cell.findElement(By.xpath(String.format(utils.getLocatorPropValue("XPATH_ICON_BUTTON"), hint)))
                .click();
    }

    @When("^I click icon button with hint: \"([^\"]*)\", in row: \"([^\"]*)\" in field \"([^\"]*)\" in section "
            + "name: \"([^\"]*)\"$")
    public void iClickIconButtonWithHintInRowInFieldInSectionName(String hint, String rowNumber, String field,
                                                                  String sectionName) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        String xpathRows = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        waits.waitForElementVisibility(By.xpath(xpathRows));
        assertThat(section.findElements(By.xpath(xpathRows)).size()).isAtLeast(finalRowNumber);
        WebElement cell = section.findElement((By.xpath(String.format(
                utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), field))));
        cell.findElement(By.xpath(String.format(utils.getLocatorPropValue("XPATH_ICON_BUTTON"), hint)))
                .click();
    }

    @When("^I click on link in row: \"([^\"]*)\" in field \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iClickOnLinkInRowInFieldInSectionName(String rowNumber, String field, String sectionName)
            throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        int finalRowNumber = utils.getRowNumber(rowNumber);
        String xpathRows = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        waits.waitForElementVisibility(By.xpath(xpathRows));
        assertThat(section.findElements(By.xpath(xpathRows)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpathRows)).get(finalRowNumber - 1);
        row.findElement(By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_LINK"),
                field))).click();
        iWaitForProcessingEnd();
    }

    @When("^I click on link in row: \"([^\"]*)\" in field \"([^\"]*)\" in section id: \"([^\"]*)\"$")
    public void iClickOnLinkInRowInFieldInSectionId(String rowNumber, String fieldName, String sectionId)
            throws Throwable {
        WebElement section = utils.getSectionById(sectionId);
        generic.iClickOnLinkInRowInFieldInSection(section, fieldName, rowNumber);
        iWaitForProcessingEnd();
    }

    @When("^I click on icon button in row: \"([^\"]*)\" in field \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iClickOnIconButtonInRowInFieldInSectionName(String rowNumber, String fieldName, String sectionName)
            throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        generic.iClickOnLinkInRowInFieldInSection(section, fieldName, rowNumber);
        iWaitForProcessingEnd();
    }

    @When("^I click radio button with label: \"([^\"]*)\"$")
    public void iClickRadioButtonWithLabel(String label) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_RADIO_BUTTON_VALUE"), label);
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
    }

    @When("^I click icon button with hint: \"([^\"]*)\"$")
    public void iClickIconButtonWithHint(String hint) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ICON_BUTTON"), hint);
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    @When("^I click arrow icon button with hint: \"([^\"]*)\"$")
    public void iClickArrowIconButtonWithHint(String hint) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ARROW_BUTTON_HINT"), hint);
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    @When("^I click calendar icon button with hint: \"([^\"]*)\"$")
    public void iClickCalendarIconButtonWithHint(String hint) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_CALENDAR_BUTTON_HINT"), hint);
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();

        iWaitForProcessingEnd();
    }

    @When("^I click on tab with label: \"([^\"]*)\"$")
    public void iClickOnTabWithLabel(String label) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_TAB"), label);
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    @When("^I click on checkbox with name: \"([^\"]*)\"$")
    public void iClickOnCheckBoxWithName(String name) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_CHECKBOX"), name);
        WebDriverWait wait = new WebDriverWait(driver, 10);
        try {
            WebElement checkbox = wait.until(ExpectedConditions.elementToBeClickable(By.xpath(xpath)));
            checkbox.click();
        } catch (ElementClickInterceptedException e) {
            WebElement checkbox = driver.findElement(By.xpath(xpath));
            JavascriptExecutor js = (JavascriptExecutor) driver;
            js.executeScript("arguments[0].click();", checkbox);
        }
        iWaitForProcessingEnd();
    }

    @When("^I click on checkbox with id: \"([^\"]*)\" for flag: \"([^\"]*)\"$")
    public void iClickOnCheckBoxWithIdForFlag(String id, String flag) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_CHECKBOX_ID"), id);
        WebDriverWait wait = new WebDriverWait(driver, 10);
        WebElement checkbox = wait.until(ExpectedConditions.elementToBeClickable(By.xpath(xpath)));
        if (!(checkbox.isSelected()) && flag.contains("Y")) {
            try {
                checkbox.click();
            } catch (ElementClickInterceptedException e) {
                JavascriptExecutor js = (JavascriptExecutor) driver;
                js.executeScript("arguments[0].click();", checkbox);
            }
        }
        if (checkbox.isSelected() && flag.contains("N")) {
            try {
                checkbox.click();
            } catch (ElementClickInterceptedException e) {
                JavascriptExecutor js = (JavascriptExecutor) driver;
                js.executeScript("arguments[0].click();", checkbox);
            }
        }
        iWaitForProcessingEnd();
    }

    @Then("^I see tab with label: \"([^\"]*)\"$")
    public void iSeeTabWithLabel(String label) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_TAB"), label);
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getText()).contains(label);
    }

    @Then("^I see success notification")
    public void iSeeSuccessNotification() {
        String path = "//div[contains(@class, 'notification success')]";
        assertWithMessage("ERROR: Success notification is not visible")
                .that(utils.isElementPresent(By.xpath(path))).isTrue();
    }

    @Then("^I see section with name: \"([^\"]*)\"$")
    public void iSeeSectionithLabelAndCounter(String sectionName) throws Throwable {
        String counter = "";
        Pattern pCounter = Pattern.compile("\\((.*?)\\)");
        Matcher m = pCounter.matcher(sectionName);
        if (m.find()) {
            counter = m.group(1);
            sectionName = m.replaceFirst("()");
        }

        Pattern p = Pattern.compile("\\[(.*?)\\]");
        m = p.matcher(sectionName);

        if (m.find()) {
            sectionName = m.replaceFirst(utils.getOrConvertValue("[" + m.group(1) + "]"));
        }

        if (counter.isEmpty()) {
            utils.getSectionByName(sectionName);
        } else {
            String[] splittedNameArr = sectionName.split("\\(\\)");
            if (splittedNameArr.length == 1) {
                String name = splittedNameArr[0].replace("()", "");
                String xpath = String.format(utils.getLocatorPropValue("TAB_SECTION_NAME_LIKE"), name);
                WebElement section = waits.getElementWithWaitForElementVisibility(By.xpath(xpath));
                String sectionFullName = section.getText();
                String sectionExpectedName = name + "(" + counter + ")";
                if (!sectionExpectedName.equals(sectionFullName)) {
                    Assert.fail("Section with given counter was not found"
                            + "\nExpected name: " + sectionExpectedName
                            + "\nFound: " + sectionFullName);
                }
            } else {
                String firstPart = splittedNameArr[0];
                String secondPart = splittedNameArr[1];
                String xpath = ".//a[starts-with(text(), '" + firstPart + "')  and substring-after(text(), ')') = '"
                        + secondPart + "']";
                WebElement section = waits.getElementWithWaitForElementVisibility(By.xpath(xpath));
                String sectionFullName = section.getText();
                String sectionExpectedName = sectionName.replace("()", "(" + counter + ")");
                if (!sectionExpectedName.equals(sectionFullName)) {
                    Assert.fail("Section with given counter was not found:"
                            + "\nExpected name: \t" + sectionExpectedName
                            + "\nFound: \t\t" + sectionFullName);
                }
            }
        }
    }

    @When("^I click on select all rows check box in section id: \"([^\"]*)\"$")
    public void iClickOnSelectAllRowsCheckBoxInSectionId(String sectionId) {
        WebElement section = utils.getSectionById(sectionId);
        String xpath = utils.getLocatorPropValue("XPATH_CHECKBOX_SELECT_ALL");
        waits.waitForElementVisibility(By.xpath(xpath));
        section.findElement(By.xpath(xpath)).click();
    }

    @When("^I click on select all rows check box in section name: \"([^\"]*)\"$")
    public void iClickOnSelectAllRowsCheckBoxInSectionName(String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_CHECKBOX_SELECT_ALL");
        waits.waitForElementVisibility(By.xpath(xpath));
        section.findElement(By.xpath(xpath)).click();
    }

    @When("^I click on select check box in row: \"([^\"]*)\" in section id: \"([^\"]*)\"$")
    public void iClickOnSelectRowCheckBoXInRowInSectionId(String rowNumber, String sectionId) throws Throwable {
        WebElement section = utils.getSectionById(sectionId);
        generic.iClickOnSelectRowCheckBoXInRowInSection(section, rowNumber);
        iWaitForProcessingEnd();
    }

    @When("^I click on select check box in row: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iClickOnSelectRowCheckBoXInRowInSectionName(String rowNumber, String sectionName) throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        generic.iClickOnSelectRowCheckBoXInRowInSection(section, rowNumber);
        iWaitForProcessingEnd();
    }

    @Then("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\"$")
    public void iSeeValueInFieldWithLabel(String value, String fieldName) throws Throwable {
        String xpath = ".//input[@name='" + fieldName + "'] | .//td/textarea[@name='"
                + fieldName + "'] | .//select[@name='" + fieldName + "'] | .//select[@id='"
                + fieldName + "'] | .//span/input[@name='" + fieldName + "'] | .//span/label[text()='"
                + fieldName + "'] | .//tbody//tr/td[@class='" + fieldName + "'] | .//span[@class='"
                + fieldName + "' and text()='" + value + "'] | .//span/label[text()='"
                + fieldName + "'] | .//span[contains(@class,'" + fieldName + "')] | .//span/textarea[contains(@name,'"
                + fieldName + "')] | .//div/a[@class='" + fieldName + "'] | .//div/a[@class='"
                + fieldName + "' and text()='" + value + "'] | .//div[@class='"
                + fieldName + "']//span[text()='" + value + "'] | .//div[@class='"
                + fieldName + "']//span[contains(text(),'" + value + "')] | .//div[@class='"
                + fieldName + "' and text()='" + value + "'] | .//div[@class='"
                + fieldName + "']//a[contains(text(),'" + value + "')] | .//div[@class='"
                + fieldName + "']//b[contains(text(),'" + value + "')] | .//tbody//tr/td[@class='"
                + fieldName + "']//a[contains(text(),'" + value + "')] | //a[@id='"
                + fieldName + "' and contains(text(),'" + value + "')]";
        waits.waitForElementVisibility(By.xpath(xpath));
        String convertedValue = utils.getOrConvertValue(value);
        if (!driver.findElement(By.xpath(xpath)).getText().contains(convertedValue)) {
            if (!driver.findElement(By.xpath(".//input[@name='" + fieldName + "']/ancestor::span | .//span[@class='"
                    + fieldName + "' and text()='" + value + "'] ")).getText().contains(convertedValue)) {
                assertThat(driver.findElement(By.xpath(xpath)).getAttribute("value")).contains(convertedValue);
            }
        }
        iWaitForProcessingEnd();
    }

    @Then("^I do not see field: \"([^\"]*)\"$")
    public void iDoNotSeeFieldWithGivenName(String fieldName) throws Throwable {
        iDoNotSeeFieldWithGivenName(fieldName, "");
    }

    @Then("^I do not see field with label: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iDoNotSeeFieldWithGivenName(String fieldName, String sectionName) {
        By xpath = By.xpath(String.format(utils.getLocatorPropValue("XPATH_FIELD_BASED_ON_LABEL"),
                fieldName));
        List<WebElement> fields;
        if (sectionName.isEmpty()) {
            fields = driver.findElements(xpath);
            if (!fields.isEmpty()) {
                Assert.fail("Field with name " + fieldName + " was found.");
            }
        } else {
            WebElement section = utils.getSectionByName(sectionName);
            fields = section.findElements(xpath);
            if (!fields.isEmpty()) {
                Assert.fail("Field with name " + fieldName + " was found in section with name " + sectionName);
            }
        }
    }

    @Then("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iSeeValueInFieldWithLabelInSection(String value, String fieldName, String sectionName)
            throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = ".//input[@name='" + fieldName + "'] | .//td/textarea[@name='"
                + fieldName + "'] | .//select[@name='" + fieldName + "'] | .//select[@id='"
                + fieldName + "'] | .//span/input[@name='" + fieldName + "'] | .//span/label[text()='"
                + fieldName + "'] | .//tbody//tr/td[@class='" + fieldName + "'] | .//span[@class='"
                + fieldName + "' and text()='" + value + "'] | .//span/label[text()='"
                + fieldName + "'] | .//span[contains(@class,'" + fieldName + "')] | .//span/textarea[contains(@name,'"
                + fieldName + "')] | .//div/a[@class='" + fieldName + "'] | .//div/a[@class='"
                + fieldName + "' and text()='" + value + "'] | .//div/a[@class='"
                + fieldName + "']/span[text()='" + value + "']";
        waits.waitForElementVisibility(By.xpath(xpath));
        section.findElements(By.xpath(xpath));
    }

    @Then("^I see value: \"([^\"]*)\" in text field: \"([^\"]*)\"$")
    public void iSeeValueInTextFieldWithLabel(String value, String fieldName) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_FIELD_WITH_VALUE"),
                fieldName, utils.getOrConvertValue(value));
        waits.waitForElementVisibility(By.xpath(xpath));
        iWaitForProcessingEnd();
    }

    @Then("^I see value: \"([^\"]*)\" in dropdown field: \"([^\"]*)\"$")
    public void iSeeValueInDropdownFieldWithLabel(String value, String fieldName) throws Throwable {
        String xpath = utils.getLocatorPropValue("XPATH_DROPDOWN_FIELD");
        waits.waitForElementVisibility(By.xpath(xpath));
        String convertedValue = utils.getOrConvertValue(value);
        if (!driver.findElement(By.xpath(xpath)).getText().contains(convertedValue)) {
            if (!driver.findElement(By.xpath(".//input[@name='" + fieldName + "']/ancestor::span | .//span[@class='"
                    + fieldName + "' and text()='" + value + "'] ")).getText().contains(convertedValue)) {
                assertThat(driver.findElement(By.xpath(xpath)).getAttribute("value")).contains(convertedValue);
            }
        }
        iWaitForProcessingEnd();
    }

    @Then("^I see value: \"([^\"]*)\" in Altinn Form$")
    public void iSeeValueInAltinnForm(String value) {
        String xpath = ".//span[@class='fieldvalue' and text()='"
                + value + "'] | .//tbody/tr[@class='columnvalue']/td[text()='" + value + "']";
        waits.waitForElementVisibility(By.xpath(xpath));
    }

    @Then("^I see value: \"([^\"]*)\" in date field: \"([^\"]*)\"$")
    public void iSeeValueInDateFieldWithLabel(String value, String dateField) throws Throwable {
        String convertedValue = utils.getOrConvertValue(value);
        String xpath = ".//span/input[@name='" + dateField + "']";
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getAttribute("value")).contains(convertedValue);
        iWaitForProcessingEnd();
    }

    @Then("^I see part of value: \"([^\"]*)\" in field: \"([^\"]*)\"$")
    public void iSeePartOfValueInFieldWithLabel(String partOfValue, String fieldName) throws Throwable {
        String xpath = ".//input[@name='" + fieldName + "'] | .//textarea[@name='"
                + fieldName + "'] | .//select[@name='" + fieldName + "'] | .//select[@id='"
                + fieldName + "'] | .//span/input[@name='" + fieldName + "'] | .//span/label[text()='"
                + fieldName + "'] | .//td[contains(@class='" + fieldName + "')]";
        waits.waitForElementVisibility(By.xpath(xpath));
        String text = ".//span[contains(text(),'" + partOfValue + "')] | .//td/textarea[contains(text(),'"
                + partOfValue + "')]";
        String convertedValue = utils.getOrConvertValue(text);
        if (!driver.findElement(By.xpath(xpath)).getText().contains(convertedValue)) {
            if (!driver.findElement(By.xpath(".//input[@name='"
                    + fieldName + "']/ancestor::span | .//td[contains(@class='"
                    + fieldName + "')]")).getText().contains(convertedValue)) {
                assertThat(driver.findElement(By.xpath(xpath)).getAttribute(partOfValue)).contains(convertedValue);
            }
        }
    }

    @Then("^I see part of value: \"([^\"]*)\" in field: \"([^\"]*)\" in row: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iSeePartOfValueInTable(String partOfValue, String fieldName, String rowNumber, String sectionName)
            throws Throwable {
        String text = ".//td/textarea[contains(text(),'" + partOfValue + "')]";
        int finalRowNumber = utils.getRowNumber(rowNumber);
        String xpath = ".//h3/a[text()='" + sectionName + "']/ancestor::div";
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = driver.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value = row.findElement(By.xpath(".//td[contains(@class,'" + fieldName + "')]")).getText();

        assertThat(value).contains(utils.getOrConvertValue(partOfValue));
    }

    @Then("^I see header with name: \"([^\"]*)\" in field: \"([^\"]*)\"$")
    public void iSeeHeaderWithLabel(String value, String headerName) throws Throwable {
        String xpath = ".//th/div[contains(text(),'" + headerName + "')] | .//th[@class='"
                + headerName + "'] | .//h3/a[text()='" + headerName + "']";
        waits.waitForElementVisibility(By.xpath(xpath));
        String convertedValue = utils.getOrConvertValue(value);
    }

    @Then("^I see value: \"([^\"]*)\" in dropdown list with name: \"([^\"]*)\"$")
    public void iSeeValueInDropdownListWithName(String value, String dropdownName) {
        Select select = new Select(driver.findElement(
                By.xpath(".//select[@name='" + dropdownName + "' and option[contains(text(),'" + value + "')]]")));
        WebElement option = select.getFirstSelectedOption();
        String defaultItem = option.getText();
    }

    @When("^I store value in field: \"([^\"]*)\" in row: \"([^\"]*)\" in popup section name: \"([^\"]*)\"$")
    public void iStoreValueInFieldInRowInPopSectionName(String variableName, String rowNumber, String sectionName)
            throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getPopupSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        waits.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);

        String value = row.findElement(By.xpath(String.format(
                utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), variableName))).getText();
        if (value.isEmpty()) {
            value = row.findElement(By.xpath(String.format(
                    utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_LINK"), variableName))).getText();
        }
        utils.putVariable(variableName, value);
    }

    @When("^I store value in field: \"([^\"]*)\" in row: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iStoreValueInFieldInRowInSectionName(String variableName, String rowNumber, String sectionName)
            throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        waits.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value = row.findElement(By.xpath(String.format(
                utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), variableName))).getText();
        if (value.isEmpty()) { //this is a link
            value = row.findElement(By.xpath(String.format(
                    utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), variableName))).getText();
        }
        utils.putVariable(variableName, value);
    }

    @When("^I click button to move from left to right$")
    public void iClickButtonToMoveFromLeftToRigth() {
        String css = utils.getLocatorPropValue("CSS_BUTTON_MOVE_TO_RIGHT");
        waits.waitForElementVisibility(By.cssSelector(css));
        driver.findElement(By.cssSelector(css)).click();
    }

    @Then("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\" in row: \"([^\"]*)\" in section id: \"([^\"]*)\"$")
    public void iSeeValueInFieldInRowInSection(String expectedValue, String fieldName, String rowNumber,
                                               String sectionName) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        String xpath = ".//table//div[@id='" + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))]"
                + "[not(contains(@id,'Limiter'))] | .//table[@id='" + sectionName + "']"
                + "//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | .//table//a[@id='"
                + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | "
                + ".//h3/a[text()='" + sectionName + "']/ancestor::div | .//div[@id='"
                + sectionName + "'] | .//tr/td/form[@name='" + sectionName + "'] |  .//div[contains(@class,'"
                + sectionName + "')]/table";
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = driver.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value = row.findElement(By.xpath(".//td[contains(@class,'" + fieldName + "')]")).getText();
        assertThat(value).contains(utils.getOrConvertValue(expectedValue));
    }

    @Then("^I see status: \"([^\"]*)\"$")
    public void iSeeStatus(String statusName) {
        String currentStatus = "";
        String xpath = ".//h3/a[@id='EIM_CaseKeyActiontab']";
        WebElement element = waits.getElementWithWaitForElementVisibility(By.xpath(xpath));
        currentStatus = element.getText().substring(0, element.getText().indexOf(":"));
        assertThat(currentStatus).matches(statusName);
    }

    @Then("^I see value: \"([^\"]*)\" in column: \"([^\"]*)\" in row: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iSeeValueInColumnWithHeaderInRowInSectionName(String expectedValue, String columnName,
                                                              String rowNumber, String sectionName) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber) - 1;
        WebElement section = utils.getSectionByName(sectionName);
        String value = "";
        WebElement element;
        if (section.findElements(By.xpath(".//table/tbody/tr/td[count(//table/thead/tr/th[.='"
                + columnName + "']/preceding-sibling::th)+1]")).size() > 0) {
            element = section.findElements(By.xpath(".//table/tbody/tr/td[count(//table/thead/tr/th[.='"
                    + columnName + "']/preceding-sibling::th)+1]")).get(finalRowNumber);
        } else {
            element = section.findElements(By.xpath(".//table/tbody/tr/td[count(//table/tbody/tr/th/a[.='"
                    + columnName + "']/../preceding-sibling::th)+1]")).get(finalRowNumber);
        }
        value = element.getText();
        assertThat(value).contains(utils.getOrConvertValue(expectedValue));
    }

    @Then("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\" in row: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iSeeValueInFieldInRowInSectionName(String expectedValue, String fieldName, String rowNumber,
                                                   String sectionName) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        waits.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value;
        try {
            try {
                value = row.findElement(By.xpath(String.format(
                        utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_EXACT"), fieldName))).getText();

            } catch (NoSuchElementException e) {
                value = row.findElement(By.xpath(String.format(
                        utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), fieldName))).getText();
            }
        } catch (Exception ex) {
            try {
                value = row.findElement(By.xpath(String.format(
                        utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_EXACT"), fieldName))).getText();

            } catch (NoSuchElementException e) {
                value = row.findElement(By.xpath(String.format(
                        utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), fieldName))).getText();
            }
        }
        assertThat(value).contains(utils.getOrConvertValue(expectedValue));
    }

    @Then("^I do not see any value in field: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iDoNotSeeValueInFieldInRowInSection(String fieldName, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        int position = section.findElements(By.xpath(".//th[contains(text(),'"
                + fieldName + "')]/preceding-sibling::* | .//select[@name='" + fieldName + "']")).size();
        int rownNo = section.findElements(By.xpath(".//tr[not(contains(@id,'Header'))]")).size();
        for (int i = 0; i < rownNo; i++) {
            WebElement row = section.findElements(By.xpath(".//tr[not(contains(@id,'Header'))]")).get(i);
            assertThat(row.findElement(By.xpath(".//td[" + position + "]")).getText().trim()).isEmpty();
        }
    }

    @Then("^I see selected radio button with id: \"([^\"]*)\"$")
    public void iSeeSelectedRadioButtonWithId(String radioId) {
        WebElement radiobutton = driver.findElement(By.id(radioId));
        if (radiobutton.isSelected()) {
            radiobutton.click();
        }
    }

    @Then("^I see selected value: \"([^\"]*)\" in radio button with name: \"([^\"]*)\"$")
    public void iSeeSelectedRadioButtonWithTitle(String value, String name) {
        String xpath = ".//input[@type='radio' and @name='" + name + "' and @value='" + value + "']";
        WebElement radiobutton = driver.findElement(By.xpath(xpath));
        if (radiobutton.isSelected()) {
            radiobutton.click();
        }
    }

    @Then("^I do not see any value in column name: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iDoNotSeeValueInColumnNameInRowInSection(String columnName, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        WebElement column = waits.getElementWithWaitForElementVisibility(By.xpath(".//th[@scope='col' and contains(.,'"
                + columnName + "')] | .//th[contains(.,'" + columnName + "')]"));

        int columnNo = section.findElements(By.xpath(".//th[@scope='col' and contains(.,'"
                + columnName + "')]/preceding-sibling::th | .//th[contains(.,'"
                + columnName + "')]/preceding-sibling::th")).size() + 1;
        for (WebElement currentRow : column.findElements(By.xpath("./../following-sibling::tr"))) {
            String text = currentRow.findElement(By.xpath(".//td[" + columnNo + "]")).getText();
            assertThat(text.trim()).isEmpty();

        }
    }

    @Then("^I see any value in field: \"([^\"]*)\" in row: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iSeeAnyValueInFieldInRowInSection(String fieldName, String rowNumber, String sectionName)
            throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        String xpath = ".//table//div[@id='" + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))]"
                + "[not(contains(@id,'Limiter'))] | .//table[@id='"
                + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]";
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = driver.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value = row.findElement(By.cssSelector("td[class*='" + fieldName + "']")).getText();
        assertThat(value).isNotEmpty();
    }

    @Then("^I see warning containing message: \"([^\"]*)\"$")
    public void iSeeWarningContainingMessage(String warningMessage) {
        String xpath = ".//div[@class='warning'] | .//span[@class='validationError'] "
                + "| .//p[contains(@id,'notification')]";
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getText()).contains(warningMessage);
    }

    @Then("^I see success containing message: \"([^\"]*)\"$")
    public void iSeeSuccessContainingMessage(String successMessage) {
        String xpath = ".//div[contains(@class,'success')]";
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getText()).contains(successMessage);
    }

    @When("^I wait here for: \"([^\"]*)\" seconds$")
    public void iWaitHereForSeconds(String time) throws Throwable {
        waits.waitForSecondsKeepingSessionAlive(Integer.parseInt(time), 30);
    }

    @When("^I wait for (\\d+) seconds$")
    public void iWaitForSeconds(int time) {
        waits.waitForSeconds(time);
    }

    @Then("^I see value: \"([^\"]*)\" in cell: \"([^\"]*)\" in row: \"([^\"]*)\" in section id: \"([^\"]*)\"$")
    public void iSeeValueInCellInRowInSectionId(String expectedValue, String cellNumber,
                                                String rowNumber, String sectionId) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionById(sectionId);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        waits.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value = row.findElement(By.xpath(String.format(
                utils.getLocatorPropValue("XPATH_COLUMN_WITH_POSITION"), cellNumber))).getText();
        if (expectedValue.contains("%")) {
            assertThat(value).contains(utils.getOrConvertValue(expectedValue));
        } else {
            assertThat(value).isEqualTo(utils.getOrConvertValue(expectedValue));
        }
    }

    @When("^I click radio button with value : \"([^\"]*)\" on field name: \"([^\"]*)\"$")
    public void iClickRadioButtonWithValueOnFieldName(String value, String fieldName) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_RADIO_BUTTON_NAME"), fieldName);
        waits.waitForElementVisibility(By.xpath(xpath));
        for (WebElement element : driver.findElements(By.xpath(xpath))) {
            if (element.getAttribute("value").equals(value)) {
                element.click();
                break;
            }
        }
    }

    @When("^I search value: \"([^\"]*)\" in field \"([^\"]*)\" in section \"([^\"]*)\" and store row number "
            + "in ROW_NUMBER$")
    public void iSearchValueInFieldInSectionAndStoreRowNumberInRowNumber(String value, String fieldName,
                                                                         String sectionName) throws Throwable {

        String xpath = ".//table//div[@id='" + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))]"
                + "[not(contains(@id,'Limiter'))] | .//table[@id='"
                + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]";
        waits.waitForElementVisibility(By.xpath(xpath));
        List<WebElement> rowList = driver.findElements(By.xpath(xpath));
        int rowNumber = -1;
        for (int i = 0; i < rowList.size(); ++i) {
            if (rowList.get(i).findElement(By.cssSelector("td[class*='" + fieldName + "']"))
                    .getText().contains(utils.getOrConvertValue(value))) {
                rowNumber = i + 1;
                utils.putVariable("ROW_NUMBER", Integer.toString(rowNumber));
                break;
            }
        }
        if (rowNumber == -1) {
            throw new NoSuchElementException("Value: [" + value + "] not found");
        }
    }

    @When("^I click first link in field id: \"([^\"]*)\"")
    public void iClickFirstLinkInFieldId(String fieldId) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_LINK_CONTAINING_ID"), fieldId);
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
    }

    @When("^I generate random value in variable: \"([^\"]*)\" with prefix: \"([^\"]*)\"$")
    public void iGenerateRandomValueInVariableWithPrefix(String variableName, String prefix) {
        int random = (int) (Math.random() * 100000 + 1);
        utils.putVariable(variableName, prefix + Integer.toString(random));
    }

    @When("^I enter values to text fields via table$")
    public void iEnterValueToTextFieldViaTable(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            if (valueRow.get("FIELD") != null && valueRow.get("VALUE") != null) {
                iEnterValueToTextField(valueRow.get("VALUE"), valueRow.get("FIELD"));
            } else {
                throw new NoSuchFieldError("First table line has to have |FIELD|VALUE| row");
            }
        }
    }

    @When("^I select file: \"([^\"]*)\" clicking on button with name: \"([^\"]*)\"$")
    public void iSelectFileClickingOnButtonWithName(String fileName, String buttonName) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_FILE_BUTTON_LABEL"), buttonName);
        waits.waitForElementVisibility(By.xpath(xpath));
        String atFilesDir = utils.getPropertyValue("BROWSER_CONTAINER_DIRECTORY");
        String canonicalFileName = new File(atFilesDir + "/" + fileName).getCanonicalPath();
        WebElement fileElement = driver.findElement(By.xpath(xpath));
        fileElement.sendKeys(canonicalFileName);
    }

    @When("^I select value: \"([^\"]*)\" from multi-choice dropdown list with name: \"([^\"]*)\"$")
    public void iSelectValueFromMultiChoiceDropdownListWithName(String value, String listName) throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, 40);
        waits.waitForElementVisibility(By.xpath(".//select[@name='"
                + listName + "']/following-sibling::div//input[@type='text']"));
        // need to drop down list first
        wait.until(ExpectedConditions.elementToBeClickable(driver.findElement(By.xpath(".//select[@name='"
                + listName + "']/following-sibling::div//input[@type='text']"))));
        driver.findElement(By.xpath(".//select[@name='" + listName + "']/following-sibling::div//input[@type='text']"))
                .click();
        wait.until(ExpectedConditions.elementToBeClickable(driver.findElement(By.xpath(".//select[@name='" + listName
                + "']/..//div[@class='chosen-drop']//li[text()='" + utils.getOrConvertValue(value) + "']"))));
        driver.findElement(By.xpath(".//select[@name='" + listName + "']/..//div[@class='chosen-drop']//li[text()='"
                + utils.getOrConvertValue(value) + "']")).click();
    }

    @When("^I confirm value: \"([^\"]*)\" is not available in multi-choice dropdown list with name: \"([^\"]*)\"$")
    public void iConfirmValueIsNotAvailableInMultiChoiceDropdownListWithName(String value, String listName) throws Throwable {
        Boolean isElementPresent;
        WebDriverWait wait = new WebDriverWait(driver, 40);
        String dropdownPath = ".//select[@name='" + listName + "']/following-sibling::div//input[@type='text']";
        By dropdown = By.xpath(dropdownPath);
        waits.waitForElementVisibility(dropdown);
        WebElement dropdownElement = driver.findElement(dropdown);
        wait.until(ExpectedConditions.elementToBeClickable(dropdownElement));
        dropdownElement.click();
        String valuePath = ".//select[@name='" + listName + "']/..//div[@class='chosen-drop']//li[text()='"
                + utils.getOrConvertValue(value) + "']";
        try {
            wait.until(ExpectedConditions.elementToBeClickable(driver.findElement(By.xpath(valuePath))));
            isElementPresent = true;
        } catch (Exception e) {
            isElementPresent = false;
        }
        assert !isElementPresent;
    }

    @When("^I set variable: \"([^\"]*)\" with value: \"([^\"]*)\"$")
    public void iSetVariableWithValue(String variable, String value) {
        utils.putVariable(variable, value);
    }

    @When("^I read all messages from file: \"([^\"]*)\"$")
    public void iReadAllMessagesFromFile(String fileName) throws Throwable {
        utils.putVariable("MESSAGE_CONTENT", utils.getMessagesFileContent(fileName));
    }

    @When("^I read message with number: \"([^\"]*)\" from file: \"([^\"]*)\"$")
    public void iReadMessageWithNumberFromFile(String messageNumber, String fileName) throws Throwable {
        utils.putVariable("MESSAGE_CONTENT", utils.findMessage(fileName, messageNumber, "number"));
    }

    @When("^I read message with id: \"([^\"]*)\" from file: \"([^\"]*)\"$")
    public void iReadMessageWithIdFromFile(String messageId, String fileName) throws Throwable {
        utils.putVariable("MESSAGE_CONTENT", utils.findMessage(fileName, messageId, "id"));
    }

    @When("^I read msg from queue: \"([^\"]*)\" with Id: \"([^\"]*)\" containing text: \"([^\"]*)\"$")
    public void iReadMsgfromQueueWithIdContainingText(String queueName, String messageId, String textToSearch)
            throws Throwable {
        String msgText = utils.getMsgFromQueue(queueName);
        assertThat(msgText).isNotNull();
        assertThat(msgText).contains(utils.getOrConvertValue(messageId));
        assertThat(msgText.toLowerCase()).containsMatch(utils.getOrConvertValue(textToSearch).toLowerCase());
    }

    @When("^I clear all msgs from queue: \"([^\"]*)\"$")
    public void iClearAllMsgsFromQueue(String queueName) throws Throwable {
        utils.clearAllMsgFromQueue(queueName);
    }

    @When("^I read message with number: \"([^\"]*)\" from file: \"([^\"]*)\" and send it to queue: \"([^\"]*)\"$")
    public void iReadMessageWithNumberFromFileAndSendItToQueue(String messageNumber, String fileName, String queueName)
            throws Throwable {
        utils.putMsgToQueue(queueName, utils.findMessage(fileName, messageNumber, "number"));
    }

    @When("^I read message with Id: \"([^\"]*)\" from file: \"([^\"]*)\" and send it to queue: \"([^\"]*)\"$")
    public void iReadMessageWithIdFromFileAndSendItToQueue(String messageId, String fileName, String queueName)
            throws Throwable {
        utils.putMsgToQueue(queueName, utils.findMessage(fileName, messageId, "id"));
    }

    @When("^I store value in field: \"([^\"]*)\"$")
    public void iStoreValueInField(String variableName) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ANY_FIELD"), variableName);
        waits.waitForElementVisibility(By.xpath(xpath));
        String value = driver.findElement(By.xpath(xpath)).getAttribute("value");
        utils.putVariable(variableName, value);
    }

    @When("^I search FTS for text: \"([^\"]*)\"$")
    public void iSearchFTSForText(String searchText) throws Throwable {
        String xpath = utils.getLocatorPropValue("XPATH_FTS_SEARCH_BUTTON");
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iEnterValueToTextField(searchText, utils.getLocatorPropValue("STATIC_FTS_SEARCH_FIELD"));
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();

    }

    @Then("^I see column: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iSeeColumnNamed(String columnName, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        try {
            section.findElement(By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_NAME"),
                    columnName)));
        } catch (NoSuchElementException ex) {
            String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), columnName);
            WebElement element = waits.getElementWithWaitForElementVisibility(By.xpath(xpath));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", element);
        }
    }

    @When("^I maximise section: \"([^\"]*)\"$")
    public void iMaximiseSection(String sectionName) throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        if (section.findElement(By.className("minMaxButton")).getAttribute("title").contains("Maximise")) {
            section.findElement(By.className("minMaxButton")).click();
            iWaitHereForSeconds("3");
        }
    }

    @When("^I maximise SEARCH MY ALERTS section$")
    public void iMaximiseSection2() throws Throwable {
        String xpath = "//*[@id=\"outerSectionSNB_WLM_MyAlertsSearch\"]/div[1]/span";
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    @When("^I see following columns in section$")
    public void iSeeFollowingColumnsInSection(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeColumnNamed(valueRow.get("COLUMN NAME"), valueRow.get("SECTION NAME"));
            } catch (StaleElementReferenceException ex) {
                iSeeColumnNamed(valueRow.get("COLUMN NAME"), valueRow.get("SECTION NAME"));
            }
        }
        iWaitForProcessingEnd();
    }

    @Then("^I see following headers in table in section$")
    public void iSeeFollowingHeadersInTableInSection(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeHeaderWithLabel(valueRow.get("HEADER NAME"), valueRow.get("SECTION NAME"));
            } catch (StaleElementReferenceException ex) {
                iSeeHeaderWithLabel(valueRow.get("HEADER NAME"), valueRow.get("SECTION NAME"));
            }
        }
        iWaitForProcessingEnd();
    }

    @Then("^I see following values in dropdown field$")
    public void iSeeFollowingValuesInDropdownField(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeValueInDropdownListWithName(valueRow.get("VALUE"), valueRow.get("DROPDOWN FIELD NAME"));
            } catch (StaleElementReferenceException ex) {
                iSeeValueInDropdownListWithName(valueRow.get("VALUE"), valueRow.get("DROPDOWN FIELD NAME"));

            }
        }
    }

    @Then("^I do not see following values in dropdown field$")
    public void iDontSeeFollowingValuesInDropdownField(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeValueInDropdownListWithName(valueRow.get("VALUE"), valueRow.get("DROPDOWN FIELD NAME"));
                Assert.fail("Value should not be available in the dropdown field");
            } catch (NoSuchElementException ex) {
                System.err.println("NoSuchElementException: " + ex.getMessage());
            } catch (StaleElementReferenceException ex) {
                System.err.println("StaleElementReferenceException: " + ex.getMessage());
                iSeeValueInDropdownListWithName(valueRow.get("VALUE"), valueRow.get("DROPDOWN FIELD NAME"));
                Assert.fail("Value should not be available in the dropdown field");
            }
        }
    }

    @Then("^I see only following values in dropdown field$")
    public void iSeeOnlyFollowingValuesInDropdownField(List<Map<String, String>> valueList) throws Throwable {
        if (valueList.isEmpty()) {
            throw new IllegalArgumentException("The value list can't be empty.");
        }
        WebElement dropdownField = driver.findElement(By.name(valueList.get(0).get("DROPDOWN FIELD NAME")));
        Select selectField = new Select(dropdownField);
        List<WebElement> allOptions = selectField.getOptions();
        List<String> actualValues = new ArrayList<>();
        for (WebElement option : allOptions) {
            String optionText = option.getText().trim();
            if (!optionText.isEmpty()) {
                actualValues.add(optionText);
            }
        }
        List<String> expectedValues = new ArrayList<>();
        for (Map<String, String> valueRow : valueList) {
            expectedValues.add(valueRow.get("VALUE"));
        }
        if (!(actualValues.containsAll(expectedValues) && expectedValues.containsAll(actualValues))) {
            throw new AssertionError("All and only the expected values are not present in the dropdown.");
        }
    }

    @Then("^I see the below options in the \"([^\"]*)\" list$")
    public void iAmAbleToSeeTheBelowOptionsInTheList(String listName, DataTable expectedOptions) throws Throwable {
        List<String> dropdownOptions = expectedOptions.asList(String.class);
        String xpath = String.format(utils.getLocatorPropValue("CSS_DROPDOWN_LIST"), listName);
        Select ddList = new Select(driver.findElement(By.cssSelector(xpath)));
        List<WebElement> options = ddList.getAllSelectedOptions();

        for (WebElement option : options) {
            assert (dropdownOptions.contains(option.getText().trim()));
        }
    }

    @Then("^I see following values in table$")
    public void iSeeFollowingValuesInTable(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeValueInFieldInRowInSectionName(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"), valueRow.get("ROW NUMBER"), valueRow.get("SECTION NAME"));
            } catch (StaleElementReferenceException ex) {
                iSeeValueInFieldInRowInSectionName(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"), valueRow.get("ROW NUMBER"), valueRow.get("SECTION NAME"));
            }
        }
    }

    @Then("^I see following values in specific table without header$")
    public void iSeeFollowingValuesInSpecificTableWithoutHeader(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeValueInRowWithFieldNameInSpecificTableInSection(valueRow.get("VALUE"),
                        valueRow.get("FIELD NAME"), valueRow.get("ROW NUMBER"), valueRow.get("SECTION NAME"));
            } catch (StaleElementReferenceException ex) {
                iSeeValueInFieldInRowInSection(valueRow.get("VALUE"), valueRow.get("FIELD NAME"),
                        valueRow.get("ROW NUMBER"), valueRow.get("SECTION NAME"));

            }
        }
    }

    @Then("^I see the following values in field-value pairs in \"([^\"]*)\"$")
    public void iSeeFollowingValuesInPairs(String cssSelector, List<Map<String, String>> pairs) {
        String cssKeySelector = cssSelector + " .ab-map-field-key";
        String cssValueSelector = cssSelector + " .ab-map-field-value";
        for (Map<String, String> pair : pairs) {
            String expectedKey = pair.get("Expected Key");
            String expectedValue = pair.get("Expected Value");
            List<WebElement> keys = driver.findElements(By.cssSelector(cssKeySelector));
            List<WebElement> values = driver.findElements(By.cssSelector(cssValueSelector));
            int index = -1;
            for (int i = 0; i < keys.size(); i++) {
                if (keys.get(i).getText().trim().equals(expectedKey)) {
                    index = i;
                    break;
                }
            }
            assertTrue("Key: " + expectedKey + " not found.", index != -1);
            String actualValue = values.get(index).getText().trim();
            assertEquals("Actual value doesn't match expected for key: " + expectedKey, expectedValue, actualValue);
        }
    }

    @Then("^I see following values in field$")
    public void iSeeFollowingValuesInField(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeValueInFieldWithLabel(valueRow.get("VALUE"), valueRow.get("FIELD NAME"));
            } catch (StaleElementReferenceException ex) {
                iSeeValueInFieldWithLabel(valueRow.get("VALUE"), valueRow.get("FIELD NAME"));
            }
        }
    }

    @Then("^I see following values in field in section with given name$")
    public void iSeeFollowingValuesInFieldInSectioName(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iClickOnTabWithLabel(valueRow.get("SECTION NAME"));
                iSeeValueInFieldWithLabelInSection(valueRow.get("VALUE"), valueRow.get("FIELD NAME"),
                        valueRow.get("SECTION NAME"));
            } catch (StaleElementReferenceException ex) {
                iClickOnTabWithLabel(valueRow.get("SECTION NAME"));
                iSeeValueInFieldWithLabelInSection(valueRow.get("VALUE"), valueRow.get("FIELD NAME"),
                        valueRow.get("SECTION NAME"));
            }
        }
    }

    @Then("^I follow the path and see screen title according to data table$")
    public void iFollowThePathAndSeeScreenTitleAccordingToDataTable(List<Map<String, String>> valueList)
            throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            utils.goToMainMenuSection();
            utils.callScreen(valueRow.get("PATH"));
            String xpath = ".//h1[contains(text(),'" + valueRow.get("PAGE_TITLE") + "')]";
            waits.waitForElementVisibility(By.xpath(xpath));
            assertThat(driver.findElement(By.xpath(xpath)).getText()).contains(valueRow.get("PAGE_TITLE"));
        }
    }

    @When("^I click button to move from right to left$")
    public void iClickButtonToMoveFromRightToLeft() {
        String css = utils.getLocatorPropValue("CSS_BUTTON_MOVE_TO_LEFT");
        waits.getElementWithWaitForElementVisibility(By.cssSelector(css)).click();
        driver.findElement(By.cssSelector(css)).click();
    }

    @When("^I clear group list with name: \"([^\"]*)\"$")
    public void iClearGroupListWithName(String listName) {
        waits.waitForElementVisibility(By.name(listName));
        String xpath = ".//select[@name='" + listName + "']/option";
        for (WebElement option : driver.findElements(By.xpath(xpath))) {
            driver.findElement(By.xpath(xpath)).click();
            waits.waitForElementVisibility(By.cssSelector("input[alt='Move option to the left select list']"));
            driver.findElement(By.cssSelector("input[alt='Move option to the left select list']")).click();
        }
    }

    @When("^I enter text: \"([^\"]*)\" in column named: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iEnterTextInColumn(String value, String columnName, String sectionName) throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = String.format(
                utils.getLocatorPropValue("XPATH_COLUMN_PRECEDING_SIBLING"), columnName);
        waits.waitForElementVisibility(By.xpath(xpath));
        int columnNo = section.findElements(By.xpath(xpath)).size() + 1;

        String inputXPath = String.format(
                utils.getLocatorPropValue("XPATH_INTERACT_SECTION_FROM_SINGLE"), columnNo);
        waits.waitForElementVisibility(By.xpath(inputXPath));
        section.findElement(By.xpath(inputXPath)).clear();
        section.findElement(By.xpath(inputXPath)).sendKeys(utils.getOrConvertValue(value));
        iWaitForProcessingEnd();

        xpath = utils.getLocatorPropValue("XPATH_WARNING_MESSAGE");
        if (driver.findElements(By.xpath(xpath)).size() > 0) {
            Assert.fail("Warning message appeared: " + driver.findElements(By.xpath(xpath)).get(0).getText());
        }
    }

    @When("^I enter RANGE_FROM value: \"([^\"]*)\" to column: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iEnterRangeFromValueToColumnInSectionName(String value, String columnName, String sectionName)
            throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = String.format(utils.getLocatorPropValue("XPATH_COLUMN_PRECEDING_SIBLING"),
                columnName);
        waits.waitForElementVisibility(By.xpath(xpath));
        int columnNo = section.findElements(By.xpath(xpath)).size() + 1;

        String inputXPath = String.format(utils.getLocatorPropValue("XPATH_INTERACT_SECTION_FROM_RANGE"),
                columnNo);
        waits.waitForElementVisibility(By.xpath(inputXPath));
        section.findElement(By.xpath(inputXPath)).clear();
        section.findElement(By.xpath(inputXPath)).sendKeys(utils.getOrConvertValue(value));
    }

    @When("^I enter RANGE_TO value: \"([^\"]*)\" to column: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iEnterRangeToValueToColumnInSectionName(String value, String columnName, String sectionName)
            throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = String.format(utils.getLocatorPropValue("XPATH_COLUMN_PRECEDING_SIBLING"),
                columnName);
        waits.waitForElementVisibility(By.xpath(xpath));
        int columnNo = section.findElements(By.xpath(xpath)).size() + 1;

        String inputXPath = String.format(utils.getLocatorPropValue("XPATH_INTERACT_SECTION_TO_RANGE"),
                columnNo);
        waits.waitForElementVisibility(By.xpath(inputXPath));
        section.findElement(By.xpath(inputXPath)).clear();
        section.findElement(By.xpath(inputXPath)).sendKeys(utils.getOrConvertValue(value));
    }

    @When("^I enter range_from value: \"([^\"]*)\" and range_to value: \"([^\"]*)\" in column: \"([^\"]*)\" "
            + "in section name: \"([^\"]*)\"$")
    public void iEnterRangeValuesOnInteractiveFilterSectionName(String firstValue, String secondValue,
                                                                String columnName, String sectionName)
            throws Throwable {
        iEnterRangeFromValueToColumnInSectionName(firstValue, columnName, sectionName);
        iEnterRangeToValueToColumnInSectionName(secondValue, columnName, sectionName);
    }

    @When("^I choose option: \"([^\"]*)\" in column: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iChooseOptionInColumnInTable(String option, String columnName, String sectionName)
            throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = String.format(utils.getLocatorPropValue("XPATH_COLUMN_PRECEDING_SIBLING"),
                columnName);
        waits.waitForElementVisibility(By.xpath(xpath));
        int columnNo = section.findElements(By.xpath(xpath)).size() + 1;
        iEnterTextInColumn(option, columnName, sectionName);
        String buttonXpath = String.format(utils.getLocatorPropValue("XPATH_INTERACT_SECTION_DROPDOWN"),
                columnNo);
        waits.waitForElementVisibility(By.xpath(buttonXpath));
        driver.findElement(By.xpath(buttonXpath)).click();
    }

    @When("^I click button with label: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iClickButtonWithLabelInSectionName(String label, String sectionName) throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), label);
        waits.waitForElementVisibility(By.xpath(xpath));
        section.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    @When("^I click button with label: \"([^\"]*)\" in popup section name: \"([^\"]*)\"$")
    public void iClickButtonWithLabelInPopupSectionName(String label, String sectionName) throws Throwable {
        WebElement section = utils.getPopupSectionByName(sectionName);
        String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), label);
        waits.waitForElementVisibility(By.xpath(xpath));
        section.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    @When("^I enter values to the text fields: \"([^\"]*)\"$")
    public void iEnterValuesToTheTextFields(String values) throws Throwable {
        String croppedValues = values.substring(1, values.length() - 1);
        String[] partiallySplittedValues = croppedValues.split("\\},\\{");

        List<String> splittedValues = new ArrayList<>();
        List<String> splittedTextFields = new ArrayList<>();

        for (int i = 0; i < partiallySplittedValues.length; i++) {
            String[] tempArray = partiallySplittedValues[i].split("##");
            if (tempArray.length != 2) {
                throw new IllegalArgumentException();
            } else {
                splittedValues.add(tempArray[0]);
                splittedTextFields.add(tempArray[1]);
            }
        }

        for (int i = 0; i < splittedValues.size(); i++) {
            iEnterValueToTextField(splittedValues.get(i), splittedTextFields.get(i));
        }
    }

    @Then("^I do not see any element with id: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iDoNotSeeAnyElementWithId(String elementId, String sectionName) {
        waits.waitForElementVisibility(By.id(elementId));
        WebElement section = utils.getSectionByName(sectionName);
        int position = section.findElements(By.xpath(".//div[contains(@id,'" + elementId + "')]")).size();
        int rownNo = section.findElements(By.xpath(".//tr[not(contains(@id,'Header'))]")).size();
        for (int i = 0; i < rownNo; i++) {
            WebElement row = section.findElements(By.xpath(".//tr[not(contains(@id,'Header'))]")).get(i);
            assertThat(row.findElement(By.xpath(".//td[" + position + "]")).getText().trim()).isEmpty();
        }
    }

    @When("^I see text: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iSeeTextInSection(String text, String sectionName) throws Throwable {
        String xpath = ".//tr/td/span[text()= '" + text + "'] | .//text()[.='"
                + text + "'] | .//span[contains(text()='" + text + "')] | .//table/tbody/tr/td/span[text()='"
                + text + "'] | .//span/label[contains(text(),'"
                + text + "')] | .//tr/td[@class='dataTables_empty' and text()='"
                + text + "'] | .//span[contains(text(),'" + text + "')]";
        waits.waitForElementVisibility(By.xpath(xpath));
        String convertedValue = utils.getOrConvertValue(text);
        if (!driver.findElement(By.xpath(xpath)).getText().contains(convertedValue)) {
            if (!driver.findElement(By.xpath(".//input[@name='"
                            + sectionName + "']/ancestor::span | .//h3/a[text()='"
                            + sectionName + "']/ancestor::div | .//tbody/tr/td[@class='"
                            + sectionName + "] | .//div[@class='"
                            + sectionName + "'] | .//div[contains(@id,'"
                            + sectionName + "')]")).getText()
                    .contains(convertedValue)) {
                assertThat(driver.findElement(By.xpath(xpath)).getAttribute(text)).contains(convertedValue);
            }
        }
    }

    @When("^I see html attribute: \"([^\"]*)\" in field: \"([^\"]*)\"$")
    public void iSeeHtmlAttributeInField(String attribute, String fieldName) {
        String xpath = ".//input[@type='text' or @type='password'][@name='"
                + fieldName + "'] | .//textarea[@name='" + fieldName + "']";
        WebElement element = waits.getElementWithWaitForElementVisibility(By.xpath(xpath));
        assertThat(utils.isAttributePresent(element, attribute)).isEqualTo(attribute);
    }

    @Then("^I see html attribute: disabledButton in button with label: \"([^\"]*)\"$")
    public void iSeeHtmlAttributeInButton(String label) throws Throwable {
        String xpath = ".//a[contains(@class,'disabledButton') and @title='" + label + "']";
        WebElement element = waits.getElementWithWaitForElementVisibility(By.xpath(xpath));
        String convertedValue = utils.getOrConvertValue(label);
        assertThat(driver.findElement(By.xpath(xpath)).getText().contains(convertedValue));
    }

    @Then("^I see last: \"([^\"]*)\" characters as text: \"([^\"]*)\" from value: \"([^\"]*)\" in "
            + "field with name: \"([^\"]*)\"$")
    public void iSeeLastCharactersAsTextFromValueInSection(int numberOfCharacters, String text,
                                                           String value, String fieldName) throws Throwable {
        String xpath = ".//input[@name='" + fieldName + "'] | .//span/input[@name='" + fieldName + "']";
        waits.waitForElementVisibility(By.xpath(xpath));
        String convertedValue = utils.getOrConvertValue(value);
        String lastCharacters = "";

        if (convertedValue.length() > numberOfCharacters) {
            lastCharacters = convertedValue.substring(convertedValue.length() - numberOfCharacters);
            if (!driver.findElement(By.xpath(xpath)).getText().contains(text)) {
                if (!driver.findElement(By.xpath(".//input[@name='"
                        + fieldName + "'] | .//span/input[@name='" + fieldName + "']")).getText().contains(text)) {
                    String currentValue = driver.findElement(By.xpath(xpath)).getAttribute("value");
                    currentValue = currentValue.substring(currentValue.length() - numberOfCharacters);
                    assertThat(currentValue).contains(text);
                }
            }
        } else {
            lastCharacters = text;
            if (!driver.findElement(By.xpath(xpath)).getText().contains(text)) {
                if (!driver.findElement(By.xpath(".//input[@name='"
                        + fieldName + "'] | .//span/input[@name='" + fieldName + "']")).getText().contains(text)) {
                    String currentValue = driver.findElement(By.xpath(xpath)).getAttribute("value");
                    currentValue = currentValue.substring(currentValue.length() - numberOfCharacters);
                    assertThat(currentValue).contains(text);
                }
            }
        }
    }

    @When("^I go to details of the alert with identifier: \"([^\"]*)\"$")
    public void iGoToAlertDetailsBasedOnAlertID(String alertIdentifier) throws Throwable {
        try {
            String xpath = ".//h1[@id='main-content']";
            waits.waitForElementVisibility(By.xpath(xpath));
            String pageTitle = driver.findElement(By.xpath(xpath)).getText();
            if (!pageTitle.contains("EIM: Search Alerts")) {
                utils.goToMainMenuSection();
                utils.callScreen("Group Work->All Alerts");
            }
        } catch (TimeoutException e) {
            iWaitForProcessingEnd();
            utils.goToMainMenuSection();
            utils.callScreen("Group Work->All Alerts");
        }
        iHoveOverElementWithTitle("Select View");
        iClickElementWithLabel("Generic");
        iClickButtonWithLabel("Clear");
        driver.findElement(By.xpath(".//h1[contains(text(),'EIM: Search Alerts')]"));
        iEnterValueToTextField(alertIdentifier, "ALERT_IDENTIFIER");
        iClickButtonWithLabel("Search");
        iClickOnLinkInRowInFieldInSectionName("1", "ALERT_IDENTIFIER", "Matching Alerts");
    }

    @When("^I search for alert details related to message \"([^\"]*)\"$")
    public void iSearchForPaymentAlertDetailsBasedOnMessageId(String messageID) throws Throwable {
        try {
            String xpath = ".//h1[@id='main-content']";
            waits.waitForElementVisibility(By.xpath(xpath));
            String pageTitle = driver.findElement(By.xpath(xpath)).getText();
            if (!pageTitle.contains("EIM: Search Alerts")) {
                utils.goToMainMenuSection();
                utils.callScreen("Group Work->All Alerts");
            }
        } catch (TimeoutException e) {
            iWaitForProcessingEnd();
            utils.goToMainMenuSection();
            utils.callScreen("Group Work->All Alerts");
        }
        driver.findElement(By.xpath(".//h1[contains(text(),'EIM: Search Alerts')]"));
        iHoveOverElementWithTitle("Select View");
        iClickElementWithLabel("Watch List Manager");
        iClickSectionWithLabel("Linked To");
        iWaitHereForSeconds("1");
        iEnterValueToTextField(messageID, "AT_MESSAGE_IDENTIFIER");
        iClickButtonWithLabel("Search");
        iWaitForProcessingEnd();
    }

    @When("^I go to alert details related to message \"([^\"]*)\" and store alert ID in ALERT_IDENTIFIER$")
    public void iGoToPaymentAlertDetailsBasedOnMessageId(String messageID) throws Throwable {
        iSearchForPaymentAlertDetailsBasedOnMessageId(messageID);
        iStoreValueInFieldInRowInSectionName(
                "ALERT_IDENTIFIER", "1", "Matching Alerts");
        iClickOnLinkInRowInFieldInSectionName(
                "1", "ALERT_IDENTIFIER", "Matching Alerts");
    }

    @When("^I check menu items access of logged user based on assigned roles based on file: \"([^\"]*)\"$")
    public void iCheckUserAccessToMenuBasedOnRole(String templateFile) throws Throwable {
        PreparedStatement stm = DatabaseOperations.connection.prepareStatement(Queries
                .getQuery("SELECT_GET_USER_ROLES"));
        stm.setString(1, utils.getOrConvertValue("[LOGGED_USER]"));
        ResultSet rs = stm.executeQuery();

        List<String> roles = new ArrayList<String>();
        while (rs.next()) {
            roles.add(rs.getString(1));
        }
        String csvFile = "../template_files/" + templateFile;
        String line = "";
        String cvsSplitBy = ",";

        List<Integer> skippedColumns = new ArrayList<Integer>();
        Map<String, Boolean> menuItems = new Hashtable<>();
        List<String> fileRow;
        try (BufferedReader br = new BufferedReader(new FileReader(csvFile))) {
            if ((line = br.readLine()) != null) {
                Integer i = 0;
                for (String column : line.split(cvsSplitBy, -1)) {
                    if (!column.equals("MENU_ITEM")) {
                        boolean roleFound = false;
                        for (String role : roles) {
                            if (role.equals(column)) {
                                roleFound = true;
                            }
                        }
                        if (!roleFound) {
                            skippedColumns.add(i);
                        }
                    }
                    i++;
                }
            }

            while ((line = br.readLine()) != null) {
                Integer i = 0;
                fileRow = new LinkedList<>(Arrays.asList(line.split(cvsSplitBy, -1)));
                int removedNo = 0;
                for (Integer skippedColumn : skippedColumns) {
                    fileRow.remove((int) skippedColumn - removedNo);
                    removedNo++;
                }
                menuItems.put(fileRow.get(0), false);
                for (String column : fileRow.subList(1, fileRow.size())) {
                    if (column.equals("Y")) {
                        menuItems.put(fileRow.get(0), true);
                    }
                }
            }

        }

        List<String> visibleMenuItems = new LinkedList<>();
        List<String> missingMenuItemInTemplate = new LinkedList<>();

        String xPathMenuItemLvl1 = ".//ul[@class='dl-menu dd']/li/a";
        String xPathMenuItemLvl2 = "../ul/li/a";

        for (WebElement menuItemLvl1 : driver.findElements(By.xpath(xPathMenuItemLvl1))) {
            String menuItemLvl1Text = menuItemLvl1.getAttribute("textContent");
            if (menuItems.containsKey(menuItemLvl1Text)) {
                if (!menuItems.get(menuItemLvl1Text)) {
                    visibleMenuItems.add(menuItemLvl1Text);
                }
                menuItems.remove(menuItemLvl1Text);
            } else {
                missingMenuItemInTemplate.add(menuItemLvl1Text);
            }
            for (WebElement menuItemLvl2 : menuItemLvl1.findElements(By.xpath(xPathMenuItemLvl2))) {
                String menuItemLvl2Text = menuItemLvl2.getAttribute("textContent");
                String mergedItem = menuItemLvl1Text + "->" + menuItemLvl2Text;
                if (menuItems.containsKey(mergedItem)) {
                    if (!menuItems.get(mergedItem)) {
                        visibleMenuItems.add(mergedItem);
                    }
                    menuItems.remove(mergedItem);
                } else {
                    missingMenuItemInTemplate.add(mergedItem);
                }
                for (WebElement menuItemLvl3 : menuItemLvl2.findElements(By.xpath(xPathMenuItemLvl2))) {
                    String menuItemLvl3Text = menuItemLvl3.getAttribute("textContent");
                    mergedItem = menuItemLvl1Text + "->" + menuItemLvl2Text + "->" + menuItemLvl3Text;
                    if (menuItems.containsKey(mergedItem)) {
                        if (!menuItems.get(mergedItem)) {
                            visibleMenuItems.add(mergedItem);
                        }
                        menuItems.remove(mergedItem);
                    } else {
                        missingMenuItemInTemplate.add(mergedItem);
                    }
                }
            }
        }

        List<String> missingMenuItemFromTemplate = new LinkedList<>();
        for (Map.Entry<String, Boolean> entry : menuItems.entrySet()) {
            if (entry.getValue()) {
                missingMenuItemFromTemplate.add(entry.getKey());
            }
        }
        String errorMessage = "";
        if (visibleMenuItems.size() > 0) {
            errorMessage = "Following menu items are visibile while in template file they are marked as not-visible:\n";
            for (String menuItem : visibleMenuItems) {
                errorMessage += menuItem + "\n";
            }
        }

        if (missingMenuItemFromTemplate.size() > 0) {
            errorMessage += "\nFollowing menu items are not visibile while in template file they are "
                    + "marked as visible:\n";
            for (String menuItem : missingMenuItemFromTemplate) {
                errorMessage += menuItem + "\n";
            }
        }

        if (missingMenuItemInTemplate.size() > 0) {
            errorMessage += "\nFollowing menu items are visibile while they are not added to template file:\n";
            for (String menuItem : missingMenuItemInTemplate) {
                errorMessage += menuItem + "\n";
            }
        }
        Assert.assertEquals(errorMessage, "");
    }

    @When("^I check WLM RT Alert generation result based on template file: \"([^\"]*)\"$")
    public void iCheckWLMRTAlertGenerationResultBasedOnTemplateFile(String templateFile) throws Throwable {
        String csvFile = "../template_files/" + templateFile;
        String line = "";
        String cvsSplitBy = ",";

        String missingAlerts = "\n\nFollowing messages did not generate alerts, while based on file they should:";
        String redundantAlerts = "\n\nFollowing messages generated alerts, while based on file they should not:";
        boolean testPassed = true;

        List<String> fileRow;

        try (BufferedReader br = new BufferedReader(new FileReader(csvFile))) {
            br.readLine(); // Skip header
            while ((line = br.readLine()) != null) {
                fileRow = new LinkedList<>(Arrays.asList(line.split(cvsSplitBy, -1)));
                iSelectMenuOptionToCallPage("Services Manager->Send Test Message");
                iReadMessageWithIdFromFile(fileRow.get(1), fileRow.get(0));
                iEnterValueToTextField("[MESSAGE_CONTENT]", "MESSAGE_TEXT");
                iWaitHereForSeconds("5");

                PreparedStatement stm = DatabaseOperations.connection.prepareStatement(Queries
                        .getQuery("SELECT_CHECK_IF_ALERT_FOR_MESSAGE_ID_EXIST"));
                stm.setString(1, utils.getOrConvertValue(fileRow.get(1)));
                // Execute the SQL Query. Store results in ResultSet
                ResultSet rs = stm.executeQuery();
                rs.next();
                if (rs.getInt(1) == 0 && fileRow.get(2).equals("Y")) {
                    missingAlerts += "\nfile: " + fileRow.get(0) + ", messageId: " + fileRow.get(1);
                    testPassed = false;
                } else if (rs.getInt(1) > 1 && fileRow.get(2).equals("N")) {
                    redundantAlerts += "\nfile: " + fileRow.get(0) + ", messageId: " + fileRow.get(1);
                    testPassed = false;
                }
            }
        }

        if (!testPassed) {
            Assert.fail(redundantAlerts + missingAlerts);
        }
    }

    @When("I scroll to element with id: \"([^\"]*)\"$")
    public void iScrollToElementWithId(String elementId) {
        WebElement element = driver.findElement(By.id(elementId));
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", element);
    }

    @When("^I scroll to element with XPath: \"([^\"]*)\"$")
    public void iScrollToElementWithXPath(String xpath) throws Throwable {
        String resolvedXpath = resolveVariablesInStepValue(xpath);
        WebElement element = wait.until(ExpectedConditions.presenceOfElementLocated(By.xpath(resolvedXpath)));
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView({block:'center'});", element);
    }

    @When("I click table header with text: \"([^\"]*)\"$")
    public void iClickTableHeaderWithText(String tableHeaderClass) {
        By elementXpath = By.xpath("(//th[contains(@class, '"
                + tableHeaderClass.toLowerCase() + "')]/span)[1]");
        waits.waitForElementVisibility(elementXpath);
        waits.waitForElementToBeClickableAndClick(elementXpath);
    }

    @When("I click first link on table with class: \"([^\"]*)\"$")
    public void iClickFirstLinkOnTableWithClass(String tableDivClass) {
        By elementXpath = By.xpath("(//div[contains(@class, '"
                + tableDivClass + "')]//table//a)[1]");
        waits.waitForElementToBeClickableAndClick(elementXpath);
    }

    @When("^I see link with text: \"([^\"]*)\"$")
    public void iSeeLinkWithText(String linkText) throws Throwable {
        try {
            try {
                driver.findElement(By.linkText(utils.getOrConvertValue(linkText)));
            } catch (StaleElementReferenceException ex) {
                driver.findElement(By.linkText(utils.getOrConvertValue(linkText)));
            }
        } catch (Exception e) {
            try {
                driver.findElement(By.partialLinkText(utils.getOrConvertValue(linkText)));
            } catch (StaleElementReferenceException ex) {
                driver.findElement(By.partialLinkText(utils.getOrConvertValue(linkText)));
            }
        }
        iWaitForProcessingEnd();
    }

    @When("I see toggle header with status: \"([^\"]*)\"$")
    public void iSeeToggleHeaderWithStatus(String statusHeaderClass) {
        By elementXpath = By.xpath("//table//label//input[@aria-checked='" + statusHeaderClass + "']");
        waits.waitForElementVisibility(elementXpath);
    }

    @When("I see time header with text$")
    public void iSeeTimeHeaderWithText() {
        String xpath = "(.//table//td[@class='cell_EIMBHFS_NoteCreationDate_1']//span)[1]";
        waits.waitForElementVisibility(By.xpath(xpath));
        String pageDatetime = driver.findElement(By.xpath(xpath)).getText();
        String elementXpath = "(//table//td[@class='cell_EIMBHFS_Note_1']//textarea)[1]";
        waits.waitForElementVisibility(By.xpath(xpath));
        String noteTitletime = driver.findElement(By.xpath(elementXpath)).getText();
        noteTitletime.contains(pageDatetime);
    }

    @When("I click first link on table with id: \"([^\"]*)\"$")
    public void iClickFirstLinkOnTableWithId(String tableId) {
        By elementXpath = By.xpath("(//table[@id= '"
                + tableId + "']//a)[1] | //tr[contains(@id,'" + tableId + "')]/td[3]/a");
        waits.waitForElementToBeClickableAndClick(elementXpath);
    }

    @When("^I click on link navigate to Page$")
    public void iClickOnLinkNavigateToPage() throws Throwable {
        By elementXpath = By.xpath("//table/tbody/tr[2]/td[1]/span[2]/a | //table/tbody/tr[2]/td[1]/a");
        waits.waitForElementToBeClickableAndClick(elementXpath);
        iWaitForProcessingEnd();
    }

    @When("^I select assign to \"(.*)\" whom the alert will be assigned to from table$")
    public void iSelectAssignToWhomTheAlertWillBeAssignedToFromTable(String assignName) {
        boolean found = false;
        String path = "(//td[contains(concat('',normalize-space(@class),' '),'ASSIGNED_TO')]/a)";
        int rowCount = driver.findElements(By.xpath(path)).size();
        By firstNotLockedAlert = By.xpath("(//table[contains(@id, 'SearchResults')]//tbody//tr[not(child::td"
                + "/child::img)]//td[contains(concat(' ',normalize-space(@class),' '),'ASSIGNED_TO sorting_1')]/a)[1]");
        for (int row = 1; row < rowCount; row++) {
            String path2 = " " + path + "[" + row + "]";

            WebElement assigntopath = driver.findElement(By.xpath(path2));
            found = utils.isElementPresent(By.xpath(path2));
            if (found) {
                waits.waitForElementToBeClickableAndClick(assigntopath);
                break;
            }
            break;
        }
    }

    @When("^I see text: \"(.*)\" in : \"(.*)\"$")
    public void iSeeTextIn(String text, String sectionName) throws Throwable {
        String xpath = ".//table/tbody//tr"
                + "/td[@class='" + sectionName + "' and text()='" + text + "'] |"
                + "//table/tbody/tr[1]/td[4] | //span/label[contains(text(),'" + text + "')] |"
                + "//tr/td/span[text()= '" + text + "']";
        waits.waitForElementVisibility(By.xpath(xpath));
    }

    @When("^I click on select checkbox in row: \"(.*)\" in table id: \"(.*)\"$")
    public void iClickOnSelectCheckboxInRowInTableId(String rowNumber, String tableId) throws Throwable {
        String xpath = ".//table[@id='" + tableId + "']/tbody/tr[" + rowNumber + "]";
        WebElement tablepath = driver.findElement(By.xpath(xpath));
        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", tablepath);
    }

    @When("^I see notification text: \"(.*)\" in : \"(.*)\"$")
    public void iSeeNotificationTextIn(String text, String sectionName) throws Throwable {
        String xpath = ".//div[contains(@class,'" + sectionName + "')][contains(text(),'" + text + "')]";
        waits.waitForElementVisibility(By.xpath(xpath));
    }

    @When("^I click element by text: \"(.*)\"$")
    public void iClickElementByText(String elementText) throws Throwable {
        String resolvedText = resolveVariablesInStepValue(elementText);
        String xpath = ".//label[text()='" + resolvedText + "'] | .//span[text()='" + resolvedText + "']";
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    @When("^I select today date for field: \"(.*)\"$")
    public void iSelectTodayDateForField(String fieldName) throws Throwable {
        iWaitForProcessingEnd();
        iClickButtonWithLabel("Today");
    }

    @When("^I assert that due date available in Audit Log$")
    public void iAssertThatDueDateAvailableInAuditLog() {
        String xpath = "//*/tbody/tr/td[@class='ACTION_DATE sorting_1']";
        waits.waitForElementVisibility(By.xpath(xpath));
        List<WebElement> datetext = driver.findElements(By.xpath(xpath));
        DateFormat dateformat = new SimpleDateFormat("MM/dd/yyyy");
        Date date = new Date();
        String date1 = dateformat.format(date);
        for (WebElement d : datetext) {
            if (d.getText().contains(date1)) {
                assertThat(d.getText().contains(date1)).isTrue();
            }
        }
    }

    @When("^I see links with text: \"([^\"]*)\"$")
    public void iSeeLinksWithText(String linkText) throws Throwable {
        try {
            try {
                driver.findElements(By.linkText(utils.getOrConvertValue(linkText)));
            } catch (StaleElementReferenceException ex) {
                driver.findElements(By.linkText(utils.getOrConvertValue(linkText)));
            }
        } catch (Exception e) {
            try {
                driver.findElements(By.partialLinkText(utils.getOrConvertValue(linkText)));
            } catch (StaleElementReferenceException ex) {
                driver.findElements(By.partialLinkText(utils.getOrConvertValue(linkText)));
            }
        }
        iWaitForProcessingEnd();
    }

    @When("^I do not see link with text: \"([^\"]*)\"$")
    public void iDoNotSeeLinkWithText(String text) throws Throwable {
        String xpath = ".//a[text()='" + text + "']";
        if (!driver.findElements(By.xpath(xpath)).isEmpty()) {
            throw new Exception(text + " was found while it should not be available.");
        }
        iWaitForProcessingEnd();
    }

    @When("I see links with title: \"(.*)\"$")
    public void iSeeLinksWithTitle(String title) {
        By elementXpath = By.xpath("//a[contains(@title,'" + title + "')]");
        waits.waitForElementVisibility(elementXpath);
        driver.findElements(elementXpath);
    }

    @When("I see link with title: \"(.*)\"$")
    public void iSeeLinkWithTitle(String title) {
        By elementXpath = By.xpath("//a[contains(@title,'" + title + "')]");
        waits.waitForElementVisibility(elementXpath);
        driver.findElement(elementXpath);
    }

    @Then("^I see values: \"([^\"]*)\" in field: \"([^\"]*)\"$")
    public void iSeeValuesInField(String value, String fieldName) throws Throwable {
        String xpath = ".//td[@class='"
                + fieldName + "' and text()='" + value + "'] | .//td[contains(text(),'" + value + "')]";
        waits.waitForElementVisibility(By.xpath(xpath));
        String convertedValue = utils.getOrConvertValue(value);
        assertThat(driver.findElements(By.xpath(xpath)).contains(convertedValue));
        iWaitForProcessingEnd();
    }

    @When("I clear and enter with alertid: \"(.*)\"$")
    public void iClearAndEnterWithAlertid(String alertid) throws Throwable {
        By elementXpath = By.xpath("//input[@title='Alert Identifier']");
        waits.waitForElementVisibility(elementXpath);
        driver.findElement(elementXpath).click();
        String all = Keys.chord(Keys.CONTROL, "a");
        driver.findElement(elementXpath).sendKeys(all);
        driver.findElement(elementXpath).clear();
        driver.findElement(elementXpath).sendKeys(alertid);
        iWaitForProcessingEnd();
    }

    @When("^I clear field Alert Identifier$")
    public void iClearFieldAlertIdentifier() throws Throwable {
        By elementXpath = By.xpath("//input[@title='Alert Identifier']");
        waits.waitForElementVisibility(elementXpath);
        driver.findElement(elementXpath).click();
        String all = Keys.chord(Keys.CONTROL, "a");
        driver.findElement(elementXpath).sendKeys(all);
        driver.findElement(elementXpath).clear();
        iWaitForProcessingEnd();
    }

    @When("^I click on Alert button on Summary Page$")
    public void iClickOnAlertButtonOnSummaryPage() throws Throwable {
        By elementXpath =
                By.xpath("(//div[contains(concat('',normalize-space(@id),' '),'outerSectionAMLCUST')]//a)[2]");
        waits.waitForElementToBeClickableAndClick(elementXpath);
        iWaitForProcessingEnd();
    }

    @When("^I enter double quotes value: \"(.*)\" to text field with Id : \"(.*)\"$")
    public void iEnterDoubleQuotesValueToTextFieldWithId(String value, String fieldId) throws Throwable {
        waits.waitForElementVisibility(By.id(fieldId));
        driver.findElement(By.id(fieldId)).clear();
        driver.findElement(By.id(fieldId)).sendKeys("\"" + value + "\"");
        iWaitForProcessingEnd();
    }

    @When("^I enter value: \"([^\"]*)\" to text field with ValueName: \"([^\"]*)\"$")
    public void iEnterValueToTextFieldWithValueName(String value, String fieldId) throws Throwable {
        waits.waitForElementVisibility(By.name(fieldId));
        driver.findElement(By.name(fieldId)).clear();
        driver.findElement(By.name(fieldId)).sendKeys(utils.getOrConvertValue(value));
        iWaitForProcessingEnd();
    }

    @When("I click on supplementary attributes : \"(.*)\"$")
    public void iClickOnSupplementaryAttributes(String title) {
        By elementXpath = By.xpath("(//table[contains(@class,'" + title + "')]//a)[3]");
        waits.waitForElementVisibility(elementXpath);
        driver.findElement(elementXpath).click();
    }

    @When("I \"(.*)\" link with title: \"(.*)\"$")
    public void iLinkWithTitle(String title, String fieldText) {
        if (fieldText.equals("see")) {
            By elementXpath = By.xpath("//a[contains(@title,'" + title + "')]");
            waits.waitForElementVisibility(elementXpath);
            driver.findElement(elementXpath);
        }
        if (fieldText.equals("donotsee")) {
            String xpath = "//a[contains(@title,'" + title + "')]";
            driver.findElements(By.xpath(xpath)).isEmpty();
        }
    }

    @When("I click link with title: \"(.*)\"$")
    public void iLinkClickWithTitle(String title) {
        String normalizedTitle = title.trim();
        List<String> titleCandidates = new ArrayList<>();
        titleCandidates.add(normalizedTitle);
        if (normalizedTitle.contains(":")) {
            titleCandidates.add(normalizedTitle.substring(normalizedTitle.indexOf(':') + 1).trim());
        }

        List<By> candidateLocators = new ArrayList<>();
        for (String candidate : titleCandidates) {
            String titleLiteral = asXpathLiteral(candidate);
            String lowerTitleLiteral = asXpathLiteral(candidate.toLowerCase(Locale.ROOT));
            candidateLocators.add(By.xpath("//a[contains(@title," + titleLiteral + ")]"));
            candidateLocators.add(By.xpath("//a[contains(@aria-label," + titleLiteral + ")]"));
            candidateLocators.add(By.xpath("//a[contains(normalize-space(.)," + titleLiteral + ")]"));
            candidateLocators.add(By.xpath("//td[contains(normalize-space(.)," + titleLiteral + ")]//a[1]"));
            candidateLocators.add(By.xpath("//a[contains(translate(@title,'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')," + lowerTitleLiteral + ")]"));
            candidateLocators.add(By.xpath("//a[contains(translate(normalize-space(.),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')," + lowerTitleLiteral + ")]"));
        }

        for (By locator : candidateLocators) {
            if (!driver.findElements(locator).isEmpty()) {
                waits.waitForElementToBeClickableAndClick(locator);
                return;
            }
        }

        throw new AssertionError("Could not find clickable link for title/text '" + normalizedTitle + "'. URL: "
                + driver.getCurrentUrl() + ", page title: " + driver.getTitle());
    }

    private String asXpathLiteral(String value) {
        if (!value.contains("'")) {
            return "'" + value + "'";
        }
        if (!value.contains("\"")) {
            return "\"" + value + "\"";
        }
        StringBuilder builder = new StringBuilder("concat(");
        String[] parts = value.split("'");
        for (int i = 0; i < parts.length; i++) {
            if (i > 0) {
                builder.append(", \"'\", ");
            }
            builder.append("'").append(parts[i]).append("'");
        }
        builder.append(")");
        return builder.toString();
    }

    @When("^I open section with text: \"([^\"]*)\" if it is not opened$")
    public void iOpenSectionWithTextIfItIsNotOpened(String text) {
        String expanded = "//a[contains(@class,'expanded')][contains(@id,'"
                + text.replaceAll("\\s+", "") + "')]";
        boolean isSectionOpened = driver.findElements(By.xpath(expanded)).isEmpty();
        if (isSectionOpened) {
            String collapsed = "//a[contains(@class,'collapsed')][contains(@id,'"
                    + text.replaceAll("\\s+", "") + "')]";
            driver.findElement(By.xpath(collapsed)).click();
        }
    }

    @Then("^I assert that button with label \"(.*)\" is present on Common NetReveal screen$")
    public void iAssertThatButtonWithLabelIsPresentOnCommonNetRevealScreen(String label) {
        By xpath = By.xpath("//span[text()='" + label + "']");
        assertThat(utils.isElementPresent(xpath)).isTrue();
    }

    @Then("I assert that I can see any element with text {string}")
    public void iAssertThatICanSeeAnyElementWithText(String text) {
        By xpath = By.xpath("//*[contains(text(),'" + text + "')]");
        assertThat(utils.isElementPresent(xpath)).isTrue();
    }

    @Then("I assert that I can see any element with the following texts")
    public void iAssertThatICanSeeAnyElementWithText(DataTable dataTable) {
        List<String> texts = dataTable.asList();
        for (String text : texts) {
            By xpath = By.xpath("//*[contains(text(),'" + text + "')]");
            assertThat(utils.isElementPresent(xpath)).isTrue();
        }
    }

    @Then("I assert that I cannot see any element with the following texts")
    public void iAssertThatICannotSeeAnyElementWithText(DataTable dataTable) {
        List<String> texts = dataTable.asList();
        for (String text : texts) {
            By xpath = By.xpath("//*[contains(text(),'" + text + "')]");
            assertThat(utils.isElementPresent(xpath)).isFalse();
        }
    }

    @Then("I assert that I can see any element with the following ids")
    public void iAssertThatICanSeeAnyElementWithIds(DataTable dataTable) {
        List<String> ids = dataTable.asList();
        for (String id : ids) {
            By elementId = By.id(id);
            assertThat(utils.isElementPresent(elementId)).isTrue();
        }
    }

    @Then("I assert that I can see the element in email preview {string}")
    public void iAssertThatICanSeeElementInXpath(String text) {
        By xpath = By.xpath("//*[@id=\"WLM_AddEmail_EimIntrow0\"]/td[4]/textarea[contains(text(),'" + text + "')]");
        assertThat(utils.isElementPresent(xpath)).isTrue();
    }

    @Then("I compare data from table and it contains")
    public void iCompareDataFromTableAndItContains(List<String> expectedDataList) {
        WebElement tableBody = driver.findElement(By.tagName("tbody"));
        List<WebElement> rows = tableBody.findElements(By.tagName("tr"));
        List<String> actualDataList = new ArrayList<>();

        for (WebElement row : rows) {
            List<WebElement> cols = row.findElements(By.tagName("td"));
            if (!cols.isEmpty()) {
                WebElement indexNameCol = cols.get(0);
                actualDataList.add(indexNameCol.getText());
            }
        }

        for (String expectedData : expectedDataList) {
            Assert.assertTrue(actualDataList.contains(expectedData));
        }
    }

    @Then("I get table with name {string} and store in TABLE_CONTENT")
    public void iGetTableWithNameAndStoreInTableContent(String tableName) {
        By tableXpath = By.xpath("//table[@id='" + tableName + "']");
        By nextButtonCriteria = By.xpath("//a[contains(@class, 'btn-toolNext') and @aria-label='Go To Next Page']");
        StringBuilder tableData = new StringBuilder();

        while (true) {
            WebElement tableElement = wait.until(ExpectedConditions.visibilityOfElementLocated(tableXpath));

            if (tableData.length() == 0) {
                List<WebElement> headerCells = tableElement.findElements(By.xpath(".//thead/tr/th"));
                String headerRowText = headerCells.stream().map(WebElement::getText).collect(Collectors.joining("\t"));
                tableData.append(headerRowText).append("\n");
            }

            List<WebElement> rows = tableElement.findElements(By.xpath(".//tbody/tr"));
            for (WebElement row : rows) {
                List<WebElement> cells = row.findElements(By.tagName("td"));
                String rowText = cells.stream().map(WebElement::getText).collect(Collectors.joining("\t"));
                tableData.append(rowText).append("\n");
            }
            List<WebElement> nextButtons = driver.findElements(nextButtonCriteria);
            if (nextButtons.isEmpty() || !nextButtons.get(0).isDisplayed()) {
                break;
            }
            nextButtons.get(0).click();
            wait.until(ExpectedConditions.stalenessOf(tableElement));
        }
        tableContent = tableData.toString();
        System.out.println("Extracted TABLE_CONTENT:\n" + tableContent);
    }

    @Then("I extract and compare value for row {string} with element {string}")
    public void iExtractAndCompareValueForRowWithElement(String rowName, String elementXpath) {
        String extractedValue = null;
        for (String line : tableContent.split("\n")) {
            if (line.startsWith(rowName)) {
                String[] parts = line.split("\t");
                if (parts.length > 1) {
                    extractedValue = parts[1].trim(); // Assume the desired value is in the second column
                    break;
                }
            }
        }

        if (extractedValue == null) {
            throw new AssertionError("No value found for row name: " + rowName);
        }
        WebElement element = wait.until(ExpectedConditions.visibilityOfElementLocated(By.xpath(elementXpath)));
        String websiteValue = element.getText().trim();

        assertThat(websiteValue).isEqualTo(extractedValue);
        System.out.println("Comparison successful: " + extractedValue + " equals " + websiteValue);
    }

    @Then("I extract data from table {string} for row {string} and column class {string} and store it")
    public void extractDataFromTableForRowAndColumnClassAndStoreIt(String tableName, String rowId, String columnClass) {
        By tableXpath = By.xpath("//table[@id='" + tableName + "']");
        WebElement tableElement = wait.until(ExpectedConditions.visibilityOfElementLocated(tableXpath));
        By rowXpath = By.xpath(".//tbody/tr[@id='" + rowId + "']");
        WebElement rowElement = tableElement.findElement(rowXpath);
        WebElement cellElement = rowElement.findElement(By.className(columnClass));

        extractedData = cellElement.getText();

        System.out.println("Data extracted from table '" + tableName + "', row '" + rowId + "', column class '" + columnClass + "': " + extractedData);
    }

    @Then("^I enter extracted data to text field with Id: \"([^\"]*)\"$")
    public void iEnterExtractedDataToTextFieldWithId(String fieldId) throws Throwable {
        if (extractedData == null || extractedData.isEmpty()) {
            throw new IllegalStateException("No data extracted to enter into the text field.");
        }
        waits.waitForElementVisibility(By.id(fieldId));
        WebElement textField = driver.findElement(By.id(fieldId));
        textField.clear();
        textField.sendKeys(extractedData);
        iWaitForProcessingEnd();
    }

    @Then("I extract and verify the presence of values in the table")
    public void iExtractAndVerifyPresenceOfValuesInTheTable(DataTable dataTable) {
        List<Map<String, String>> fieldValues = dataTable.asMaps(String.class, String.class);

        String[] lines = tableContent.split("\n");
        boolean rowWithAllValuesFound = false;
        boolean successfullyParsed = false;

        for (String line : lines) {
            String[] parts = line.split("\t");
            successfullyParsed = successfullyParsed || (parts.length > 1);

            boolean allMatch = true;
            for (Map<String, String> fieldValue : fieldValues) {
                String rawValue = fieldValue.get("value");
                String value = substituteVariables(rawValue, scenarioDataContainer); // <-- VARIABLE RESOLVE
                boolean foundInRow = false;

                for (String part : parts) {
                    if (part.trim().equals(value)) {
                        foundInRow = true;
                        break;
                    }
                }
                if (!foundInRow) {
                    allMatch = false;
                    break;
                }
            }
            if (allMatch) {
                rowWithAllValuesFound = true;
                break;
            }
        }
        if (!successfullyParsed) {
            throw new AssertionError("Failed to parse table content correctly.");
        }
        if (!rowWithAllValuesFound) {
            throw new AssertionError("No row contains all field-value pairs together.");
        }
        System.out.println("All field-value pairs were found in the same row.");
    }

    @Then("I extract and verify the absence of values in the table")
    public void iExtractAndVerifyAbsenceOfValuesInTheTable(DataTable dataTable) {
        List<Map<String, String>> fieldValues = dataTable.asMaps(String.class, String.class);

        String[] lines = tableContent.split("\n");
        boolean successfullyParsed = false;

        for (String line : lines) {
            String[] parts = line.split("\t");
            successfullyParsed = successfullyParsed || (parts.length > 1);

            boolean allMatch = true;
            for (Map<String, String> fieldValue : fieldValues) {
                String rawValue = fieldValue.get("value");
                String value = substituteVariables(rawValue, scenarioDataContainer); // <-- VARIABLE RESOLVE
                boolean foundInRow = false;

                for (String part : parts) {
                    if (part.trim().equals(value)) {
                        foundInRow = true;
                        break;
                    }
                }
                if (!foundInRow) {
                    allMatch = false;
                    break;
                }
            }
            if (allMatch) {
                throw new AssertionError("Unexpected: Row contains all specified values together: " + line);
            }
        }

        if (!successfullyParsed) {
            throw new AssertionError("Failed to parse table content correctly.");
        }
        System.out.println("Verified: No row contains all specified field-value pairs together.");
    }

    @Then("^I see only following values in dropdown field \"([^\"]*)\" without duplicates:$")
    public void iSeeOnlyFollowingValuesInDropdownFieldWithoutDuplicates(String dropdownId, List<Map<String, String>> valueList) throws Throwable {
        if (valueList.isEmpty()) {
            throw new IllegalArgumentException("The value list can't be empty.");
        }

        // Locate the dropdown container using its ID
        WebElement dropdownField = driver.findElement(By.id(dropdownId));

        // Find all the <li> elements inside the <ul> that represent the dropdown options
        List<WebElement> allOptions = dropdownField.findElements(By.tagName("li"));
        List<String> actualValues = new ArrayList<>();

        Set<String> duplicateCheckSet = new HashSet<>();
        for (WebElement option : allOptions) {
            String optionText = option.getText().trim();
            if (!optionText.isEmpty()) {
                if (!duplicateCheckSet.add(optionText)) {
                    throw new AssertionError("Duplicate value found in the dropdown: " + optionText);
                }
                actualValues.add(optionText);
            }
        }

        // Extract expected values from the input list
        List<String> expectedValues = new ArrayList<>();
        for (Map<String, String> valueRow : valueList) {
            expectedValues.add(valueRow.get("VALUE"));
        }

        // Debugging: Print expected and actual values
        System.out.println("Expected values: " + expectedValues);
        System.out.println("Actual values: " + actualValues);

        // Validate that actual and expected values match
        if (!(actualValues.containsAll(expectedValues) && expectedValues.containsAll(actualValues))) {
            throw new AssertionError("All and only the expected values are not present in the dropdown.");
        }
    }


    @Then("^I select value: \"([^\"]*)\" from dropdown list with id: \"([^\"]*)\"$")
    public void iSelectValueFromDropdownListWithId(String value, String dropdownId) throws Throwable {
        // Wait for the dropdown element to be visible using its ID
        waits.waitForElementVisibility(By.id(dropdownId));

        // Locate the dropdown container using its ID
        WebElement dropdownContainer = driver.findElement(By.id(dropdownId));

        // Find all <li> elements that act as dropdown options
        List<WebElement> allOptions = dropdownContainer.findElements(By.className("ui-menu-item"));

        // Initialize a flag to track whether the value was found
        boolean valueFound = false;

        // Iterate over each <li> to find and select the one with a matching hidden value
        for (WebElement option : allOptions) {
            // Find the hidden input within the <li>
            WebElement hiddenInput = option.findElement(By.tagName("input"));

            // Check if the hidden input's value matches the desired value
            if (hiddenInput.getAttribute("value").equals(value)) {
                // Click the <a> element within this <li>
                WebElement link = option.findElement(By.tagName("a"));
                link.click();
                valueFound = true;
                break;
            }
        }

        if (!valueFound) {
            throw new NoSuchElementException("The value '" + value + "' was not found in the dropdown.");
        }

        // Wait for any processing that occurs after selection to finish
        iWaitForProcessingEnd();
    }


    @Then("I extract data from table {string} for row {string} and store it")
    public void extractDataFromTableForRowAndStoreIt(String tableName, String rowId) {
        // Define the XPath to locate the table by its ID
        By tableXpath = By.xpath("//table[@id='" + tableName + "']");
        // Wait for the table to become visible on the page
        WebElement tableElement = wait.until(ExpectedConditions.visibilityOfElementLocated(tableXpath));

        // Define the XPath to locate the specific row within the table body by its ID
        By rowXpath = By.xpath(".//tbody/tr[@id='" + rowId + "']");
        // Find the specified row element
        WebElement rowElement = tableElement.findElement(rowXpath);

        // Extract all cell data in the specified row
        List<WebElement> cells = rowElement.findElements(By.tagName("td"));
        StringBuilder extractedDataBuilder = new StringBuilder();

        // Iterate through each cell and append its text content to a StringBuilder
        for (WebElement cell : cells) {
            extractedDataBuilder.append(cell.getText()).append(" ");
        }

        // Trim the trailing space and store the result in a variable
        extractedRow = extractedDataBuilder.toString().trim();

        // Output the extracted data for verification or logging purposes
        System.out.println("Data extracted from table '" + tableName + "', row '" + rowId + "': " + extractedRow);
    }


    @Then("I check if value from element {string} exists in extracted row")
    public void checkValueFromElementExistsInExtractedRow(String elementXpath) {
        // Check if extractedRow has been set properly
        if (extractedRow == null || extractedRow.isEmpty()) {
            throw new IllegalStateException("extractedRow is not set or is empty. Ensure data is extracted before running this check.");
        }

        // Locate the HTML element to compare using the provided XPath
        WebElement element = wait.until(ExpectedConditions.visibilityOfElementLocated(By.xpath(elementXpath)));
        String elementText = element.getText().trim();

        // Check if the element's text is contained within the extracted row data
        boolean containsValue = extractedRow.contains(elementText);

        // Output the result for verification or logging purposes
        if (containsValue) {
            System.out.println("Value '" + elementText + "' found in the extracted row.");
        } else {
            System.out.println("Value '" + elementText + "' NOT found in the extracted row.");
        }
    }


    @Then("^I click on element with XPath: \"([^\"]*)\"$")
    public void iClickOnElementWithXPath(String xpath) throws Throwable {
        String resolvedXpath = resolveVariablesInStepValue(xpath);
        try {
            // Wait for element to be visible before attempting to click
            WebElement element = wait.until(ExpectedConditions.visibilityOfElementLocated(By.xpath(resolvedXpath)));
            waits.waitForElementToBeClickableAndClick(element);
            iWaitForProcessingEnd();
        } catch (TimeoutException e) {
            String errorMsg = "Timeout: Element not visible within timeout period for XPath: " + resolvedXpath;
            System.out.println(errorMsg);
            throw new AssertionError(errorMsg, e);
        } catch (NoSuchElementException e) {
            String errorMsg = "Element not found for XPath: " + resolvedXpath;
            System.out.println(errorMsg);
            throw new AssertionError(errorMsg, e);
        } catch (Exception e) {
            String errorMsg = "An error occurred while clicking on the element with XPath: " + resolvedXpath;
            System.out.println(errorMsg);
            throw new AssertionError(errorMsg, e);
        }
    }

    private String resolveVariablesInStepValue(String rawValue) throws NoSuchFieldException {
        Matcher matcher = Pattern.compile("([A-Za-z0-9_]+->)").matcher(rawValue);
        StringBuffer resolved = new StringBuffer();
        while (matcher.find()) {
            String replacement = utils.getOrConvertValue(matcher.group(1));
            matcher.appendReplacement(resolved, Matcher.quoteReplacement(replacement));
        }
        matcher.appendTail(resolved);
        return resolved.toString();
    }

    @Then("^I hover over element with title: \"([^\"]*)\" and extract list using xpath: \"([^\"]*)\"$")
    public void iHoverOverElementAndExtractList(String title, String listElementXpath) {
        String hoverElementXpath = String.format("//a[@title='%s']", title);
        waits.waitForElementVisibility(By.xpath(hoverElementXpath));
        WebElement elementToHover = driver.findElement(By.xpath(hoverElementXpath));

        Actions action = new Actions(driver);
        action.moveToElement(elementToHover).pause(3000).perform();

        waits.waitForElementVisibility(By.xpath(listElementXpath));
        List<WebElement> listElements = driver.findElements(By.xpath(listElementXpath + "/li/a/span"));
        extractedList = listElements.stream().map(WebElement::getText).collect(Collectors.toList());
    }

    @Then("^I hover over element using xpath: \"([^\"]*)\" and extract list using xpath: \"([^\"]*)\"$")
    public void iHoverOverElementUsingXpathAndExtractList(String hoverElementXpath, String listElementXpath) {
        waits.waitForElementVisibility(By.xpath(hoverElementXpath));
        WebElement elementToHover = driver.findElement(By.xpath(hoverElementXpath));

        Actions action = new Actions(driver);
        action.moveToElement(elementToHover).pause(3000).perform();

        waits.waitForElementVisibility(By.xpath(listElementXpath));
        List<WebElement> listElements = driver.findElements(By.xpath(listElementXpath + "/li/a/span"));
        extractedList = listElements.stream().map(WebElement::getText).collect(Collectors.toList());
    }

    @Then("I assert that I can see any button with the following XPath {string}")
    public void iAssertThatICanSeeAnyButtonWithXPath(String xpathExpression) {
        // Use the provided XPath expression to locate the button
        By xpath = By.xpath(xpathExpression);
        boolean isPresent = utils.isElementPresent(xpath);
        assertThat(isPresent).isTrue();
    }

    @Then("^I hover over element using xpath: \"([^\"]*)\" and click element using xpath: \"([^\"]*)\"$")
    public void iHoverOverElementUsingXpathAndClickElement(String hoverElementXpath, String clickElementXpath) {
        waits.waitForElementVisibility(By.xpath(hoverElementXpath));
        WebElement elementToHover = driver.findElement(By.xpath(hoverElementXpath));

        Actions action = new Actions(driver);
        action.moveToElement(elementToHover).pause(3000).perform();
        waits.waitForElementVisibility(By.xpath(clickElementXpath));
        WebElement elementToClick = driver.findElement(By.xpath(clickElementXpath));
        elementToClick.click();
    }

    @Then("I compare extracted list and it contains")
    public void iCompareExtractedListAndItContains(List<String> expectedDataList) {
        if (extractedList == null) {
            throw new IllegalStateException("The extracted list is null. Ensure the hover over method has been called.");
        }
        if (extractedList.size() != expectedDataList.size()) {
            System.out.println("The extracted list and expected list do not have the same number of elements.");
            throw new AssertionError("The sizes of the extracted and expected lists are different.");
        }

        List<String> modifiableExtractedList = new ArrayList<>(extractedList);
        List<String> modifiableExpectedDataList = new ArrayList<>(expectedDataList);

        Collections.sort(modifiableExtractedList);
        Collections.sort(modifiableExpectedDataList);

        boolean areEqual = modifiableExtractedList.equals(modifiableExpectedDataList);

        if (areEqual) {
            System.out.println("The extracted list matches the expected list.");
        } else {
            System.out.println("The extracted list does not match the expected list.");
        }

        Assert.assertEquals(modifiableExpectedDataList, modifiableExtractedList, "The extracted list does not match the expected list.");
    }

    @Then("I assert that I can see any element with text {string} at XPath {string}")
    public void iAssertThatICanSeeAnyElementWithTextAtXPath(String text, String xpathExpression) {
        if (text == null || text.isEmpty()) {
            throw new IllegalArgumentException("Text to be searched for cannot be null or empty.");
        }
        if (xpathExpression == null || xpathExpression.isEmpty()) {
            throw new IllegalArgumentException("XPath expression cannot be null or empty.");
        }
        By xpath = By.xpath(xpathExpression + "[contains(text(),'" + text + "')]");
        boolean isElementPresent = utils.isElementPresent(xpath);
        assertWithMessage("An element with text \"%s\" should be present at XPath \"%s\".", text, xpathExpression)
                .that(isElementPresent)
                .isTrue();
    }

    @Then("I get table with name {string} and check if provided columns exists")
    public void iGetTableWithNameAndCheckIfProvidedColumnsExists(String tableName, DataTable columnsTable) {
        By tableXpath = By.xpath("//table[@id='" + tableName + "']");
        WebElement tableElement = wait.until(ExpectedConditions.visibilityOfElementLocated(tableXpath));

        List<WebElement> headerCells = tableElement.findElements(By.xpath(".//thead/tr/th"));
        List<String> actualHeaders = new ArrayList<>();

        for (WebElement th : headerCells) {
            try {
                // If there's an <a> in the th, extract its first text node only
                WebElement aElement = th.findElement(By.tagName("a"));
                String header = (String) ((JavascriptExecutor) ((WrapsDriver) th).getWrappedDriver())
                        .executeScript("return arguments[0].childNodes[0].textContent.trim();", aElement);
                header = header.trim().replaceAll("\\s+", " "); // normalize whitespace
                actualHeaders.add(header);
            } catch (NoSuchElementException e) {
                // No <a> found, fallback to basic text
                String header = th.getText().trim().replaceAll("\\s+", " ");
                actualHeaders.add(header);
            }
        }

        // DEBUG: See what you actually extracted
        System.out.println("Headers found: " + actualHeaders);

        List<String> expectedColumns = columnsTable.asList(String.class);
        for (String expectedColumn : expectedColumns) {
            if (!actualHeaders.contains(expectedColumn.trim())) {
                throw new AssertionError("Expected column not found in table headers: " + expectedColumn);
            }
        }
        System.out.println("All provided columns were found in the table headers.");
    }

    @Then("I get the Alert ID from the first Alert on the All Alerts Page")
    public void getAlertIdFromFirstAlert() {
        ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
        By processingTableLocator = By.xpath(".//div[contains(@class, 'dataTables_processing')]");
        By firstNotLockedAlertLocator = By.xpath("(//td[contains(@class,'ALERT_IDENTIFIER')]"
                + "[not(preceding-sibling::td[@class=' ROW_LOCK']/img)]//a)[1]");

        WebDriverWait wait = new WebDriverWait(driver, 5);  // Adjust the timeout as needed
        wait.until(ExpectedConditions.invisibilityOfElementLocated(processingTableLocator));

        WebElement firstNotLockedAlert = wait.until(ExpectedConditions.visibilityOfElementLocated(firstNotLockedAlertLocator));
        String alertId = firstNotLockedAlert.getText();

        scenarioDataContainer.putValue("alertId", alertId);
    }

    @Then("^I enter remembered value into field with id \"([^\"]*)\"$")
    public void enterRememberedValueIntoFieldWithId(String fieldId) {
        String alertId = scenarioDataContainer.getValue("alertId");
        By fieldLocator = By.id(fieldId);
        waits.waitForElementVisibility(fieldLocator);
        WebElement inputField = driver.findElement(fieldLocator);
        inputField.clear();

        inputField.sendKeys(alertId);
    }

    @Then("^I see value: \"([^\"]*)\" in element with xpath: \"([^\"]*)\"$")
    public void iSeeValueInElementWithXpath(String value, String xpath) throws Throwable {
        waits.waitForElementVisibility(By.xpath(xpath));
        String convertedValue = utils.getOrConvertValue(value);
        String elementText = driver.findElement(By.xpath(xpath)).getText();
        String elementValue = driver.findElement(By.xpath(xpath)).getAttribute("value");

        assertTrue("Element text nor value does not contain expected value",
                (elementText != null && elementText.contains(convertedValue))
                        || (elementValue != null && elementValue.contains(convertedValue))
        );
        iWaitForProcessingEnd();
    }

    @Then("I extract data from table {string} for row XPath {string} and column class {string} and store it")
    public void extractDataFromTableForRowXPathAndColumnClassAndStoreIt(String tableName, String rowFullXPath, String columnClass) {
        // Locate the table using its name
        By tableXpath = By.xpath("//table[@id='" + tableName + "']");
        WebElement tableElement = wait.until(ExpectedConditions.visibilityOfElementLocated(tableXpath));

        // Locate the row using the provided full XPath expression
        By rowXpath = By.xpath(rowFullXPath);
        WebElement rowElement = tableElement.findElement(rowXpath);

        // Locate the cell using the provided column class
        WebElement cellElement = rowElement.findElement(By.className(columnClass));

        // Extract text from the cell element
        extractedData = cellElement.getText();

        // Print the extracted data for debugging purposes
        System.out.println("Data extracted from table '" + tableName + "', row XPath '" + rowFullXPath + "', column class '" + columnClass + "': " + extractedData);
    }

    @Then("I assert table with name {string} has at least one row")
    public void iAssertTableWithNameHasAtLeastOneRow(String tableName) {
        iAssertTableWithNameHasAtLeastRows(tableName, 1);
    }

    @Then("I assert table with name {string} has at least {int} rows")
    public void iAssertTableWithNameHasAtLeastRows(String tableName, int minimumRowCount) {
        By tableXpath = By.xpath("//table[@id='" + tableName + "']");
        By nextButtonCriteria = By.xpath("//a[contains(@class, 'btn-toolNext') and @aria-label='Go To Next Page']");

        try {
            // Wait for the table to be visible
            WebElement tableElement = wait.until(ExpectedConditions.visibilityOfElementLocated(tableXpath));

            long endTime = System.currentTimeMillis() + 10000; // 10 seconds timeout
            List<WebElement> rows = tableElement.findElements(By.xpath(".//tbody/tr"));

            while (rows.size() < minimumRowCount && System.currentTimeMillis() < endTime) {
                // Try to paginate if next button is present & displayed
                List<WebElement> nextButtons = driver.findElements(nextButtonCriteria);
                if (!nextButtons.isEmpty() && nextButtons.get(0).isDisplayed()) {
                    nextButtons.get(0).click();
                    wait.until(ExpectedConditions.stalenessOf(tableElement)); // Wait for table to refresh
                    tableElement = wait.until(ExpectedConditions.visibilityOfElementLocated(tableXpath));
                    rows = tableElement.findElements(By.xpath(".//tbody/tr"));
                } else {
                    // No more pages -- wait a bit and retry (maybe data is loading)
                    try {
                        Thread.sleep(1000); // Sleep 1s before retrying
                    } catch (InterruptedException e) {
                        // Restore interrupted status
                        Thread.currentThread().interrupt();
                    }
                    // Re-fetch rows in the (possibly same) table
                    rows = tableElement.findElements(By.xpath(".//tbody/tr"));
                }
            }

            assertTrue(
                    "Expected at least " + minimumRowCount + " rows in table '" + tableName + "' but found " + rows.size() + " after waiting 10 seconds.",
                    rows.size() >= minimumRowCount);
        } catch (TimeoutException e) {
            String errorMsg = "Table with id '" + tableName + "' was not visible. Current URL: " + driver.getCurrentUrl() + ", Page title: " + driver.getTitle();
            System.out.println(errorMsg);
            System.out.println("Page source length: " + driver.getPageSource().length());
            throw new AssertionError(errorMsg, e);
        }
    }

    @Then("I assert table with name {string} has at least one row with better error handling")
    public void iAssertTableWithNameHasAtLeastOneRowWithErrorHandling(String tableName) {
        By tableXpath = By.xpath("//table[@id='" + tableName + "']");
        
        try {
            // Wait for the table to be visible with better error reporting
            WebElement tableElement = wait.until(ExpectedConditions.visibilityOfElementLocated(tableXpath));
            List<WebElement> rows = tableElement.findElements(By.xpath(".//tbody/tr"));
            
            if (rows.isEmpty()) {
                String errorMsg = "Table '" + tableName + "' has no rows. Current URL: " + driver.getCurrentUrl() + ", Page title: " + driver.getTitle();
                System.out.println(errorMsg);
                throw new AssertionError(errorMsg);
            }
        } catch (TimeoutException e) {
            String errorMsg = "Table with id '" + tableName + "' not found. Current URL: " + driver.getCurrentUrl() + ", Page title: " + driver.getTitle();
            System.out.println(errorMsg);
            throw new AssertionError(errorMsg, e);
        }
    }

    @Then("I extract batch name from first row of table {string} and store it")
    public void extractBatchNameFromFirstRow(String tableId) {
        WebElement table = wait.until(ExpectedConditions.visibilityOfElementLocated(By.id(tableId)));

        // Find header cells - try multiple XPath patterns for flexibility
        List<WebElement> headers = table.findElements(By.xpath(".//th"));
        int batchNameColIndex = -1;

        // If no headers found with .//th, try tr/th pattern
        if (headers.isEmpty()) {
            headers = table.findElements(By.xpath(".//tr/th"));
        }

        for (int i = 0; i < headers.size(); i++) {
            if (headers.get(i).getText().trim().equalsIgnoreCase("Batch Name")) {
                batchNameColIndex = i + 1; // XPath is 1-based
                break;
            }
        }
        if (batchNameColIndex == -1) {
            System.out.println("'Batch Name' column not found! Available headers: " + headers.stream().map(WebElement::getText).collect(java.util.stream.Collectors.toList()));
            throw new RuntimeException("'Batch Name' column not found!");
        }

        // Get the first data row - try multiple patterns for flexibility
        WebElement firstRow = null;
        try {
            // Try tbody/tr[1] first
            firstRow = table.findElement(By.xpath(".//tbody/tr[1]"));
        } catch (org.openqa.selenium.NoSuchElementException e) {
            try {
                // Try tr[1] directly (after skipping header row)
                List<WebElement> allRows = table.findElements(By.xpath(".//tr"));
                if (allRows.size() > 1) {
                    firstRow = allRows.get(1); // Skip header row at index 0
                } else if (allRows.size() > 0) {
                    firstRow = allRows.get(0); // Use first row if only one exists
                }
            } catch (Exception ex) {
                System.out.println("Unable to find any row in table with multiple patterns");
                throw new RuntimeException("Could not locate first data row in table!", ex);
            }
        }

        if (firstRow == null) {
            throw new RuntimeException("First data row not found in table!");
        }

        // Try to find batch name cell - handle case where row has fewer columns than header
        WebElement batchNameCell = null;
        try {
            batchNameCell = firstRow.findElement(By.xpath("./td[" + batchNameColIndex + "]"));
        } catch (org.openqa.selenium.NoSuchElementException e) {
            // Fallback: get all cells and try to match by position or content
            List<WebElement> cells = firstRow.findElements(By.xpath(".//td"));
            System.out.println("Warning: Row has " + cells.size() + " cells, but looking for column " + batchNameColIndex);
            if (cells.size() >= batchNameColIndex) {
                batchNameCell = cells.get(batchNameColIndex - 1);
            } else if (!cells.isEmpty()) {
                // Use the last cell as fallback
                System.out.println("Using last cell as fallback for batch name");
                batchNameCell = cells.get(cells.size() - 1);
            }
        }

        if (batchNameCell == null) {
            throw new RuntimeException("Could not locate batch name cell in row!");
        }

        extractedData = batchNameCell.getText();
        System.out.println("Batch Name extracted from first row: " + extractedData);
    }

    @When("^I click link in the field with (.+) in the table with id (.+)$")
    public void iClickLinkInFieldWithXpathInTableWithId(String fieldXpath, String tableId) {
        String finalXpath = "//table[@id='" + tableId + "']" + fieldXpath;
        String overlayId = tableId + "_processing";
        JavascriptExecutor js = (JavascriptExecutor) driver;
        try {
            // The DataTables "processing" overlay can occasionally stay visible on
            // slower environments even after the re-draw has finished, so we do a
            // best-effort wait for it to disappear but never fail on that alone.
            try {
                new WebDriverWait(driver, 20)
                        .until(ExpectedConditions.invisibilityOfElementLocated(By.id(overlayId)));
            } catch (TimeoutException overlayStillVisible) {
                logger.warn("Processing overlay '" + overlayId
                        + "' still visible; proceeding to click the link anyway.");
            }

            // Wait for the target link to be present in the DOM (up to 60s while
            // the filtered table finishes rendering), then click it. A JavaScript
            // click is used as a fallback so a lingering overlay cannot intercept it.
            WebElement link = new WebDriverWait(driver, 60)
                    .until(ExpectedConditions.presenceOfElementLocated(By.xpath(finalXpath)));
            js.executeScript("arguments[0].scrollIntoView({block:'center'});", link);
            try {
                new WebDriverWait(driver, 10)
                        .until(ExpectedConditions.elementToBeClickable(By.xpath(finalXpath)));
                link.click();
            } catch (WebDriverException clickBlocked) {
                // Element not normally clickable (e.g. overlay intercept or stale) -> JS click.
                WebElement freshLink = driver.findElement(By.xpath(finalXpath));
                js.executeScript("arguments[0].click();", freshLink);
            }
            // Wait for page to finish processing after the click/navigation
            try {
                iWaitForProcessingEnd();
            } catch (Throwable e) {
                logger.warn("Error waiting for processing to end after link click", e);
            }
        } catch (Exception e) {
            throw new AssertionError("Unable to click link with XPath: " + finalXpath, e);
        }
    }

    @Then("^I enter the remembered customerId into the field with xpath \"([^']*)\"$")
    public void enterRememberedCustomerIdIntoField(String xpath) {
        String customerId = CommonDataHolder.getInstance().getCustomerId();
        logger.info("Entering remembered customer ID: " + customerId + " into field with xpath: " + xpath);
        WebElement inputField = driver.findElement(By.xpath(xpath));
        inputField.clear();
        inputField.sendKeys(customerId);
    }

    @Then("I assert that element in {string} is equal to element in {string}")
    public void iAssertThatElementIsEqualToElement(String xpath1, String xpath2) {
        WebElement element1 = driver.findElement(By.xpath(xpath1));
        WebElement element2 = driver.findElement(By.xpath(xpath2));

        String text1 = element1.getText();
        String text2 = element2.getText();
        System.out.println("Comparing elements:");
        System.out.println("Element 1 [xpath: " + xpath1 + "] has text: \"" + text1 + "\"");
        System.out.println("Element 2 [xpath: " + xpath2 + "] has text: \"" + text2 + "\"");

        assertThat(text1).isEqualTo(text2);
        System.out.println("Assertion passed: Both elements have equal text.");
    }

    @When("^I click on checkbox with id: \"([^\"]*)\"$")
    public void iClickOnCheckBoxWithId(String checkboxId) throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, 10);
        try {
            WebElement checkbox = wait.until(ExpectedConditions.elementToBeClickable(By.id(checkboxId)));
            checkbox.click();
        } catch (ElementClickInterceptedException e) {
            WebElement checkbox = driver.findElement(By.id(checkboxId));
            JavascriptExecutor js = (JavascriptExecutor) driver;
            js.executeScript("arguments[0].click();", checkbox);
        }
        iWaitForProcessingEnd();
    }

    @Then("I should see message: {string}")
    public void iShouldSeeErrorMessage(String expectedMessage) {
        WebDriverWait wait = new WebDriverWait(driver, 10);

        // List common selectors where error messages are likely to appear
        List<By> errorSelectors = List.of(
                By.cssSelector(".ab-notification.error"),
                By.cssSelector("[role='alert']"),
                By.cssSelector("[role='alertdialog']"),
                By.cssSelector(".error"),
                By.cssSelector(".validation"),
                By.id("ab-notification-description")
        );

        boolean found = false;
        for (By selector : errorSelectors) {
            try {
                WebElement errorElement = wait.until(ExpectedConditions.visibilityOfElementLocated(selector));
                String errorText = errorElement.getText();
                // Normalize whitespace if needed
                String normalizedText = errorText.replaceAll("\\s+", " ").trim();
                System.out.println("Found text: '" + normalizedText + "' with selector: " + selector);
                if (normalizedText.contains(expectedMessage)) {
                    found = true;
                    break;
                }
            } catch (Exception ignored) {
                // ignore and try next selector
            }
        }

        assertThat(found).isTrue(); // or use JUnit's assertTrue for a custom message
    }

    @When("^I select outcome value: \"([^\"]*)\" from dropdown list with id: \"([^\"]*)\"$")
    public void iSelectOutcomeValueFromDropdownListWithId(String visibleText, String dropdownId) {
        // Wait for the dropdown to be visible
        WebDriverWait wait = new WebDriverWait(driver, 10);
        WebElement dropdownElement = wait.until(
                ExpectedConditions.visibilityOfElementLocated(By.id(dropdownId))
        );

        // Use Selenium's Select class to interact with the dropdown
        Select select = new Select(dropdownElement);

        // Attempt to select the option by visible text
        try {
            select.selectByVisibleText(visibleText.trim());
        } catch (NoSuchElementException e) {
            throw new NoSuchElementException(
                    String.format("The value '%s' was not found in the dropdown with id '%s'.", visibleText, dropdownId)
            );
        }
    }

    @When("I scroll internal section to the element with id: \"([^\"]*)\"$")
    public void iScrollInternalSectionToElementWithId(String elementId) {
        // Switch to the iframe first
        WebElement iframe = driver.findElement(By.cssSelector("iframe[src*='exportData.do']"));
        driver.switchTo().frame(iframe);

        // Now scroll the section inside the iframe
        WebElement element = driver.findElement(By.id(elementId));
        ((JavascriptExecutor) driver).executeScript(
                "arguments[0].scrollIntoView({block: 'center'});", element
        );

        // Switch back to the default content if needed
        driver.switchTo().defaultContent();
    }

    // Switch to the iframe containing the export button, click the element, then switch back
    @When("^I click export button by id: \"([^\"]*)\"$")
    public void iClickExportButtonById(String elementId) throws Throwable {
        // Locate the iframe by its src attribute (adjust selector if needed)
        WebElement iframe = driver.findElement(By.cssSelector("iframe[src*='exportData.do']"));
        driver.switchTo().frame(iframe);

        waits.waitForElementVisibility(By.id(elementId));
        WebElement element = driver.findElement(By.id(elementId));
        if (!element.isDisplayed() || !element.isEnabled()) {
            throw new IllegalStateException("Element with id '" + elementId + "' is not visible or not enabled.");
        }
        element.click();
        iWaitForProcessingEnd();

        // Switch back to the main page content
        driver.switchTo().defaultContent();
    }

    @Then("^I check that text field with Id: \"([^\"]*)\" has \"([^\"]*)\" characters$")
    public void iCheckTextFieldCharacterCount(String fieldId, int expectedCount) {
        waits.waitForElementVisibility(By.id(fieldId));
        String fieldValue = driver.findElement(By.id(fieldId)).getAttribute("value");
        int actualCount = fieldValue != null ? fieldValue.length() : 0;
        assertEquals("Character count does not match.", expectedCount, actualCount);
    }

    @Then("I should not see any error message")
    public void iShouldNotSeeAnyErrorMessage() {
        WebDriverWait wait = new WebDriverWait(driver, 2);

        List<By> errorSelectors = List.of(
                By.cssSelector(".ab-notification.error"),
                By.cssSelector("[role='alert']"),
                By.cssSelector("[role='alertdialog']"),
                By.cssSelector(".error"),
                By.cssSelector(".validation"),
                By.id("ab-notification-description")
        );

        boolean errorFound = false;
        for (By selector : errorSelectors) {
            List<WebElement> elements = driver.findElements(selector);
            for (WebElement el : elements) {
                if (el.isDisplayed() && !el.getText().trim().isEmpty()) {
                    errorFound = true;
                    System.out.println("Unexpected error message found: '" + el.getText() + "' with selector: " + selector);
                }
            }
        }
        assertFalse("An error message was displayed on the page.", errorFound);
    }

    @When("^I select the checkbox for (\\d+) rows with status \"([^\"]*)\" in table id \"([^\"]*)\"$")
    public void iSelectCheckboxesForStatusInTable(int count, String expectedStatus, String tableId) throws Throwable {
        List<WebElement> rows = driver.findElements(By.xpath("//table[@id='" + tableId + "']/tbody/tr"));
        List<WebElement> headers = driver.findElements(By.xpath("//table[@id='" + tableId + "']/thead/tr[last()]/th"));
        int statusColIndex = -1;
        for (int i = 0; i < headers.size(); i++) {
            if (headers.get(i).getText().trim().equalsIgnoreCase("Status")) {
                statusColIndex = i + 1;
                break;
            }
        }
        if (statusColIndex == -1) {
            throw new Exception("Status column not found!");
        }

        int selected = 0;
        for (WebElement row : rows) {

            System.out.println("Status Column Index = " + statusColIndex);

            List<WebElement> cols = row.findElements(By.tagName("td"));
            System.out.println("Row TD Count = " + cols.size());

            if (cols.size() < statusColIndex) {
                continue;
            }

            WebElement statusCell = row.findElement(By.xpath("td[" + statusColIndex + "]"));
            String statusText = statusCell.getText().trim();

            if (statusText.equalsIgnoreCase(expectedStatus)) {
                WebElement checkbox = row.findElement(By.xpath("td[1]//input[@type='checkbox']"));
                if (!checkbox.isSelected()) {
                    ((JavascriptExecutor) driver).executeScript("arguments[0].click();", checkbox);
                }
                selected++;
                if (selected == count) {
                    break;
                }
            }
        }
        if (selected < count) {
            throw new Exception("Only " + selected + " rows found with status: " + expectedStatus);
        }
    }

    @When("^I select the checkbox for (\\d+) rows with status \"([^\"]*)\" and source \"([^\"]*)\" in table id \"([^\"]*)\"$")
    public void iSelectCheckboxesForStatusAndSourceInTable(int count, String expectedStatus, String expectedSource, String tableId) throws Throwable {
        List<WebElement> headers = Collections.emptyList();
        int statusColIndex = -1;
        int sourceColIndex = -1;

        // Wait for dynamic table headers to be visible after Search refresh.
        for (int attempt = 0; attempt < 10; attempt++) {
            headers = driver.findElements(By.xpath("//table[@id='" + tableId + "']/thead/tr[last()]/th"));
            if (!headers.isEmpty()) {
                for (int i = 0; i < headers.size(); i++) {
                    String headerText = headers.get(i).getText().replace("\u00A0", " ").trim();
                    if (headerText.equalsIgnoreCase("Status")) {
                        statusColIndex = i + 1;
                    }
                    if (headerText.equalsIgnoreCase("Source")) {
                        sourceColIndex = i + 1;
                    }
                }
            }
            if (statusColIndex != -1 && sourceColIndex != -1) {
                break;
            }
            iWaitHereForSeconds("1");
        }

        if (statusColIndex == -1 || sourceColIndex == -1) {
            throw new Exception("Status and/or Source column not found!");
        }

        List<WebElement> rows = driver.findElements(By.xpath("//table[@id='" + tableId + "']/tbody/tr"));
        int selected = 0;
        for (WebElement row : rows) {
            List<WebElement> cols = row.findElements(By.tagName("td"));
            if (cols.size() < Math.max(statusColIndex, sourceColIndex)) {
                continue;
            }

            String statusText = row.findElement(By.xpath("td[" + statusColIndex + "]")).getText().trim();
            String sourceText = row.findElement(By.xpath("td[" + sourceColIndex + "]")).getText().trim();

            if (statusText.equalsIgnoreCase(expectedStatus) && sourceText.equalsIgnoreCase(expectedSource)) {
                WebElement checkbox = row.findElement(By.xpath("td[1]//input[@type='checkbox']"));
                if (!checkbox.isSelected()) {
                    ((JavascriptExecutor) driver).executeScript("arguments[0].click();", checkbox);
                }
                selected++;
                if (selected == count) {
                    break;
                }
            }
        }

        if (selected < count) {
            throw new Exception("Only " + selected + " rows found with status: " + expectedStatus
                    + " and source: " + expectedSource);
        }
    }

    @When("^I enter current date value to text field with id: \"([^\"]*)\"$")
    public void iEnterCurrentValueToTextFieldWithId(String fieldId) throws Throwable {
        waits.waitForElementVisibility(By.id(fieldId));
        driver.findElement(By.id(fieldId)).clear();
        String currentDate = new java.text.SimpleDateFormat("dd/MM/yyyy").format(new java.util.Date());
        driver.findElement(By.id(fieldId)).sendKeys(currentDate);
        iWaitForProcessingEnd();
    }

    @When("I ensure the checkbox with id {string} is selected")
    public void ensureCheckboxSelected(String id) {
        WebDriverWait wait = new WebDriverWait(driver, 10);
        WebElement checkbox = wait.until(ExpectedConditions.visibilityOfElementLocated(By.id(id)));
        if (!checkbox.isSelected()) {
            try {
                checkbox.click();
            } catch (ElementClickInterceptedException e) {
                ((JavascriptExecutor) driver).executeScript("arguments[0].click();", checkbox);
            }
        }
    }

    @When("^I ensure the checkbox with id \"([^\"]*)\" is deselected$")
    public void iEnsureCheckboxWithIdIsDeselected(String checkboxId) throws Throwable {
        waits.waitForElementVisibility(By.id(checkboxId));
        WebElement checkbox = driver.findElement(By.id(checkboxId));
        if (checkbox.isSelected()) {
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", checkbox);
        }
    }

    @Then("I assert there is no row in the table with Date {string} and Comment {string}")
    public void iAssertNoRowWithDateAndComment(String expectedDate, String expectedComment) {
        String[] lines = tableContent.split("\\n");
        if (lines.length < 2) {
            return;
        }

        // Substitute [TODAY_DATE] with the actual date in dd/MM/yyyy format if needed
        if (expectedDate.equals("[TODAY_DATE]")) {
            expectedDate = new java.text.SimpleDateFormat("dd/MM/yyyy").format(new java.util.Date());
        }

        // Parse header to identify the correct columns
        String[] headers = lines[0].split("\\t");
        int dateIdx = -1;
        int commentIdx = -1;
        for (int i = 0; i < headers.length; i++) {
            if (headers[i].trim().equalsIgnoreCase("Date")) {
                dateIdx = i;
            }
            if (headers[i].trim().equalsIgnoreCase("Comment")) {
                commentIdx = i;
            }
        }
        if (dateIdx == -1 || commentIdx == -1) {
            throw new RuntimeException("Date and/or Comment columns not found");
        }

        // Iterate through the table and check for forbidden row
        for (int row = 1; row < lines.length; row++) { // Skip header row
            String[] cols = lines[row].split("\\t");
            if (cols.length <= Math.max(dateIdx, commentIdx)) {
                continue;
            }
            String rowDate = cols[dateIdx].trim();
            String rowDateOnly = rowDate.split("\\s+")[0];
            String comment = cols[commentIdx].trim();

            if (rowDateOnly.equals(expectedDate) && comment.equals(expectedComment)) {
                throw new AssertionError(
                        "Found forbidden row with Date '" + expectedDate
                                + "' and Comment '" + expectedComment + "'"
                );
            }
        }
    }

    @Then("I assert there is a row in the table with Date {string} and Comment {string}")
    public void iAssertRowWithDateAndComment(String expectedDate, String expectedComment) {
        String[] lines = tableContent.split("\\n");
        if (lines.length < 2) {
            throw new AssertionError("Table content is empty or missing header row.");
        }

        // Substitute [TODAY_DATE] with the actual date in dd/MM/yyyy format if needed
        if (expectedDate.equals("[TODAY_DATE]")) {
            expectedDate = new java.text.SimpleDateFormat("dd/MM/yyyy").format(new java.util.Date());
        }

        // Replace placeholders only when scenario data values are available.
        String transactionId = ScenarioDataContainer.getInstance().getValue("transactionId");
        String alertId = ScenarioDataContainer.getInstance().getValue("alertId");
        expectedComment = expectedComment
                .replace("[transactionId]", transactionId == null ? "" : transactionId)
                .replace("[alertId]", alertId == null ? "" : alertId);

        // Parse header to identify the correct columns
        String[] headers = lines[0].split("\\t");
        int dateIdx = -1;
        int commentIdx = -1;
        for (int i = 0; i < headers.length; i++) {
            if (headers[i].trim().equalsIgnoreCase("Date")) {
                dateIdx = i;
            }
            if (headers[i].trim().equalsIgnoreCase("Comment")) {
                commentIdx = i;
            }
        }
        if (dateIdx == -1 || commentIdx == -1) {
            throw new AssertionError("Date and/or Comment columns not found");
        }

        // Look for the required row
        for (int row = 1; row < lines.length; row++) { // Skip header row
            String[] cols = lines[row].split("\\t");
            if (cols.length <= Math.max(dateIdx, commentIdx)) {
                continue;
            }
            String rowDate = cols[dateIdx].trim();
            String rowDateOnly = rowDate.split("\\s+")[0];
            String comment = cols[commentIdx].trim();

            if (rowDateOnly.equals(expectedDate) && comment.equals(expectedComment)) {
                // Row found: Test passes
                return;
            }
        }
        // If the loop completes, row was not found
        throw new AssertionError(
                "Did not find expected row with Date '" + expectedDate
                        + "' and Comment '" + expectedComment + "'"
        );
    }

    @Then("^I ensure to see value greater than 0 in column: \"([^\"]*)\" in row: \"([^\"]*)\" in table id: \"([^\"]*)\"$")
    public void iEnsureToSeeValueGreaterThanZeroInColumnWithHeaderInRowInTableId(String columnName,
                                                                                 String rowNumber,
                                                                                 String tableId) throws Throwable {
        WebElement table = driver.findElement(By.id(tableId));

        // Find all header columns in THEAD
        List<WebElement> headers = table.findElements(By.xpath(".//thead/tr/th"));
        int colIndex = -1;
        for (int i = 0; i < headers.size(); i++) {
            String headerText = headers.get(i).getText().replace("\u00A0", " ").trim(); // Sometimes &nbsp; is used
            System.out.println("Header " + i + ": " + headerText);
            if (headerText.equals(columnName)) {
                colIndex = i;
                break;
            }
        }
        if (colIndex == -1) {
            throw new AssertionError("Column '" + columnName + "' not found in table with id '" + tableId + "'");
        }

        // Only consider rows that are visible and have data (skip hidden or structural rows)
        List<WebElement> dataRows = table.findElements(By.xpath(".//tbody/tr[not(contains(@style,'display: none')) and (contains(@class,'even') or contains(@class,'odd'))]"));

        int rowIdx = Integer.parseInt(rowNumber); // If your 'utils.getRowNumber()' just parses the int, otherwise use that.

        if (rowIdx < 1 || rowIdx > dataRows.size()) {
            throw new AssertionError("Row " + rowIdx + " not found in table with id '" + tableId + "', visible data rows: " + dataRows.size());
        }
        WebElement row = dataRows.get(rowIdx - 1);

        // Find all cells (both th and td)
        List<WebElement> cells = row.findElements(By.xpath("./th|./td"));
        System.out.println("Row " + rowIdx + " has " + cells.size() + " cells.");
        if (colIndex < 0 || colIndex >= cells.size()) {
            throw new AssertionError("Column index " + (colIndex + 1) + " not found in row " + rowIdx + " (has " + cells.size() + " cells)");
        }

        WebElement cell = cells.get(colIndex);
        String valueText = cell.getText().replaceAll("[^\\d.\\-]", "");
        System.out.println("Value in row " + rowIdx + ", column '" + columnName + "': " + valueText);

        if (valueText.isEmpty()) {
            throw new AssertionError("No numeric value found in row " + rowIdx + ", column '" + columnName + "'");
        }

        double value = Double.parseDouble(valueText);
        if (!(value > 0)) {
            throw new AssertionError("Value " + value + " is not greater than 0 in row " + rowIdx + ", column '" + columnName + "'");
        }
    }

    @Then("I assert that I can see any text in the element with xpath: {string}")
    public void iAssertThatICanSeeAnyTextInElementWithXpath(String xpath) {
        waits.waitForElementVisibility(By.xpath(xpath));
        WebElement element = driver.findElement(By.xpath(xpath));
        String elementText = element.getText().trim();
        assertThat(elementText).isNotEmpty();
    }

    @Then("I assert there are no duplicate customers in the Customers section")
    public void iAssertThereAreNoDuplicateCustomersInTheCustomersSection() {
        List<WebElement> customerIdCells = driver.findElements(By.xpath("//td[contains(@class, 'CUSTOMER_SOURCE_REF_ID')]//a"));
        Set<String> uniqueCustomerIds = new HashSet<>();
        for (WebElement cell : customerIdCells) {
            String customerId = cell.getText().trim();
            if (!uniqueCustomerIds.add(customerId)) {
                throw new AssertionError("Duplicate customer found: customer ID " + customerId + " appears more than once in Customers section!");
            }
        }
        System.out.println("No duplicate customers present in Customers section.");
    }

    @Then("I assert there are no duplicate Main Customer values in the Customers section")
    public void iAssertThereAreNoDuplicateMainCustomerValuesInTheCustomersSection() {
        List<WebElement> mainCustomerCells = driver.findElements(By.xpath("//td[contains(@class, 'IS_MAIN_CUSTOMER')]"));
        Set<String> uniqueMainCustomerValues = new HashSet<>();
        for (WebElement cell : mainCustomerCells) {
            String value = cell.getText().trim();
            if (!uniqueMainCustomerValues.add(value)) {
                throw new AssertionError("Duplicate Main Customer value found: '" + value + "' appears more than once in Customers section!");
            }
        }
        System.out.println("No duplicate Main Customer values present in Customers section.");
    }

    @Then("^I enter remembered customer id value into field with id \"([^\"]*)\"$")
    public void enterRememberedCustomerIdValueIntoFieldWithId(String fieldId) {
        String customerId = scenarioDataContainer.getValue("customerId"); // use lowercase 'c'
        if (customerId == null) {
            throw new IllegalStateException("No customerId found in scenarioDataContainer. Make sure it was set before this step.");
        }
        WebElement inputField = driver.findElement(By.id(fieldId));
        waits.waitForElementVisibility(inputField);
        inputField.clear();
        inputField.sendKeys(customerId);
    }

    @When("^I enter remembered account id value into field with id \"([^\"]*)\"$")
    public void enterRememberedAccountIdValueIntoFieldWithId(String fieldId) {
        // Retrieve the accountId from CommonDataHolder (singleton)
        String accountId = CommonDataHolder.getInstance().getAccountId();
        if (accountId == null) {
            throw new IllegalStateException("No accountId found in CommonDataHolder. Make sure it was set before this step.");
        }
        WebElement inputField = driver.findElement(By.id(fieldId));
        waits.waitForElementVisibility(inputField);
        inputField.clear();
        inputField.sendKeys(accountId);
    }

    @When("^I enter date value with offset ([-+]?\\d+) days to text field with id: \"([^\"]*)\"$")
    public void iEnterDateValueWithOffsetToTextFieldWithId(int dayOffset, String fieldId) throws Throwable {
        waits.waitForElementVisibility(By.id(fieldId));
        driver.findElement(By.id(fieldId)).clear();

        Calendar calendar = Calendar.getInstance();
        calendar.add(Calendar.DAY_OF_MONTH, dayOffset);
        String targetDate = new java.text.SimpleDateFormat("dd/MM/yyyy").format(calendar.getTime());

        driver.findElement(By.id(fieldId)).sendKeys(targetDate);
        iWaitForProcessingEnd();
    }

    @Then("I assert all dates in column {string} in TABLE_CONTENT are in the future")
    public void allDatesInColumnAreInTheFuture(String columnName) throws Exception {
        // Split tableContent into lines
        String[] lines = tableContent.trim().split("\\R");
        if (lines.length < 2) {
            throw new AssertionError("No data rows found in TABLE_CONTENT");
        }

        // Get main header, find column index
        String[] headers = lines[0].split("\t");
        int colIdx = -1;
        for (int i = 0; i < headers.length; i++) {
            if (headers[i].trim().equalsIgnoreCase(columnName)) {
                colIdx = i;
                break;
            }
        }
        if (colIdx == -1) {
            throw new AssertionError("Column '" + columnName + "' not found");
        }

        // Prepare current date for comparison (ignore time part)
        java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("dd/MM/yyyy");
        sdf.setLenient(false);
        java.util.Date today = sdf.parse(sdf.format(new java.util.Date()));

        // Check all rows (start from i = 1 to skip header)
        for (int i = 1; i < lines.length; i++) {
            String[] cells = lines[i].split("\t");
            if (cells.length <= colIdx) {
                continue; // skip rows that don't have enough columns
            }
            String dateStr = cells[colIdx].trim();

            // SKIP rows if the value in the date column is not a valid date
            // Here, skip if it matches the header or is empty or doesn't match date pattern
            if (dateStr.isEmpty() || dateStr.equalsIgnoreCase(columnName) || !dateStr.matches("\\d{2}/\\d{2}/\\d{4}")) {
                continue;
            }

            java.util.Date expDate;
            try {
                expDate = sdf.parse(dateStr);
            } catch (Exception e) {
                throw new AssertionError("Invalid date format '" + dateStr + "' in row " + (i + 1));
            }
            if (!expDate.after(today)) {
                throw new AssertionError("Date '" + dateStr + "' in row " + (i + 1) + " is not in the future");
            }


        }
    }

    @Then("I assert there are no duplicate remembered alerts in the All Alerts results")
    public void iAssertThereAreNoDuplicateRememberedAlertsInTheAllAlertsResults() {
        String rememberedAlertId = ScenarioDataContainer.getInstance().getValue("alertId");
        List<WebElement> alertIdCells = driver.findElements(By.xpath("//td[contains(@class, 'ALERT_IDENTIFIER')]//a"));
        int count = 0;
        for (WebElement cell : alertIdCells) {
            if (cell.getText().trim().equals(rememberedAlertId)) {
                count++;
            }
        }
        if (count > 1) {
            throw new AssertionError("Duplicate alert found: alert ID " + rememberedAlertId + " appears " + count + " times in results!");
        }
        System.out.println("No duplicate for alert ID " + rememberedAlertId + " present in results.");
    }

    @When("I store alert count for remembered customerId from DB in variable {string}")
    public void storeAlertCountForRememberedCustomerFromDB(String variableName) {
        String customerId = CommonDataHolder.getInstance().getCustomerId();
        ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
        DatabaseDataHandler databaseDataHandler = DatabaseDataHandler.getInstance();
        String query = String.format(
                "select count(1) as alertCount from alert_header where customer_source_ref_id = '%s' and is_open = 'Y' and ww_status_active_flag = 'Y'",
                customerId
        );
        System.out.println("DEBUG: Final SQL = " + query);
        String dbCount = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "alertCount");
        scenarioDataContainer.putValue(variableName, dbCount);
    }

    @When("I store value from UI element xpath {string} in variable {string}")
    public void storeValueFromUIElementXpathInVariable(String elementXpath, String variableName) {
        ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
        WebElement element = driver.findElement(By.xpath(elementXpath));
        String value = element.getText().trim();
        scenarioDataContainer.putValue(variableName, value);
    }

    @Then("^I compare scenario variable \"([^\"]*)\" with scenario variable \"([^\"]*)\"$")
    public void compareScenarioVariableWithScenarioVariable(String var1, String var2) {
        Object val1 = scenarioDataContainer.getValue(var1);
        Object val2 = scenarioDataContainer.getValue(var2);
        if (val1 == null || val2 == null) {
            throw new AssertionError("One of the variables is null: " + var1 + "=" + val1 + ", " + var2 + "=" + val2);
        }
        System.out.println("Comparing scenario variables: " + var1 + "=" + val1 + ", " + var2 + "=" + val2);
        assertThat(val1.toString()).isEqualTo(val2.toString());
    }

    @Then("I see date range field: {string}")
    public void iSeeDateRangeField(String fieldName) {
        WebElement labelElement = driver.findElement(By.xpath("//*[text()='" + fieldName + "']"));
        WebElement fromInput = labelElement.findElement(By.xpath("following::input[1]"));
        WebElement toInput = labelElement.findElement(By.xpath("following::input[2]"));

        Assert.assertTrue(fromInput.isDisplayed(), "From date field not displayed!");
        Assert.assertTrue(toInput.isDisplayed(), "To date field not displayed!");

        String fromType = fromInput.getAttribute("type");
        String toType = toInput.getAttribute("type");
        Assert.assertTrue(fromType.equals("date") || fromType.equals("text"), "From date field is not a date input!");
        Assert.assertTrue(toType.equals("date") || toType.equals("text"), "To date field is not a date input!");
    }

    @When("^I select a random value from the dropdown with id \"([^\"]*)\"$")
    public void selectRandomValueFromDropdownById(String dropdownId) throws Throwable {
        waits.waitForElementVisibility(By.id(dropdownId));
        WebElement selectElement = driver.findElement(By.id(dropdownId));
        selectRandomValueFromSelectElement(selectElement);
    }

    private void selectRandomValueFromSelectElement(WebElement selectElement) throws Throwable {
        Select select = new Select(selectElement);
        List<WebElement> options = select.getOptions();

        // Build a list of only the options with non-empty value
        List<WebElement> validOptions = new ArrayList<>();
        for (WebElement option : options) {
            String value = option.getAttribute("value");
            if (value != null && !value.trim().isEmpty()) {
                validOptions.add(option);
            }
        }

        if (validOptions.isEmpty()) {
            throw new Exception("No selectable (non-empty) options found in the dropdown");
        }

        // Choose randomly from the valid options
        int randomIndex = new Random().nextInt(validOptions.size());
        WebElement randomOption = validOptions.get(randomIndex);

        select.selectByValue(randomOption.getAttribute("value"));
        // Optionally, store it
        utils.putVariable("SELECTED_RANDOM_DROPDOWN_VALUE", randomOption.getAttribute("value"));

        iWaitForProcessingEnd();
    }

    @When("^I enter the remembered alertId into the field with xpath \"([^\"]*)\"$")
    public void enterRememberedAlertIdIntoFieldWithXpath(String xpath) {
        String alertId = ScenarioDataContainer.getInstance().getValue("alertId");
        logger.info("Entering remembered alert ID: " + alertId + " into field with xpath: " + xpath);
        WebElement inputField = driver.findElement(By.xpath(xpath));
        inputField.clear();
        inputField.sendKeys(alertId);
    }

    @Then("I ensure checkbox {string} is selected")
    public void iEnsureCheckboxIsSelected(String xpath) {
        WebElement checkbox = driver.findElement(By.xpath(xpath));
        if (!checkbox.isSelected()) {
            checkbox.click();
        }
        // Optionally wait for grid to redraw or the column to appear
    }

    @When("I remember value at Description field")
    public void rememberValueAtDescriptionField() {
        WebElement descriptionInput = driver.findElement(
                By.cssSelector("span.fieldspan_EIM_TransactionDescription_Mention input[name='MENTION']")
        );
        String descriptionFromUI = descriptionInput.getAttribute("value").trim();
        ScenarioDataContainer.getInstance().putValue("descriptionFromUI", descriptionFromUI);
        System.out.println("Remembered Description from UI: " + descriptionFromUI); // For debugging
    }

    @Then("I compare values from UI and from database")
    public void compareValuesFromUIAndDatabase() {
        String descriptionFromUI = (String) ScenarioDataContainer.getInstance().getValue("descriptionFromUI");
        String descriptionFromDB = (String) ScenarioDataContainer.getInstance().getValue("transactionDescription");
        Assert.assertNotNull(descriptionFromUI, "Description from UI is null");
        Assert.assertNotNull(descriptionFromDB, "Description from DB is null");
        Assert.assertEquals(descriptionFromDB, descriptionFromUI, "Descriptions do not match!");
        System.out.println("UI and DB descriptions match: " + descriptionFromUI);
    }

    @When("I select and unlink this transaction in the UI by Transaction ID")
    public void unlinkTransactionByTransactionId() {
        String txnId = ScenarioDataContainer.getInstance().getValue("transactionId");
        WebDriverWait wait = new WebDriverWait(driver, 20);

        // 1. Find the table row with the Transaction ID
        String rowXpath = "//table[@id='VMAML_Alert_ContributingTransactions_interactiveListTable']//tr[td[contains(@class,'SOURCE_TXN_NUM') and .//a[text()='" + txnId + "']]]";

        WebElement row = wait.until(ExpectedConditions.visibilityOfElementLocated(By.xpath(rowXpath)));

        // 2. Click the Unlink button in the row (last <td> with a <a>)
        WebElement unlinkBtn = row.findElement(By.xpath(".//td[contains(@class,'UNLINK_IMG_SRC_IMG')]//a"));
        unlinkBtn.click();

        // 3. Wait for processing (optional)
        By processingOverlay = By.id("VMAML_Alert_ContributingTransactions_interactiveListTable_processing");
        wait.until(ExpectedConditions.invisibilityOfElementLocated(processingOverlay));
    }

    @When("I select and link this transaction in the UI by Transaction ID")
    public void linkTransactionByTransactionId() {
        String txnId = ScenarioDataContainer.getInstance().getValue("transactionId");
        WebDriverWait wait = new WebDriverWait(driver, 20);

        // 1. Find the table row with the Transaction ID in the correct cell.
        String rowXpath = "//table[@id='VMAML_Alert_ContributingTransactions_interactiveListTable']//tr[td[contains(@class,'SOURCE_TXN_NUM') and .//a[text()='" + txnId + "']]]";
        WebElement row = wait.until(ExpectedConditions.visibilityOfElementLocated(By.xpath(rowXpath)));

        // 2. Find the checkbox in that row.
        WebElement checkbox = row.findElement(By.xpath(".//input[@type='checkbox' and contains(@name,'checkedRow')]"));

        // 3. Select the checkbox via JavaScript if not already selected.
        if (!checkbox.isSelected()) {
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", checkbox);
        }

        // 4. Click the "Link transaction(s) to current alert" button by ID.
        WebElement linkBtn = wait.until(ExpectedConditions.elementToBeClickable(By.id("VMAML_Alert_ContributingTransactionsEIM__LinkTransactionsToCurrentAlert6")));
        linkBtn.click();

        // 5. Wait for the processing overlay to disappear (optional but robust!).
        By processingOverlay = By.id("VMAML_Alert_ContributingTransactions_interactiveListTable_processing");
        wait.until(ExpectedConditions.invisibilityOfElementLocated(processingOverlay));
    }

    @Then("I assert success notification includes the transaction id")
    public void assertSuccessNotificationIncludesTxnId() {
        WebDriverWait wait = new WebDriverWait(driver, 10);
        String txnId = ScenarioDataContainer.getInstance().getValue("transactionId");
        WebElement notification = wait.until(ExpectedConditions.visibilityOfElementLocated(
                By.cssSelector(".ab-notification.success #ab-notification-description")));
        String notificationText = notification.getText();
        if (!notificationText.contains(txnId)) {
            throw new AssertionError("Notification text: '" + notificationText + "' does not contain transactionId: " + txnId);
        }
    }

    @When("I click the first available alert link in the {string} table")
    public void clickFirstAvailableAlertLink(String tableId) {
        // Get the table by ID
        WebElement table = driver.findElement(By.id(tableId));
        // Find the first link in the "Select Alert" column
        // - .findElement will return the first matching link
        // The "Select Alert" column contains an <a> element with href and title starting with "Select Alert: Select:"
        WebElement alertLink = table.findElement(By.cssSelector("td.SELECT_ALERT a[title^='Select Alert: Select:']"));
        // Click on the link
        alertLink.click();
    }

    @Then("I ensure checkbox id {string} is selected")
    public void iEnsureCheckboxIdIsSelected(String checkboxId) {
        // If checkboxId is an XPath, extract the id
        String id = checkboxId;
        if (checkboxId.startsWith("//")) {
            // Extract id from XPath string
            Pattern p = Pattern.compile("@id='(.*?)'");
            Matcher m = p.matcher(checkboxId);
            if (m.find()) {
                id = m.group(1);
            }
        }

        // Find the actual checkbox and its label
        WebElement checkbox = driver.findElement(By.id(id));
        if (!checkbox.isSelected()) {
            // Find the associated label and click it
            WebElement label = driver.findElement(By.cssSelector("label[for='" + id + "']"));
            label.click();
        }
    }

    @Then("^I see only the following value-label pairs in dropdown field$")
    public void iSeeOnlyTheFollowingValueLabelPairsInDropdownField(List<Map<String, String>> valueList) {
        if (valueList.isEmpty()) {
            throw new IllegalArgumentException("The value list can't be empty.");
        }
        String dropdownFieldName = valueList.get(0).get("DROPDOWN FIELD NAME");
        WebElement dropdownField = driver.findElement(By.name(dropdownFieldName));
        Select select = new Select(dropdownField);

        // Build expected pairs of (value, label)
        List<Map.Entry<String, String>> expectedOptions = new ArrayList<>();
        for (Map<String, String> row : valueList) {
            expectedOptions.add(Map.entry(row.get("VALUE"), row.get("LABEL")));
        }

        // Get actual pairs of (value, label) from DOM, skip empty entries
        List<Map.Entry<String, String>> actualOptions = new ArrayList<>();
        for (WebElement option : select.getOptions()) {
            String v = option.getAttribute("value");
            String t = option.getText().trim();
            if (v == null || v.isEmpty()) {
                continue;
            }
            actualOptions.add(Map.entry(v, t));
        }

        // Check size
        if (actualOptions.size() != expectedOptions.size()) {
            throw new AssertionError(
                    "Dropdown contains " + actualOptions.size()
                            + " non-empty options, but expected " + expectedOptions.size());
        }

        // Now check for each expected (value, label) that it exists in actual
        for (Map.Entry<String, String> expected : expectedOptions) {
            boolean found = false;
            for (Map.Entry<String, String> actual : actualOptions) {
                if (expected.getKey().equals(actual.getKey())
                        && expected.getValue().equals(actual.getValue())) {
                    found = true;
                    break;
                }
            }
            if (!found) {
                throw new AssertionError(
                        "Dropdown is missing option with value='"
                                + expected.getKey()
                                + "' and label='"
                                + expected.getValue()
                                + "'");
            }
        }
    }

    @When("^I select date \"(-?\\d+)\" days from now for field: \"([^\"]*)\"$")
    public void selectDateNDaysFromNowForField(int daysFromNow, String fieldId) throws Throwable {
        DateTimeFormatter dtf = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        LocalDate target = LocalDate.now().plusDays(daysFromNow);
        String formattedDate = dtf.format(target);

        WebElement input = driver.findElement(By.id(fieldId));
        input.clear();
        input.sendKeys(formattedDate);

        // Optionally verify
        assert input.getAttribute("value").equals(formattedDate);
    }

    public WebElement locateFieldByLabelOrId(String field) {
        List<WebElement> labels = driver.findElements(By.xpath("//label[normalize-space(text())='" + field + "']"));
        if (!labels.isEmpty()) {
            String forAttr = labels.get(0).getAttribute("for");
            if (forAttr != null && !forAttr.isEmpty()) {
                return driver.findElement(By.id(forAttr));
            }
        }
        List<WebElement> fields = driver.findElements(By.name(field));
        if (!fields.isEmpty()) {
            return fields.get(0);
        }
        fields = driver.findElements(By.id(field));
        if (!fields.isEmpty()) {
            return fields.get(0);
        }
        throw new NoSuchElementException("Field '" + field + "' not found by label, name, or id.");
    }

    @Then("^I see text: \"([^\"]*)\" in element with XPath: \"([^\"]*)\"$")
    public void iSeeTextInElementWithXPath(String text, String xpath) {
        WebElement el = driver.findElement(By.xpath(xpath));
        String actualText = el.getText().trim();
        assertEquals(text, actualText);
    }

    private String substituteVariables(String input, ScenarioDataContainer scenarioDataContainer) {
        if (input == null) {
            return null;
        }
        Pattern p = Pattern.compile("\\{(\\w+)}|\\$(\\w+)");
        Matcher m = p.matcher(input);
        StringBuffer sb = new StringBuffer();
        while (m.find()) {
            String key = m.group(1) != null ? m.group(1) : m.group(2);
            String value = scenarioDataContainer.getValue(key);
            if (value != null) {
                m.appendReplacement(sb, Matcher.quoteReplacement(value));
            } else {
                m.appendReplacement(sb, m.group(0));
            }
        }
        m.appendTail(sb);
        return sb.toString();
    }

    @When("^I expand section with id: \"([^\"]*)\"$")
    public void iExpandSectionWithId(String sectionId) {
        WebElement toggle = driver.findElement(By.id(sectionId));
        String classAttr = toggle.getAttribute("class");
        if (!classAttr.contains("expanded")) {
            toggle.click();
        }
    }

    @When("I click first link that contains text {string}")
    public void iClickFirstLinkThatContainsText(String linkText) {
        By elementXpath = By.xpath("(//a[contains(normalize-space(text()), '" + linkText + "')])[1]");
        waits.waitForElementToBeClickableAndClick(elementXpath);
    }

    @Then("^I see only following values in dropdown field at \"([^\"]*)\"$")
    public void iSeeOnlyFollowingValuesInDropdownFieldAt(String dropdownXpath, List<String> values) throws Throwable {
        WebElement dropdownField = driver.findElement(By.xpath(dropdownXpath));
        Select selectField = new Select(dropdownField);
        List<WebElement> allOptions = selectField.getOptions();
        List<String> actualValues = allOptions.stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
        if (!(actualValues.containsAll(values) && values.containsAll(actualValues))) {
            throw new AssertionError("All and only the expected values are not present in the dropdown.\nExpected: "
                    + values + "\nActual: " + actualValues);
        }
    }

    @Then("I check field format by xpath: {string} with expected format: {string}")
    public void checkFieldFormatByXpath(String xpath, String expectedFormat) {
        waits.waitForElementVisibility(By.xpath(xpath));
        WebElement field = driver.findElement(By.xpath(xpath));
        String fieldValue;

        // If the element is an input, get the value attribute.
        if (field.getTagName().equalsIgnoreCase("input")
                || field.getTagName().equalsIgnoreCase("textarea")
                || field.getTagName().equalsIgnoreCase("select")) {
            fieldValue = field.getAttribute("value");
        } else {
            // For other types (e.g. <span>), get the text content
            fieldValue = field.getText();
        }
        boolean isFormatCorrect = false;

        switch (expectedFormat.toLowerCase()) {
            case "date":
            case "date format":
                // Checks for formats like DD/MM/YYYY or YYYY-MM-DD
                isFormatCorrect = fieldValue != null && (
                        fieldValue.matches("\\d{2}/\\d{2}/\\d{4}")
                                || fieldValue.matches("\\d{4}-\\d{2}-\\d{2}"));
                break;
            case "number":
            case "numeric":
                isFormatCorrect = fieldValue != null && fieldValue.matches("\\d+");
                break;
            case "text":
            default:
                // For text fields, simply check it's not null or empty (update as needed)
                isFormatCorrect = fieldValue != null && !fieldValue.isEmpty();
                break;
        }

        assertTrue("Field value does not match expected format (" + expectedFormat + "): " + fieldValue, isFormatCorrect);
    }

    @When("^I enter a valid unique SAR ID into the field with id \"([^\"]*)\"$")
    public void enterRandomUniqueSarId(String fieldId) {
        String sarId = generateRandomSarId(generatedSarIds);
        WebElement field = driver.findElement(By.id(fieldId));
        field.clear();
        field.sendKeys(sarId);
        System.out.println("Generated SAR ID: " + sarId);
    }

    private Set<String> generatedSarIds = new HashSet<>();

    private String generateRandomSarId(Set<String> existingSarIds) {
        Random rnd = new Random();
        String sarId;
        do {
            int len = 6 + rnd.nextInt(7); // 6-12 digits
            StringBuilder sb = new StringBuilder();
            sb.append(1 + rnd.nextInt(9));
            for (int i = 1; i < len; i++) {
                sb.append(rnd.nextInt(10));
            }
            sarId = sb.toString();
        }
        while (existingSarIds.contains(sarId));
        existingSarIds.add(sarId);
        return sarId;
    }

    @When("^I remember Alert Identifier from first row in Current Alerts tab on Case Details Page$")
    public void rememberFirstAlertIdInCurrentAlertsTab() {
        By alertIdXpath = By.xpath(
                "//table[@id='EIM_CaseEntitiesAlerts_interactiveListTable']/tbody/tr[1]/td[contains(@class,'ALERT_IDENTIFIER')]/a"
        );
        WebElement alertIdLink = driver.findElement(alertIdXpath);
        String alertId = alertIdLink.getText();
        scenarioDataContainer.putValue("alertId", alertId);
        System.out.println("Remembered alertId: " + alertId);
    }

    @When("I remember value at {string} and store it as {string}")
    public void iRememberValueAtAndStoreItAs(String xpath, String variableName) {
        WebElement element = driver.findElement(By.xpath(xpath));
        String value = element.getAttribute("value");
        if (value == null) {
            value = element.getText();
        }
        scenarioDataContainer.putValue(variableName, value);
        System.out.println("Stored value from [" + xpath + "] as [" + variableName + "]: " + value);
    }

    @When("I put value from {string} into field at {string}")
    public void iPutValueFromVariableIntoFieldAtXpath(String variableName, String xpath) {
        String value = scenarioDataContainer.getValue(variableName);
        WebElement field = driver.findElement(By.xpath(xpath));
        field.clear(); // Helps ensure old value is removed (optional, but good practice)
        field.sendKeys(value);
        System.out.println("Set field at [" + xpath + "] with value from [" + variableName + "]: " + value);
    }

    @When("I get balance value from {string} and store it as {string}")
    public void iGetBalanceValueFromAndStoreItAs(String xpath, String variableName) {
        WebElement element = driver.findElement(By.xpath(xpath));
        String balanceText = element.getText();
        // Remove everything except digits, dot, minus (strip thousands separator)
        String numericValue = balanceText.replaceAll("[^0-9.-]", "");
        scenarioDataContainer.putValue(variableName, numericValue);
    }

    @Then("I assert that {string} equals {string}")
    public void iAssertThatEquals(String variableName1, String variableName2) {
        Object value1 = scenarioDataContainer.getValue(variableName1);
        Object value2 = scenarioDataContainer.getValue(variableName2);
        org.junit.Assert.assertEquals(
                "Values for variables [" + variableName1 + "] and [" + variableName2 + "] do not match.",
                value1, value2
        );
    }

    @Then("I assert that {string} does not equal {string}")
    public void iAssertThatNotEquals(String variableName1, String variableName2) {
        Object value1 = scenarioDataContainer.getValue(variableName1);
        Object value2 = scenarioDataContainer.getValue(variableName2);

        org.junit.Assert.assertNotEquals(
                "Values for variables [" + variableName1 + "] and [" + variableName2 + "] should NOT match.",
                value1, value2
        );
    }

    @Then("^I assert that in field with xpath \"([^\"]*)\" I can see current timestamp day and month and year and hour$")
    public void iAssertCurrentTimestampInFieldWithXpath(String fieldXpath) {
        // Set desired TimeZone: Change "UTC" to your app's timezone if needed
        TimeZone appTimeZone = TimeZone.getTimeZone("UTC");

        final java.util.Date now = new java.util.Date();
        final java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("dd/MM/yyyy HH");
        sdf.setTimeZone(appTimeZone);

        final String expectedCurrent = sdf.format(now);


        java.util.Calendar calPrev = java.util.Calendar.getInstance();
        calPrev.setTime(now);
        calPrev.add(java.util.Calendar.HOUR_OF_DAY, -1);
        sdf.setTimeZone(appTimeZone);
        final String expectedPrevious = sdf.format(calPrev.getTime());


        java.util.Calendar calNext = java.util.Calendar.getInstance();
        calNext.setTime(now);
        calNext.add(java.util.Calendar.HOUR_OF_DAY, 1);
        sdf.setTimeZone(appTimeZone);
        final String expectedNext = sdf.format(calNext.getTime());

        waits.waitForElementVisibility(By.xpath(fieldXpath));
        WebElement field = driver.findElement(By.xpath(fieldXpath));
        String fieldValue = field.getAttribute("value");
        if (fieldValue == null || fieldValue.isEmpty()) {
            fieldValue = field.getText();
        }

        System.out.println("Expected Previous: " + expectedPrevious);
        System.out.println("Expected Current : " + expectedCurrent);
        System.out.println("Expected Next    : " + expectedNext);
        System.out.println("Field Value      : " + fieldValue);

        boolean matches = fieldValue.contains(expectedCurrent)
                || fieldValue.contains(expectedPrevious)
                || fieldValue.contains(expectedNext);
        assertTrue(
                "Field value does not contain current, previous or next date and hour. Expected to find: "
                        + expectedCurrent + " or " + expectedPrevious + " or " + expectedNext + " in: " + fieldValue,
                matches
        );
    }

    @Then("^I assert that in field with xpath \"([^\"]*)\" I do not see current timestamp day and month and year and hour$")
    public void iAssertCurrentTimestampNotInFieldWithXpath(String fieldXpath) {
        final java.util.Date now = new java.util.Date();
        final java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("dd/MM/yyyy HH");
        final String expectedCurrent = sdf.format(now);

        // Also check previous hour
        java.util.Calendar cal = java.util.Calendar.getInstance();
        cal.setTime(now);
        cal.add(java.util.Calendar.HOUR_OF_DAY, -1);
        final String expectedPrevious = sdf.format(cal.getTime());

        waits.waitForElementVisibility(By.xpath(fieldXpath));
        WebElement field = driver.findElement(By.xpath(fieldXpath));
        String fieldValue = field.getAttribute("value");
        if (fieldValue == null || fieldValue.isEmpty()) {
            fieldValue = field.getText();
        }

        boolean matches = fieldValue.contains(expectedCurrent) || fieldValue.contains(expectedPrevious);
        assertFalse(
                "Field value should NOT contain current or previous date and hour. Found: "
                        + expectedCurrent + " or " + expectedPrevious + " in: " + fieldValue,
                matches
        );
    }

    @Then("I assert that I cannot see any element with the specific defined texts")
    public void iAssertThatICannotSeeAnyElementWithSpecificDefinedText(DataTable dataTable) {
        List<String> texts = dataTable.asList();
        for (String text : texts) {
            By xpath = By.xpath("//*[text()='" + text + "']");
            assertThat(utils.isElementPresent(xpath)).isFalse();
        }
    }

    public void ensureLockedEntitiesDirectoryExists() {
        File dir = new File("target/lockedEntities_TestNG-PoolService-0");
        if (!dir.exists()) {
            dir.mkdirs();
        }
    }

    public static File findLatestDownloadedFile(String downloadDir, String baseName, String extension) {
        File dir = new File(downloadDir);
        File[] matchingFiles = dir.listFiles((dir1, name) -> {
            // For case-insensitive, use regex with (?i)
            String exactPattern = "(?i)^" + Pattern.quote(baseName + extension) + "$";
            String numberedPattern = "(?i)^" + Pattern.quote(baseName) + " \\(\\d+\\)" + Pattern.quote(extension) + "$";
            return Pattern.matches(exactPattern, name) || Pattern.matches(numberedPattern, name);
        });
        if (matchingFiles == null || matchingFiles.length == 0) {
            return null;
        }
        File latestFile = matchingFiles[0];
        for (File file : matchingFiles) {
            if (file.lastModified() > latestFile.lastModified()) {
                latestFile = file;
            }
        }
        return latestFile;
    }

    @Then("^I assert the exported \"([^\"]+)\" file must contain headers$")
    public void iAssertTheExportedFileMustContainHeaders(String csvFileName, DataTable dataTable) throws Exception {
        String downloadDir = System.getProperty("user.home") + "/Downloads";
        String rawName = csvFileName;

        String baseName;
        String extension;
        int dotIdx = rawName.lastIndexOf('.');
        if (dotIdx == -1) {
            baseName = rawName;
            extension = "";
        } else {
            baseName = rawName.substring(0, dotIdx);
            extension = rawName.substring(dotIdx); // includes the "."
        }

        File csvFile = findLatestDownloadedFile(downloadDir, baseName, extension);

        // Wait up to 10 seconds for file to appear
        int attempts = 0;
        while ((csvFile == null || !csvFile.exists()) && attempts < 10) {
            Thread.sleep(1000);
            csvFile = findLatestDownloadedFile(downloadDir, baseName, extension);
            attempts++;
        }
        assertTrue(
                "Exported CSV not found: " + rawName + " (in folder: " + downloadDir + ")",
                csvFile != null && csvFile.exists()
        );

        // Read the header line
        String headerLine = null;
        try (BufferedReader reader = new BufferedReader(new FileReader(csvFile))) {
            headerLine = reader.readLine();
        }
        assertNotNull("No header found in CSV: " + csvFile.getAbsolutePath(), headerLine);

        // Detect delimiter (comma or semicolon)
        String delimiter;
        if (headerLine.contains(";")) {
            delimiter = ";";
        } else {
            delimiter = ",";
        }

        List<String> actualHeaders = new ArrayList<>();
        for (String h : headerLine.split(delimiter)) {
            actualHeaders.add(h.trim());
        }

        List<String> expectedHeaders = dataTable.asList();
        for (String expectedHeader : expectedHeaders) {
            boolean found = false;
            for (String h : actualHeaders) {
                if (h.equalsIgnoreCase(expectedHeader.trim())) {
                    found = true;
                    break;
                }
            }
            assertTrue(
                    "Header missing in CSV: " + expectedHeader + " (headers found: " + actualHeaders + ")",
                    found
            );
        }
    }

    @Given("^I verify the locked entities directory exists$")
    public void theLockedEntitiesDirectoryExists() {
        ensureLockedEntitiesDirectoryExists();
    }

    @When("I ensure the checkbox labeled {string} is selected via label")
    public void ensureCheckboxSelectedByLabelClick(String label) {
        String labelXpath = "//a[span[normalize-space(.)='" + label + "']]";
        WebDriverWait wait = new WebDriverWait(driver, 10);

        int attempts = 0;
        while (attempts < 2) { // Try up to 2 times in case of StaleElementReferenceException
            try {
                // Always re-find the label and checkbox elements
                WebElement labelElement = wait.until(ExpectedConditions.elementToBeClickable(By.xpath(labelXpath)));
                WebElement checkbox = labelElement.findElement(By.xpath("./input[@type='checkbox']"));
                ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", labelElement);

                if (!checkbox.isSelected()) {
                    try {
                        labelElement.click();
                    } catch (WebDriverException e) {
                        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", labelElement);
                    }
                }
                // Assert the checkbox is selected
                if (!checkbox.isSelected()) {
                    throw new AssertionError("Checkbox labeled '" + label + "' could not be selected by label click.");
                }
                // If everything succeeded, exit method
                return;
            } catch (StaleElementReferenceException e) {
                attempts++;
                if (attempts >= 2) {
                    throw e; // Give up after 2 attempts
                }
                // Optionally, sleep a bit before retrying
                try {
                    Thread.sleep(500);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
        }
    }

    private static final Map<String, String> rememberedValues = new HashMap<>();

    @When("I remember the text at element with xpath {string} as {string}")
    public void rememberTextAtElementWithXpathAs(String xpath, String variableName) {
        WebElement el = driver.findElement(By.xpath(xpath));
        rememberedValues.put(variableName, el.getText().trim());
    }

    @Then("^I compare the value in the column with header \"([^\"]*)\" in table with id containing \"([^\"]*)\" should be equal to remembered \"([^\"]*)\"$")
    public void valueInColumnWithHeaderShouldBeEqualToRememberedInGivenTable(
            String headerText, String tableIdSubstring, String rememberedKey) {

        WebDriverWait wait = new WebDriverWait(driver, 20);
        WebElement table = wait.until(ExpectedConditions
                .visibilityOfElementLocated(By.xpath("//table[contains(@id,'" + tableIdSubstring + "')]")));

        // Find all visible headers
        List<WebElement> headers = table.findElements(
                By.xpath(".//th[not(@style) or not(contains(@style,'display: none'))]"));
        int colIndex = -1;
        for (int i = 0; i < headers.size(); i++) {
            if (headers.get(i).getText().trim().equals(headerText)) {
                colIndex = i + 1; // XPath is 1-based
                break;
            }
        }
        if (colIndex == -1) {
            throw new NotFoundException("Header not found: " + headerText);
        }

        // All non-header rows (filter row is first, data row is second)
        List<WebElement> rows = table.findElements(By.xpath(".//tr[not(th)]"));
        if (rows.size() < 2) {
            throw new NotFoundException("No data rows found in the table.");
        }
        WebElement dataRow = rows.get(1);

        // Get the target cell in the data row
        List<WebElement> rowCells = dataRow.findElements(By.tagName("td"));
        WebElement cell = rowCells.get(colIndex - 1);
        String actual = cell.getText().trim();
        String expected = rememberedValues.get(rememberedKey);

        Assert.assertEquals(
                actual,
                expected,
                "Value mismatch in column '" + headerText + "'"
        );
    }

    @Then("I do not see any value in fields:")
    public void iDoNotSeeAnyValueInFields(DataTable table) {
        List<String> fieldNames = table.asList(String.class);
        for (String fieldName : fieldNames) {
            // Skip the header if asList gives it (sometimes the first row is the header)
            if (fieldName.equalsIgnoreCase("field_name")) {
                continue;
            }
            WebElement field;
            try {
                field = driver.findElement(By.name(fieldName));
            } catch (NoSuchElementException e) {
                throw new AssertionError("Field with name '" + fieldName + "' not found!", e);
            }
            String tag = field.getTagName().toLowerCase();
            if (tag.equals("input") || tag.equals("textarea")) {
                if (!field.getAttribute("value").isEmpty()) {
                    throw new AssertionError("Expected field '" + fieldName + "' to be empty, but it was: " + field.getAttribute("value"));
                }
            } else if (tag.equals("select")) {
                String selected = new Select(field).getFirstSelectedOption().getAttribute("value");
                if (!selected.isEmpty()) {
                    throw new AssertionError("Expected select '" + fieldName + "' to be empty, but selected value is: " + selected);
                }
            } else {
                throw new RuntimeException("Unknown field type for: " + fieldName + ", tag: " + tag);
            }
        }
    }

    @When("^I enter value from variable: \"([^\"]*)\" to text field with Id: \"([^\"]*)\"$")
    public void iEnterValueFromVariableToTextFieldWithId(String variableName, String fieldId) throws Throwable {
        String value = scenarioDataContainer.getValue(variableName); // Fetch variable value
        waits.waitForElementVisibility(By.id(fieldId));
        WebElement element = driver.findElement(By.id(fieldId));
        element.clear();
        element.sendKeys(utils.getOrConvertValue(value));
        iWaitForProcessingEnd();
    }

    @Then("^I click the column with class \"([^\"]*)\" in table \"([^\"]*)\" and ensure it is sorted in descending order$")
    public void iClickColumnWithClassInTableAndEnsureDescendingOrder(String columnClass, String tableId) throws Throwable {
        try {
            wait.until(ExpectedConditions.presenceOfElementLocated(By.id(tableId)));
        } catch (TimeoutException e) {
            throw new AssertionError("Table with id=\"" + tableId + "\" was not found on the page.", e);
        }
        System.out.println("Confirmed table with id=\"" + tableId + "\" is present.");

        String thXpath = "//table[@id='" + tableId + "']//th[contains(@class, '" + columnClass + "')]";
        String processingId = tableId + "_processing";
        int attempts = 0;
        final int maxAttempts = 3;
        boolean isDescending = false;

        while (attempts < maxAttempts && !isDescending) {
            iWaitForProcessingEnd();
            WebElement thElement = wait.until(ExpectedConditions.elementToBeClickable(By.xpath(thXpath)));
            // Now click the inner div if it exists, else the th itself
            WebElement clickable;
            try {
                clickable = thElement.findElement(By.xpath(".//div[contains(@class,'DataTables_sort_wrapper')]"));
            } catch (NoSuchElementException e) {
                clickable = thElement;
            }
            clickable.click();

            iWaitForProcessingEnd();
            // RE-LOCATE thElement after clicking, due to possible refresh/re-render!
            thElement = wait.until(ExpectedConditions.presenceOfElementLocated(By.xpath(thXpath)));
            String sortOrder = thElement.getAttribute("aria-sort");
            if ("descending".equalsIgnoreCase(sortOrder)) {
                isDescending = true;
            } else {
                attempts++;
            }
        }

        if (!isDescending) {
            throw new Exception("Failed to sort the column with class \"" + columnClass + "\" in table \"" + tableId + "\" in descending order after " + maxAttempts + " attempts.");
        }
    }

    @Then("^I enter the remembered accountId into the field with xpath \"([^\"]*)\"$")
    public void enterRememberedAccountIdIntoFieldWithXpath(String xpath) {
        String accountId = ScenarioDataContainer.getInstance().getValue("accountId");
        if (accountId == null) {
            throw new IllegalStateException("No accountId found in ScenarioDataContainer. Make sure it was set before this step.");
        }
        WebElement inputField = driver.findElement(By.xpath(xpath));
        inputField.clear();
        inputField.sendKeys(accountId);
    }

    @When("^I expand section with XPath: \"([^\"]*)\"$")
    public void iExpandSectionWithXPath(String expandButtonXPath) {
        WebElement toggle = driver.findElement(By.xpath(expandButtonXPath));
        String classAttr = toggle.getAttribute("class");
        if (classAttr != null && classAttr.contains("collapsed")) {
            // Optionally scroll to the element
            ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView({block:'center'});", toggle);
            // Optionally use JS click for robustness
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", toggle);
            // Or just: toggle.click();
        }
    }

    @When("I remember all values from column {string} in TABLE_CONTENT as {string}")
    public void rememberAllValuesFromColumnInTableContent(String columnName, String variableName) {
        if (tableContent == null || tableContent.trim().isEmpty()) {
            throw new IllegalStateException("TABLE_CONTENT is empty or null!");
        }

        // Split lines and trim
        String[] lines = tableContent.trim().split("\\R");
        if (lines.length < 2) {
            throw new AssertionError("TABLE_CONTENT does not contain data rows.");
        }

        // Split header row
        String[] headers = lines[0].split("\\t", -1);
        int colIdx = -1;
        for (int i = 0; i < headers.length; i++) {
            if (headers[i].trim().equalsIgnoreCase(columnName.trim())) {
                colIdx = i;
                break;
            }
        }
        if (colIdx == -1) {
            throw new AssertionError("No column named '" + columnName + "' found in TABLE_CONTENT. Headers: " + Arrays.toString(headers));
        }

        List<String> values = new ArrayList<>();
        for (int i = 1; i < lines.length; i++) {
            String[] row = lines[i].split("\\t", -1);
            if (row.length > colIdx) {
                String val = row[colIdx].trim();
                if (!val.isEmpty() && !val.equals(columnName.trim())) { // skip header/empty
                    values.add(val);
                }
            }
        }

        if (values.isEmpty()) {
            throw new AssertionError("No non-empty values found in column '" + columnName + "'.");
        }

        // Store as pipe-joined string (works with legacy scenario variable containers)
        String joinedValues = String.join("|", values);
        ScenarioDataContainer.getInstance().putValue(variableName, joinedValues);

        System.out.println("[DEBUG] Remembered values from column '" + columnName + "' as variable '" + variableName + "': " + values);
    }

    private List<String> toStringList(Object value) {
        if (value instanceof List) {
            return (List<String>) value;
        } else if (value instanceof String) {
            String str = ((String) value).trim();
            if (str.contains("|")) {
                return Arrays.asList(str.split("\\|"));
            } else if (!str.isEmpty()) {
                return Collections.singletonList(str);
            }
        }
        return Collections.emptyList();
    }

    @Then("^I assert the list \"([^\"]*)\" matches the list \"([^\"]*)\"$")
    public void iAssertTheListMatchesTheList(String var1, String var2) {
        Object raw1 = ScenarioDataContainer.getInstance().getValue(var1);
        Object raw2 = ScenarioDataContainer.getInstance().getValue(var2);

        if (raw1 == null || raw2 == null) {
            throw new AssertionError("One of the variables is null: " + var1 + " = " + raw1 + ", " + var2 + " = " + raw2);
        }

        List<String> list1 = toStringList(raw1);
        List<String> list2 = toStringList(raw2);

        System.out.println("[DEBUG] Comparing lists: " + var1 + "=" + list1 + " | " + var2 + "=" + list2);

        // Use .equals for order-sensitive, or use Sets for order-insensitive
        if (!list1.equals(list2)) {
            throw new AssertionError("Lists do not match!\n" + var1 + ": " + list1 + "\n" + var2 + ": " + list2);
        }
    }

    @Then("^I assert that button with label \"(.*)\" is not present on Common NetReveal screen$")
    public void iAssertThatButtonWithLabelIsNotPresentOnCommonNetRevealScreen(String label) {
        By xpath = By.xpath("//span[text()='" + label + "']");
        assertThat(utils.isElementPresent(xpath)).isFalse();
    }

    @Then("^I assert that link \"([^\"]*)\" is present$")
    public void iAssertThatLinkIsPresent(String linkSelector) {
        By by;
        // Treat as XPath if it starts with '/' or '//', otherwise as label
        if (linkSelector.trim().startsWith("/")) {
            by = By.xpath(linkSelector.trim());
        } else {
            by = By.xpath("//a[normalize-space(text())='" + linkSelector.trim() + "']");
        }
        assertThat(utils.isElementPresent(by)).isTrue();
    }

    @Then("^I assert that link \"([^\"]*)\" is not present$")
    public void iAssertThatLinkIsNotPresent(String linkSelector) {
        By by;
        // Treat as XPath if it starts with '/' or '//', otherwise as label
        if (linkSelector.trim().startsWith("/")) {
            by = By.xpath(linkSelector.trim());
        } else {
            by = By.xpath("//a[normalize-space(text())='" + linkSelector.trim() + "']");
        }
        assertThat(utils.isElementPresent(by)).isFalse();
    }

    @Then("I enter remembered case id into the field with id {string}")
    public void enterRememberedCaseIdIntoFieldWithId(String fieldId) {
        if (extractedData == null || extractedData.isEmpty()) {
            throw new IllegalStateException("No remembered case id is available to enter.");
        }
        waits.waitForElementVisibility(By.id(fieldId));
        WebElement inputField = driver.findElement(By.id(fieldId));
        inputField.clear();
        inputField.sendKeys(extractedData);
    }

    @When("^I generate random value with prefix: \"([^\"]*)\" and enter it to the field with id: \"([^\"]*)\" and store as variable: \"([^\"]*)\"$")
    public void iGenerateRandomValueWithPrefixAndEnterToFieldById(String prefix, String fieldId, String variableName) throws Throwable {
        int random = (int) (Math.random() * 100000 + 1);
        String randomValue = prefix + random;
        waits.waitForElementVisibility(By.id(fieldId));
        WebElement field = driver.findElement(By.id(fieldId));
        field.clear();
        field.sendKeys(randomValue);
        utils.putVariable(variableName, randomValue);
        iWaitForProcessingEnd();
    }

    @When("^I enter value from variable: \"([^\"]*)\" into the field with id: \"([^\"]*)\"$")
    public void iEnterValueFromVariableIntoFieldById(String variableName, String fieldId) throws Throwable {
        String value = utils.getVariable(variableName);
        waits.waitForElementVisibility(By.id(fieldId));
        WebElement field = driver.findElement(By.id(fieldId));
        field.clear();
        field.sendKeys(value);
        iWaitForProcessingEnd();
    }

    @When("^I enter remembered ([^\\s]+) value into field with id \"([^\"]*)\"$")
    public void enterRememberedColumnValueIntoFieldWithId(String columnName, String fieldId) {
        String value = ScenarioDataContainer.getInstance().getValue(columnName);
        if (value == null) {
            throw new IllegalStateException("No value found in ScenarioDataContainer for key: " + columnName);
        }
        WebElement inputField = driver.findElement(By.id(fieldId));
        waits.waitForElementVisibility(inputField);
        inputField.clear();
        inputField.sendKeys(value);
    }

    @When("^I remember the date as \"([^\"]*)\"$")
    public void iRememberTheDateAs(String variableName) {
        java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("dd/MM/yyyy");
        String formattedDate = sdf.format(new java.util.Date());
        ScenarioDataContainer.getInstance().putValue(variableName, formattedDate);
        System.out.println("Remembered " + variableName + " as: " + formattedDate);
    }

    @When("^I enter date value with offset ([-+]?\\d+) days to text field with id: \"([^\"]*)\" and remember it as \"([^\"]*)\"$")
    public void iEnterDateValueWithOffsetToTextFieldWithIdAndRemember(int dayOffset, String fieldId, String variableName) throws Throwable {
        waits.waitForElementVisibility(By.id(fieldId));
        driver.findElement(By.id(fieldId)).clear();

        Calendar calendar = Calendar.getInstance();
        calendar.add(Calendar.DAY_OF_MONTH, dayOffset);
        String targetDate = new java.text.SimpleDateFormat("dd/MM/yyyy").format(calendar.getTime());

        driver.findElement(By.id(fieldId)).sendKeys(targetDate);

        // Remember the computed date
        ScenarioDataContainer.getInstance().putValue(variableName, targetDate);

        iWaitForProcessingEnd();
        System.out.println("Remembered " + variableName + " as: " + targetDate);
    }

    @When("I click on the sort icon in the {string} column")
    public void iClickOnSortIconInColumn(String columnName) {
        String xpath = String.format(
                "//thead//th[.//span[normalize-space(text())='%s']]//span[contains(@class,'cs-icon')]",
                columnName.trim()
        );
        WebDriverWait wait = new WebDriverWait(driver, 10);
        WebElement element = wait.until(ExpectedConditions.elementToBeClickable(By.xpath(xpath)));
        element.click();
    }

    @When("I select first checkbox in the table with class : {string}")
    public void selectFirstCheckboxInTableWithClass(String tableClass) {
        // XPath: find the first input checkbox in the first row of the table body, within the given table class
        String xpath = String.format(
                "//table[contains(@class, '%s')]//tbody//tr[1]//td[contains(@class,'cs-table-selection-column')]//label",
                tableClass
        );
        WebElement checkbox = driver.findElement(By.xpath(xpath));
        if (!checkbox.isSelected()) {
            checkbox.click();
        }
    }

    @Then("The list with selector {string} should not contain {string}")
    public void theListShouldNotContain(String selector, String notExpectedText) {
        List<WebElement> spans = driver.findElements(By.cssSelector(selector + " span.qb-value"));
        List<String> texts = spans.stream().map(WebElement::getText).collect(Collectors.toList());

        // Log the list contents in the console
        System.out.println("Actual values present in list (" + selector + "): " + texts);

        Assert.assertFalse(
                texts.contains(notExpectedText),
                "Did not expect to find: " + notExpectedText + " in list located by: " + selector + ". Found: " + texts
        );
    }

    @When("^I enter hardcoded value to the field with xpath \"([^\"]*)\"$")
    public void iEnterHardcodedValueToFieldWithXPath(String xpath) throws Throwable {
        // Hardcoded value
        String hardCodedValue = "Transaction.ProductSourceType =\"PS\" AND\nCONTAINS(Transaction.AccountID, FORMAT(\"NUMBER\",\"050005\"))";
        WebElement textarea = driver.findElement(By.xpath(xpath));
        ((JavascriptExecutor) driver).executeScript(
                "var textarea = arguments[0];"
                        + "var cmDiv = textarea.closest('.CodeMirror');"
                        + "if (cmDiv && cmDiv.CodeMirror) cmDiv.CodeMirror.setValue(arguments[1]);",
                textarea, hardCodedValue
        );
        iWaitForProcessingEnd();
    }

    @Then("I assert that I can see any error span in the modal with the following texts")
    public void iAssertThatICanSeeAnyErrorSpanInTheModalWithTexts(DataTable dataTable) {
        List<String> texts = dataTable.asList();
        for (String text : texts) {
            By xpath = By.xpath("//div[@id='modal-configuration-error-details']//span[contains(normalize-space(.), '" + text + "')]");
            assertThat(utils.isElementPresent(xpath)).isTrue();
        }
    }

    @When("^I enter hardcoded detection scenario value to the field with xpath \"([^\"]*)\"$")
    public void iEnterHardcodedDetScenarioValueToFieldWithXPath(String xpath) throws Throwable {
        // Hardcoded value
        String hardCodedValue = "Transaction.ProductSourceType = FORMAT(\"NUMBER\",\"050005\")";
        WebElement textarea = driver.findElement(By.xpath(xpath));
        ((JavascriptExecutor) driver).executeScript(
                "var textarea = arguments[0];"
                        + "var cmDiv = textarea.closest('.CodeMirror');"
                        + "if (cmDiv && cmDiv.CodeMirror) cmDiv.CodeMirror.setValue(arguments[1]);",
                textarea, hardCodedValue
        );
        iWaitForProcessingEnd();
    }

    @When("I enter value: {string} to text field with Xpath: {string}")
    public void iEnterValueToTextFieldWithXpath(String value, String xpath) {
        WebElement textarea = driver.findElement(By.xpath(xpath));
        String js =
                "var textarea = arguments[0];"
                        + "var cmDiv = textarea.closest('.CodeMirror');"
                        + "if (cmDiv && cmDiv.CodeMirror) {"
                        + "  cmDiv.CodeMirror.setValue(arguments[1]);"
                        + "} else {"
                        + "  var editors = document.querySelectorAll('.CodeMirror');"
                        + "  for (var i=0; i<editors.length; i++) {"
                        + "    var ed = editors[i];"
                        + "    if (ed.contains(textarea) && ed.CodeMirror) {"
                        + "      ed.CodeMirror.setValue(arguments[1]);"
                        + "      return;"
                        + "    }"
                        + "  }"
                        + "  throw 'CodeMirror instance not found for textarea';"
                        + "}";

        ((JavascriptExecutor) driver).executeScript(js, textarea, value);
    }

    @Then("I assert that no element with ID: {string} is present")
    public void iAssertThatNoElementWithIDIsPresent(String elementId) {
        if (!driver.findElements(By.id(elementId)).isEmpty()) {
            throw new AssertionError("Element with ID \"" + elementId + "\" is present!");
        }
        System.out.println("No element with ID: \"" + elementId + "\" is present.");
    }

    @Then("I ensure that element with Xpath: {string} is not present")
    public void iEnsureElementWithXpathIsNotPresent(String xpath) {
        List<WebElement> elements = driver.findElements(By.xpath(xpath));
        if (!elements.isEmpty()) {
            throw new AssertionError("Element with XPath \"" + xpath + "\" is present, but it should not be.");
        }
    }

    @When("^I click on select link in row: \"(\\d+)\" in table id: \"([^\"]+)\"$")
    public void iClickOnSelectLinkInRowWithPagination(int globalRowNumber, String tableId) {
        By tableXpath = By.xpath("//table[@id='" + tableId + "']");
        By paginatorLinks = By.xpath("//a[contains(@class,'fg-button') and contains(@aria-controls,'" + tableId + "') and not(contains(@class, 'ui-state-disabled'))]");
        int currentRow = 0;
        int currentPage = 1;
        int lastVisitedPage = 1;

        while (true) {
            WebElement tableElement = wait.until(ExpectedConditions.visibilityOfElementLocated(tableXpath));
            WebElement tbodyElement = tableElement.findElement(By.tagName("tbody"));
            List<WebElement> rows = tbodyElement.findElements(By.tagName("tr"));
            int rowsOnPage = rows.size();
            System.out.println("On page " + currentPage + "; Rows on this page: " + rowsOnPage + ", currentRow: " + currentRow);

            // If the desired row is within this page's rows
            if (globalRowNumber <= currentRow + rowsOnPage) {
                int rowIndexOnPage = globalRowNumber - currentRow - 1; // zero-based
                if (rowIndexOnPage < 0 || rowIndexOnPage >= rowsOnPage) {
                    throw new IllegalArgumentException("Row number " + globalRowNumber + " not found on any page.");
                }
                WebElement link = rows.get(rowIndexOnPage).findElement(By.xpath("./td[2]/a"));
                ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", link);
                ((JavascriptExecutor) driver).executeScript("arguments[0].click();", link);
                return;
            }

            currentRow += rowsOnPage;

            // Find all clickable page links
            List<WebElement> pageLinks = driver.findElements(paginatorLinks);

            // Find the next page number greater than lastVisitedPage
            boolean wentToNextPage = false;
            for (WebElement pageLink : pageLinks) {
                String pageNumText = pageLink.getText().trim();
                try {
                    int pageNum = Integer.parseInt(pageNumText);
                    if (pageNum > lastVisitedPage) { // go to next available numeric page
                        lastVisitedPage = pageNum;
                        currentPage = pageNum;
                        System.out.println("Clicking page: " + pageNum);

                        // Get unique row id before paginating, assign to final variable for use in lambda
                        List<WebElement> oldRows = tbodyElement.findElements(By.tagName("tr"));
                        final String oldFirstRowId;
                        if (!oldRows.isEmpty()) {
                            oldFirstRowId = oldRows.get(0).getAttribute("id");
                        } else {
                            oldFirstRowId = "";
                        }

                        pageLink.click();

                        // Wait for first row id to change
                        wait.until(driver -> {
                            WebElement freshTable = driver.findElement(tableXpath);
                            WebElement freshTbody = freshTable.findElement(By.tagName("tbody"));
                            List<WebElement> freshRows = freshTbody.findElements(By.tagName("tr"));
                            if (freshRows.isEmpty()) {
                                return false;
                            }
                            String newFirstRowId = freshRows.get(0).getAttribute("id");
                            return !newFirstRowId.equals(oldFirstRowId);
                        });

                        wentToNextPage = true;
                        break;
                    }
                } catch (NumberFormatException ignore) {
                    // Not a page number, ignore
                }
            }
            if (!wentToNextPage) {
                throw new IllegalArgumentException(
                        "Row number " + globalRowNumber + " not found in the table (not enough rows in all pages).");
            }
        }
    }

    @Then("I assert that TABLE_CONTENT contains {string} rows")
    public void iAssertThatTableContentContainsRows(String expectedRowCountStr) {
        int expectedRowCount = Integer.parseInt(expectedRowCountStr.trim());
        // Split TABLE_CONTENT into lines
        // Remove empty lines (in case there's a trailing newline)
        String[] lines = tableContent.split("\\r?\\n");
        int actualRowCount = lines.length - 1; // subtract 1 for the header

        // Optionally print out what was found
        System.out.println("Rows (excluding header): found=" + actualRowCount + ", expected=" + expectedRowCount);

        if (actualRowCount != expectedRowCount) {
            throw new AssertionError("Expected " + expectedRowCount + " rows, but found " + actualRowCount);
        }
    }

    @When("^I click on select checkbox on disclosure page in row: \"(.*)\" in table id: \"(.*)\"$")
    public void iClickOnSelectCheckboxInRowInTableIdOnDisclosurePage(String rowNumber, String tableId) {
        int oneBasedRow = Integer.parseInt(rowNumber);
        String checkboxXpath = "//table[@id='" + tableId + "']/tbody/tr[" + oneBasedRow + "]/td[1]//input[@type='checkbox']";

        // Wait for the checkbox to be present and visible
        WebDriverWait wait = new WebDriverWait(driver, 10);
        WebElement checkbox = wait.until(ExpectedConditions.visibilityOfElementLocated(By.xpath(checkboxXpath)));

        // Scroll it into view
        ((JavascriptExecutor)driver).executeScript("arguments[0].scrollIntoView({block: 'center'});", checkbox);

        // Sometimes a label is used for accessibility: try clicking the label if input is covered
        try {
            // Try normal click
            checkbox.click();
        } catch (ElementClickInterceptedException clickIntercepted) {
            // Fallback to JavaScript click if intercepted
            ((JavascriptExecutor)driver).executeScript("arguments[0].click();", checkbox);
        }
    }

    @Then("I assert that the text color of element with XPath {string} is {string}")
    public void iAssertTextColorOfElementWithXPathIs(String xpath, String expectedColor) {
        WebElement element = driver.findElement(By.xpath(xpath));
        String actualColor = element.getCssValue("color");
        if (!actualColor.equals(expectedColor)) {
            throw new AssertionError("Expected color: " + expectedColor + ", but was: " + actualColor);
        }
    }

    @Then("^I assert that all values in dropdown field \"([^\"]*)\" are among the following values$")
    public void assertDropdownValuesAreWhitelisted(String field, List<String> allowedValues) {
        WebElement dropdownElement = null;
        try {
            dropdownElement = driver.findElement(By.id(field));
        } catch (NoSuchElementException e) {
            try {
                dropdownElement = driver.findElement(By.name(field));
            } catch (NoSuchElementException ex) {
                throw new AssertionError("Dropdown with id or name '" + field + "' not found.");
            }
        }
        Select selectField = new Select(dropdownElement);
        List<String> actualValues = selectField.getOptions().stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
        for (String actual : actualValues) {
            if (!allowedValues.contains(actual)) {
                throw new AssertionError(
                        "Dropdown contains value not in the allowed list: "
                                + actual
                                + "\nAllowed: " + allowedValues
                                + "\nActual: " + actualValues
                );
            }
        }
    }

    @Then("I assert that {string} is in the screen name")
    public void iAssertThatVariableIsInTheScreenName(String variableName) {
        Object valueObject = scenarioDataContainer.getValue(variableName);
        String variableValue = valueObject != null ? valueObject.toString() : null;

        Assert.assertNotNull(
                variableName + " not found in scenario data container",
                variableValue
        );

        String headerXpath = "//h1";
        WebElement header = driver.findElement(By.xpath(headerXpath));
        String headerText = header.getText();

        Assert.assertTrue(
                headerText.contains(variableValue),
                "Screen name does not contain value of variable '" + variableName + "': " + variableValue
        );
    }

    @Then("I assert that field {string} is expanded")
    public void iAssertThatFieldIsExpanded(String fieldId) {
        WebElement toggle = driver.findElement(By.id(fieldId));
        String title = toggle.getAttribute("title");

        if ("Expand".equals(title)) {
            toggle.click();
            new WebDriverWait(driver, 5).until(
                    d -> "Collapse".equals(d.findElement(By.id(fieldId)).getAttribute("title"))
            );
            toggle = driver.findElement(By.id(fieldId));
        }
        Assert.assertEquals(
                toggle.getAttribute("title"),
                "Collapse",
                "Field with id '" + fieldId + "' is not expanded after clicking."
        );
    }

    @When("^I enter random text with size (\\d+) to text field with Id: \"([^\"]*)\"$")
    public void iEnterRandomTextWithSizeToTextFieldWithId(int size, String fieldId) throws Throwable {
        // Generate random alphabetic string of specified size
        String randomText = org.apache.commons.lang3.RandomStringUtils.randomAlphabetic(size);
        waits.waitForElementVisibility(By.id(fieldId));
        driver.findElement(By.id(fieldId)).clear();
        driver.findElement(By.id(fieldId)).sendKeys(randomText);
        iWaitForProcessingEnd();
    }

    @Then("I assert that comment at {string} is different from comment at {string} in extracted table")
    public void assertDifferentManualCommentsAtActions(String action1, String action2) {
        // Split the tableContent into lines
        String[] lines = tableContent.split("\n");

        // Get header indexes for 'Action' and 'Comment'
        String[] headers = lines[0].split("\t");
        int actionIdx = -1;
        int commentIdx = -1;
        for (int i = 0; i < headers.length; i++) {
            if (headers[i].equals("Action")) {
                actionIdx = i;
            }
            if (headers[i].equals("Comment")) {
                commentIdx = i;
            }
        }
        if (actionIdx == -1 || commentIdx == -1) {
            throw new AssertionError("Action or Comment column not found in table header.");
        }

        String manual1 = null;
        String manual2 = null;

        for (int i = 1; i < lines.length; i++) { // skip header
            String[] parts = lines[i].split("\t", -1);
            if (parts.length <= Math.max(actionIdx, commentIdx)) {
                continue;
            }
            if (parts[actionIdx].equals(action1) && manual1 == null) {
                // Inline extraction logic:
                String comment = parts[commentIdx];
                int lastDot = comment.lastIndexOf(". ");
                if (lastDot == -1) {
                    manual1 = comment.trim();
                } else {
                    manual1 = comment.substring(lastDot + 2).trim();
                }
            } else if (parts[actionIdx].equals(action2) && manual2 == null) {
                String comment = parts[commentIdx];
                int lastDot = comment.lastIndexOf(". ");
                if (lastDot == -1) {
                    manual2 = comment.trim();
                } else {
                    manual2 = comment.substring(lastDot + 2).trim();
                }
            }
            if (manual1 != null && manual2 != null) {
                break;
            }
        }

        if (manual1 == null) {
            throw new AssertionError("Could not find user comment for action: " + action1);
        }
        if (manual2 == null) {
            throw new AssertionError("Could not find user comment for action: " + action2);
        }
        if (manual1.equals(manual2)) {
            throw new AssertionError(String.format("User comments for actions '%s' and '%s' are the same: '%s'", action1, action2, manual1));
        }
        System.out.printf("User comments are different as expected:%n- %s: '%s'%n- %s: '%s'%n", action1, manual1, action2, manual2);
    }

    @Then("I assert that value in the element with id {string} equals: {string}")
    public void assertValueInElementById(String id, String expectedValue) {
        WebElement element = driver.findElement(By.id(id));
        String actualValue = element.getAttribute("value");
        assertEquals("Value in element with id '" + id + "' did not match expected.", expectedValue, actualValue);
    }

    @Then("I ensure that value in field with id {string} is empty")
    public void iEnsureThatValueInFieldWithIdIsEmpty(String id) {
        WebElement field = driver.findElement(By.id(id));
        String value = field.getAttribute("value");
        assertTrue("Expected field with id '" + id + "' to be empty, but found: " + value,
                value == null || value.isEmpty());
    }

    @Then("I ensure that dropdown list with id {string} has no value select")
    public void iEnsureThatDropdownListWithIdHasNoValueSelect(String id) {
        WebElement dropdown = driver.findElement(By.id(id));
        Select select = new Select(dropdown);
        String selectedValue = select.getFirstSelectedOption().getAttribute("value");

        if (selectedValue != null && !selectedValue.isEmpty()) {
            // Select the empty value option
            select.selectByValue("");
            // Update selectedValue after selection
            selectedValue = select.getFirstSelectedOption().getAttribute("value");
        }

        assertTrue("Dropdown with id '" + id + "' has a selected value: '" + selectedValue + "'",
                selectedValue == null || selectedValue.isEmpty());
    }

    @Then("^I enter remembered disclosure id into field with id \"([^\"]*)\"$")
    public void enterRememberedDisclosureIdIntoFieldWithId(String fieldId) {
        String disclosureId = scenarioDataContainer.getValue("disclosureID");
        if (disclosureId == null) {
            throw new IllegalStateException("No disclosureID found in scenarioDataContainer. Make sure it was set before this step.");
        }
        WebElement inputField = driver.findElement(By.id(fieldId));
        waits.waitForElementVisibility(inputField);
        inputField.clear();
        inputField.sendKeys(disclosureId);
    }

    @Then("I assert that value at {string} equals {string}")
    public void assertValueAtXpathEquals(String xpath, String expectedValue) {
        WebElement element = driver.findElement(By.xpath(xpath));
        String actualValue = element.getText().replace("\u00a0", " ").trim(); // convert non-breaking spaces too!
        System.out.println("DEBUG: Value found at xpath '" + xpath + "': '" + actualValue + "'");
        Assert.assertEquals(actualValue, expectedValue,
                "Value at xpath [" + xpath + "] was [" + actualValue + "], but expected [" + expectedValue + "]");
    }

    @Then("^I see field: \"([^\"]*)\"$")
    public void iSeeFieldWithGivenName(String fieldName) throws Throwable {
        iSeeFieldWithGivenNameInSection(fieldName, "");
    }

    @Then("^I see field with label: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iSeeFieldWithGivenNameInSection(String fieldName, String sectionName) {
        By xpath = By.xpath(String.format(".//label[normalize-space(text())='%1$s']", fieldName));
        List<WebElement> fields;
        if (sectionName.isEmpty()) {
            fields = driver.findElements(xpath);
            if (fields.isEmpty()) {
                Assert.fail("Field with label '" + fieldName + "' was NOT found.");
            }
        } else {
            WebElement section = utils.getSectionByName(sectionName);
            fields = section.findElements(xpath);
            if (fields.isEmpty()) {
                Assert.fail("Field with label '" + fieldName + "' was NOT found in section '" + sectionName + "'.");
            }
        }
    }

    @Then("I assert that field with xpath: {string} is not editable")
    public void assertThatFieldWithXpathIsNotEditable(String xpath) {
        WebElement element = wait.until(ExpectedConditions.visibilityOfElementLocated(By.xpath(xpath)));

        // Check if the element is a span with non-interactive content or has a read-only class
        boolean isNotEditable = element.getAttribute("class").contains("ab-read-only")
                || !"text".equals(element.getTagName())
                && !"textarea".equals(element.getTagName())
                && !"select".equals(element.getTagName());

        assertTrue("The element with xpath " + xpath + " should not be editable", isNotEditable);
    }

    @Then("I assert that field with xpath: {string} is editable")
    public void assertThatFieldWithXpathIsEditable(String xpath) {
        WebElement element = wait.until(ExpectedConditions.visibilityOfElementLocated(By.xpath(xpath)));

        // Check if the element is an input, textarea, or select and is enabled
        boolean isEditable = element.isEnabled()
                && (element.getTagName().equalsIgnoreCase("input")
                || element.getTagName().equalsIgnoreCase("textarea")
                || element.getTagName().equalsIgnoreCase("select"));

        assertTrue("The element with xpath " + xpath + " should be editable", isEditable);
    }

    @Then("I assert that field with id {string} is mandatory")
    public void assertThatFieldWithIdIsMandatory(String id) {
        WebElement element = driver.findElement(By.id(id));
        String classAttr = element.getAttribute("class");
        boolean isMandatory = classAttr.contains("ab-mandatory") || classAttr.contains("mandatoryFieldBkgColour");
        assertTrue("Field with id " + id + " is not mandatory.", isMandatory);
    }

    @When("I click the customer node for role {string}")
    public void iClickCustomerNodeForRole(String role) {
        By partyNode = By.xpath("//a[contains(@class,'node') and contains(text(),': " + role + "')]");
        WebDriverWait wait = new WebDriverWait(driver, 10);
        WebElement node = wait.until(ExpectedConditions.elementToBeClickable(partyNode));
        node.click();
    }

    @When("^I enter the remembered transactionId into the field with xpath \"([^\"]*)\"$")
    public void enterRememberedTransactionIdIntoField(String xpath) {
        String transactionId = ScenarioDataContainer.getInstance().getValue("transactionId");
        if (transactionId == null || transactionId.trim().isEmpty()) {
            throw new IllegalStateException("No transactionId found in ScenarioDataContainer. Make sure it was set before this step.");
        }
        logger.info("Entering remembered transactionId: " + transactionId + " into field with xpath: " + xpath);
        WebElement inputField = driver.findElement(By.xpath(xpath));
        inputField.clear();
        inputField.sendKeys(transactionId);
    }

    @Then("I assert that field {string} has valid date time format")
    public void assertFieldHasValidDateTimeFormat(String fieldName) {
        String pattern = "^\\d{2}/\\d{2}/\\d{4} \\d{2}:\\d{2}:\\d{2}$";
        WebElement element = locateFieldByLabelOrId(fieldName); // See your helper above!
        String value = element.getAttribute("value");
        if (value == null || value.isEmpty()) {
            value = element.getText();
        }
        if (value == null) {
            value = "";
        } else {
            value = value.trim();
        }
        if (!Pattern.matches(pattern, value)) {
            throw new AssertionError("Field " + fieldName + " with value '" + value + "' does not match pattern DD/MM/YYYY HH:MM:SS");
        }
    }

    @When("I click the node for remembered {word} in the tree")
    public void clickNodeForRememberedVariable(String variableName) {
        String value = ScenarioDataContainer.getInstance().getValue(variableName);
        if (value == null || value.trim().isEmpty()) {
            throw new IllegalStateException("No value found for " + variableName + " in ScenarioDataContainer.");
        }
        String xpath = "//div[contains(@class,'nodelist')]//a[contains(@class,'node') and contains(normalize-space(text()),'" + value + "')]";
        WebDriverWait wait = new WebDriverWait(driver, 10);
        WebElement link = wait.until(ExpectedConditions.elementToBeClickable(By.xpath(xpath)));
        link.click();
    }

    @When("I remember value at {string} and store last {int} characters as {string}")
    public void iRememberValueAtAndStoreLastNChars(String xpath, int numChars, String variableName) {
        WebElement element = driver.findElement(By.xpath(xpath));
        String value = element.getAttribute("value");
        if (value == null || value.isEmpty()) {
            value = element.getText();
        }
        // Defensive: If text is shorter than numChars, take the whole string
        String valueToStore = value.length() <= numChars ? value : value.substring(value.length() - numChars);
        scenarioDataContainer.putValue(variableName, valueToStore);
        System.out.println("Stored last " + numChars + " chars from [" + xpath + "] as [" + variableName + "]: " + valueToStore);
    }

    @Then("^I see at most one data row in section name: \"([^\"]*)\"$")
    public void iSeeAtMostOneDataRowInSection(String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        List<WebElement> dataRows = section.findElements(By.cssSelector("tr.even, tr.odd"));
        if (dataRows.size() > 1) {
            throw new AssertionError("Section '" + sectionName + "' contains more than one data row! (" + dataRows.size() + ")");
        }
    }

    @When("I remember value from drop-down field with id {string} and store it as {string}")
    public void rememberValueFromDropDownFieldWithIdAndStoreItAs(String dropdownId, String variableName) {
        WebElement dropdown = driver.findElement(By.id(dropdownId));
        Select select = new Select(dropdown);
        String selectedText = select.getFirstSelectedOption().getText().trim();

        // Store in scenario or global variable container
        ScenarioDataContainer.getInstance().putValue(variableName, selectedText);
        System.out.println("Remembered value from dropdown [" + dropdownId + "]: '" + selectedText + "' as '" + variableName + "'");
    }

    @Then("I assert the following fields by id have any value")
    public void assertFollowingFieldsHaveAnyValue(List<String> fieldIds) {
        for (String fieldId : fieldIds) {
            assertFieldWithIdHasAnyValue(fieldId);
        }
    }

    @Then("I assert that field with id {string} has any value")
    public void assertFieldWithIdHasAnyValue(String fieldId) {
        WebElement field = driver.findElement(By.id(fieldId));
        String value;
        // For dropdowns use selected text
        if ("select".equalsIgnoreCase(field.getTagName())) {
            Select select = new Select(field);
            value = select.getFirstSelectedOption().getText();
        } else {
            value = field.getAttribute("value");
            if (value == null) {
                value = field.getText();
            }
        }
        org.junit.Assert.assertTrue(
                "Field with id [" + fieldId + "] is empty or null!",
                value != null && !value.trim().isEmpty()
        );
    }

    @When("^I select first value from dropdown list with id: \"([^\"]*)\"$")
    public void iSelectFirstValueFromDropdownListWithId(String dropdownId) throws Throwable {
        waits.waitForElementVisibility(By.id(dropdownId));
        Select select = new Select(driver.findElement(By.id(dropdownId)));
        select.selectByIndex(0);
        iWaitForProcessingEnd();
    }

    @Then("I see column {string} has all those values")
    public void iSeeColumnHasAllThoseValues(String columnName, DataTable dataTable) {
        List<Map<String, String>> fieldValues = dataTable.asMaps(String.class, String.class);
        String[] lines = tableContent.split("\n");
        // Parse headers to find column index
        String[] headerParts = lines[0].split("\t");
        int columnIndex = -1;
        for (int i = 0; i < headerParts.length; i++) {
            if (headerParts[i].trim().equals(columnName)) {
                columnIndex = i;
                break;
            }
        }
        if (columnIndex == -1) {
            throw new AssertionError("Column '" + columnName + "' not found in table headers.");
        }

        // For each value, check if it exists in the specified column
        for (Map<String, String> fieldValue : fieldValues) {
            String rawValue = fieldValue.get("value");
            String value = substituteVariables(rawValue, scenarioDataContainer);
            boolean found = false;
            // Start with line 1 (skip headers)
            for (int row = 1; row < lines.length; row++) {
                String[] parts = lines[row].split("\t");
                if (parts.length > columnIndex && parts[columnIndex].trim().equals(value)) {
                    found = true;
                    break;
                }
            }
            if (!found) {
                throw new AssertionError("Value not found in column '" + columnName + "': " + value);
            }
        }
        if (lines.length <= 0) {
            throw new AssertionError("Failed to parse table content correctly.");
        }

        System.out.println("All provided values were found in column '" + columnName + "'.");
    }

    @Then("I do not see column {string} with any of those values")
    public void iDoNotSeeColumnWithAnyOfThoseValues(String columnName, DataTable dataTable) {
        List<Map<String, String>> fieldValues = dataTable.asMaps(String.class, String.class);
        String[] lines = tableContent.split("\n");
        String[] headerParts = lines[0].split("\t");
        int columnIndex = -1;
        for (int i = 0; i < headerParts.length; i++) {
            if (headerParts[i].trim().equals(columnName)) {
                columnIndex = i;
                break;
            }
        }
        if (columnIndex == -1) {
            throw new AssertionError("Column '" + columnName + "' not found in table headers.");
        }

        for (Map<String, String> fieldValue : fieldValues) {
            String rawValue = fieldValue.get("value");
            String value = substituteVariables(rawValue, scenarioDataContainer);
            for (int row = 1; row < lines.length; row++) {
                String[] parts = lines[row].split("\t");
                if (parts.length > columnIndex && parts[columnIndex].trim().equals(value)) {
                    throw new AssertionError("Unexpected value found in column '" + columnName + "': " + value);
                }
            }
        }
        if (lines.length <= 0) {
            throw new AssertionError("Failed to parse table content correctly.");
        }

        System.out.println("None of the provided values were found in column '" + columnName + "'.");
    }

    @Then("I assert dropdown {string} matches country names from the DB reference view")
    public void dropdownMatchesDbReferenceView(String dropdownId) {
        // Query DB country names
        String query = "SELECT country_name FROM v_nca_country WHERE vm_nca = 'Y' ORDER BY country_name";
        List<String> dbCountries = databaseDataHandler.executeSelectStatementAndGetColumnAsList(query, "country_name");

        // Read dropdown country names from the UI (by id)
        WebElement dropdown = driver.findElement(By.id(dropdownId));
        Select select = new Select(dropdown);
        List<String> uiCountries = select.getOptions().stream()
                .map(WebElement::getText)
                .map(String::trim)
                .filter(s -> !s.isEmpty())
                .collect(Collectors.toList());

        // Compare as sets, disregard order
        HashSet<String> dbSet = new HashSet<>(dbCountries);
        HashSet<String> uiSet = new HashSet<>(uiCountries);

        // If mismatch, report missing/extra
        if (!dbSet.equals(uiSet)) {
            HashSet<String> missingInUi = new HashSet<>(dbSet);
            missingInUi.removeAll(uiSet);
            HashSet<String> extraInUi = new HashSet<>(uiSet);
            extraInUi.removeAll(dbSet);

            throw new AssertionError(
                    "Dropdown with id '" + dropdownId + "' does not match DB countries.\n"
                            +
                            "Missing in UI: " + missingInUi + "\n"
                            +
                            "Extra in UI: " + extraInUi
            );
        }
        // Success
    }

    @When("I click on node XPath {string}")
    public void iClickOnNodeXPath(String xpath) throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, 10);
        WebElement node = wait.until(ExpectedConditions.elementToBeClickable(By.xpath(xpath)));
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", node);
        node.click();
        iWaitForProcessingEnd();
    }

    @When("^I click the center of the page$")
    public void iClickCenterOfPage() throws Throwable {
        // Get viewport size
        JavascriptExecutor js = (JavascriptExecutor) driver;
        Long width = (Long) js.executeScript("return window.innerWidth");
        Long height = (Long) js.executeScript("return window.innerHeight");

        // Calculate center coordinates
        int x = (int) (width / 2);
        int y = (int) (height / 2);

        // Move mouse to the center and click
        new Actions(driver)
                .moveByOffset(x, y)
                .click()
                .perform();

        // Move mouse back to (0,0) offset to reset relative movements for future actions
        new Actions(driver)
                .moveByOffset(-x, -y)
                .perform();

        iWaitForProcessingEnd();
    }

    @When("I ensure the checkbox in pop-up with id {string} is selected")
    public void ensureCheckboxInPopupSelected(String id) {
        WebDriverWait wait = new WebDriverWait(driver, 10);

        // Locate the <a> by its ID
        WebElement anchor = wait.until(ExpectedConditions.visibilityOfElementLocated(By.id(id)));

        // Find the checkbox <input> inside the <a>
        WebElement checkbox = anchor.findElement(By.cssSelector("input[type='checkbox']"));

        // If checkbox is already selected, do nothing
        if (checkbox.isSelected()) {
            return;
        }

        try {
            checkbox.click();
        } catch (ElementClickInterceptedException e) {
            // If click is intercepted, try clicking the anchor
            try {
                anchor.click();
            } catch (WebDriverException ex) {
                // As a last resort, use JavaScript
                ((JavascriptExecutor) driver).executeScript("arguments[0].click();", checkbox);
            }
        } catch (WebDriverException e) {
            // For other WebDriver exceptions, also try JS click
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", checkbox);
        }
    }

    @Then("^I compare scenario variable \"([^\"]*)\" is different from scenario variable \"([^\"]*)\"$")
    public void compareScenarioVariableIsDifferentFromScenarioVariable(String var1, String var2) {
        Object val1 = scenarioDataContainer.getValue(var1);
        Object val2 = scenarioDataContainer.getValue(var2);
        if (val1 == null || val2 == null) {
            throw new AssertionError("One of the variables is null: " + var1 + "=" + val1 + ", " + var2 + "=" + val2);
        }
        System.out.println("Comparing scenario variables (should be different): " + var1 + "=" + val1 + ", " + var2 + "=" + val2);
        assertThat(val1.toString()).isNotEqualTo(val2.toString());
    }

    @Then("^I enter remembered case id value into the field with id \"([^\"]*)\"$")
    public void enterRememberedCaseIdValueIntoFieldWithId(String fieldId) {
        String caseId = scenarioDataContainer.getValue("caseId");
        if (caseId == null || caseId.isEmpty()) {
            throw new IllegalStateException("No remembered case id is available to enter.");
        }
        WebElement inputField = driver.findElement(By.id(fieldId));
        waits.waitForElementVisibility(inputField);
        inputField.clear();
        inputField.sendKeys(caseId);
    }

    @Then("I assert dropdown {string} matches currency codes from the DB reference view")
    public void dropdownMatchesCurrencyCodesFromDbView(String dropdownId) {
        // Query DB currency codes
        String query = "SELECT CURRENCY_CODE FROM V_NCA_CURRENCY WHERE VM_NCA = 'Y' ORDER BY CURRENCY_CODE";
        List<String> dbCurrencyCodes = databaseDataHandler.executeSelectStatementAndGetColumnAsList(query, "CURRENCY_CODE");

        // Read dropdown currency codes from the UI (by id)
        WebElement dropdown = driver.findElement(By.id(dropdownId));
        Select select = new Select(dropdown);
        List<String> uiCurrencyCodes = select.getOptions().stream()
                .map(WebElement::getText)
                .map(String::trim)
                .filter(s -> !s.isEmpty())
                .collect(Collectors.toList());

        // Compare as sets, disregard order
        HashSet<String> dbSet = new HashSet<>(dbCurrencyCodes);
        HashSet<String> uiSet = new HashSet<>(uiCurrencyCodes);

        if (!dbSet.equals(uiSet)) {
            HashSet<String> missingInUi = new HashSet<>(dbSet);
            missingInUi.removeAll(uiSet);
            HashSet<String> extraInUi = new HashSet<>(uiSet);
            extraInUi.removeAll(dbSet);

            throw new AssertionError(
                    "Dropdown with id '" + dropdownId + "' does not match DB currency codes.\n"
                            + "Missing in UI: " + missingInUi + "\n"
                            + "Extra in UI: " + extraInUi
            );
        }
        // Success
    }

    @Then("^I check that field labelled \"([^\"]*)\" has \"(\\d+)\" characters$")
    public void iCheckFieldLabelCharacterCount(String label, int expectedLength) {
        // Try input by label's 'for'
        List<WebElement> labels = driver.findElements(By.xpath("//label[normalize-space(text())='" + label + "']"));
        if (labels.isEmpty()) {
            throw new AssertionError("Label not found: " + label);
        }
        String forId = labels.get(0).getAttribute("for");
        WebElement valueEl = null;
        if (forId != null && !forId.isEmpty()) {
            try {
                valueEl = driver.findElement(By.id(forId));
            } catch (NoSuchElementException ignore) {
                // Intentionally ignored -- will try to find span next
            }
        }
        // If not input, find following span
        if (valueEl == null) {
            By spanXpath = By.xpath("//label[normalize-space(text())='" + label + "']/following::span[contains(@class,'ab-value')][1]");
            valueEl = driver.findElement(spanXpath);
        }
        String value;
        if (valueEl.getTagName().equals("input")) {
            value = valueEl.getAttribute("value");
        } else {
            value = valueEl.getText();
        }
        if (value == null) {
            value = "";
        }
        assertEquals("Character count does not match.", expectedLength, value.length());
    }

    @Then("^I compare scenario variable \"([^\"]*)\" substring from position (\\d+) with scenario variable \"([^\"]*)\"$")
    public void compareScenarioVariableSubstringWithScenarioVariable(String sourceVar, int startPos, String targetVar) {
        String sourceValue = ScenarioDataContainer.getInstance().getValue(sourceVar);
        String targetValue = ScenarioDataContainer.getInstance().getValue(targetVar);

        if (sourceValue == null) {
            throw new AssertionError("Scenario variable not found or null: " + sourceVar);
        }
        if (targetValue == null) {
            throw new AssertionError("Scenario variable not found or null: " + targetVar);
        }
        if (startPos < 1 || startPos > sourceValue.length()) {
            throw new AssertionError(
                    "Invalid start position: " + startPos
                            + " for variable " + sourceVar
                            + " (length " + sourceValue.length() + ")"
            );
        }

        String subStr = sourceValue.substring(startPos - 1);

        Assert.assertEquals(
                subStr,              // actual value
                targetValue,         // expected value
                "Comparison failed: substring \"" + subStr + "\" (from " + sourceVar + ")"
                        + " != \"" + targetValue + "\" (from " + targetVar + ")"
        );
    }

    @Then("^I see no data rows in table in section id: \"([^\"]*)\"$")
    public void iSeeNoDataRowsInTableInSectionId(String sectionDivId) {
        WebElement section = driver.findElement(By.id(sectionDivId));
        WebElement table = section.findElement(By.xpath(".//table"));
        List<WebElement> rows = table.findElements(By.xpath(".//tbody/tr"));
        boolean hasRealData = false;
        for (WebElement row : rows) {
            String visibleText = row.getText().replace("\u00A0", "").replace("Select a list", "").trim();
            if (!visibleText.isEmpty()) {
                hasRealData = true;
                break;
            }
        }
        Assert.assertFalse(hasRealData, "Expected no data rows in section '" + sectionDivId + "', but found some.");
    }
}