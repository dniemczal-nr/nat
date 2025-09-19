package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.jcraft.jsch.JSchException;
import com.netreveal.pages.LoginPage;
import com.netreveal.pages.menuItems.administration.configManagement.ImportConfigurationPage;
import com.netreveal.support.*;
import com.netreveal.support.glue.Generic;
import com.util.Config;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.*;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.testng.Assert;

import java.io.*;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.*;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;


import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;
import static com.util.Config.getLoginURL;

public class GenericStepDefs extends BasePage<GenericStepDefs> {
    public Utils utils;
    private Generic generic;
    private SimpleSupport simpleSupport;
    private LoginPage loginPage;
    private Waits waits = new Waits();
    private RemoteServerOperations remoteServerOperations = new RemoteServerOperations();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private GenericProjectWorkflowActions genericProjectWorkflowActions;
    public ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    @FindBy(xpath = "//a[contains(@id,'Next')] | //a[@type='button']/span[contains(text(),'Save')]")
    private WebElement nextButton;

    @FindBy(xpath = ".//div[contains(@class, 'dataTables_processing')]")
    protected WebElement processingTable;

    public GenericStepDefs(Utils utils) {
        this.utils = utils;
        this.generic = new Generic(utils);
        this.genericProjectWorkflowActions = new GenericProjectWorkflowActions(this);
        driver.manage().timeouts().pageLoadTimeout(10, TimeUnit.MINUTES);
    }

