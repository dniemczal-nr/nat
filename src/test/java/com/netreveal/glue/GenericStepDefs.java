package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.*;
import com.netreveal.support.glue.Generic;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.*;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.interactions.Actions;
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
import java.util.*;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;
import static org.testng.AssertJUnit.assertTrue;

public class GenericStepDefs extends BasePage<GenericStepDefs> {
    public Utils utils;
    private Generic generic;
    private Waits waits = new Waits();
    private RemoteServerOperations remoteServerOperations = RemoteServerOperations.getInstance();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private GenericProjectWorkflowActions genericProjectWorkflowActions;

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

    @When("^I enter value: \"([^\"]*)\" to filter field with title: \"([^\"]*)\"$")
    public void iEnterValueToFilterFieldWithTitle(String value, String fieldName) throws Throwable {
        String xpath = "//input[contains(@title, \"" + fieldName + "\")]";
        WebElement input = waits.getElementWithWaitForElementVisibility(By.xpath(xpath));
        input.clear();
        input.sendKeys(utils.getOrConvertValue(value));
        input.sendKeys(Keys.ENTER);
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

    @When("^I click element by id: \"([^\"]*)\"$")
    public void iClickElementById(String elementId) throws Throwable {
        waits.waitForElementVisibility(By.id(elementId));
        driver.findElement(By.id(elementId)).click();
        iWaitForProcessingEnd();
        iWaitHereForSeconds("1");
    }

    @When("^I click element by partial id: \"([^\"]*)\"$")
    public void iClickElementByPartialId(String partialId) throws Throwable {
        By selector = By.cssSelector("[id*='" + partialId + "']");
        waits.waitForElementVisibility(selector);
        driver.findElement(selector).click();
        iWaitForProcessingEnd();
        iWaitHereForSeconds("1");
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
    public void iClickKeyActionsButton() throws Throwable {
        String xpath = utils.getLocatorPropValue("XPATH_KEY_ACTION_BUTTON");
        waits.waitForElementVisibility(By.xpath(xpath));
        WebElement element = driver.findElement(By.xpath(xpath));
        Actions action = new Actions(driver);
        action.moveToElement(element).pause(3000).perform();
        iWaitHereForSeconds("1");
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

    @When("^I click button with label name: \"([^\"]*)\"$")
    public void iClickButtonWithLabelName(String label) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), label);
        By button = By.xpath(xpath);
        WebDriverWait wait = new WebDriverWait(driver, 10);
        WebElement element = wait.until(ExpectedConditions.visibilityOfElementLocated(button));
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView({block:'center'});", element);
        wait.until(ExpectedConditions.elementToBeClickable(element));
        try {
            element.click();
        } catch (ElementClickInterceptedException e) {
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", element);
        } catch (StaleElementReferenceException e) {
            element = wait.until(ExpectedConditions.elementToBeClickable(button));
            try {
                element.click();
            } catch (ElementClickInterceptedException ie) {
                ((JavascriptExecutor) driver).executeScript("arguments[0].click();", element);
            }
        }
        iWaitForProcessingEnd();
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
    public void iClickPopUpFieldById(String fieldId) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_LINK_CONTAINING_ID"), fieldId);
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iWaitHereForSeconds("2");
    }

