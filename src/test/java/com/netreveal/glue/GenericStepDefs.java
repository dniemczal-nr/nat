package com.netreveal.glue;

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
import java.util.stream.Collectors;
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
import java.net.HttpURLConnection;
import java.net.URI;
import java.net.URL;
import java.time.LocalDate;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Locale;

import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;
import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

public class GenericStepDefs extends BasePage<GenericStepDefs> {
    public Utils utils;
    private Generic generic;
    private Waits waits = new Waits();
    private RemoteServerOperations remoteServerOperations = RemoteServerOperations.getInstance();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private GenericProjectWorkflowActions genericProjectWorkflowActions;
    private static final Map<String, Set<Integer>> selectedCheckboxRows = new HashMap<>();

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
        String xpath = ".//input[contains(@title,'" + shortFieldName +  "')][contains(@class, 'ui-autocomplete-input')]";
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
        By processingLocator = By.xpath(utils.getLocatorPropValue("XPATH_PROCESSING_BLOCK"));
        waits.waitForProcessingToFinishWithPolling(processingLocator, 20, 200);
    }

    @When("^I enter value: \"([^\"]*)\" to text field with Id: \"([^\"]*)\"$")
    public void iEnterValueToTextFieldWithId(String value, String fieldId) throws Throwable {
        System.out.println("DEBUG iEnterValueToTextFieldWithId: value='" + value + "', fieldId='" + fieldId + "'");
        String convertedValue = utils.getOrConvertValue(value);
        System.out.println("DEBUG iEnterValueToTextFieldWithId: after getOrConvertValue, value='" + convertedValue + "'");
        if (convertedValue != null && convertedValue.contains("TODAYS_DATE")) {
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
            String today = LocalDate.now().format(formatter);
            convertedValue = convertedValue.replace("TODAYS_DATE.*", today).replace("TODAYS_DATE", today);
            System.out.println("DEBUG iEnterValueToTextFieldWithId: after TODAYS_DATE replace, value='" + convertedValue + "'");
        }
        driver.findElement(By.id(fieldId)).clear();
        driver.findElement(By.id(fieldId)).sendKeys(convertedValue);
    }

    @When("^I remember value from text field with Id: \"([^\"]*)\"$")
    public void iRememberValueFromTextFieldWithId(String fieldId) {
        WebElement field = driver.findElement(By.id(fieldId));
        String value = field.getAttribute("value");
        if (value == null || value.isEmpty()) {
            value = field.getText().trim();
        }
        if (value == null || value.isEmpty()) {
            throw new IllegalStateException("Could not read a value from element with Id '" + fieldId + "'. Neither attribute 'value' nor text content returned a non-empty result.");
        }
        CommonDataHolder.getInstance().setRememberedFieldValue(value);
        utils.putVariable("REMEMBERED_FIELD_VALUE", value);
        logger.info("Remembered value '" + value + "' from element with Id '" + fieldId + "'");
    }

    @When("^I enter remembered value to text field with Id: \"([^\"]*)\"$")
    public void iEnterRememberedValueToTextFieldWithId(String fieldId) {
        String value = CommonDataHolder.getInstance().getRememberedFieldValue();
        if (value == null) {
            throw new IllegalStateException("No remembered field value found. Use 'I remember value from text field with Id' step first.");
        }
        WebElement field = driver.findElement(By.id(fieldId));
        field.clear();
        field.sendKeys(value);
        logger.info("Entered remembered value '" + value + "' into text field with Id '" + fieldId + "'");
    }

    @When("^I enter remembered message ID to text field with Id: \"([^\"]*)\"$")
    public void iEnterRememberedMessageIdToTextFieldWithId(String fieldId) {
        String messageId = ScenarioDataContainer.getInstance().getValue("currentTransactionId");

        if (messageId == null || messageId.isEmpty()) {
            String txnIds = ScenarioDataContainer.getInstance().getValue("transactionIds");
            if (txnIds != null && !txnIds.isEmpty()) {
                String[] ids = txnIds.replaceAll("[\\[\\]]", "").split(",");
                if (ids.length > 0) {
                    messageId = ids[ids.length - 1].trim();
                }
            }
        }

        if (messageId == null || messageId.isEmpty()) {
            throw new IllegalStateException("No remembered message ID found. "
                    + "Make sure a previous step (e.g. SOAP API send with 'remember transaction IDs') "
                    + "has populated 'currentTransactionId' or 'transactionIds' in ScenarioDataContainer.");
        }

        WebElement field = driver.findElement(By.id(fieldId));
        field.clear();
        field.sendKeys(messageId);
        logger.info("Entered remembered message ID '" + messageId + "' into text field with Id '" + fieldId + "'");
    }

    @When("^I enter random value to text field with Id: \"([^\"]*)\" and store it$")
    public void iEnterRandomValueToTextFieldWithIdAndStoreIt(String fieldId) {
        String random = Utils.generateRandomAlphanumeric(12);
        WebElement field = driver.findElement(By.id(fieldId));
        field.clear();
        field.sendKeys(random);
        ScenarioDataContainer.getInstance().putValue(fieldId, random);
        ScenarioDataContainer.getInstance().putValue("REMEMBERED_RANDOM_VALUE", random);
        utils.putVariable("REMEMBERED_RANDOM_VALUE", random);
        logger.info("Stored random value '" + random + "' under key '" + fieldId + "' and REMEMBERED_RANDOM_VALUE");
    }

    @When("^I enter random value to text field with Name: \"([^\"]*)\" and store it$")
    public void iEnterRandomValueToTextFieldWithNameAndStoreIt(String fieldName) {
        String random = Utils.generateRandomAlphanumeric(12);
        waits.waitForElementVisibility(By.name(fieldName));
        WebElement field = driver.findElement(By.name(fieldName));
        field.clear();
        field.sendKeys(random);
        ScenarioDataContainer.getInstance().putValue(fieldName, random);
        ScenarioDataContainer.getInstance().putValue("REMEMBERED_RANDOM_VALUE", random);
        utils.putVariable("REMEMBERED_RANDOM_VALUE", random);
        logger.info("Stored random value '" + random + "' under key '" + fieldName + "' and REMEMBERED_RANDOM_VALUE");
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
        try {
            WebElement element = driver.findElement(By.id(elementId));

            // Quick check if element is already clickable (most common case)
            long clickStart = System.nanoTime();
            if (element.isDisplayed() && element.isEnabled()) {
                try {
                    element.click();
                    long clickEnd = System.nanoTime();
                    System.out.println("PERF: iClickElementById('" + elementId
                                     + "') - quick click took "
                                     + ((clickEnd - clickStart) / 1_000_000) + " ms");
                } catch (Exception e) {
                    // Element intercepted or stale, use JavaScript click
                    System.out.println("PERF: iClickElementById('" + elementId
                                     + "') - regular click failed, using JavaScript");
                    ((org.openqa.selenium.JavascriptExecutor) driver).executeScript("arguments[0].click();", element);
                    long clickEnd = System.nanoTime();
                    System.out.println("PERF: iClickElementById('" + elementId
                                     + "') - JavaScript click took "
                                     + ((clickEnd - clickStart) / 1_000_000) + " ms");
                }
            } else {
                // Element not immediately clickable, wait up to 3 seconds (reduced from 10)
                System.out.println("PERF: iClickElementById('" + elementId
                                 + "') - waiting for clickable state");
                waits.waitForElementToBeClickableAndClick(element, 3);
                long clickEnd = System.nanoTime();
                System.out.println("PERF: iClickElementById('" + elementId
                                 + "') - wait + click took "
                                 + ((clickEnd - clickStart) / 1_000_000) + " ms");
            }
        } catch (org.openqa.selenium.NoSuchElementException e) {
            // Element doesn't exist yet, use original approach with timeout
            System.out.println("PERF: iClickElementById('" + elementId
                             + "') - element not found, waiting");
            waits.waitForElementToBeClickableAndClick(By.id(elementId));
        }

        long startTime = System.nanoTime();
        long beforeWait = System.nanoTime();
        iWaitForProcessingEnd();
        long afterWait = System.nanoTime();
        System.out.println("PERF: iClickElementById('" + elementId
                         + "') - iWaitForProcessingEnd took "
                         + ((afterWait - beforeWait) / 1_000_000) + " ms");

        long endTime = System.nanoTime();
        System.out.println("PERF: iClickElementById('" + elementId
                         + "') - TOTAL took "
                         + ((endTime - startTime) / 1_000_000) + " ms");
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

    @When("^I select value: \"([^\"]*)\" from dropdown list with name: \"([^\"]*)\" slower$")
    public void iSelectValueFromDropdownListWithNameOld(String value, String listName) throws Throwable {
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

    @When("^I select value: \"([^\"]*)\" from dropdown list with name: \"([^\"]*)\"$")
    public void iSelectValueFromDropdownListWithName(String value, String listName) {
        Utils utils = new Utils();
        WebElement dropdown = utils.findDropdownByNameOrId(listName);
        boolean jsSet = utils.selectDropdownValueByJs(dropdown, value);
        if (!jsSet) {
            try {
                new Select(dropdown).selectByVisibleText(value);
            } catch (java.util.NoSuchElementException e) {
                throw new RuntimeException("Value '" + value + "' not found in dropdown '" + listName + "'");
            }
        }
        if (Optional.ofNullable(dropdown.getAttribute("class")).orElse("").contains("reload")) {
            utils.waitForTableProcessingToFinish();
        }
    }

    @When("^I select value: \"([^\"]*)\" from dropdown list name: \"([^\"]*)\" in the popup with id: \"([^\"]*)\"$")
    public void iSelectValueFromPopupDropdownListWithName(String value, String listName, String popupId) throws Throwable {
        waits.waitForElementVisibility(By.id(popupId));

        if (value.isEmpty()) {
            iSelectFirstValueFromDropdownListWithName(listName);
        } else {
            String cssSelector = String.format("#%s select[name='%s']", popupId, listName);

            waits.waitForElementVisibility(By.cssSelector(cssSelector));

            Select ddList = new Select(driver.findElement(By.cssSelector(cssSelector)));
            ddList.selectByVisibleText(utils.getOrConvertValue(value));

            iWaitForProcessingEnd();
        }
    }

    @When("^I select last value from dropdown list name: \"([^\"]*)\" in the popup with id: \"([^\"]*)\"$")
    public void iSelectLastValueFromPopupDropdownListWithName(String listName, String popupId) throws Throwable {
        waits.waitForElementVisibility(By.id(popupId));

        String cssSelector = String.format("#%s select[name='%s']", popupId, listName);
        waits.waitForElementVisibility(By.cssSelector(cssSelector));

        WebElement selectEl = driver.findElement(By.cssSelector(cssSelector));
        Select ddList = new Select(selectEl);

        List<WebElement> allOptions = ddList.getOptions();
        if (allOptions == null || allOptions.isEmpty()) {
            Assert.fail("No options present for dropdown: " + listName);
        }

        // Filter out disabled / empty / hidden options
        List<WebElement> usable = allOptions.stream()
                .filter(o -> o.isDisplayed())
                .filter(o -> o.isEnabled())
                .filter(o -> o.getText() != null && !o.getText().trim().isEmpty())
                .collect(Collectors.toList());

        if (usable.isEmpty()) {
            Assert.fail("No usable (enabled & visible & non-empty) options found for dropdown: " + listName);
        }

        WebElement last = usable.get(usable.size() - 1);
        String lastText = last.getText().trim();

        ddList.selectByVisibleText(lastText);
        iWaitForProcessingEnd();
    }


    @When("^I input text: \"([^\"]*)\" into comment field with id: \"([^\"]*)\" in popup with id: \"([^\"]*)\"$")
    public void iInputTextIntoCommentFieldInPopupWithId(String text, String commentFieldId, String popupId) throws Throwable {
        waits.waitForElementVisibility(By.id(popupId));

        String cssSelector = String.format("#%s textarea[id='%s']", popupId, commentFieldId);
        waits.waitForElementVisibility(By.cssSelector(cssSelector));

        WebElement commentField = driver.findElement(By.cssSelector(cssSelector));
        commentField.clear();
        commentField.sendKeys(text);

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
        waits.waitForElementVisibility(By.xpath(xpath), 5);
        try {
            driver.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        } catch (StaleElementReferenceException e) {
            driver.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        }
        // iWaitForProcessingEnd();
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

    @When("I click CLOSE button$")

    public void iClickCloseButton() {
        List<WebElement> elements = driver.findElements(By.className("ui-dialog-titlebar-close"));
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
        ((RemoteWebElement)element).setFileDetector(detector);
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

        WebElement checkbox = null;
        String pattern = utils.getLocatorPropValue("XPATH_CHECKBOX");
        String primaryXpath = String.format(pattern, name);

        WebDriverWait shortWait = new WebDriverWait(driver, 3);
        try {
            checkbox = shortWait.until(ExpectedConditions.presenceOfElementLocated(By.xpath(primaryXpath)));
        } catch (TimeoutException e) { // was empty
            if (logger != null && logger.isDebugEnabled()) {
                logger.debug("Primary checkbox locator not found within timeout: {}", primaryXpath);
            }
        }

        if (checkbox == null) {
            String labelXpath = "//label[normalize-space()='" + name + "' and @for]";
            List<WebElement> labels = driver.findElements(By.xpath(labelXpath));
            if (!labels.isEmpty()) {
                String forId = labels.get(0).getAttribute("for");
                if (forId != null && !forId.isEmpty()) {
                    List<WebElement> cbById = driver.findElements(By.id(forId));
                    if (!cbById.isEmpty()) {
                        checkbox = cbById.get(0);
                    }
                }
            }
        }

        if (checkbox == null) {
            List<WebElement> hidden = driver.findElements(By.name(name));
            if (!hidden.isEmpty()) {
                String hiddenId = hidden.get(0).getAttribute("id");
                if (hiddenId != null) {
                    List<WebElement> mirror = driver.findElements(By.id("checkbox_" + hiddenId));
                    if (!mirror.isEmpty()) {
                        checkbox = mirror.get(0);
                    }
                }
            }
        }

        if (checkbox == null) {
            throw new NoSuchElementException("Checkbox not found for identifier: " + name);
        }

        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView({block:'center'});", checkbox);

        try {
            new WebDriverWait(driver, 5).until(ExpectedConditions.elementToBeClickable(checkbox)).click();
        } catch (Exception clickFail) {
            try {
                checkbox.click();
            } catch (Exception stillFail) {
                ((JavascriptExecutor) driver).executeScript("arguments[0].click();", checkbox);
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
    public void iSeeValueInColumnInRowInSectionName(String expectedValue, String columnName,
            String rowNumber, String sectionName) {
        int attempts = 0;
        while (attempts < 3) {
            try {
                WebElement section = utils.getSectionByName(sectionName);
                int columnIndex = utils.findColumnIndex(section, columnName, sectionName);
                String actualValue = utils.getCellText(section, columnIndex, rowNumber, sectionName);

                logger.debug("DEBUG iSeeValueInColumnInRowInSectionName: "
                        + "section='{}', column='{}', row='{}', actualValue='{}'",
                        sectionName, columnName, rowNumber, actualValue);

                String envServerDate = getEnvServerDate();
                if (expectedValue.contains("TODAYS_DATE")) {
                    String envTimestamp = getEnvServerTimestamp();
                    logger.debug("DEBUG TODAYS_DATE: environment time (HTTP Date header): {}, "
                            + "resolved date: '{}'", envTimestamp, envServerDate);
                    System.out.println("DEBUG TODAYS_DATE:"
                            + " environment time (HTTP Date header): " + envTimestamp
                            + " | resolved date: '" + envServerDate + "'"
                            + " | raw expected: '" + expectedValue + "'");
                }

                try {
                    utils.assertCellValueMatchesExpected(actualValue, expectedValue, envServerDate);
                    logger.debug("DEBUG iSeeValueInColumnInRowInSectionName: "
                            + "PASSED - actual='{}' matched expected='{}'", actualValue, expectedValue);
                } catch (NoSuchFieldException e) {
                    throw new RuntimeException(
                            "Variable not found for expected value: " + expectedValue, e);
                }
                return;
            } catch (StaleElementReferenceException e) {
                attempts++;
                if (attempts == 3) {
                    throw e;
                }
                try {
                    Thread.sleep(200);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                    throw new RuntimeException("Thread interrupted during retry sleep", ie);
                }
            }
        }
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
        int columnIndex = utils.findColumnIndex(section, columnName, sectionName);
        int rowCount = section.findElements(
                By.xpath(".//tbody/tr[not(contains(@id,'HeaderRow'))]")).size();
        for (int i = 1; i <= rowCount; i++) {
            String actualValue = utils.getCellText(section, columnIndex, String.valueOf(i), sectionName);
            logger.debug("DEBUG iDoNotSeeValueInColumnNameInSection: "
                    + "section='{}', column='{}', row='{}', actualValue='{}'",
                    sectionName, columnName, i, actualValue);
            assertThat(actualValue).isEmpty();
        }
    }

    @Then("^I see any value in column name: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iSeeAnyValueInColumnNameInSection(String columnName, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        int columnIndex = utils.findColumnIndex(section, columnName, sectionName);
        int rowCount = section.findElements(
                By.xpath(".//tbody/tr[not(contains(@id,'HeaderRow'))]")).size();
        assertThat(rowCount).isGreaterThan(0);
        for (int i = 1; i <= rowCount; i++) {
            String actualValue = utils.getCellText(section, columnIndex, String.valueOf(i), sectionName);
            logger.debug("DEBUG iSeeAnyValueInColumnNameInSection: "
                    + "section='{}', column='{}', row='{}', actualValue='{}'",
                    sectionName, columnName, i, actualValue);
            assertThat(actualValue).isNotEmpty();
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

    @When("^I maximise SEARCH FOR ALERTS section$")
    public void iMaximiseSearchForAlertsSection() throws Throwable {
        String sectionXpath = "//*[@id=\"outerSectionSNB_WLM_AlertsSearch\"]";
        String buttonXpath = sectionXpath + "/div[1]/span";
        waits.waitForElementVisibility(By.xpath(buttonXpath));

        WebElement section = driver.findElement(By.xpath(sectionXpath));
        WebElement minMaxButton = driver.findElement(By.xpath(buttonXpath));

        if (minMaxButton.getAttribute("class").contains("ab-collapse")
                && minMaxButton.getAttribute("title").toLowerCase().contains("maximise")) {
            minMaxButton.click();
            iWaitForProcessingEnd();
        }

        waits.waitForElementVisibility(By.xpath(sectionXpath + "[not(contains(@class,'closed_vertical'))]"));

        String[] panelIds = {
                "WLM_AlertsSearch_CoreAttr_Static",
                "WLM_AlertsSearch_SupplementaryAttr_Static",
                "WLM_AlertsSearch_LinkedTo_Static",
                "WLM_AlertsSearch_AssignmentAttr_Static",
                "SNB_WLM_SNBSearchAttributes_Static"
        };
        for (String panelId : panelIds) {
            By panelBy = By.id(panelId);
            try {
                waits.waitForElementVisibility(panelBy, 5);
                WebElement panel = driver.findElement(panelBy);
                if (panel.getAttribute("class").contains("closed_vertical")
                        || panel.getAttribute("class").contains("collapsed")) {
                    panel.click();
                    iWaitForProcessingEnd();
                }
            } catch (org.openqa.selenium.TimeoutException | org.openqa.selenium.NoSuchElementException e) {
                throw new RuntimeException("Panel with id '" + panelId + "' was not found.", e);
            }
        }
    }

    @When("^I maximise SEARCH MY ALERTS section$")
    public void iMaximiseSearchMyAlertsSection() throws Throwable {
        String xpath = "//*[@id=\"outerSectionSNB_WLM_MyAlertsSearch\"]/div[1]/span";
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();

        String[] panelIds = {
                "WLM_AlertsSearch_LinkedTo_Static",
                "WLM_AlertsSearch_SupplementaryAttr_Static"
        };
        for (String panelId : panelIds) {
            By expandButton = By.id(panelId);
            int attempts = 0;
            while (attempts < 3) {
                try {
                    waits.waitForElementVisibility(expandButton);
                    WebElement button = driver.findElement(expandButton);
                    if (button.getAttribute("class").contains("collapsed")) {
                        button.click();
                        iWaitForProcessingEnd();
                    }
                    break; // success
                } catch (org.openqa.selenium.TimeoutException e) {
                    attempts++;
                    Thread.sleep(1000); // wait before retry
                    // Optionally, re-expand parent section if needed
                    driver.findElement(By.xpath(xpath)).click();
                    iWaitForProcessingEnd();
                }
            }
        }
    }

    @When("^I maximise TRANSACTION WORKLIST PARAMETERS section$")
    public void iMaximiseTransactionWorklistParametersSection() throws Throwable {
        String sectionId = "outerSectionWLM_TransactionWorklist_Parameters";
        String sectionXpath = "//*[@id=\"" + sectionId + "\"]";
        String buttonXpath = sectionXpath + "//span[contains(@class, 'minMaxButton')]";

        // Wait for section visibility
        waits.waitForElementVisibility(By.xpath(sectionXpath));

        try {
            WebElement minMaxButton = driver.findElement(By.xpath(buttonXpath));

            // Check if button has "Maximise" title and is in collapsed state
            if (minMaxButton.getAttribute("class").contains("ab-collapse")
                    && minMaxButton.getAttribute("class").contains("collapsed")) {
                minMaxButton.click();
                iWaitForProcessingEnd();
            }
        } catch (org.openqa.selenium.NoSuchElementException e) {
            throw new RuntimeException("Maximize/Minimize button not found in Transaction Worklist Parameters section", e);
        }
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


    @Then("^I am able to see the below options in the \"([^\"]*)\" list$")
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
    public void iSeeFollowingValuesInTable(List<Map<String, String>> valueList) {
        // Build a map of key -> list of values from the table
        Map<String, List<String>> tableMap = new HashMap<>();
        List<WebElement> rows = driver.findElements(By.xpath("//table//tr"));
        for (WebElement row : rows) {
            List<WebElement> cells = row.findElements(By.tagName("td"));
            if (cells.size() >= 2) {
                String key = cells.get(0).getText().trim();
                String value = cells.get(1).getText().trim();
                tableMap.computeIfAbsent(key, k -> new ArrayList<>()).add(value);
            }
        }
        // Check each expected key-value pair
        for (Map<String, String> valueRow : valueList) {
            String expectedKey = valueRow.get("Expected Key");
            String expectedValue = valueRow.get("Expected Value");
            List<String> values = tableMap.get(expectedKey);
            Assert.assertTrue(
                    values != null && values.contains(expectedValue),
                    "Pair not found: " + expectedKey + " = " + expectedValue
            );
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

    @Then("^I see the following values in field-value pairs in table with id \"([^\"]*)\"$")
    public void iSeeTheFollowingValuesInFieldValuePairsInTableWithId(String tableId, DataTable dataTable) {
        WebElement table = driver.findElement(By.id(tableId));
        List<Map.Entry<String, String>> actualPairs = utils.extractNormalizedPairsFromTableElement(table);

        List<Map.Entry<String, String>> expectedPairs = new ArrayList<>();
        for (Map<String, String> row : dataTable.asMaps()) {
            String key   = row.containsKey("Name") ? row.get("Name") : row.getOrDefault("Expected Key", "");
            String value = row.containsKey("Value") ? row.get("Value") : row.getOrDefault("Expected Value", "");
            expectedPairs.add(new AbstractMap.SimpleEntry<>(Utils.normalizeText(key), Utils.normalizeText(value)));
        }

        final Map<Map.Entry<String, String>, Integer> expectedCounts = utils.countOccurrences(expectedPairs);
        final Map<Map.Entry<String, String>, Integer> actualCounts   = utils.countOccurrences(actualPairs);

        // ── DEBUG: what is actually on screen ────────────────────────────────
        System.out.println("\n══ TABLE DEBUG [" + tableId + "] ══════════════════════════════");
        System.out.println("   Rows on screen (" + actualPairs.size() + "):");
        for (Map.Entry<String, String> p : actualPairs) {
            System.out.println("     [" + p.getKey() + "] = [" + p.getValue() + "]");
        }

        // ── DEBUG: what the feature file expects ──────────────────────────────
        System.out.println("   Expected in feature file (" + expectedPairs.size() + "):");
        for (Map.Entry<String, String> p : expectedPairs) {
            System.out.println("     [" + p.getKey() + "] = [" + p.getValue() + "]");
        }

        // ── DEBUG: pairs expected but MISSING on screen ───────────────────────
        List<String> missingOnScreen = new ArrayList<>();
        for (Map.Entry<Map.Entry<String, String>, Integer> entry : expectedCounts.entrySet()) {
            int found = actualCounts.getOrDefault(entry.getKey(), 0);
            if (found < entry.getValue()) {
                missingOnScreen.add("  MISSING ON SCREEN  key=[" + entry.getKey().getKey()
                        + "] value=[" + entry.getKey().getValue()
                        + "] expected=" + entry.getValue() + "x found=" + found + "x");
            }
        }

        // ── DEBUG: pairs on screen but NOT in feature file ────────────────────
        List<String> unexpectedOnScreen = new ArrayList<>();
        for (Map.Entry<Map.Entry<String, String>, Integer> entry : actualCounts.entrySet()) {
            int expected = expectedCounts.getOrDefault(entry.getKey(), 0);
            if (expected == 0) {
                unexpectedOnScreen.add("  ON SCREEN BUT NOT IN FEATURE  key=[" + entry.getKey().getKey()
                        + "] value=[" + entry.getKey().getValue() + "]");
            }
        }

        if (!missingOnScreen.isEmpty()) {
            System.out.println("   ❌ Pairs expected but MISSING on screen:");
            missingOnScreen.forEach(System.out::println);
        }
        if (!unexpectedOnScreen.isEmpty()) {
            System.out.println("   ⚠️  Pairs on screen but NOT in feature file (possible typo in feature?):");
            unexpectedOnScreen.forEach(System.out::println);
        }
        if (missingOnScreen.isEmpty() && unexpectedOnScreen.isEmpty()) {
            System.out.println("   ✅ All pairs match.");
        }
        System.out.println("══════════════════════════════════════════════════════════════\n");
        // ─────────────────────────────────────────────────────────────────────

        StringBuilder failMessage = new StringBuilder();
        if (!missingOnScreen.isEmpty()) {
            failMessage.append("❌ Pairs expected in feature file but MISSING on screen:\n");
            missingOnScreen.forEach(line -> failMessage.append(line).append("\n"));
        }
        if (!unexpectedOnScreen.isEmpty()) {
            if (!failMessage.isEmpty()) {
                failMessage.append("\n");
            }
            failMessage.append("⚠️  Pairs found on screen but NOT in feature file (typo in feature file?):\n");
            unexpectedOnScreen.forEach(line -> failMessage.append(line).append("\n"));
        }
        if (!failMessage.isEmpty()) {
            assertTrue(failMessage.toString(), false);
        }
    }

    @Then("^I see the following values in field-value pairs in Lists section$")
    public void iSeeFollowingValuesInPairsForListsSection(List<Map<String, String>> expectedPairs) {
        String cssSelector = "td.mainScreenTableCell[data-section-index='0']";
        String cssNameSelector = cssSelector + " tbody tr td.LIST_DEFINITION_NAME a";
        String cssTypeSelector = cssSelector + " tbody tr td.LIST_TYPE_COL";

        WebDriverWait wait = new WebDriverWait(driver, 10);
        wait.until(ExpectedConditions.visibilityOfElementLocated(By.cssSelector(cssNameSelector)));

        List<WebElement> nameElements = driver.findElements(By.cssSelector(cssNameSelector));
        List<WebElement> typeElements = driver.findElements(By.cssSelector(cssTypeSelector));

        if (nameElements.size() != typeElements.size()) {
            throw new IllegalStateException("Mismatch between name and type elements count");
        }

        Map<String, String> actualPairs = new HashMap<>();
        for (int i = 0; i < nameElements.size(); i++) {
            String key = nameElements.get(i).getText().trim();
            String value = typeElements.get(i).getText().trim();
            actualPairs.put(key, value);
        }

        Map<String, String> expectedPairsMap = new HashMap<>();
        for (Map<String, String> expectedPair : expectedPairs) {
            String expectedKey = expectedPair.get("Expected Key");
            String expectedValue = expectedPair.get("Expected Value");
            expectedPairsMap.put(expectedKey, expectedValue);
        }

        if (!actualPairs.equals(expectedPairsMap)) {
            throw new AssertionError("Mismatch between actual and expected field-value pairs.\n"
                    + "Expected: " + expectedPairsMap + "\nActual: " + actualPairs);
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

    @When("^I click on select checkbox in table id: \"([^\"]*)\" where ([^\"]*) is \"([^\"]*)\"$")
    public void iClickOnSelectCheckboxWhereColumnIs(String tableId, String columnClass, String cellValue) throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, 10);
        WebElement table = wait.until(ExpectedConditions.visibilityOfElementLocated(By.id(tableId)));

        List<WebElement> headers = table.findElements(By.xpath(".//thead//th"));
        int targetColIndex = -1;
        for (int i = 0; i < headers.size(); i++) {
            String thClass = headers.get(i).getAttribute("class");
            if (thClass != null && thClass.contains(columnClass)) {
                targetColIndex = i + 1;
                break;
            }
        }
        if (targetColIndex == -1) {
            throw new IllegalArgumentException("Column class not found: " + columnClass);
        }

        List<WebElement> rows = table.findElements(By.xpath(".//tbody/tr"));
        String key = tableId + "|" + columnClass + "|" + cellValue;
        Set<Integer> usedRows = selectedCheckboxRows.computeIfAbsent(key, k -> new HashSet<>());

        for (int i = 0; i < rows.size(); i++) {
            WebElement row = rows.get(i);
            WebElement cell = row.findElement(By.xpath("./td[" + targetColIndex + "]"));
            if (cell.getText().trim().equals(cellValue) && !usedRows.contains(i)) {
                WebElement checkbox = row.findElement(By.xpath(".//input[@type='checkbox']"));
                if (!checkbox.isSelected()) {
                    ((JavascriptExecutor) driver).executeScript("arguments[0].click();", checkbox);
                    usedRows.add(i);
                    break;
                }
            }
        }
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

    @When("^I set today date for field with name: \"(.*)\"$")
    public void iSetTodayDateForFieldWithName(String fieldName) throws Throwable {
        DateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy");
        String todayDate = dateFormat.format(new Date());

        String xpath = String.format(".//input[@name='%s']", fieldName);
        WebElement dateField = driver.findElement(By.xpath(xpath));

        String valueBefore = dateField.getAttribute("value");
        logger.debug("DEBUG iSetTodayDateForFieldWithName: field='{}', valueBefore='{}', todayDate='{}'",
                fieldName, valueBefore, todayDate);

        dateField.clear();
        String valueAfterClear = dateField.getAttribute("value");
        logger.debug("DEBUG iSetTodayDateForFieldWithName: field='{}', valueAfterClear='{}'",
                fieldName, valueAfterClear);

        dateField.sendKeys(todayDate);
        String valueAfterSendKeys = dateField.getAttribute("value");
        logger.debug("DEBUG iSetTodayDateForFieldWithName: field='{}', valueAfterSendKeys='{}'",
                fieldName, valueAfterSendKeys);

        dateField.sendKeys(Keys.TAB);
        String valueAfterTab = dateField.getAttribute("value");
        logger.debug("DEBUG iSetTodayDateForFieldWithName: field='{}', valueAfterTab='{}'",
                fieldName, valueAfterTab);

        if (!todayDate.equals(valueAfterTab)) {
            logger.error("DEBUG iSetTodayDateForFieldWithName: VERIFICATION FAILED for field='{}' - "
                            + "expected='{}', valueAfterClear='{}', valueAfterSendKeys='{}', valueAfterTab='{}'",
                    fieldName, todayDate, valueAfterClear, valueAfterSendKeys, valueAfterTab);
            throw new AssertionError(String.format(
                    "Field '%s': expected date '%s' but field contains '%s' after sendKeys+TAB. "
                    + "[valueBefore='%s', valueAfterClear='%s', valueAfterSendKeys='%s']",
                    fieldName, todayDate, valueAfterTab,
                    valueBefore, valueAfterClear, valueAfterSendKeys));
        }
        logger.debug("DEBUG iSetTodayDateForFieldWithName: VERIFICATION PASSED - field='{}', value='{}'",
                fieldName, valueAfterTab);
    }

    @When("^I set \"(.*)\" date for field name: \"(.*)\"$")
    public void iSetDateForFieldName(String dateToSet, String fieldName) throws Throwable {
        String xpath = String.format(".//input[@name='%s']", fieldName);
        WebElement dateField = driver.findElement(By.xpath(xpath));
        dateField.clear();
        dateField.sendKeys(dateToSet);
        dateField.sendKeys(Keys.TAB);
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

    @When("^I click link with title containing remembered value$")
    public void iClickLinkWithTitleContainingRememberedValue() {
        String rememberedValue = CommonDataHolder.getInstance().getRememberedFieldValue();
        if (rememberedValue == null || rememberedValue.isEmpty()) {
            throw new IllegalStateException("No remembered field value found. Use 'I remember value from text field with Id' step first.");
        }
        By locator = By.xpath("//a[contains(@title,'" + rememberedValue + "')]");
        logger.info("Clicking link with title containing remembered value: '" + rememberedValue + "'");
        int maxRetries = 3;
        for (int attempt = 1; attempt <= maxRetries; attempt++) {
            try {
                WebElement element = new org.openqa.selenium.support.ui.WebDriverWait(driver, 10)
                        .until(org.openqa.selenium.support.ui.ExpectedConditions.elementToBeClickable(locator));
                element.click();
                return;
            } catch (org.openqa.selenium.StaleElementReferenceException e) {
                logger.warn("StaleElementReferenceException on attempt " + attempt + "/" + maxRetries + " for link with title containing '" + rememberedValue + "'. Retrying...");
                if (attempt == maxRetries) {
                    throw e;
                }
                try {
                    Thread.sleep(500);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
        }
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
        for (String raw : texts) {
            if (raw == null || raw.trim().isEmpty()) {
                continue;
            }
            String resolved;
            String stored = ScenarioDataContainer.getInstance().getValue(raw);
            if (stored != null) {
                resolved = stored;
            } else {
                try {
                    resolved = utils.getOrConvertValueNew(raw);
                } catch (NoSuchFieldException e) {
                    resolved = raw;
                }
            }
            String xpath;
            if ("REMEMBERED".equals(raw)) {
                xpath = "//td[contains(@class, 'MODEL_NAME') and text()='" + resolved + "']";
            } else {
                xpath = Utils.buildContainsTextXpath(resolved);
            }
            logger.info("Looking for element with XPath: " + xpath);
            WebDriverWait wait = new WebDriverWait(driver, 10);
            wait.until(ExpectedConditions.presenceOfElementLocated(By.xpath(xpath)));
            assertWithMessage("Text not found. Raw='" + raw + "', resolved='" + resolved + "'")
                    .that(utils.isElementPresent(By.xpath(xpath)))
                    .isTrue();
        }
    }

    @Then("I assert that word {string} is in the same row as {string}")
    public void iAssertThatIsInTheSameRowAs(String firstText, String secondText) {
        String resolvedFirst = Utils.resolveText(firstText);
        String resolvedSecond = Utils.resolveText(secondText);

        assertWithMessage("First comparison text is empty").that(!resolvedFirst.isEmpty()).isTrue();
        assertWithMessage("Second comparison text is empty").that(!resolvedSecond.isEmpty()).isTrue();

        List<WebElement> rows = Utils.findRowsWithBothTexts(this.driver, resolvedFirst, resolvedSecond);

        assertWithMessage(
                "Did not find a table row containing both texts.\n"
                        + "firstRaw=" + firstText
                        + " resolvedFirst=" + resolvedFirst
                        + " secondRaw=" + secondText
                        + " resolvedSecond=" + resolvedSecond
                        + " rowsFound=" + rows.size()
                        + " XPath=" + Utils.buildRowXpath(resolvedFirst, resolvedSecond))
                .that(!rows.isEmpty())
                .isTrue();
    }

    @Then("I assert that I can see any element with the following field names and values")
    public void iAssertThatICanSeeAnyElementWithFieldNameAndValue(DataTable dataTable) {
        List<Map<String, String>> fieldData = dataTable.asMaps(String.class, String.class);

        fieldData.forEach(fieldInfo -> {
            String fieldName = fieldInfo.get("field");
            String expectedValue = fieldInfo.get("value");
            utils.assertFieldElementExists(fieldName);
            WebElement fieldElement = utils.getFieldElementByName(fieldName);
            utils.ensureFieldElementIsVisible(fieldElement);
            String actualValue = utils.getFieldElementValue(fieldElement);
            utils.assertFieldElementHasValue(fieldName, actualValue, expectedValue);
        });
    }

    @Then("I assert that I cannot see any element with the following texts")
    public void iAssertThatICannotSeeAnyElementWithText(DataTable dataTable) {
        List<String> texts = dataTable.asList();
        utils.assertElementsWithTextsNotPresent(texts);
    }

    @Then("I assert that I can see any element with the following ids")
    public void iAssertThatICanSeeAnyElementWithIds(DataTable dataTable) {
        List<String> ids = dataTable.asList();
        utils.assertElementsWithIdsPresent(ids);
    }

    @Then("I assert that I can see the element in email preview {string}")
    public void iAssertThatICanSeeElementInXpath(String text) {
        utils.assertEmailPreviewContainsText(text);
    }

    @Then("I compare data from table and it contains")
    public void iCompareDataFromTableAndItContains(List<String> expectedDataList) {
        List<String> actualDataList = utils.extractFirstColumnDataFromTable();
        utils.assertDataListContainsExpectedItems(actualDataList, expectedDataList);
    }

    @Then("^I assert table with id: \"([^\"]*)\" contains in any row values:$")
    public void iAssertTableWithIdContainsInAnyRowValues(String tableId, DataTable dataTable) {
        WebElement table = utils.assertTableExistsAndGetElement(tableId);
        List<WebElement> tableRows = utils.assertTableHasRowsAndGetThem(table, tableId);
        List<List<String>> expectedRowValuesList = dataTable.asLists(String.class);
        expectedRowValuesList.forEach(expectedRowValues ->
                utils.assertTableContainsMatchingRow(tableId, tableRows, expectedRowValues));
    }

    @Then("^I see the following values in field-value pairs in table with id \"([^\"]*)\" from file \"([^\"]*)\"$")
    public void iSeeTheFollowingValuesInFieldValuePairsInTableWithIdFromFile(String tableId, String path) {
        List<Map.Entry<String, String>> actualPairs = utils.extractFieldValuePairsFromTable(driver, tableId);
        List<Map.Entry<String, String>> expectedPairs = utils.parseFieldValuePairsFromFile(path);
        Map<Map.Entry<String, String>, Integer> expectedCounts = utils.countOccurrences(expectedPairs);
        Map<Map.Entry<String, String>, Integer> actualCounts = utils.countOccurrences(actualPairs);
        String missingReport = utils.buildPairsMismatchReport(expectedCounts, actualCounts);
        boolean allPresent = utils.validateExpectedPairsPresent(expectedCounts, actualCounts);
        System.out.println("Actual: " + actualPairs);
        System.out.println("Expected(from file): " + expectedPairs);
        assertTrue("The following expected pairs are missing or under-represented in the table:\n" + missingReport, allPresent);
    }

    @Then("^I verify that value cell for key \"([^\"]*)\" in table \"([^\"]*)\" (has|does not have) CSS class \"([^\"]*)\"$")
    public void iVerifyThatValueCellForKeyInTableHasOrNotCssClass(
            String keyText, String tableId, String hasOrNot, String cssClass) {
        WebElement table = utils.assertTableExistsAndGetElement(tableId);
        WebElement row = utils.getRowByKeyInTable(table, keyText, tableId);
        WebElement valueCell = utils.getValueCellFromRow(row, keyText, tableId);
        utils.assertCssClass(valueCell, cssClass, "has".equals(hasOrNot), keyText, tableId);
    }

    @Then("^I verify CSS class \"([^\"]*)\" on field \"([^\"]*)\" in container \"([^\"]*)\" (is present|is not present)$")
    public void iVerifyCssClassOnFieldInContainer(
            String cssClass, String fieldName, String containerId, String presentOrNot) {
        boolean shouldHave = "is present".equals(presentOrNot);
        utils.assertCssClassOnField(fieldName, containerId, shouldHave, cssClass);
    }

    /**
     * Returns today's date (dd/MM/yyyy) as reported by the application server via the HTTP Date header.
     * This is the authoritative source of "today" for TODAYS_DATE assertions – it reflects the
     * environment's actual date regardless of the timezone of the test runner or the browser machine.
     * Falls back to LocalDate.now() only if the HTTP call fails.
     */
    private String getEnvServerDate() {
        return getEnvServerDateTime("dd/MM/yyyy");
    }

    /**
     * Returns the environment server timestamp in dd/MM/yyyy HH:mm format (for debug/logging only).
     * Source: HTTP Date response header from the application under test.
     */
    private String getEnvServerTimestamp() {
        return getEnvServerDateTime("dd/MM/yyyy HH:mm");
    }

    /**
     * Environment timezone: Europe/London = GMT in winter (UTC+0), BST in summer (UTC+1).
     * Java's ZoneId handles the DST transition automatically based on the exact instant.
     */
    private static final ZoneId ENV_TIMEZONE = ZoneId.of("Europe/London");

    /**
     * Core helper:
     * 1. Reads UTC time from the HTTP Date response header (always UTC per RFC 7231).
     * 2. Converts to Europe/London – automatically applying GMT (UTC+0) in winter
     *    or BST (UTC+1) in summer, depending on the actual date.
     * 3. Formats the result using the requested pattern.
     * Falls back to LocalDate.now(ENV_TIMEZONE) if the HTTP call fails.
     */
    private String getEnvServerDateTime(String pattern) {
        try {
            String currentUrl = driver.getCurrentUrl();
            URL url = new URI(currentUrl).toURL();
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("HEAD");
            conn.setConnectTimeout(3000);
            conn.setReadTimeout(3000);
            conn.connect();
            String serverDateHeader = conn.getHeaderField("Date");
            conn.disconnect();

            if (serverDateHeader == null || serverDateHeader.isEmpty()) {
                logger.warn("getEnvServerDateTime: HTTP Date header is empty, "
                        + "falling back to LocalDate.now(Europe/London)");
                return LocalDate.now(ENV_TIMEZONE)
                        .format(DateTimeFormatter.ofPattern(pattern, Locale.ENGLISH));
            }

            // HTTP Date header is always UTC; convert to Europe/London (GMT or BST automatically)
            ZonedDateTime utcTime = ZonedDateTime.parse(serverDateHeader,
                    DateTimeFormatter.RFC_1123_DATE_TIME);
            ZonedDateTime envTime = utcTime.withZoneSameInstant(ENV_TIMEZONE);
            String result = envTime.format(DateTimeFormatter.ofPattern(pattern, Locale.ENGLISH));

            logger.debug("getEnvServerDateTime: HTTP Date (UTC)='{}', "
                    + "Europe/London='{}' ({}), formatted='{}'",
                    serverDateHeader, envTime, envTime.getZone(), result);
            System.out.println("DEBUG getEnvServerDateTime:"
                    + " HTTP Date (UTC): " + serverDateHeader
                    + " | Europe/London offset: " + envTime.getOffset()
                    + " | local time: " + envTime.toLocalDateTime()
                    + " | formatted: '" + result + "'");
            return result;

        } catch (Exception e) {
            logger.warn("getEnvServerDateTime: failed ({}), "
                    + "falling back to LocalDate.now(Europe/London)", e.getMessage());
        }
        return LocalDate.now(ENV_TIMEZONE)
                .format(DateTimeFormatter.ofPattern(pattern, Locale.ENGLISH));
    }
}