    public String uniqueNumberGenerator() {
        LocalDateTime now = LocalDateTime.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMMddHHmmssSSS");
        return now.format(formatter);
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

    @When("^I make sure that value is set to descending$")
    public void iMakeSureThatValueIsSetToDescending() {
        utils.valueIsDescending();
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
    public void iEnterTestFileToTextFieldWithId(String file, String fieldId) throws Throwable {
        waits.waitForElementVisibility(By.id(fieldId));
        driver.findElement(By.id(fieldId)).clear();
        String template = new TestDataHandler().readLocalFile(file);
        driver.findElement(By.id(fieldId)).sendKeys(utils.getOrConvertValue(WlmXmlHandler.loadXmlAndReturn(template)));
        iWaitForProcessingEnd();
    }

    @When("^I enter value: \"([^\"]*)\" to trade finance status text field")
    public void iEnterValueToTradeFinanceStatusTextField(String value) throws Throwable {
        By elementXpath = By.xpath("//div[contains(@id,'WLMRB_Work_AlertStatus_E_COMBO_1_tokenised_dropdown_WLMRB_TFBOLookupTransactionsWorklist_1')]/ul/li/input");
        waits.waitForElementVisibility(elementXpath);
        driver.findElement(elementXpath).clear();
        driver.findElement(elementXpath).sendKeys(utils.getOrConvertValue(value) + Keys.ENTER);
        iWaitForProcessingEnd();
    }

    @When("^I enter value: \"([^\"]*)\" to alerted entities organization unit text field")
    public void iEnterValueToAlertedEntitiesOrganizationUnitTextField(String value) throws Throwable {
        By elementXpath = By.xpath("//div[contains("
                + "@id,'WLMRB_OrganizationUnit_COMBO_tokenised_dropdown_WLMRB_CustomerFilter_select_tokenised_chosen')]/ul/li/input");
        waits.waitForElementVisibility(elementXpath);
        driver.findElement(elementXpath).clear();
        driver.findElement(elementXpath).sendKeys(utils.getOrConvertValue(value) + Keys.ENTER);
        iWaitForProcessingEnd();
    }

    @When("^I enter value: \"([^\"]*)\" to trade finance organization unit text field")
    public void iEnterValueToTradeFinanceOrganizationUnitTextField(String value) throws Throwable {
        By elementXpath = By.xpath("//div[contains("
                + "@id,'WLMRB_OrganizationUnit_E_COMBO_1_tokenised_dropdown_WLMRB_TFBOLookupTransactionsWorklist_1_select_tokenised_chosen')]/ul/li/input");
        waits.waitForElementVisibility(elementXpath);
        driver.findElement(elementXpath).clear();
        driver.findElement(elementXpath).sendKeys(utils.getOrConvertValue(value) + Keys.ENTER);
        iWaitForProcessingEnd();
    }

    @When("^I enter unique number to text field with Id: \"([^\"]*)\"$")
    public void iEnterUniqueNumberToTextFieldWithId(String fieldId) throws Throwable {
        waits.waitForElementVisibility(By.id(fieldId));
        driver.findElement(By.id(fieldId)).clear();
        String value = uniqueNumberGenerator();
        driver.findElement(By.id(fieldId)).sendKeys(utils.getOrConvertValue(value));
        iWaitForProcessingEnd();
    }

    @When("^I enter value: \"(.*)\" to text field with title: \"(.*)\"$")
    public void iEnterValueToTextFieldWithTitle(String value, String title) throws Throwable {
        By elementXpath = By.xpath("//input[@title='" + title + "']");
        waits.waitForElementVisibility(elementXpath);
        driver.findElement(elementXpath).clear();
        driver.findElement(elementXpath).sendKeys(utils.getOrConvertValue(value + Keys.ENTER));
        iWaitForProcessingEnd();
    }

    @When("^I click element by id: \"([^\"]*)\"$")
    public void iClickElementById(String elementId) throws Throwable {
        waits.waitForElementVisibility(By.id(elementId));
        driver.findElement(By.id(elementId)).click();
        iWaitForProcessingEnd();
    }

    @When("^I click element by class \"([^\"]*)\"$")
    public void iClickElementByClass(String elementClassName) throws Throwable {
        By elementXpath = By.xpath("//*[@class='" + elementClassName + "']");
        waits.waitForElementVisibility(elementXpath);
        driver.findElement(elementXpath).click();
        iWaitForProcessingEnd();
    }

    @When("^I click on date column$")
    public void iClickOnDateColumn() throws Throwable {
        By elementXpath = By.xpath("//th[contains(@class, 'ALERT_DATETIME')]");
        waits.waitForElementVisibility(elementXpath);
        driver.findElement(elementXpath).click();
        iWaitForProcessingEnd();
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

    @When("^I select value: \"([^\"]*)\" from dropdown list with Id: \"([^\"]*)\"$")
    public void iSelectValueFromDropdownListWithId(String value, String listId) throws Throwable {
        waits.waitForElementVisibility(By.id(listId));
        String xpath = String.format(utils.getLocatorPropValue("CSS_DROPDOWN_LIST"), listId);
        Select ddList = new Select(driver.findElement(By.cssSelector(xpath)));
        ddList.selectByVisibleText(utils.getOrConvertValue(value));
        iWaitForProcessingEnd();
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
        ddList.selectByIndex(0);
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

    @When("^I check and add example entity")
    public void iCheckAndAddExampleEntity() throws Throwable {
        if (driver.findElements(By.xpath("//span[contains(text(),'Hans Bring Meflammenwerfer')]")).isEmpty()) {
            String addRow = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), "Add Row");
            iWaitHereForSeconds("3");
            driver.findElement(By.xpath(addRow)).click();
            driver.switchTo().frame(driver.findElement(By.xpath("//iframe")));
            String entityId = "//span/input[ancestor::div/span/label/u[contains(text(),'ENTITY_ID')]]"
                    + "[not(contains(@class,'textbutton'))]";
            driver.findElement(By.xpath(entityId)).sendKeys("1001");
            String fullName = "//span/input[ancestor::div/span/label[contains(text(),'STOP_WORDS')]]"
                    + "[not(contains(@class,'textbutton'))]";
            driver.findElement(By.xpath(fullName)).sendKeys("Hans Bring Meflammenwerfer");
            driver.findElement(By.xpath("//input[contains(@id,'submit')]")).click();
            driver.switchTo().parentFrame();
        }
        if (driver.findElements(By.xpath("//span[contains(text(),'General Kenobi')]")).isEmpty()) {
            String addRow = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), "Add Row");
            iWaitHereForSeconds("3");
            driver.findElement(By.xpath(addRow)).click();
            driver.switchTo().frame(driver.findElement(By.xpath("//iframe")));
            String entityId = "//span/input[ancestor::div/span/label/u[contains(text(),'ENTITY_ID')]]"
                    + "[not(contains(@class,'textbutton'))]";
            driver.findElement(By.xpath(entityId)).sendKeys("1002");
            String fullName = "//span/input[ancestor::div/span/label[contains(text(),'STOP_WORDS')]]"
                    + "[not(contains(@class,'textbutton'))]";
            driver.findElement(By.xpath(fullName)).sendKeys("General Kenobi");
            String description = "//span/input[ancestor::div/span/label[contains(text(),'DESCRIPTION')]]"
                    + "[not(contains(@class,'textbutton'))]";
            driver.findElement(By.xpath(description)).sendKeys("Hello there");
            driver.findElement(By.xpath("//input[contains(@id,'submit')]")).click();
            driver.switchTo().parentFrame();
        }
        iWaitForProcessingEnd();
    }