    @When("^I click button with label: \"([^\"]*)\" in popup section$")
    public void iClickButtonWithLabelinPopup(String label) throws Throwable {
        WebElement section = utils.getPopupSectionByName("");
        String xpath = String.format("//button[(@title='%s') or (normalize-space(text())='%s')]", label, label);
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

    @When("^I click button with label: \"([^\"]*)\" in popup$")
    public void iClickButtonWithLabelInPopup(String label) throws Throwable {
        String popupButtonXpath = "//div[@id='screenPopupContainer']//a[span[text()='" + label + "'] or @title='" + label + "']";
        waits.waitForElementVisibility(By.xpath(popupButtonXpath));
        driver.findElement(By.xpath(popupButtonXpath)).click();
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
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", row);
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

    @When("^I click on tab with text: \"([^\"]*)\"$")
    public void iClickOnTabWithText(String label) throws Throwable {
        String xpath = String.format("//a[(normalize-space(text())='%s') and (@data-toggle='tab' or ancestor::ul[contains(@class,'tabs')])]", label);
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    @When("^I click on checkbox with name: \"([^\"]*)\"$")
    public void iClickOnCheckBoxWithName(String name) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_CHECKBOX"), name);
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    @When("^I click on checkbox with Id: \"([^\"]*)\"$")
    public void iClickOnCheckBoxWithId(String id) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_CHECKBOX"), id);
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

    @Then("^I see values in customer summary section:$")
    public void iSeeValuesInCustomerSummarySection(List<Map<String, String>> valueList) throws Throwable  {
        for (Map<String, String> valueRow : valueList) {
            String expectedValue = valueRow.get("VALUE");
            String field = valueRow.get("FIELD");
            boolean found = false;
            List<WebElement> inputs = driver.findElements(By.xpath("//input[@type='hidden' and @name='" + field + "']"));
            for (WebElement input : inputs) {
                String actualValue = input.getAttribute("value");
                actualValue = actualValue.replace('\u00A0', ' ').trim();
                String normalizedExpected = expectedValue.replace('\u00A0', ' ').trim();
                if (actualValue.equals(normalizedExpected)) {
                    found = true;
                    break;
                }
            }
            if (!found) {
                List<WebElement> spans = driver.findElements(By.xpath("//input[@type='hidden' and @name='" + field + "']/preceding-sibling::span[contains(@class,'ab-value')]"));
                for (WebElement span : spans) {
                    String actualText = span.getText().replace('\u00A0', ' ').trim();
                    String normalizedExpected = expectedValue.replace('\u00A0', ' ').trim();
                    if (actualText.equals(normalizedExpected)) {
                        found = true;
                        break;
                    }
                }
            }
            if (!found) {
                throw new AssertionError("Value '" + expectedValue + "' for field '" + field + "' was not found in customer summary section.");
            }
        }
        iWaitForProcessingEnd();
    }

    @Then("^I do not see field: \"([^\"]*)\"$")
    public void iDoNotSeeFieldWithGivenName(String fieldName) throws Throwable {
        iDoNotSeeFieldWithGivenName(fieldName, "");
        iWaitHereForSeconds("2");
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

    @Then("^I see value: \"([^\"]*)\" in field with id: \"([^\"]*)\"$")
    public void iSeeValueInFieldWithID(String value, String fieldId) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_FIELD_WITH_ID"),
                fieldId, utils.getOrConvertValue(value));
        waits.waitForElementVisibility(By.xpath(xpath));
        iWaitForProcessingEnd();
    }

    @Then("^I see value: \"([^\"]*)\" in text field with class: \"([^\"]*)\"$")
    public void iSeeValueInTextFieldWithClass(String value, String fieldName) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_FIELD_WITH_CLASS"),
                fieldName, utils.getOrConvertValue(value));
        waits.waitForElementVisibility(By.xpath(xpath));
        iWaitForProcessingEnd();
    }

    @Then("^I do not see any value in text field with class: \"([^\"]*)\"$")
    public void iDoNotSeeAnyValueInTextFieldWithClass(String fieldName) throws Throwable {
        WebElement section = utils.getPopupSectionByName("");
        String xpath = String.format(".//input[@name='%s']", fieldName);
        waits.waitForElementPresence(By.xpath(xpath));
        WebElement textField = section.findElement(By.xpath(xpath));
        String textFieldValue = textField.getAttribute("value");
        if (!textFieldValue.isEmpty()) {
            throw new AssertionError("Expected the text field to be empty, but it contains: " + textFieldValue);
        }
        iWaitForProcessingEnd();
    }

    @Then("^I see value: \"([^\"]*)\" in dropdown field: \"([^\"]*)\"$")
    public void iSeeValueInDropdownFieldWithLabel(String value, String fieldName) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_DROPDOWN_FIELD"), fieldName);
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