    @When("^I try login into NetReveal as \"(.*)\"$")
    public void iTryLogIntoNetRevealAs(String userType) {
        simpleSupport = new SimpleSupport();
        loginPage = LoginPage.open(getLoginURL());
        if ((!driver.findElements(By.xpath("//body[contains(@class,'loginPage')]//button")).isEmpty())) {
            simpleSupport.getLoginHelper().iLogIntoNetRevealAs(userType, loginPage);
        }
    }

    @When("^I add BEAST role to ES")
    public void iAddBeastRoleToEs() throws Throwable {
        while (driver.findElements(By.xpath("//*[@id='base_PermissionRoles__fromListField']/option[text()='ES_access']")).size() > 0) {
            driver.findElement(By.xpath("//*[@id='base_PermissionRoles__fromListField']/option[text()='ES_access']")).click();
            driver.findElement(By.xpath("//span[contains(@class,'ab-icon ab-icon-next')]")).click();
        }
    }

    @When("^I check and create RBI admin")
    public void iCheckAndCreateRbiAdmin() throws Throwable {
        if (driver.findElements(By.xpath("//a[@title='Login: rbi-admin']")).isEmpty()) {
            iClickElementById("base_userSearchResultsbase_UserCreate10_spanicon");
            iEnterValueToTextFieldWithId("rbi-admin", "base_UserCreateSection__base_Users_Login");
            iEnterValueToTextFieldWithId(Config.getUserDataDefaultPassword(), "base_UserCreateSection__base_Users_Password");
            iEnterValueToTextFieldWithId(Config.getUserDataDefaultPassword(), "base_UserCreateSection__base_Users_ConfirmPassword");
            iEnterValueToTextFieldWithId("RbiSystem", "base_UserCreateSection__base_Users_FirstName");
            iEnterValueToTextFieldWithId("User", "base_UserCreateSection__base_Users_LastName");
            iEnterValueToTextFieldWithId("0", "base_UserCreateSection__base_Users_PwdExpiryPeriod");
            iEnterValueToTextFieldWithId(Config.getUserDataDefaultPassword(), "base_UserCreateSection__base_Users_Memo");
            iClickElementById("save");

        } else {

            driver.findElement(By.xpath("//a[@title='Login: rbi-admin']")).click();

        }
        iClickElementById("base_UserDetailGroupstab");
        while (driver.findElements(By.xpath("//select[contains(@id,'base_UserDetailGroups__fromListField')]"
                + "/option")).size() > 0) {
            driver.findElement(By.xpath("//select[contains(@id,'base_UserDetailGroups__fromListField')]"
                    + "/option")).click();
            driver.findElement(By.xpath("//span[contains(@class,'ab-icon ab-icon-next')]")).click();
        }
        iClickElementById("Save_spanicon");
        iClickElementById("base_UserDetailRolestab");

        if (driver.findElements(By.xpath("//td[contains(@class,'ROLE_NAME')][text()='Administration Role']")).isEmpty()) {
            iClickElementById("base_UserDetailRolesbase_UserGrantRole10_spanicon");
            iSelectValueFromDropdownListWithName("Administration Role", "ROLE_ID");
            iSelectValueFromDropdownListWithName("Top Level", "DOMAIN_ID");
            iSelectValueFromDropdownListWithName("Group", "ORGANIZATION_ID");
            iClickElementById("save");
        }
        if (driver.findElements(By.xpath("//td[contains(@class,'ROLE_NAME')][text()='WLMRB Entity Screens Role']")).isEmpty()) {
            iClickElementById("base_UserDetailRolesbase_UserGrantRole10_spanicon");
            iSelectValueFromDropdownListWithName("WLMRB Entity Screens Role", "ROLE_ID");
            iSelectValueFromDropdownListWithName("Top Level", "DOMAIN_ID");
            iSelectValueFromDropdownListWithName("Group", "ORGANIZATION_ID");
            iClickElementById("save");
        }
        if (driver.findElements(By.xpath("//td[contains(@class,'ROLE_NAME')][text()='WLMRB Entity Workflows Role']")).isEmpty()) {
            iClickElementById("base_UserDetailRolesbase_UserGrantRole10_spanicon");
            iSelectValueFromDropdownListWithName("WLMRB Entity Workflows Role", "ROLE_ID");
            iSelectValueFromDropdownListWithName("Top Level", "DOMAIN_ID");
            iSelectValueFromDropdownListWithName("Group", "ORGANIZATION_ID");
            iClickElementById("save");
        }
        if (driver.findElements(By.xpath("//td[contains(@class,'ROLE_NAME')][text()='WLMRB RT Transactions Screens Role']")).isEmpty()) {
            iClickElementById("base_UserDetailRolesbase_UserGrantRole10_spanicon");
            iSelectValueFromDropdownListWithName("WLMRB RT Transactions Screens Role", "ROLE_ID");
            iSelectValueFromDropdownListWithName("Top Level", "DOMAIN_ID");
            iSelectValueFromDropdownListWithName("Group", "ORGANIZATION_ID");
            iClickElementById("save");
        }
        if (driver.findElements(By.xpath("//td[contains(@class,'ROLE_NAME')][text()='WLMRB RT Transactions Workflows Rol']")).isEmpty()) {
            iClickElementById("base_UserDetailRolesbase_UserGrantRole10_spanicon");
            iSelectValueFromDropdownListWithName("WLMRB RT Transactions Workflows Role", "ROLE_ID");
            iSelectValueFromDropdownListWithName("Top Level", "DOMAIN_ID");
            iSelectValueFromDropdownListWithName("Group", "ORGANIZATION_ID");
            iClickElementById("save");
        }
        if (driver.findElements(By.xpath("//td[contains(@class,'ROLE_NAME')][text()='ES_access']")).isEmpty()) {
            iClickElementById("base_UserDetailRolesbase_UserGrantRole10_spanicon");
            iSelectValueFromDropdownListWithName("ES_access", "ROLE_ID");
            iSelectValueFromDropdownListWithName("Top Level", "DOMAIN_ID");
            iSelectValueFromDropdownListWithName("Group", "ORGANIZATION_ID");
            iClickElementById("save");
        }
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
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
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
                + "[not(contains(@id,'Limiter'))] | .//table[@id='"
                + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] "
                + "| .//h3/a[text()='" + sectionName + "']/ancestor::div";
        System.out.println(xpath);
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElements(By.xpath(xpath)).size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    @Then("^I upload Text Normalization configuration")
    public void iUploadTextNormalizationConfiguration() {
        ImportConfigurationPage importConfigurationPage = ImportConfigurationPage.initImportConfigurationPage();
        importConfigurationPage.fillRequiredToAttachImportConfiguration();
    }

    @Then("^I upload match exclusion configuration")
    public void iUploadMatchExclusionConfiguration() {
        ImportConfigurationPage importConfigurationPage = ImportConfigurationPage.initImportConfigurationPage();
        importConfigurationPage.fillRequiredToAttachImportMatchExclusionConfiguration();
    }

    @Then("^I upload Synonyms configuration")
    public void iUploadSynonymsConfiguration() {
        ImportConfigurationPage importConfigurationPage = ImportConfigurationPage.initImportConfigurationPage();
        importConfigurationPage.fillRequiredToAttachImportSynonymsConfiguration();
    }

    @Then("^I upload 92 WLM config merge file part 1")
    public void iUpload92WlmConfigMergeFilePart1() {
        ImportConfigurationPage importConfigurationPage = ImportConfigurationPage.initImportConfigurationPage();
        importConfigurationPage.fillRequiredToAttachConfig92MergePart1();
    }

    @Then("^I upload WLM config 2")
    public void iUploadWlmConfig2() {
        ImportConfigurationPage importConfigurationPage = ImportConfigurationPage.initImportConfigurationPage();
        importConfigurationPage.fillRequiredToAttachConfigFilteringConfig2();
    }

    @Then("^I upload 92 WLM config merge file part 2")
    public void iUpload92WlmConfigMergeFilePart2() {
        ImportConfigurationPage importConfigurationPage = ImportConfigurationPage.initImportConfigurationPage();
        importConfigurationPage.fillRequiredToAttachConfig92MergePart2();
    }