    @Then("^I do not see value: \"([^\"]*)\" in dropdown field: \"([^\"]*)\"$")
    public void iDoNotSeeValueInDropdownFieldWithLabel(String value, String fieldName) throws Throwable {
        String selectXpath = String.format(".//select[@name='%s'] | .//select[@id='%s']", fieldName, fieldName);
        waits.waitForElementVisibility(By.xpath(selectXpath));
        String convertedValue = utils.getOrConvertValue(value);

        List<WebElement> options = driver.findElement(By.xpath(selectXpath)).findElements(By.tagName("option"));
        boolean isValuePresent = options.stream()
                .anyMatch(opt -> opt.getText().trim().equals(convertedValue.trim()));

        assertThat(isValuePresent).isFalse();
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

    @Then("^I see value: \"([^\"]*)\" in column: \"([^\"]*)\" in row: \"([^\"]*)\" in table id: \"([^\"]*)\"$")
    public void iSeeValueInColumnInRowInTable(String expectedValue, String headerName, String rowNumber, String tableId) throws Throwable {
        WebElement table = driver.findElement(By.id(tableId));
        waits.waitForElementVisibility(table);
        List<WebElement> headers = table.findElements(By.xpath(".//th"));
        int columnIndex = -1;
        for (int i = 0; i < headers.size(); i++) {
            WebElement headerCell = headers.get(i);
            String cellText = headerCell.getText().trim();
            if (cellText.equals(headerName.trim())) {
                columnIndex = i + 1;
                break;
            }
        }
        if (columnIndex == -1) {
            throw new AssertionError("Header not found: " + headerName);
        }
        List<WebElement> rows = table.findElements(By.xpath(".//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]"));
        int finalRowNumber = utils.getRowNumber(rowNumber);
        assertThat(rows.size()).isAtLeast(finalRowNumber);
        WebElement row = rows.get(finalRowNumber - 1);
        WebElement cell = row.findElement(By.xpath("./td[" + columnIndex + "]"));
        String actualValue = cell.getText();
        assertThat(actualValue).contains(utils.getOrConvertValue(expectedValue));
    }

    @Then("^I see value: \"([^\"]*)\" in column: \"([^\"]*)\" in table id: \"([^\"]*)\"$")
    public void iSeeValueInColumnInTable(String expectedValue, String headerName, String tableId) throws Throwable {
        WebElement table = driver.findElement(By.id(tableId));
        waits.waitForElementVisibility(table);

        // Find header index (1-based)
        List<WebElement> headers = table.findElements(By.xpath(".//th"));
        int columnIndex = -1;
        for (int i = 0; i < headers.size(); i++) {
            if (headers.get(i).getText().trim().equals(headerName.trim())) {
                columnIndex = i + 1;
                break;
            }
        }
        if (columnIndex == -1) {
            throw new AssertionError("Header not found: " + headerName);
        }
        // Find all cells in that column
        List<WebElement> rows = table.findElements(By.xpath(".//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]"));
        boolean found = false;
        for (WebElement row : rows) {
            WebElement cell = row.findElement(By.xpath("./td[" + columnIndex + "]"));
            String actualValue = cell.getText();
            if (actualValue != null && actualValue.contains(utils.getOrConvertValue(expectedValue))) {
                found = true;
                break;
            }
        }
        assertTrue("Value '" + expectedValue + "' not found in column '" + headerName + "' of table: " + tableId, found);
    }

    @Then("^I do not see any value in section id: \"([^\"]*)\"$")
    public void iDoNotSeeValueInSectionId(String sectionName) throws Throwable {
        String xpath = ".//table//div[@id='" + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))]"
                + "[not(contains(@id,'Limiter'))] | .//table[@id='" + sectionName + "']"
                + "//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | .//table//a[@id='"
                + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | "
                + ".//h3/a[text()='" + sectionName + "']/ancestor::div | .//div[@id='"
                + sectionName + "'] | .//tr/td/form[@name='" + sectionName + "'] |  .//div[contains(@class,'"
                + sectionName + "')]/table";
        waits.waitForElementVisibility(By.xpath(xpath));
        String rowsXPath = "//table[@id='" + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow')) and not(contains(@id,'Limiter'))]";
        List<WebElement> rows = driver.findElements(By.xpath(rowsXPath));
        Assert.assertTrue(rows.isEmpty(), "Section '" + sectionName + "' is not empty!");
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

    @Then("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\" in row: \"([^\"]*)\" in section by name: \"([^\"]*)\"$")
    public void iSeeValueInFieldInRowInSectionByName(
            String expectedValue, String fieldName, String rowNumber, String sectionName) throws Throwable {
        WebElement section = null;
        Exception lastError = null;
        try {
            section = driver.findElement(By.id(sectionName));
        } catch (Exception e) {
            lastError = e;
        }
        if (section == null) {
            try {
                section = driver.findElement(By.id("sectionContent-" + sectionName));
            } catch (Exception e) {
                lastError = e;
            }
        }
        if (section == null) {
            try {
                section = driver.findElement(By.xpath("//table[contains(@id,'" + sectionName + "')]"));
            } catch (Exception e) {
                lastError = e;
            }
        }
        if (section == null) {
            throw new NoSuchElementException("Section not found for name: " + sectionName, lastError);
        }
        int finalRowNumber = Integer.parseInt(rowNumber);
        List<WebElement> rows = section.findElements(By.xpath(".//tbody/tr"));
        if (rows.size() < finalRowNumber) {
            throw new AssertionError("Row " + finalRowNumber + " does not exist in section " + sectionName);
        }
        WebElement row = rows.get(finalRowNumber - 1);
        String value = "";
        try {
            value = row.findElement(By.xpath(
                    String.format(".//td[contains(@class,'%s')]//span", fieldName)
            )).getText().trim();
        } catch (NoSuchElementException e) {
            value = row.findElement(By.xpath(
                    String.format(".//td[contains(@class,'%s')]", fieldName)
            )).getText().trim();
        }
        if (!value.contains(expectedValue)) {
            throw new AssertionError(String.format("Expected value '%s' in row %d, field '%s', section '%s', but found '%s'",
                    expectedValue, finalRowNumber, fieldName, sectionName, value));
        }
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
        String xpath = "//div[@class='warning']"
                + " | //span[@class='validationError']"
                + " | //p[contains(@id,'notification')]"
                + " | //div[contains(@class, 'ab-notification') and contains(@class, 'error')]"
                + " | //div[contains(@class, 'ab-notification') and contains(@class, 'error')]//p"
                + " | //p[@id='ab-notification-description']";
        waits.waitForElementVisibility(By.xpath(xpath));
        String messageText = driver.findElement(By.xpath(xpath)).getText().replaceAll("\\s+", " ").trim();
        assertThat(messageText).contains(warningMessage);
    }

    @Then("^I see success containing message: \"([^\"]*)\"$")
    public void iSeeSuccessContainingMessage(String successMessage) {
        String xpath = ".//div[contains(@class,'success')]";
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getText()).contains(successMessage);
    }

    @When("^I wait here for: \"([^\"]*)\" seconds$")
    public void iWaitHereForSeconds(String time) throws Throwable {
        Thread.sleep(1000 * Integer.parseInt(time));
    }

    @When("^I scroll screen down$")
    public void iScrollScreenDown() {
        utils.scrollPageDown();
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

    @Then("^I see substring: \"([^\"]*)\" in cell: \"([^\"]*)\" in row: \"([^\"]*)\" in section id: \"([^\"]*)\"$")
    public void iSeeSubstringInCellInRowInSectionId(String expectedSubstring, String cellNumber,
                                                    String rowNumber, String sectionId) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionById(sectionId);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        waits.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value = row.findElement(By.xpath(String.format(
                utils.getLocatorPropValue("XPATH_COLUMN_WITH_POSITION"), cellNumber))).getText();
        assertThat(value).contains(utils.getOrConvertValue(expectedSubstring));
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

    @Then("^I see column titled \"([^\"]*)\" in table in section with id \"([^\"]*)\"$")
    public void iSeeColumnTitledInSectionById(String columnName, String sectionId) {
        String xpath = String.format("//div[@id='%s']//table//th/a[normalize-space(text())='%s']",
                sectionId, columnName);
        try {
            WebElement header = driver.findElement(By.xpath(xpath));
        } catch (NoSuchElementException e) {
            Assert.fail("Column '" + columnName + "' not found in table with section id '" + sectionId + "'");
        }
    }

    @Then("^I see column: \"([^\"]*)\" on dashboard screen: \"([^\"]*)\"$")
    public void iSeeColumnNamedOnDashbord(String columnName, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        // You may need to adapt the 'getSectionByName' to identify the section that contains the data table
        try {
            // Find the header cell (th) with exact text matching columnName
            section.findElement(By.xpath(String.format(utils.getLocatorPropValue("XPATH_DASHBOARD_COLUMN_LABEL"),
                    columnName)));
            // If not found, NoSuchElementException will be thrown
        } catch (NoSuchElementException ex) {
            throw new AssertionError("Column '" + columnName + "' not visible in section '" + sectionName + "'");
        }
    }

    @Then("^I see column: \"([^\"]*)\" in table in section: \"([^\"]*)\"$")
    public void iSeeColumnNamedInTableInSection(String columnName, String sectionId) {
        WebElement section = driver.findElement(By.id(sectionId));
        WebElement table = section.findElement(By.xpath(".//table"));
        List<WebElement> ths = table.findElements(By.xpath(".//thead/tr[not(contains(@class,'filterRow'))]/th"));
        boolean found = ths.stream().anyMatch(th -> th.getText().trim().equalsIgnoreCase(columnName));
        assertTrue("Table does not have visible column header: " + columnName, found);
    }

    @When("^I maximise section: \"([^\"]*)\"$")
    public void iMaximiseSection(String sectionName) throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        if (section.findElement(By.className("minMaxButton")).getAttribute("title").contains("Maximise")) {
            section.findElement(By.className("minMaxButton")).click();
            iWaitHereForSeconds("3");
        }
    }

    @When("^I maximise section$")
    public void iMaximiseSection2() throws Throwable {
        String xpath = ".//a[@title='Maximise' and @class='minMaxButton']";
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

    @Then("^I see following fields in section$")
    public void iSeeFollowingFieldsInSection(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                utils.iSeeFieldLabeled(valueRow.get("FIELD LABEL"), valueRow.get("SECTION NAME"));
            } catch (StaleElementReferenceException ex) {
                utils.iSeeFieldLabeled(valueRow.get("FIELD LABEL"), valueRow.get("SECTION NAME"));
            }
        }
        iWaitForProcessingEnd();
    }

    @Then("^I see following fields in popup section$")
    public void iSeeFollowingFieldsInPopupSection(List<Map<String, String>> valueList) throws Throwable {
        WebElement popupSection = driver.findElement(By.id("screenPopupContainer"));
        waits.waitForElementVisibility(By.id("screenPopupContainer"));
        for (Map<String, String> valueRow : valueList) {
            String fieldLabel = valueRow.get("FIELD LABEL");
            try {
                utils.iSeeFieldLabeledInSection(fieldLabel, popupSection);
            } catch (StaleElementReferenceException ex) {
                utils.iSeeFieldLabeledInSection(fieldLabel, popupSection);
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

    @Then("^I see following values in table$")
    public void iSeeFollowingValuesInTable(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeValueInFieldInRowInSectionByName(
                        utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"),
                        valueRow.get("ROW NUMBER"),
                        valueRow.get("SECTION NAME"));
            } catch (StaleElementReferenceException ex) {
                iSeeValueInFieldInRowInSectionByName(
                        utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"),
                        valueRow.get("ROW NUMBER"),
                        valueRow.get("SECTION NAME"));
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

    @Then("^I see following values in fields$")
    public void iSeeFollowingValuesInFields(List<Map<String, String>> valueList) {
        for (Map<String, String> valueRow : valueList) {
            String fieldName = valueRow.get("FIELD NAME");
            String expectedValue = valueRow.get("VALUE");
            Utils.assertVisibleFieldValueEquals(driver, fieldName, expectedValue);
        }
    }

    @Then("^I see following values in fields in section with name$")
    public void iSeeFollowingValuesInFieldInSectionWithGivenName(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> row : valueList) {
            String sectionName = row.get("SECTION NAME");
            String fieldName = row.get("FIELD NAME");
            String expectedValue = row.get("VALUE");
            WebElement section = utils.getSectionByNameUseMap(sectionName);
            if (section == null) {
                throw new AssertionError("Section '" + sectionName + "' not found!");
            }
            List<WebElement> inputs = section.findElements(By.xpath(".//input[@name='" + fieldName + "']"));
            if (inputs.isEmpty()) {
                throw new AssertionError("Field '" + fieldName + "' not found in section '" + sectionName + "'!");
            }
            String actualValue = inputs.get(0).getAttribute("value");
            if (!expectedValue.equals(actualValue)) {
                throw new AssertionError(
                        "Expected value '" + expectedValue + "' for field '" + fieldName
                                + "' in section '" + sectionName + "', but found '" + actualValue + "'.");
            }
        }
    }

    @Then("^I see following values in Subject Details on Alert Details screen$")
    public void iSeeFollowingValuesInSubjectDetailsOnAlertDetailsScreen(List<Map<String, String>> valueList) throws Throwable {
        WebElement section = driver.findElement(By.id("SNB_WLM_SubjectAlertDetails_Section"));
        for (Map<String, String> row : valueList) {
            String fieldName = row.get("FIELD_NAME");
            String expectedValue = row.get("VALUE");
            List<WebElement> inputs = section.findElements(By.xpath(".//input[@name='" + fieldName + "']"));
            if (inputs.isEmpty()) {
                throw new AssertionError("Field '" + fieldName + "' not found in section!");
            }
            String actualValue = inputs.get(0).getAttribute("value");
            if (!expectedValue.equals(actualValue)) {
                throw new AssertionError(
                        "Expected value '" + expectedValue + "' for field '" + fieldName + "', but found '" + actualValue + "'.");
            }
        }
        iWaitForProcessingEnd();
    }

    @Then("^I see following values in fields in popup section with name: \"([^\"]*)\"$")
    public void iSeeValuesInFieldsInPopupSectionWithName(String sectionName, List<Map<String, String>> valueList) throws Throwable {
        // Wait for popup(s) to be present and visible if necessary
        List<WebElement> dialogs = driver.findElements(By.cssSelector("div.ui-dialog[style*='display: block']"));
        WebElement section = null;
        for (WebElement dialog : dialogs) {
            List<WebElement> forms = dialog.findElements(By.xpath(".//form[@name='" + sectionName + "']"));
            if (!forms.isEmpty()) {
                section = forms.get(0);
                break;
            }
        }
        if (section == null) {
            throw new AssertionError("Popup section with form name '" + sectionName + "' not found!");
        }
        for (Map<String, String> row : valueList) {
            String fieldName = row.get("FIELD NAME");
            String expectedValue = row.get("VALUE");
            boolean found = false;
            // Find matching hidden input fields
            List<WebElement> inputs = section.findElements(By.xpath(".//input[@name='" + fieldName + "']"));
            for (WebElement input : inputs) {
                String actualValue = input.getAttribute("value");
                actualValue = actualValue != null ? actualValue.replace('\u00A0', ' ').trim() : "";
                String normalizedExpected = expectedValue != null ? expectedValue.replace('\u00A0', ' ').trim() : "";
                if (actualValue.equals(normalizedExpected)) {
                    found = true;
                    break;
                }
            }
            // Optionally, also check visible span if needed
            if (!found) {
                List<WebElement> spans = section.findElements(By.xpath(".//input[@name='" + fieldName + "']/preceding-sibling::span[contains(@class,'ab-value')]"));
                for (WebElement span : spans) {
                    String actualText = span.getText().replace('\u00A0', ' ').trim();
                    String normalizedExpected = expectedValue.replace('\u00A0', ' ').trim();
                    if (actualText.equals(normalizedExpected)) {
                        found = true;
                        break;
                    }
                }
            }
            if (!found) {
                throw new AssertionError("Field '" + fieldName + "' in popup section '" + sectionName + "' not found with value '" + expectedValue + "'!");
            }
        }
    }

    @Then("^I see following values in field in section with given name$")
    public void iSeeFollowingValuesInFieldInSectioName(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                String xpath = String.format(utils.getLocatorPropValue("XPATH_SECTION"));
                waits.waitForElementVisibility(By.xpath(xpath));
                iWaitForProcessingEnd();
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

    @When("^I see element with id: \"([^\"]*)\"$")
    public void iSeeElementWithId(String elementId) throws Throwable {
        String xpath = "//a[contains(@id, '" + elementId + "')]";
        List<WebElement> elements = driver.findElements(By.xpath(xpath));
        boolean isElementVisible = false;
        for (WebElement element : elements) {
            if (element.isDisplayed()) {
                isElementVisible = true;
                break;
            }
        }
        if (!isElementVisible) {
            throw new Exception("Element with ID: " + elementId + " is not visible while it should be.");
        }
        iWaitForProcessingEnd();
    }

    @When("^I do not see element with id: \"([^\"]*)\"$")
    public void iDoNotSeeElementWithId(String elementId) throws Throwable {
        String xpath = "//a[contains(@id, '" + elementId + "')]";
        if (!driver.findElements(By.xpath(xpath)).isEmpty()) {
            throw new Exception("Element with ID: " + elementId + " was found while it should not be available.");
        }
        iWaitForProcessingEnd();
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

    @When("I click table header with text: \"([^\"]*)\"$")
    public void iClickTableHeaderWithText(String tableHeaderClass) {
        By elementXpath = By.xpath("(//th[contains(@class, '"
                + tableHeaderClass.toLowerCase() + "')]/span)[1]");
        waits.waitForElementVisibility(elementXpath);
        waits.waitForElementToBeClickableAndClick(elementXpath);
    }

    @When("^I click table header with name \"([^\"]*)\" in section \"([^\"]*)\"$")
    public void iClickTableHeaderWithNameInSection(String headerName, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        String headerXpath = ".//th[div[normalize-space(text())='" + headerName + "'] or a[normalize-space(text())='" + headerName + "']]";
        WebElement header = section.findElement(By.xpath(headerXpath));
        waits.waitForElementVisibility(header);
        try {
            WebElement link = header.findElement(By.xpath(".//a[normalize-space(text())='" + headerName + "']"));
            waits.waitForElementToBeClickableAndClick(link);
        } catch (NoSuchElementException e) {
            waits.waitForElementToBeClickableAndClick(header);
        }
        try {
            waits.waitForSeconds("3");
        } catch (InterruptedException e) {
            throw new RuntimeException(e);
        }
    }

    @When("^I click link table header with name \"([^\"]*)\" in table with id \"([^\"]*)\"$")
    public void iClickLinkTableHeaderWithNameInTableWithId(String headerName, String tableId) throws InterruptedException {
        WebElement table = driver.findElement(By.id(tableId));
        WebElement headerLink = table.findElement(By.xpath(".//th/a[normalize-space(text())='" + headerName + "']"));
        waits.waitForElementVisibility(headerLink);
        waits.waitForElementToBeClickableAndClick(headerLink);
        waits.waitForSeconds("1");
    }

    @When("^I click table header with name \"([^\"]*)\" in table with id \"([^\"]*)\"$")
    public void iClickTableHeaderWithNameInTableWithId(String headerName, String tableId) throws InterruptedException {
        WebElement table = driver.findElement(By.id(tableId));
        List<WebElement> headers = table.findElements(By.xpath(".//th/div[contains(@class, 'DataTables_sort_wrapper')]"));
        boolean found = false;
        for (WebElement div : headers) {
            String text = div.getText().trim();
            if (text.equalsIgnoreCase(headerName.trim())) {
                waits.waitForElementVisibility(div);
                waits.waitForElementToBeClickableAndClick(div);
                waits.waitForSeconds("1");
                found = true;
                break;
            }
        }
        if (!found) {
            throw new NoSuchElementException(
                    "No table header named '" + headerName + "' found in table with id '" + tableId + "'");
        }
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
        String xpath = ".//label[text()='" + elementText + "'] | .//span[text()='" + elementText + "']";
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
        By elementXpath = By.xpath("//a[contains(@title,'" + title + "')]");
        waits.waitForElementToBeClickableAndClick(elementXpath);
    }

    //    @When("^I open section with text: \"([^\"]*)\" if it is not opened$")
    //    public void iOpenSectionWithTextIfItIsNotOpened(String text) {
    //        String expanded = "//a[contains(@class,'expanded')][contains(@id,'"
    //                + text.replaceAll("\\s+", "") + "')]";
    //        boolean isSectionOpened = driver.findElements(By.xpath(expanded)).isEmpty();
    //        if (isSectionOpened) {
    //            String collapsed = "//a[contains(@class,'collapsed')][contains(@id,'"
    //                    + text.replaceAll("\\s+", "") + "')]";
    //            driver.findElement(By.xpath(collapsed)).click();
    //        }
    //    }

    @When("^I open section with text: \"([^\"]*)\" if it is not opened$")
    public void iOpenSectionWithTextIfItIsNotOpened(String sectionName) {
        // Find the div containing the specified section name
        String divXpath = "//div[contains(@class, 'SectionDivider')]"
                + "[.//span[normalize-space(text())='" + sectionName + "']]";
        WebElement sectionDiv = driver.findElement(By.xpath(divXpath));
        WebElement toggleLink = sectionDiv.findElement(By.xpath(".//a[contains(@class,'ab-collapse')]"));

        // Check if section is expanded
        String classValue = toggleLink.getAttribute("class");
        if (classValue.contains("collapsed")) {
            toggleLink.click();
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

    @Then("^I click on popup icon in column: \"(.*)\" for row: \"(.*)\" in section \"(.*)\"$")
    public void iClickOnPopupIconInColumnForRowInSection(String columnName, int rowNo, String sectionName) {
        clickPopupIconInColumnForRowInSection(sectionName, columnName, rowNo);
    }

    public void clickPopupIconInColumnForRowInSection(String sectionName, String columnName, int rowNo) {
        WebElement section = utils.getSectionByName(sectionName);
        if (section == null) {
            throw new NoSuchElementException("Section not found: " + sectionName);
        }
        WebElement table = section.findElement(By.xpath(".//table"));
        if (table == null) {
            throw new NoSuchElementException("No table found in section: " + sectionName);
        }
        List<WebElement> headers = table.findElements(By.xpath(".//thead//th"));
        int columnIndex = -1;
        for (int i = 0; i < headers.size(); i++) {
            String headerText = headers.get(i).getText().trim();
            if (headerText.equalsIgnoreCase(columnName)) {
                columnIndex = i;
                break;
            }
        }
        if (columnIndex < 0) {
            throw new NoSuchElementException("Column '" + columnName + "' not found in table in section '" + sectionName + "'");
        }
        WebElement row = table.findElement(By.xpath(".//tbody/tr[" + rowNo + "]"));
        WebElement cell = row.findElement(By.xpath("./td[" + (columnIndex + 1) + "]"));
        WebElement popupIcon = cell.findElement(By.xpath(".//a[img[contains(@class,'ab-image') and @alt='" + columnName + "']]"));
        popupIcon.click();
    }

    @Then("I see customer information: \"([^\"]*)\" in Associated Information section$")
    public void iSeeCustomerInformationInAssociatedInformationSection(String value) {
        WebElement section = driver.findElement(By.id("sectionContent-section3531"));
        assertTrue(section.getText().contains(value));
    }

    @Then("I refresh the screen")
    public void iRefreshTheScreen() throws Throwable {
        WebElement refreshButton = driver.findElement(By.xpath("//a[contains(@title,'Refresh')]"));
        waits.waitForElementVisibility(refreshButton);
        refreshButton.click();
        iWaitForProcessingEnd();
    }

}