    @Then("^I upload 92 WLM config merge IBL file")
    public void iUpload92WlmConfigMergeIBLsFile() {
        ImportConfigurationPage importConfigurationPage = ImportConfigurationPage.initImportConfigurationPage();
        importConfigurationPage.fillRequiredToAttachConfig92MergePart2();
    }

    @Then("^I upload Filtering Import 92 WLM config file")
    public void iUploaFilteringImport92WlmConfigFile() {
        ImportConfigurationPage importConfigurationPage = ImportConfigurationPage.initImportConfigurationPage();
        importConfigurationPage.fillRequiredToAttachConfigFilteringImport92();
    }

    @Then("^I upload Filtering Config 92 IBL WLM config file")
    public void iUploaFilteringConfig92IblWlmConfigFile() {
        ImportConfigurationPage importConfigurationPage = ImportConfigurationPage.initImportConfigurationPage();
        importConfigurationPage.fillRequiredToAttachConfigFilteringConfig92Ibl();
    }

    @Then("^I upload Filtering Config 92 IBL Post WLM config file")
    public void iUploaFilteringConfig92IblPostWlmConfigFile() {
        ImportConfigurationPage importConfigurationPage = ImportConfigurationPage.initImportConfigurationPage();
        importConfigurationPage.fillRequiredToAttachConfigFilteringConfig92IblPost();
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
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    @When("^I click on checkbox with id: \"([^\"]*)\"$")
    public void iClickOnCheckBoxWithId(String id) throws Throwable {
        String xpath = "//input[contains(@id,'" + id + "')]";
        waits.waitForElementVisibility(By.xpath(xpath));
        WebElement element = driver.findElement(By.xpath(xpath));
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].click();", element);
        iWaitForProcessingEnd();
    }

    @When("^I click on Worldcheck box")
    public void iClickOnWorldcheckBox() throws Throwable {
        String xpath = "//span[contains(@class,'pairRight fieldspan_WLMRB_Worldcheck_E')]/label";
        new Actions(driver).moveToElement(driver.findElement(By.xpath(xpath)), 1, 1).click().perform();
        iWaitForProcessingEnd();
    }

    @When("^I click on import now box")
    public void iClickOnImportNowBox() throws Throwable {
        String xpath = "//span[contains(@class,'pairRight fieldspan_sys_wlm_field_import_config_importNow ')]/input[contains(@id,'checkbox_sys_wlm_sectionImportWLMConfig_input__sys_wlm_field_import_config_importNow')]";
        new Actions(driver).moveToElement(driver.findElement(By.xpath(xpath)), 1, 1).click().perform();
        iWaitForProcessingEnd();
    }

    @When("^I attach batch file \"([^\"]*)\" on Batch Processing Page$")
    public void iAttachBatchOnBatchProcessingPage(String fileName) throws IOException, JSchException {
        fillRequiredToAttachFileFields(fileName);
    }

    @When("^I click on Rebuild all indexes in model box")
    public void iClickOnRebuildAllIndexesInModelNowBox() throws Throwable {
        String xpath = "//input[contains(@id,'checkbox_SYSWLMAP_Bulid_Indexes__SYSWLMAP_Model_All_Indexes')]";
        new Actions(driver).moveToElement(driver.findElement(By.xpath(xpath)), 1, 1).click().perform();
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
        Thread.sleep(1000 * Integer.parseInt(time));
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
        assertThat(utils.isAttribtuePresent(element, attribute)).isEqualTo(attribute);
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

    @When("^I see text: \"(.*)\" in: \"(.*)\"$")
    public void iSeeTextIn(String text, String sectionName) {
        String xpath = ".//table/tbody//tr"
                + " /td[@class='" + sectionName + "' and text()='" + text + "'] |"
                + " //table/tbody//tr/td[@class='" + sectionName + "']//span[text()='" + text + "'] |"
                + " //span/label[contains(text(),'" + text + "')] |"
                + " //tr/td/span[text()= '" + text + "'] |"
                + " .//span[contains(@class,'" + sectionName + "')]//span[text()='" + text + "'] |"
                + " .//div[contains(@class,'" + sectionName + "')]//b[text()='" + text + "'] ";
        waits.waitForElementVisibility(By.xpath(xpath));
    }

    @When("^I check parsed field \"(.*)\" for value \"(.*)\"$")
    public void iCheckParsedFieldForValue(String field, String value) {
        String xpath = "//tr[@id='" + field + "']/td[2]/text()";
        waits.waitForElementVisibility(By.xpath(xpath));
        WebElement element = driver.findElement(By.xpath(xpath));
        String text = element.getText();
        assertThat(text == value);
    }

    @When("^I can see any build time on index id row$")
    public void iCanSeeAnyBuildTimeNnIndexIdRow() {
        String xpath = "//tr[(child::td/child::span[contains(text(),\"id\")])]"
                + "/td[contains(@class,'cell_sys_wlm_field_LastBuildTime')]";
        waits.waitForElementVisibility(By.xpath(xpath));
        WebElement element = driver.findElement(By.xpath(xpath));
        String elementText = element.getText();
        assertThat(elementText != null && elementText.length() > 5);
    }

    @When("^I can see any row on List Data$")
    public void iCanSeeAnyRowOnListData() {
        String xpath = "//tr[@id='sys_wlm_section_ListDataNewrow0']/td[3]/span";
        waits.waitForElementVisibility(By.xpath(xpath));
        WebElement element = driver.findElement(By.xpath(xpath));
        String elementText = element.getText();
        assertThat(elementText != null && elementText.length() > 5);
    }

    @When("^I see text in \"(.*)\" and \"(.*)\" on Alert Details Page$")
    public void iSeeAnyStatusOnAlertDetailsPage(String sectionName, String secondSectionName) throws Throwable {
        String xpath = "//span[contains(@class,'" + sectionName + "')]"
                + "/span[contains(@class,'" + secondSectionName + "')]";
        waits.waitForElementVisibility(By.xpath(xpath));
    }

    @When("^I see any text in section: \"(.*)\"$")
    public void iSeeAnyTextInSection(String sectionName) throws Throwable {
        String xpath = " //table/tbody//tr/td[@class='" + sectionName + "']//span[string-length(text()) > 0]  |"
                + " .//span[contains(@class,'" + sectionName + "')]//span[string-length(text()) > 0] |"
                + " .//span[contains(@class,'" + sectionName + "')]//a[string-length(text()) > 0]";
        WebElement textPrint = driver.findElement(By.xpath(xpath));
        System.out.println(textPrint.getText());
        waits.waitForElementVisibility(By.xpath(xpath));
    }

    @When("^I see any text in parsed fields section: \"(.*)\"$")
    public void iSeeAnyTextInParsedFieldsSection(String sectionName) throws Throwable {
        String xpath = " //table/tbody//tr[@id='" + sectionName + "']/td[string-length(text()) > 0]";
        WebElement textPrint = driver.findElement(By.xpath(xpath));
        System.out.println(textPrint.getText());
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
        String xpath = ".//label[text()='" + elementText + "'] | .//span[text()='" + elementText + "'] | .//img[text()='" + elementText + "']";
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    @When("^I click All Active X button$")
    public void iClickAllActiveXButton() throws Throwable {
        String xpath = "//div[contains(@id,'WLMRB_Work_AlertStatus_E_COMBO_1_tokenised_dropdown_WLMRB_"
                + "TFBOLookupTransactionsWorklist_1_select_tokenised_chosen')]/ul/li/a";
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

    public void clickNext() {
        waits.waitForElementToBeClickableAndClick(nextButton);
    }

    public void fillRequiredToAttachFileFields(String fileName) throws IOException, JSchException {
        waits.waitForProcessingToFinish(processingTable);

        File file = new File("./testFiles/Batch/" + fileName);
        if (!file.exists()) {
            throw new FileNotFoundException("File not found: " + file.getAbsolutePath());
        }

        if (driver instanceof org.openqa.selenium.remote.RemoteWebDriver
                && !(driver instanceof org.openqa.selenium.chrome.ChromeDriver)
                && !(driver instanceof org.openqa.selenium.firefox.FirefoxDriver)
                && !(driver instanceof org.openqa.selenium.edge.EdgeDriver)) {
            ((org.openqa.selenium.remote.RemoteWebDriver) driver)
                    .setFileDetector(new org.openqa.selenium.remote.LocalFileDetector());
        }

        WebElement fileInput = driver.findElement(By.xpath("//input[@id='sectionBatchProcessing_input__sys_wlm_field_entirefilepath']"));
        fileInput.sendKeys(file.getAbsolutePath());
    }
}

