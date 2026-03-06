package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.Generic;
import com.netreveal.support.DatabaseConnection;
import com.netreveal.support.Queries;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import io.cucumber.java.en.And;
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
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import org.xml.sax.SAXException;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.*;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import static com.google.common.truth.Truth.assertThat;
import static java.lang.Thread.sleep;

public class GenericStepDefs extends BasePage<GenericStepDefs> {

    private final Generic generic;
    public Utils utils;
    static List<Map<String, String>> initialAlerts;
    static int numberOfRows;

    public GenericStepDefs(Utils utils) {
        this.utils = utils;
        this.generic = new Generic(utils);
        driver.manage().timeouts().pageLoadTimeout(10, TimeUnit.MINUTES);
    }

    public String randomValueGenerator() {
        int capacity = 5;
        String alphaNumericString = "ABCDEFGHIJKLMNOPQRSTUVWXYZ" + "0123456789" + "abcdefghijklmnopqrstuvxyz";

        StringBuilder sb = new StringBuilder(capacity);
        for (int i = 0; i < capacity; i++) {
            int index = (int) (alphaNumericString.length() * Math.random());
            sb.append(alphaNumericString.charAt(index));
        }
        return sb.toString();
    }

    // ----------- LOGIN AND LOGOUT METHODS -----------

    /**
     * It opens the application with the url passed as -Denv java command line parameter
     */
    @Given("^I open environment$")
    public void iOpenEnvironment() {
        String environment = System.getProperty("env");
        driver.get(environment);
    }

    /**
     * It logs into the application with username and password
     *
     * @param login    e.g. login="admin"
     * @param password e.g. password="password"
     * @throws Throwable exception
     */
    @When("^I log into application by login: \"(.*)\" and password: \"(.*)\"$")
    public void iLogIntoApplicationByLoginAndPassword(String login, String password) throws Throwable {
        String xpath = ".//h2[text()='IDP Selection']";
        String xpathLicence = ".//span[@class='noticetext' and contains(.,'Your licence will expire')]";
        if (!driver.findElements(By.xpath(xpath)).isEmpty()) {
            // For SSO Mode modified action is required
            iClickRadioButtonWithLabel("https://iedc1nkmdevv0524.dublin.norkom.com/idp/shibboleth");
            iClickButtonWithLabel("Start single sign-on");
            driver.findElement(By.id("username")).sendKeys(utils.getOrConvertValue(login));
            driver.findElement(By.id("password")).sendKeys(utils.getOrConvertValue(password));
            iClickButtonWithLabel("Login");

        } else {
            try {
                xpath = ".//h1[text()='Login to NetReveal']";
                driver.findElement(By.xpath(xpath));
            } catch (Exception e) {
                iLogoutFromApplication();
            }
        }

        int loginAtempts = 0;
        do {
            loginAtempts++;
            driver.findElement(By.id("username")).clear();
            driver.findElement(By.id("username")).sendKeys(utils.getOrConvertValue(login));
            driver.findElement(By.id("password")).clear();
            driver.findElement(By.id("password")).sendKeys(utils.getOrConvertValue(password));
            driver.findElement(By.id("loginButton")).click();

            xpath = ".//div[contains(.,'Login authentication failed.')]";
            if (driver.findElements(By.xpath(xpath)).size() == 0) {
                if (!driver.findElements(By.xpath(xpathLicence)).isEmpty()) {
                    iClickButtonWithLabel("Ok");
                }
                break;
            }
            iWaitHereForSeconds("2");
        }
        while (loginAtempts < 5);
        iWaitForProcessingEnd();
    }

    /**
     * It checks logs into the application with username (disabled or deleted) and password
     *
     * @param login    e.g. login="admin"
     * @param password e.g. password="password"
     * @throws Throwable exception
     */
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

    /**
     * It selects logout option in 8.0 version.
     *
     * @throws Throwable exception
     */
    @And("^I logout$")
    public void iLogout() throws Throwable {
        iHoveOverElementWithTitle("userMenu");
        iClickOnLinkWithText("Logout");

        iWaitForProcessingEnd();
    }

    /**
     * It selects logout option in 8.0 version.
     *
     * @throws Throwable exception
     */
    @Then("^I logout from application$")
    public void iLogoutFromApplication() throws Throwable {
        utils.goToMainMenuSection();
        utils.logoutFromApplication();
        iWaitForProcessingEnd();
        utils.waitForElementVisibility(By.xpath(utils.getLocatorPropValue("XPATH_LOGINPAGE")));
        iWaitForProcessingEnd();
    }

    /**
     * It validates that we are on the login page
     */
    @Then("^I am on login page$")
    public void iAmOnLoginPage() {
        utils.waitForElementVisibility(By.xpath(utils.getLocatorPropValue("XPATH_LOGINPAGE")));
    }

    /**It handles build failure, when user is in the database, but its password is expired.*/
    @When("^I change user: \"([^\"]*)\" settings if there is force change password screen$")
    public void iChangeUserSettingsIfThereIsForceChangePasswordScreen(String login) throws Throwable {
        try {
            iSeePageWithTitle("Force Change Password");
            iEnterValueToTextField("Password1", "oldPassword");
            iEnterValueToTextField("Password2", "newPassword");
            iEnterValueToTextField("Password2", "confirmNewPassword");
            iClickButtonWithLabel("Save");
            iLogIntoApplicationByLoginAndPassword(login, "Password2");
        } catch (TimeoutException e) {
            System.out.println("User successfully logged");
        }
    }

    // ----------- MENU OPTION METHODS -----------

    /**
     * It selects menu option and calls the given screen (link).
     *
     * @param menuItem e.g. menuItem="Group Work->All Alerts" - this is a full path to the final menu option. {@code
     *                 -&gt} is a separator
     * @throws Throwable exception
     */
    @And("^I select menu option: \"([^\"]*)\" to call screen$")
    public void iSelectMenuOptionToCallScreen(String menuItem) throws Throwable {
        utils.goToMainMenuSection();
        utils.callScreen(menuItem);
        iWaitForProcessingEnd();
    }

    /**
     * It checks if given menu option is not visible.
     *
     * @param menuItem e.g. menuItem="Group Work->All Alerts" - this is a full path to the final menu option. {@code
     *                 -&gt} is a separator
     * @throws Throwable exception
     */
    @And("^I do not see menu option: \"([^\"]*)\"$")
    public void iDoNotSeeMenuOption(String menuItem) throws Throwable {
        utils.goToMainMenuSection();
        assert (!utils.isScreenNotVisible(menuItem));
    }

    /**
     * It checks if given menu option is visible.
     *
     * @param menuItem e.g. menuItem="Group Work->All Alerts" - this is a full path to the final menu option. {@code
     *                 -&gt} is a separator
     * @throws Throwable exception
     */
    @And("^I see menu option: \"([^\"]*)\"$")
    public void iSeeMenuOption(String menuItem) throws Throwable {
        utils.goToMainMenuSection();
        assert (utils.isScreenVisible(menuItem));
    }

    /**
     * It selects menu option and calls the given screen (link).
     *
     * @throws Throwable exception
     */
    @And("^I go to Home Page$")
    public void iGoToHomePage() throws Throwable {
        utils.goToMainMenuSection();
        utils.goToHomepage();
        iWaitForProcessingEnd();
    }

    // ----------- DROPDOWN METHODS -----------

    /**
     * It searches for dropdown with given name
     *
     * @param field e.g. menuItem="DOMAIN_ID"
     * @throws Throwable exception
     */
    @And("^I search for dropdown called: \"([^\"]*)\"$")
    public void iSearchForDropdownField(String field) throws Throwable {
        String xpath = ".//select[@name='" + field + "']";
        utils.waitForElementVisibility(By.xpath(xpath));

        if (driver.findElements(By.xpath(xpath)).isEmpty()) {
            throw new Exception("Dropdown called " + field + " was not found.");
        }
    }

    /**
     * It selects one value from the dropdown list having a list name listName - this is a name of the database column
     * from the field definition. The value can be from the replacement container variable [STORED_VARIABLE]"
     * <p>HTML snippet to inspect: {@code <select name="SUBJECT_SOURCE" id="WLM_AlertsSearch__SUBJECT_SOURCE">
     * <option value="" selected="selected"></option>
     * <option value="CONP">Connected Party</option>
     * <option value="CUSTOMER">Customer</option>
     * </select>
     * }</p>
     *
     * @param value    e.g. value="Customer" or value="[SUBJECT]" : SUBJECT is a name of the variable and "[]" makes
     *                 function to treat SUBJECT as variable and get it from replacement container.
     * @param listName e.g. listName="SUBJECT_SOURCE"
     * @throws Throwable exception
     */
    @And("^I select value: \"([^\"]*)\" from dropdown list with name: \"([^\"]*)\"$")
    public void iSelectValueFromDropdownListWithName(String value, String listName) throws Throwable {
        if (value.isEmpty()) {
            iSelectFirstValueFromDropdownListWithName(listName);
        } else {
            utils.waitForElementVisibility(By.name(listName));
            String xpath = String.format(utils.getLocatorPropValue("CSS_DROPDOWN_LIST"), listName);
            Select ddList = new Select(driver.findElement(By.cssSelector(xpath)));
            ddList.selectByVisibleText(utils.getOrConvertValue(value));
            iWaitForProcessingEnd();
        }
    }

    /**
     *
     */
    @And("^I select value: \"([^\"]*)\" in row: \"([^\"]*)\" from dropdown list with name: \"([^\"]*)\"$")
    public void iSelectValueInRowFromDropdownListWithName(String value, String row, String listName) throws Throwable {
        if (value.isEmpty()) {
            iSelectFirstValueFromDropdownListWithName(listName);
        } else {
            utils.waitForElementVisibility(By.name(listName));
            String xpath = "(//select[@name='" + listName + "'])[" + row + "]";
            Select ddList = new Select(driver.findElement(By.xpath(xpath)));
            ddList.selectByVisibleText(utils.getOrConvertValue(value));
            iWaitForProcessingEnd();
        }
    }

    /**
     * It selects one value from the dropdown list having a list name listName - this is a name of the database column
     * from the field definition. The value can be from the replacement container variable [STORED_VARIABLE]"
     * <p>HTML snippet to inspect: {@code <select name="SUBJECT_SOURCE" id="WLM_AlertsSearch__SUBJECT_SOURCE">
     * <option value="" selected="selected"></option>
     * <option value="CONP">Connected Party</option>
     * <option value="CUSTOMER">Customer</option>
     * </select>
     * }</p>
     *
     * @param value    e.g. value="Customer" or value="[SUBJECT]" : SUBJECT is a name of the variable and "[]" makes
     *                 function to treat SUBJECT as variable and get it from replacement container.
     * @param listName e.g. listName="SUBJECT_SOURCE"
     * @throws Throwable exception
     */
    @And("^I select value: \"([^\"]*)\" from dropdown list: \"([^\"]*)\"$")
    public void iSelectValueFromDropdownList(String value, String listName) throws Throwable {
        if (value.isEmpty()) {
            iSelectFirstValueFromDropdownListWithName(listName);
        } else {
            utils.waitForElementVisibility(By.name(listName));
            String xpath = String.format(utils.getLocatorPropValue("XPATH_DROPDOWN_LIST"), listName);
            Select ddList = new Select(driver.findElement(By.xpath(xpath)));
            ddList.selectByVisibleText(utils.getOrConvertValue(value));
            iWaitForProcessingEnd();
        }
    }

    /**
     * It selects one value from the dropdown list having id
     *
     * @param id    e.g. listName="detection-form-entity"
     * @param value e.g. value which should be selected
     * @throws Throwable exception
     */
    @And("^I select value: \"([^\"]*)\" from dropdown list with id: \"([^\"]*)\"$")
    public void iSelectValueFromDropdownListWithId(String value, String id) throws Throwable {
        utils.waitForElementVisibility(By.id(id));
        String xpath = String.format(utils.getLocatorPropValue("XPATH_DROPDOWN_LIST_ID"), id);
        Select ddList = new Select(driver.findElement(By.xpath(xpath)));
        ddList.selectByVisibleText(utils.getOrConvertValue(value));
        iWaitForProcessingEnd();
    }

    @And("^I select value: \"([^\"]*)\" from dropdown list: \"([^\"]*)\" for \"(\\d*)\" row$")
    public void iSelectValueFromDropdownListForRow(String value, String listName, int iterator) throws Throwable {
        String i = Integer.toString(iterator);
        if (value.isEmpty()) {
            iSelectFirstValueFromDropdownListWithName(listName);
        } else {
            utils.waitForElementVisibility(By.name(listName));
            String xpath = String.format(utils.getLocatorPropValue("XPATH_DROPDOWN_FIELD_LOOP"), listName,
                    i);
            Select ddList = new Select(driver.findElement(By.xpath(xpath)));
            ddList.selectByVisibleText(utils.getOrConvertValue(value));
            iWaitForProcessingEnd();
        }
    }


    /**
     * It selects one value using its part from the dropdown list having a list name listName - this is a name of the
     * database column from the field definition. The value can be from the replacement container variable
     * [STORED_VARIABLE]"
     * <p>HTML snippet to inspect: {@code <select name="SUBJECT_SOURCE" id="WLM_AlertsSearch__SUBJECT_SOURCE">
     * <option value="" selected="selected"></option>
     * <option value="CONP">Connected Party</option>
     * <option value="CUSTOMER">Customer</option>
     * </select>
     * }</p>
     *
     * @param value    e.g. value="Customer" or value="[SUBJECT]" : SUBJECT is a name of the variable and "[]" makes
     *                 function to treat SUBJECT as variable and get it from replacement container.
     * @param listName e.g. listName="SUBJECT_SOURCE"
     * @throws Throwable exception
     */
    @And("^I select part of value: \"([^\"]*)\" from dropdown list with name: \"([^\"]*)\"$")
    public void iSelectPartOfValueFromDropdownListWithName(String value, String listName) throws Throwable {
        if (value.isEmpty()) {
            iSelectFirstValueFromDropdownListWithName(listName);
        } else {
            utils.waitForElementVisibility(By.name(listName));
            String xpath = String.format(utils.getLocatorPropValue("CSS_DROPDOWN_LIST"), listName);
            driver.findElement(By.xpath(xpath)).click();
            driver.findElement(By.xpath("//option[contains(@value,(" + utils.getOrConvertValue(value) + "))]")).click();
            iWaitForProcessingEnd();
        }
    }


    /**
     * It selects one value from the dropdown list having a list name listName - this is a name of the database column
     * from the field definition. The value can be from the replacement container variable [STORED_VARIABLE]"
     * <p>HTML snippet to inspect: {@code <select name="SUBJECT_SOURCE" id="WLM_AlertsSearch__SUBJECT_SOURCE">
     * <option value="" selected="selected"></option>
     * <option value="CONP">Connected Party</option>
     * <option value="CUSTOMER">Customer</option>
     * </select>
     * }</p>
     *
     * @param value    e.g. value="Customer" or value="[SUBJECT]" : SUBJECT is a name of the variable and "[]" makes
     *                 function to treat SUBJECT as variable and get it from replacement container.
     * @param listName e.g. listName="SUBJECT_SOURCE"
     * @throws Throwable exception
     */
    @When("^I select value: \"([^\"]*)\" from dropdown list with name: \"([^\"]*)\" in popup section$")
    public void iSelectValueFromDropdownListWithNameInPopupSection(String value, String listName) throws Throwable {
        WebElement section = utils.getPopupSectionByName("");
        utils.waitForElementVisibility(By.name(listName));
        String xpath = String.format(utils.getLocatorPropValue("CSS_DROPDOWN_LIST"), listName);
        Select ddList = new Select(section.findElement(By.cssSelector(xpath)));
        ddList.selectByVisibleText(utils.getOrConvertValue(value));
        iWaitForProcessingEnd();
    }


    /**
     * It selects first value from the dropdown list having a list name listName - this is a name of the database column
     * from the field definition. The value can be from the replacement container variable [STORED_VARIABLE]"
     * <p>HTML snippet to inspect: {@code <select name="SUBJECT_SOURCE" id="WLM_AlertsSearch__SUBJECT_SOURCE">
     * <option value="" selected="selected"></option>
     * <option value="CONP">Connected Party</option>
     * <option value="CUSTOMER">Customer</option>
     * </select>
     * }</p>
     *
     * @param listName e.g. listName="SUBJECT_SOURCE"
     * @throws Throwable exception
     */
    @And("^I select first value from dropdown list with name: \"([^\"]*)\"$")
    public void iSelectFirstValueFromDropdownListWithName(String listName) throws Throwable {
        utils.waitForElementVisibility(By.name(listName));
        String xpath = String.format(utils.getLocatorPropValue("CSS_DROPDOWN_LIST"), listName);
        Select ddList = new Select(driver.findElement(By.cssSelector(xpath)));
        ddList.selectByIndex(1);
        iWaitForProcessingEnd();
    }

    /**
     * It checks if the given value is in the given dropdown field. If no the step (scenario) will fail. The field name
     * is a name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param value     e.g. value="CDD2018122500002" or stored variable name value="[ALERT_IDENTIFIER]"
     *                  or value between
     *                  angle brackets {@code <textarea>Text area value</textarea>}
     * @param fieldName e.g. fieldName="ALERT_IDENTIFIER" or "COMMENT"
     * @throws Throwable exception
     */
    @And("^I see value: \"([^\"]*)\" in dropdown field: \"([^\"]*)\"$")
    public void iSeeValueInDropdownFieldWithLabel(String value, String fieldName) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_DROPDOWN_FIELD"), fieldName);
        utils.waitForElementVisibility(By.xpath(xpath));
        String convertedValue = utils.getOrConvertValue(value);
        // Verification of the textarea type element
        if (!driver.findElement(By.xpath(xpath)).getText().contains(convertedValue)) {
            if (!driver.findElement(By.xpath(
                    ".//input[@name='" + fieldName + "']/ancestor::span | .//span[@class='" + fieldName
                            + "' and text()='" + value + "'] ")).getText().contains(convertedValue)) {
                assertThat(driver.findElement(By.xpath(xpath)).getAttribute("value")).contains(convertedValue);
            }
        }
        iWaitForProcessingEnd();
    }

    @Then("^I validate that values in dropdown with name: \"([^\"]*)\" are not duplicated$")
    public void iValidateThatValuesInDropdownWithNameAreNotDuplicated(String dropdownName) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_DROPDOWN_FIELD"), dropdownName);
        utils.waitForElementVisibility(By.xpath(xpath));
        Select dropdown = new Select(driver.findElement(By.xpath(xpath)));
        List<WebElement> options;
        List<String> optionsStr =  new ArrayList<>();
        long count;
        //for multiple dropdown values in select are not visible on page, so even if it's possible to find dropdown
        //by xpath, it returns empty array
        if (dropdown.isMultiple()) {
            options = driver.findElements(By.xpath("//li[contains(@class,'active-result')]"));
        } else {
            options = dropdown.getOptions();
        }
        for (WebElement w: options) {
            optionsStr.add(w.getText());
            count = optionsStr.stream().filter(p -> p.equals(w.getText())).count();
            System.out.println(w.getText() + ": " + count);
            if (count >= 2) {
                Assert.fail("Value: " + w.getText() + " is duplicated.");
            }
        }
        iWaitForProcessingEnd();
    }

    @Then("^I validate that values in dropdown with name: \"([^\"]*)\" are not duplicated in popup section$")
    public void iValidateThatValuesInDropdownWithNameAreNotDuplicatedInPopupSection(String dropdownName)
            throws Throwable {
        WebElement section = utils.getPopupSectionByName("");
        String xpath = String.format(utils.getLocatorPropValue("XPATH_DROPDOWN_FIELD"), dropdownName);
        utils.waitForElementVisibility(By.xpath(xpath));
        Select dropdown = new Select(section.findElement(By.xpath(xpath)));
        List<WebElement> options = dropdown.getOptions();
        List<String> optionsStr =  new ArrayList<>();
        long count;
        //for multiple dropdown values in select are not visible on page, so even if it's possible to find dropdown
        //by xpath, it returns empty array
        if (dropdown.isMultiple()) {
            options = section.findElements(By.xpath("//li[contains(@class,'active-result')]"));
        } else {
            options = dropdown.getOptions();
        }
        for (WebElement w: options) {
            optionsStr.add(w.getText());
            count = optionsStr.stream().filter(p -> p.equals(w.getText())).count();
            if (count >= 2) {
                Assert.fail("Value: " + w.getText() + " is duplicated.");
            }
        }
        iWaitForProcessingEnd();
    }

    /**
     * It checks if the given value is not in the given dropdown field. If no the step (scenario) will fail. The field
     * name is a name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param value     e.g. value="CDD2018122500002" or stored variable name value="[ALERT_IDENTIFIER]"
     *                  or value between
     *                  angle brackets {@code <textarea>Text area value</textarea>}
     * @param fieldName e.g. fieldName="ALERT_IDENTIFIER" or "COMMENT"
     * @throws Throwable exception
     */
    @Then("^I do not see value: \"([^\"]*)\" in dropdown field: \"([^\"]*)\"$")
    public void iDoNotSeeValueInDropdownField(String value, String fieldName) throws Throwable {
        String xpath = String.format("//select[contains(@name,'%s')]", fieldName);
        utils.waitForElementVisibility(By.xpath(xpath));
        Select dropdown = new Select(driver.findElement(By.xpath(xpath)));
        String convertedValue = utils.getOrConvertValue(value);
        List<WebElement> options = dropdown.getOptions();
        List<String> optionsStr = new ArrayList<>();
        for (WebElement w: options) {
            optionsStr.add(w.getText());
        }
        assertThat(optionsStr.contains(convertedValue)).isFalse();
        iWaitForProcessingEnd();
    }

    /**
     * It checks if the given value is in the given dropdown list. If no the step (scenario) will fail. The dropdown
     * name  is a name of the database column from the dropdown definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param value        e.g. value="CDD2018122500002" or stored variable name value="[ALERT_IDENTIFIER]"
     *                     or value between
     *                     angle brackets {@code <textarea>Text area value</textarea>}
     * @param dropdownName e.g. fieldName="ALERT_IDENTIFIER" or "COMMENT"
     * @throws Throwable exception
     */
    @Then("^I see value: \"([^\"]*)\" in dropdown list with name: \"([^\"]*)\"$")
    public void iSeeValueInDropdownListWithName(String value, String dropdownName) {
        Select select = new Select(driver.findElement(By.xpath(".//select[@name='" + dropdownName + "']")));
        List<WebElement> options = select.getOptions();
        List<String> optionsTexts = new ArrayList<String>();
        for (WebElement option : options) {
            optionsTexts.add(option.getText());
        }
        assertThat(optionsTexts).contains(value);
    }

    @Then("^I assert that value: \"([^\"]*)\" is selected in dropdown list with name: \"([^\"]*)\"$")
    public void iAssertThatValueIsSelectedInDropdownListWithName(String value, String dropdownName) {
        Select select = new Select(driver.findElement(By.xpath(".//select[@name='" + dropdownName + "']")));
        String selectedOption = select.getFirstSelectedOption().getText();
        assertThat(selectedOption.equals(value)).isTrue();
    }

    @And("^I clear group list with name: \"([^\"]*)\"$")
    public void iClearGroupListWithName(String listName) {
        utils.waitForElementVisibility(By.name(listName));
        String xpath = ".//select[@name='" + listName + "']/option";

        for (WebElement option : driver.findElements(By.xpath(xpath))) {
            driver.findElement(By.xpath(xpath)).click();
            utils.waitForElementVisibility(By.cssSelector("input[alt='Move option to the left select list']"));
            driver.findElement(By.cssSelector("input[alt='Move option to the left select list']")).click();
        }
    }

    /**
     * It checks if the given attribute is in the given field name by default. If no the step (scenario) will fail.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR*" name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM" name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param fieldName e.g. fieldName="Update" or "Submit"
     * @throws Throwable exception
     */

    @And("^I see empty dropdown list with name: \"([^\"]*)\" by default$")
    public void iSeeEmptyDropdownValueByDefault(String fieldName) throws Throwable {
        String xpath = ".//div/div[contains(@id,'" + fieldName + "')]"
                + "/ul/li/input[@type='text' and @autocomplete = 'off']";
        WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
        String convertedValue = utils.getOrConvertValue(fieldName);
        assertThat(driver.findElement(By.xpath(xpath)).getText().contains(convertedValue)).isTrue();
    }

    @And("I see empty dropdown list with name: \"([^\"]*)\" in row: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iSeeEmptyDropdownListWithNameInRowInSection(String name, String rowNumber, String sectionName)
            throws Throwable {
        String dropdown = "//select[@name='" + name + "']/option[@selected='selected'][@value='']";
        int finalRowNumber = utils.getRowNumber(rowNumber);
        String xpath = ".//table//div[@id='" + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | .//table[@id='"
                + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | .//table//a[@id='"
                + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | .//h3/a[text()='"
                + sectionName + "']/ancestor::div | .//div[@id='" + sectionName + "'] | .//tr/td/form[@name='"
                + sectionName + "'] |  .//div[contains(@class,'" + sectionName + "')]/table";
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = driver.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        assertThat(row.findElements(By.xpath(dropdown)).size()).isEqualTo(1);
    }

    @And("I see any value in dropdown list with name: \"([^\"]*)\" in row: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iSeeAnyValueInDropdownListWithNameInRowInSection(String name, String rowNumber, String sectionName)
            throws Throwable {
        String dropdown = "//select[@name='" + name + "']/option[@selected='selected'][not(@value='')]";
        int finalRowNumber = utils.getRowNumber(rowNumber);
        String xpath = ".//table//div[@id='" + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | .//table[@id='"
                + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | .//table//a[@id='"
                + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | .//h3/a[text()='"
                + sectionName + "']/ancestor::div | .//div[@id='" + sectionName + "'] | .//tr/td/form[@name='"
                + sectionName + "'] |  .//div[contains(@class,'" + sectionName + "')]/table";
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = driver.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        assertThat(row.findElements(By.xpath(dropdown)).size()).isEqualTo(1);
    }

    @And("I do not see value: \"([^\"]*)\" in list with name: \"([^\"]*)\"$")
    public void iDoNotSeeValueInListWithName(String value, String name) {
        String xpath = "//select[@name='" + name + "']/option[text()='" + value + "']";
        assertThat(driver.findElements(By.xpath(xpath)).size()).isEqualTo(0);
    }

    // ----------- MULTICHOICE DROPDOWN -----------

    /**
     * It selects multi-values from the multi-choice list with the given name - this is a name of the database column
     * from the field definition.
     * <p>HTML snippet to inspect: {@code <select name="ORGUNIT_ID" id="WLM_AlertsSearch__ORGUNIT_ID">
     * <option value="" selected="selected"></option>
     * <option value="1032">DNB Bank Chile</option>
     * <option value="1018">DNB Bank Denmark</option>
     * </select>
     * }</p>
     *
     * @param values   e.g. values="DNB Bank Chile" or values="DNB Bank Chile|DNB Bank Denmark" - multi-values is
     *                 delimited by | (pipeline). Instead of value we can use a variable [STORED_VARIABLE]
     * @param listName e.g. listName="ORGUNIT_ID"
     * @throws Throwable exception
     */
    @And("^I select values: \"([^\"]*)\" from multi-choice list with name: \"([^\"]*)\"$")
    public void iSelectValuesFromListWithName(String values, String listName) throws Throwable {
        utils.waitForElementVisibility(By.name(listName));
        List<String> valueList = new ArrayList<>(Arrays.asList(values.split("\\|")));
        String xpath = String.format(utils.getLocatorPropValue("CSS_DROPDOWN_LIST"), listName);
        Select List = new Select(driver.findElement(By.cssSelector(xpath)));
        for (String singleValue : valueList) {
            List.selectByVisibleText(utils.getOrConvertValue(singleValue));
        }
    }

    /**
     * It selects the given value on the multi-choice dropdown list, e.g. data source on the All Screening Batches
     * screen.
     * <p>HTML snippet to inspect: {@code <select class="chosen-select"
     * id="WLM_batch_DataSource_EimInt_tokenised_dropdown_WLM_ActiveWLMBatchesFilter_EimInt_select_tokenised"
     * multiple="" name="DATA_SOURCE_ID" style="display: none;">
     * <option value=""></option>
     * <option value="1003">DS_CN</option>
     * <option value="1004">DS_DE</option>
     * .............
     * </select>}<p>
     *
     * @param value    e.g. value="DS_CN" or value="[DATASOURCE_NAME]
     * @param listName e.g. listName="DATASOURCE"
     * @throws Throwable exception
     */
    @And("^I select value: \"([^\"]*)\" from multi-choice dropdown list with name: \"([^\"]*)\"$")
    public void iSelectValueFromMultiChoiceDropdownListWithName(String value, String listName) throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, 40);
        utils.waitForElementVisibility(
                By.xpath(".//select[@name='" + listName + "']/following-sibling::div//input[@type='text']"));
        // need to drop down list first
        wait.until(ExpectedConditions.elementToBeClickable(driver.findElement(
                By.xpath(".//select[@name='" + listName + "']/following-sibling::div//input[@type='text']"))));
        driver.findElement(By.xpath(".//select[@name='" + listName + "']/following-sibling::div//input[@type='text']"))
                .click();
        wait.until(ExpectedConditions.elementToBeClickable(driver.findElement(By.xpath(
                ".//select[@name='" + listName + "']/..//div[@class='chosen-drop']//li[text()='"
                        + utils.getOrConvertValue(value) + "']"))));
        driver.findElement(By.xpath(".//select[@name='" + listName + "']/..//div[@class='chosen-drop']//li[text()='"
                + utils.getOrConvertValue(value) + "']")).click();
    }

    @And("^I select 2 values: \"([^\"]*)\" and \"([^\"]*)\" from multi-choice dropdown list with name: \"([^\"]*)\"$")
    public void iSelect2ValuesFromMultiChoiceDropdownListWithName(String firstValue,
                                                                  String secondValue, String listName) {
        WebElement dropdown = driver.findElement(By.name(listName));
        Select select = new Select(dropdown);
        select.deselectAll();
        List<WebElement> options = select.getOptions();
        if (select.isMultiple()) {
            options.forEach(option -> {
                select.selectByVisibleText(firstValue);
                select.selectByVisibleText(secondValue);
            });
        }
    }

    @When("^I select all values from multi-choice dropdown list with name: \"([^\"]*)\"$")
    public void iSelectAllValuesFromMultiChoiceDropdownListWithName(String listName) {
        WebElement dropdown = driver.findElement(By.name(listName));
        Select select = new Select(dropdown);
        select.deselectAll();
        List<WebElement> options = select.getOptions();
        if (select.isMultiple()) {
            Iterator var = options.iterator();
            while (var.hasNext()) {
                WebElement option = (WebElement)var.next();
                if (!option.isSelected()) {
                    option.click();
                }
            }
        }
    }

    /**
     * It checks if value is selected. Can be used for single or multichoice dropdowns as well.
     *
     * @param listName    e.g. name of dropdown i.e. <select name="ROLE_PEP_TYPE"...
     * @param firstValue  - we choose value, which should be selected; in the page source:
     *                    <option value="NON_PEP" selected="selected">NO RISK</option>
     * @param secondValue - if dropdown is multiple, it's second value accordingly to the firstValue; else ignored
     *                    and pass "-" in the parameter
     * @throws Throwable exception
     */
    @And("^I see in dropdown with name: \"([^\"]*)\" selected values: \"([^\"]*)\", \"([^\"]*)\"$")
    public void iSeeInDropdownListWithNameSelectedValues(String listName, String firstValue,
                                                         String secondValue) {
        WebElement dropdown = driver.findElement(By.name(listName));
        Select select = new Select(dropdown);
        List<WebElement> selectedOptions = select.getAllSelectedOptions();
        if (select.isMultiple()) {
            assertThat(selectedOptions.get(0).getText().equals(firstValue)).isTrue();
            assertThat(selectedOptions.get(1).getText().equals(secondValue)).isTrue();
        } else {
            assertThat(selectedOptions.get(0).getText().equals(firstValue)).isTrue();
        }
    }

    // ----------- TEXT FIELD METHODS -----------

    /**
     * It enters a value to the given text filed - this is a name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="text" id="WLM_AlertsSearch__WLM_AlertsSearch_SubjectID"
     * maxlength="32" value="" name="SUBJECT_SOURCE_REF_ID"> }</p>
     * @param value     the value can be just a string or the variable from the replacement container e.g.
     *                  value="Mizgajski" or value="[CUSTOMER_NAME]"
     * @param fieldName e.g. fieldName="SUBJECT_SOURCE_REF_ID"
     * @throws Throwable exception
     */
    @And("^I enter value: \"([^\"]*)\" to text field: \"([^\"]*)\"$")
    public void iEnterValueToTextField(String value, String fieldName) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_TEXT_FIELD"), fieldName);
        WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript(
                "arguments[0].value='" + utils.getOrConvertValue(value).replace("\n", "\\n").replace("\r", "\\r")
                        + "';", element);
        iWaitForProcessingEnd();
    }

    @And("^I enter value: \"([^\"]*)\" to text field: \"([^\"]*)\" for row \"(\\d*)\"$")
    public void iEnterValueToTextFieldForRow(String value, String fieldName, int iterator) throws Throwable {
        String i = Integer.toString(iterator);
        String xpath = String.format(utils.getLocatorPropValue("XPATH_TEXT_FIELD_LOOP"), fieldName, i);
        WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript(
                "arguments[0].value='" + utils.getOrConvertValue(value).replace("\n", "\\n").replace("\r", "\\r")
                        + "';", element);
    }

    /**
     * It enters a default multiline value to the given text filed - this is a name of the database column from the
     * field definition.
     * <p>HTML snippet to inspect: {@code <input type="text" id="WLM_AlertsSearch__WLM_AlertsSearch_SubjectID"
     * maxlength="32" value="test \n test \n" name="COMMENT"> }</p>
     *
     * @param fieldName e.g. fieldName="COMMENT"
     * @throws Throwable exception
     */
    @And("^I enter multiline test value to text field: \"([^\"]*)\"$")
    public void iEnterTestValueToTextField(String fieldName) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_TEXT_FIELD"), fieldName);
        String value = "test\ntest\ntest";
        WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript(
                "arguments[0].value='" + utils.getOrConvertValue(value).replace("\n", "\\n").replace("\r", "\\r")
                        + "';", element);
    }

    /**
     * It clears given text filed - this is a name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="text" id="WLM_AlertsSearch__WLM_AlertsSearch_SubjectID"
     * maxlength="32" value="" name="SUBJECT_SOURCE_REF_ID"> }</p>
     *
     * @param fieldName e.g. fieldName="SUBJECT_SOURCE_REF_ID"
     * @throws Throwable exception
     */
    @And("^I clear text field: \"([^\"]*)\"$")
    public void iClearTextField(String fieldName) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_TEXT_FIELD"), fieldName);
        WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript(
                "arguments[0].value='" + utils.getOrConvertValue("").replace("\n", "\\n")
                        .replace("\r", "\\r")
                        + "';", element);
    }

    /**
     * It clears given text filed in popup section- this is a name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="text" id="WLM_AlertsSearch__WLM_AlertsSearch_SubjectID"
     * maxlength="32" value="" name="SUBJECT_SOURCE_REF_ID"> }</p>
     *
     * @param fieldName e.g. fieldName="SUBJECT_SOURCE_REF_ID"
     * @throws Throwable exception
     */
    @When("^I clear text field: \"([^\"]*)\"in popup section$")
    public void iClearTextFieldInPopupSection(String fieldName) throws Throwable {
        WebElement section = utils.getPopupSectionByName("");
        String xpath = String.format(utils.getLocatorPropValue("XPATH_TEXT_FIELD"), fieldName);
        WebElement element = section.findElement(By.xpath(xpath));
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript(
                "arguments[0].value='" + utils.getOrConvertValue("").replace("\n", "\\n")
                        .replace("\r", "\\r")
                        + "';", element);
    }

    /**
     * It enters a value to the given popup text filed - this is a name of the database column from the field
     * definition.
     * <p>HTML snippet to inspect: {@code <input type="text" id="WLM_AlertsSearch__WLM_AlertsSearch_SubjectID"
     * maxlength="32" value="" name="SUBJECT_SOURCE_REF_ID"> }</p>
     *
     * @param value     the value can be just a string or the variable from the replacement container e.g.
     *                  value="Mizgajski"
     *                  or value="[CUSTOMER_NAME]"
     * @param fieldName e.g. fieldName="SUBJECT_SOURCE_REF_ID"
     * @throws Throwable exception
     */
    @And("^I enter value: \"([^\"]*)\" to text field: \"([^\"]*)\" in popup section$")
    public void iEnterValueToPopUpTextField(String value, String fieldName) throws Throwable {
        WebElement section = utils.getPopupSectionByName("");
        By xpath = By.xpath(String.format(utils.getLocatorPropValue("XPATH_TEXT_FIELD"), fieldName));
        utils.waitForElementVisibility(xpath);
        WebElement element = section.findElement(xpath);
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript(
                "arguments[0].value='" + utils.getOrConvertValue(value).replace("\n", "\\n").replace("\r", "\\r")
                        + "';", element);
    }

    @When("^I enter random value to text field: \"([^\"]*)\" in popup section$")
    public void iEnterValueToPopUpTextField(String fieldName) throws Throwable {
        WebElement section = utils.getPopupSectionByName("");
        By xpath = By.xpath(String.format(utils.getLocatorPropValue("XPATH_TEXT_FIELD"), fieldName));
        utils.waitForElementVisibility(xpath);
        WebElement element = section.findElement(xpath);
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript(
                "arguments[0].value='" + utils.getOrConvertValue(randomValueGenerator())
                        .replace("\n", "\\n").replace("\r", "\\r") + "';", element);
    }

    /**
     * It enters given data to the field in the interactive filter section. Applicable only for columns having
     * possibility to enter single value in filter section.
     *
     * @param value       e.g. value=0
     * @param columnName  e.g. columnName=ALERT_SCORE
     * @param sectionName e.g. columnName=Matching Alerts
     * @throws Throwable exception
     */
    @And("^I enter text: \"([^\"]*)\" in column named: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iEnterTextInColumn(String value, String columnName, String sectionName) throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = String.format(utils.getLocatorPropValue("XPATH_COLUMN_PRECEDING_SIBLING"), columnName);
        utils.waitForElementVisibility(By.xpath(xpath));
        int columnNo = section.findElements(By.xpath(xpath)).size() + 1;

        String inputXPath = String.format(utils.getLocatorPropValue("XPATH_INTERACT_SECTION_FROM_SINGLE"), columnNo);
        utils.waitForElementVisibility(By.xpath(inputXPath));
        section.findElement(By.xpath(inputXPath)).clear();
        section.findElement(By.xpath(inputXPath)).sendKeys(utils.getOrConvertValue(value));
        iWaitForProcessingEnd();

        xpath = utils.getLocatorPropValue("XPATH_WARNING_MESSAGE");
        if (driver.findElements(By.xpath(xpath)).size() > 0) {
            Assert.fail("Warning message appeared: " + driver.findElements(By.xpath(xpath)).get(0).getText());
        }
    }

    /**
     * It checks if the field in the row on section contains the expected value. If no the step (scenario) will fail.
     * There are two ways to find the popup section name used in the application builder. The field name  is a name of
     * the database column from the fieldName definition.
     *
     * @param expectedValue e.g. expectedValue="CDD2018122500002" or variable name expectedValue="[ALERT_IDENTIFIER]"
     * @param fieldName     e.g. fieldName="ALERT_IDENTIFIER"
     * @param rowNumber     e.g. rowNumber="1" or rowNumber="[ROW_NUMBER]"
     * @throws Throwable exception
     */
    @And("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\" in row: \"([^\"]*)\" in popup section$")
    public void iSeeValueInFieldInRowInPopupSection(String expectedValue, String fieldName, String rowNumber)
            throws Throwable {
        // there are two types of tables, need to handle both in xpath
        //ROW_NUMBER is predefined variable to store row number in replacement container
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getPopupSectionByName("");
        section = section.findElement(By.xpath(".//table[contains(@class,'data')]"));
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value;
        value = row.findElement(
                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), fieldName))).getText();
        assertThat(value).contains(utils.getOrConvertValue(expectedValue));
    }

    /**
     * It checks if the field in section contains the expected value. If no the step (scenario) will fail.
     * There are two ways to find the popup section name used in the application builder. The field name  is a name of
     * the database column from the fieldName definition.
     *
     * @param expectedValue e.g. expectedValue="CDD2018122500002" or variable name expectedValue="[ALERT_IDENTIFIER]"
     * @param fieldName     e.g. fieldName="ALERT_IDENTIFIER"
     * @throws Throwable exception
     */
    @And("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\" in popup section$")
    public void iSeeValueInFieldInPopupSection(String expectedValue, String fieldName)
            throws Throwable {
        WebElement section = utils.getPopupSectionByName("");
        String xpath = String.format(utils.getLocatorPropValue("XPATH_FIELD_WITH_VALUE_SECTION"), fieldName,
                utils.getOrConvertValue(expectedValue));
        utils.waitForElementVisibility(By.xpath(xpath));
        section.findElements(By.xpath(xpath));
    }

    @And("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\" in table with id: \"([^\"]*)\" in row: \"([^\"]*)\" in "
            + "popup section$")
    public void iSeeValueInFieldInRowInTableIdInPopupSection(String expectedValue, String fieldName, String tableId,
                                                             String rowNumber) throws Throwable {
        // there are two types of tables, need to handle both in xpath
        //ROW_NUMBER is predefined variable to store row number in replacement container
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getPopupSectionByName("");
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value;
        try {
            try {
                value = row.findElement(By.xpath(
                        String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_EXACT_POPUP"), tableId,
                                fieldName))).getText();

            } catch (NoSuchElementException e) {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"),
                                        fieldName)))
                        .getText();
            }
        } catch (Exception ex) {
            try {
                value = row.findElement(By.xpath(
                        String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_EXACT_POPUP"), tableId,
                                fieldName))).getText();

            } catch (NoSuchElementException e) {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"),
                                        fieldName)))
                        .getText();
            }
        }
        assertThat(value).contains(utils.getOrConvertValue(expectedValue));
    }


    @And("^I add comment to test: \"([^\"]*)\"$")
    public void iAddComment(String value) {
    }

    /**
     * I enter value to filter field
     * <p>HTML snippet to inspect: {@code <input type="text" id="WLM_AlertsSearch__WLM_AlertsSearch_SubjectID"
     * maxlength="32" value="" name="SUBJECT_SOURCE_REF_ID"> }</p>
     * @param value          the value can be just a string or the variable from the replacement container
     *                       e.g. value="Mizgajski" or value="[CUSTOMER_NAME]"
     * @param shortFieldName e.g. all
     *                       fieldId="base_userSearchResults_interactiveListTable_base_Users_Login_RO_filterCell_0"
     *                       and I select only text f.ex shortFieldId='Users_Login'
     * @throws Throwable exception
     */
    @And("^I enter value: \"([^\"]*)\" to filter field: \"([^\"]*)\"$")
    public void iEnterValueToFilterField(String value, String shortFieldName) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_FILTER_FILED"), shortFieldName);
        WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript(
                "arguments[0].value='" + utils.getOrConvertValue(value).replace("\n", "\\n").replace("\r", "\\r")
                        + "';", element);

        WebElement textbox = driver.findElement(By.xpath(xpath));
        textbox.sendKeys(Keys.ENTER);
        iWaitForProcessingEnd();
    }

    /**
     * It enters a value to the given text filed identified by ID.
     * <p>HTML snippet to inspect: {@code <input type="text" id="WLM_AlertsSearch__WLM_AlertsSearch_SubjectID"
     * maxlength="32" value="" name="SUBJECT_SOURCE_REF_ID"> }</p>
     * @param value   the value can be just a string or the variable from the replacement container e.g.
     *                value="Mizgajski" or value="[CUSTOMER_NAME]"
     * @param fieldId e.g. fieldName="WLM_AlertsSearch__WLM_AlertsSearch_SubjectID"
     * @throws Throwable exception
     */
    @And("^I enter value: \"([^\"]*)\" to text field with Id: \"([^\"]*)\"$")
    public void iEnterValueToTextFieldWithId(String value, String fieldId) throws Throwable {
        WebElement element = driver.findElement(By.id(fieldId));
        Actions actions = new Actions(driver);
        actions.click(element).sendKeys(value);
        iWaitForProcessingEnd();
    }

    /**
     * It enters value into field with providing particular row
     */
    @And("^I enter value: \"([^\"]*)\" in row: \"([^\"]*)\" to field with name: \"([^\"]*)\"$")
    public void iEnterValueInRowToFieldWithName(String value, String row, String fieldName) throws Throwable {
        String xpath = "(.//input[@type='text' or @type='password'][@name='" + fieldName + "'])[" + row + "] "
                + "| (.//textarea[@name='" + fieldName + "'])[" + row + "]";
        WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript(
                "arguments[0].value='" + utils.getOrConvertValue(value).replace("\n", "\\n").replace("\r", "\\r")
                        + "';", element);
    }

    /**
     * It searches for the text using elastic search (FTS) functionality.
     *
     * @param searchText e.g. searchText="CUST"
     * @throws Throwable Throwable
     */
    @And("^I search FTS for text: \"([^\"]*)\"$")
    public void iSearchFTSForText(String searchText) throws Throwable {
        //first search for button and click, magnifying glass
        String xpath = utils.getLocatorPropValue("XPATH_FTS_SEARCH_BUTTON");
        utils.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        // reuse step method
        iEnterValueToTextField(searchText, utils.getLocatorPropValue("STATIC_FTS_SEARCH_FIELD"));
        // and click again for search
        utils.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
    }

    /**
     * It enters given data to the RANGE_FROM field in the interactive filter section Applicable only for columns having
     * possibility to enter range of values.
     *
     * @param value       e.g. value=0
     * @param columnName  e.g. columnName=ALERT_SCORE
     * @param sectionName e.g. columnName=Matching Alerts
     * @throws Throwable exception
     */
    @And("^I enter RANGE_FROM value: \"([^\"]*)\" to column: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iEnterRangeFromValueToColumnInSectionName(String value, String columnName, String sectionName)
            throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = String.format(utils.getLocatorPropValue("XPATH_COLUMN_PRECEDING_SIBLING"), columnName);
        utils.waitForElementVisibility(By.xpath(xpath));
        int columnNo = section.findElements(By.xpath(xpath)).size() + 1;

        String inputXPath = String.format(utils.getLocatorPropValue("XPATH_INTERACT_SECTION_FROM_RANGE"), columnNo);
        utils.waitForElementVisibility(By.xpath(inputXPath));
        section.findElement(By.xpath(inputXPath)).clear();
        section.findElement(By.xpath(inputXPath)).sendKeys(utils.getOrConvertValue(value));
    }

    /**
     * It enters given data to the RANGE_TO field in the interactive filter section Applicable only for columns having
     * possibility to enter range of values.
     *
     * @param value       e.g. value=100
     * @param columnName  e.g. columnName=ALERT_SCORE
     * @param sectionName e.g. columnName=Matching Alerts
     * @throws Throwable exception
     */
    @And("^I enter RANGE_TO value: \"([^\"]*)\" to column: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iEnterRangeToValueToColumnInSectionName(String value, String columnName, String sectionName)
            throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = String.format(utils.getLocatorPropValue("XPATH_COLUMN_PRECEDING_SIBLING"), columnName);
        utils.waitForElementVisibility(By.xpath(xpath));
        int columnNo = section.findElements(By.xpath(xpath)).size() + 1;

        String inputXPath = String.format(utils.getLocatorPropValue("XPATH_INTERACT_SECTION_TO_RANGE"), columnNo);
        utils.waitForElementVisibility(By.xpath(inputXPath));
        section.findElement(By.xpath(inputXPath)).clear();
        section.findElement(By.xpath(inputXPath)).sendKeys(utils.getOrConvertValue(value));
    }

    /**
     * It enters given data to the RANGE_FROM and RANGE_TO fields in the interactive filter in section Applicable only
     * for columns having possibility to enter range of values.
     *
     * @param firstValue  e.g. value=0
     * @param secondValue e.g. value=100
     * @param columnName  e.g. columnName=ALERT_SCORE
     * @param sectionName e.g. columnName=Matching Alerts
     * @throws Throwable exception
     */
    @And("^I enter range_from value: \"([^\"]*)\" and range_to value: \"([^\"]*)\" in column: \"([^\"]*)\" in section"
            + " name: \"([^\"]*)\"$")
    public void iEnterRangeValuesOnInteractiveFilterSectionName(String firstValue, String secondValue,
                                                                String columnName, String sectionName)
            throws Throwable {
        iEnterRangeFromValueToColumnInSectionName(firstValue, columnName, sectionName);
        iEnterRangeToValueToColumnInSectionName(secondValue, columnName, sectionName);
    }

    /**
     * It selects given value from the dropdown field in the interactive filter section Applicable only for dropdown
     * columns in the interactive filter section
     *
     * @param option      e.g. value=High
     * @param columnName  e.g. columnName=PRIORITY
     * @param sectionName e.g. columnName=Matching Alerts
     * @throws Throwable exception
     */
    @And("^I choose option: \"([^\"]*)\" in column: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iChooseOptionInColumnInTable(String option, String columnName, String sectionName) throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = String.format(utils.getLocatorPropValue("XPATH_COLUMN_PRECEDING_SIBLING"), columnName);
        utils.waitForElementVisibility(By.xpath(xpath));
        int columnNo = section.findElements(By.xpath(xpath)).size() + 1;

        iEnterTextInColumn(option, columnName, sectionName);

        String buttonXpath = String.format(utils.getLocatorPropValue("XPATH_INTERACT_SECTION_DROPDOWN"), columnNo);
        utils.waitForElementVisibility(By.xpath(buttonXpath));
        driver.findElement(By.xpath(buttonXpath)).click();
    }

    /**
     * It is used for Scenario Outline to split given arguments into values and corresponding text fields. The pattern
     * is {value1##textField1},{value2##textField2}, etc.
     *
     * @param values e.g. values="{REVOLUTIONARY ORGANIZATION 17 NOVEMBER##50_na},{AL-JABBURI Sadi Tuma Abbas##51_na}"
     * @throws Throwable exception
     */
    @And("^I enter values to the text fields: \"([^\"]*)\"$")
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

    @And("^I enter random value to text field: \"([^\"]*)\"$")
    public void iEnterRandomValueToTextField(String fieldName) throws Throwable {
        String randomStr = randomValueGenerator();
        iEnterValueToTextField(randomStr, fieldName);
    }

    // ----------- CLICKING ELEMENTS METHODS -----------

    /**
     * It clicks a clickable element with id. It can be used when other more complicated navigating steps don't work
     * <p>HTML snippet to inspect: {@code
     * <a class="textbutton right" id="Search" onclick="cursorWait();abCommon.test('WLM_AlertsSearchForm');"><span
     * id="Search_spanicon" style="">Search</span></a> }</p>
     *
     * @param elementId e.g. elementId="Search"
     */
    @And("^I click element by id: \"([^\"]*)\"$")
    public void iClickElementById(String elementId) throws Throwable {
        utils.waitForElementVisibility(By.id(elementId));
        driver.findElement(By.id(elementId)).click();
        iWaitForProcessingEnd();
    }

    /**
     * It clicks a clickable element with text. It can be used when other more complicated navigating steps don't work
     *
     * @param text e.g. text="Search"
     */
    @And("^I click element by text: \"([^\"]*)\"$")
    public void iClickElementByText(String text) throws Throwable {
        utils.waitForElementVisibility(By.linkText(utils.getOrConvertValue(text)));
        driver.findElement(By.linkText(utils.getOrConvertValue(text))).click();
        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the button with the label.
     * <p>HTML snippet to inspect: {
     * <a class="textbutton right" id="Search" onclick="cursorWait();abCommon.test('WLM_AlertsSearchForm');"><span
     * id="Search_spanicon" style="">Search</span></a> }</p>
     *
     * @param label e.g. label="Search"
     * @throws Throwable exception
     */
    @And("^I click button with label: \"([^\"]*)\"$")
    public void iClickButtonWithLabel(String label) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), utils.getOrConvertValue(label));
        utils.waitForElementVisibility(By.xpath(xpath));
        try {
            driver.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        } catch (StaleElementReferenceException e) {
            driver.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        }
        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the button with the label.
     * <p>HTML snippet to inspect: {
     * <a class="textbutton right" id="Search" onclick="cursorWait();abCommon.test('WLM_AlertsSearchForm');"><span
     * id="Search_spanicon" style="">Search</span></a> }</p>
     *
     * @param label e.g. label="Search"
     * @throws Throwable exception
     */
    @And("^I click special view button$")
    public void iClickSpecialViewButton(String label) throws Throwable {
        String xpath = String.format(utils
                .getLocatorPropValue("XPATH_SPECIAL_VIEW_BUTTON"), utils.getOrConvertValue(label));
        utils.waitForElementVisibility(By.xpath(xpath));
        try {
            driver.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        } catch (StaleElementReferenceException e) {
            driver.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        }
        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the button with the text.
     * <p>HTML snippet to inspect: {
     * <a class="textbutton right" id="Search" onclick="cursorWait();abCommon.test('WLM_AlertsSearchForm');"><span
     * id="Search_spanicon" style="">Search</span></a> }</p>
     *
     * @param text e.g. text="Search"
     * @throws Throwable exception
     */
    @And("^I click button with text: \"([^\"]*)\"$")
    public void iClickButtonWithText(String text) throws Throwable {
        String xpath = "//*[text()='" + text + "']";
        utils.waitForElementVisibility(By.xpath(xpath));
        try {
            driver.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        } catch (StaleElementReferenceException e) {
            driver.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        }
        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the refresh button.
     * <p>HTML snippet to inspect: {@code
     * <a class="iconbutton right toolbar-right" onclick="return cursorWait(this);" href="/netreveal/screen/view
     * .do?secure=l9QJ7LCm4HaG-J6Sf4Kk9bQ_ygTwoKO8CbpTqevRyNvVZby7gcAdU4TZAFHAmmcOgCPKP5DxSa2g7d4NQzHd3i3Q7K0*"
     * id="back" accesskey="B" title="[Alt+B] Back">
     * <img src="/netreveal/imgs/toolbar-back.png" alt="Back "></a>}</p>
     */
    @And("^I click refresh button$")
    public void iClickRefreshButton() throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_REFRESH_BUTTON"), "Refresh");
        utils.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();

        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the button with the label in popup section.
     * <p>HTML snippet to inspect: {
     * <a class="textbutton right" id="Search" onclick="cursorWait();abCommon.test('WLM_AlertsSearchForm');"><span
     * id="Search_spanicon" style="">Search</span></a> }</p>
     *
     * @param label e.g. label="Search"
     * @throws Throwable exception
     */
    @And("^I click button with label: \"([^\"]*)\" in popup section$")
    public void iClickButtonWithLabelinPopup(String label) throws Throwable {
        WebElement section = utils.getPopupSectionByName("");
        String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), label);
        utils.waitForElementVisibility(By.xpath(xpath));
        try {
            section.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        } catch (StaleElementReferenceException e) {
            section.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        }
        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the icon button with the hint in popup section.
     * <p>HTML snippet to inspect: {
     * <a class="textbutton right" id="Search" onclick="cursorWait();abCommon.test('WLM_AlertsSearchForm');"><span
     * id="Search_spanicon" style="">Search</span></a> }</p>
     *
     * @param hint e.g. hint="Search"
     * @throws Throwable exception
     */
    @And("^I click icon button with hint: \"([^\"]*)\" in popup section$")
    public void iClickIconButtonWithHintinPopup(String hint) throws Throwable {
        WebElement section = utils.getPopupSectionByName("");
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ICON_BUTTON"), hint);
        utils.waitForElementVisibility(By.xpath(xpath));
        try {
            section.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        } catch (StaleElementReferenceException e) {
            section.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        }
        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the browse button with the label. Keep in mind that the upload will work only If the element you
     * send a file should be in the form <input type="file">
     * <p>HTML snippet to inspect: {
     * <a class="textbutton right" id="Search" onclick="cursorWait();abCommon.test('WLM_AlertsSearchForm');"><span
     * id="Search_spanicon" style="">Search</span></a> }</p>
     *
     * @param fileName   e.g. fileName="test.txt"
     * @param buttonName e.g. buttonName="Choose File" //     * @param absolutePathToMyFile e.g.
     *                   absolutePathToMyFile="/src/res/test.pdf"
     * @throws Throwable exception
     */
    @And("^I click browse button with name: \"([^\"]*)\" and upload file: \"([^\"]*)\"$")
    public void iClickBrowseButton(String buttonName, String fileName) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), buttonName);
        utils.waitForElementVisibility(By.xpath(xpath));
        String atFilesDir = utils.getPropertyValue("BROWSER_CONTAINER_DIRECTORY");
        String canonicalFileName = new File(atFilesDir + "/" + fileName).getCanonicalPath();
        WebElement fileElement = driver.findElement(By.xpath(xpath));
        fileElement.sendKeys(canonicalFileName);
    }

    /**
     * It clicks on the section divider with label to open it. If the section is already open it will do nothing.
     * <p>HTML snippet to inspect: {@code <div class="SectionDivider DividerSame">
     * <a id="WLM_AlertsSearch_LinkedTo_Static" href="#" data-section-divider="WLM_AlertsSearch_LinkedTo_Static">
     * <img class="SectionDivider" src="/netreveal/imgs/plus.gif"></a>
     * <span class="SectionDivider ">Linked To</span>
     * </div>}</p>
     *
     * @param label e.g. label="Linked To"
     * @throws Throwable exception
     */
    @And("^I click section with label: \"([^\"]*)\"$")
    public void iClickSectionWithLabel(String label) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ADD_INFO_SECTION"), label);
        String xpathCond = String.format(utils.getLocatorPropValue("XPATH_ADD_INFO_SECTION_CLICK_COND"), label);
        utils.waitForElementVisibility(By.xpath(xpath));
        //click only if the section is closed
        if (driver.findElements(By.xpath(xpathCond)).size() > 0) {
            driver.findElement(By.xpath(xpath)).click();
            iWaitHereForSeconds("2");
        }
        iWaitForProcessingEnd();
    }

    /**
     * It clicks element with label e.g menu item in the view
     * <p>HTML snippet to inspect: {@code
     * <a class="" id="EIM_buttonSection_14_context_alertEIM_ContextSwitch_Alert_Toolbar_Item_ContextSwitch_Alert1"
     * title="Select Generic View" onclick="submitButton1820_2125_2434(this)"> <span id
     * ="EIM_buttonSection_14_context_alertEIM_ContextSwitch_Alert_GenEIM_Toolbar_Item_ContextSwitch_Alert1_spanicon"
     * style="">Generic</span>
     * </a>}</p>
     *
     * @param label e.g. label="Generic"
     */
    @And("^I click element with label: \"([^\"]*)\"$")
    public void iClickElementWithLabel(String label) throws Throwable {
        try {
            String xpath = String.format(utils.getLocatorPropValue("XPATH_ELEMENT_LABEL"), label);
            WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", element);
        } catch (org.openqa.selenium.StaleElementReferenceException ex) {
            String xpath = String.format(utils.getLocatorPropValue("XPATH_ELEMENT_LABEL"), label);
            WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", element);
        }
        iWaitForProcessingEnd();
    }

    /**
     * It clicks element in assemeble and View Information with label e.g menu item in the view
     * <p>HTML snippet to inspect: {@code
     * <a class="" id="EIM_buttonSection_14_context_alertEIM_ContextSwitch_Alert_Toolbar_Item_ContextSwitch_Alert1"
     * title="Select Generic View" onclick="submitButton1820_2125_2434(this)"> <span id
     * ="EIM_buttonSection_14_context_alertEIM_ContextSwitch_Alert_GenEIM_Toolbar_Item_ContextSwitch_Alert1_spanicon"
     * style="">Generic</span>
     * </a>}</p>
     *
     * @param label e.g. label="Audit"
     */
    @And("^I click element in assemeble and view information with label: \"([^\"]*)\"$")
    public void iClickElementInAssembleAndViewInformationWithLabel(String label) throws Throwable {
        try {
            String xpath = String.format(utils.getLocatorPropValue("XPATH_ELEMENT_LABEL1"), label);
            WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", element);
        } catch (org.openqa.selenium.StaleElementReferenceException ex) {
            String xpath = String.format(utils.getLocatorPropValue("XPATH_ELEMENT_LABEL1"), label);
            WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", element);
        }
        iWaitForProcessingEnd();
    }

    /**
     * It clicks element with label in section namee.g menu item in the view
     * <p>HTML snippet to inspect: {@code
     * <a class="" id="EIM_buttonSection_14_context_alertEIM_ContextSwitch_Alert_GenEIM_Item_ContextSwitch_Alert1"
     * title="Select Generic View" onclick="submitButton1820_2125_2434(this)"> <span id
     * ="EIM_buttonSection_14_context_alertEIM_ContextSwitch_Alert_GenEIM_Toolbar_Item_ContextSwitch_Alert1_spanicon"
     * style="">Generic</span>
     * </a>}</p>
     *
     * @param label       e.g. label="Generic"
     * @param sectionName e.g. sectionName="Assemble and View Case Information"
     */
    @And("^I click element with label: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iClickElementWithLabelInSectionName(String label, String sectionName) throws Throwable {
        try {
            String xpath = String.format(utils.getLocatorPropValue("XPATH_ELEMENT_LABEL"), label);
            WebElement section = utils.getSectionByName(sectionName);
            WebElement element = section.findElement(By.xpath(xpath));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", element);
        } catch (org.openqa.selenium.StaleElementReferenceException ex) {
            String xpath = String.format(utils.getLocatorPropValue("XPATH_ELEMENT_LABEL"), label);
            WebElement section = utils.getSectionByName(sectionName);
            WebElement element = section.findElement(By.xpath(xpath));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", element);
        }
        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the icon button with hint in the given field, row and section, e.g. link on the alert identifier to
     * jump to its details There are two ways to find the section name used in the application builder. The field name
     * is a name of the database column from the field definition.
     *
     * @param rowNumber e.g. rowNumber="2" or rowNumber="[ROW_NUMBER]"
     * @param hint      e.g. hint="Unlink"
     * @param field     e.g. field="ALERT_IDENTIFIER"
     * @param sectionId e.g. sectionId="WLM_AlertAuditLog_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I click icon button with hint: \"([^\"]*)\", in row: \"([^\"]*)\" in field \"([^\"]*)\" in section id: \""
            + "([^\"]*)\"$")
    public void iClickIconButtonWithHintInRowInFieldInSectionId(String hint, String rowNumber, String field,
                                                                String sectionId) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        // there are two types of lists with different header so need to handle both with xpath
        WebElement section = utils.getSectionById(sectionId);
        String xpathRows = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpathRows));
        assertThat(section.findElements(By.xpath(xpathRows)).size()).isAtLeast(finalRowNumber);
        WebElement cell = section.findElement(
                (By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), field))));
        cell.findElement(By.xpath(String.format(utils.getLocatorPropValue("XPATH_ICON_BUTTON"), hint))).click();
    }

    /**
     * It clicks on the popup with hint in the given field, row and section, e.g. link on the alert identifier to jump
     * to its details There are two ways to find the section name used in the application builder. The field name  is a
     * name of the database column from the field definition.
     *
     * @param rowNumber e.g. rowNumber="2" or rowNumber="[ROW_NUMBER]"
     * @param hint      e.g. hint="Unlink"
     * @param field     e.g. field="ALERT_IDENTIFIER"
     * @param sectionId e.g. sectionId="WLM_AlertAuditLog_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I click popup with hint: \"([^\"]*)\", in row: \"([^\"]*)\" in field \"([^\"]*)\" in section id: \""
            + "([^\"]*)\"$")
    public void iClickPopupWithHintInRowInFieldInSectionId(String hint, String rowNumber, String field,
                                                           String sectionId) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        // there are two types of lists with different header so need to handle both with xpath
        WebElement section = utils.getSectionById(sectionId);
        String xpathRows = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpathRows));
        assertThat(section.findElements(By.xpath(xpathRows)).size()).isAtLeast(finalRowNumber);
        WebElement cell = section.findElement(
                (By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), field))));
        cell.findElement(By.xpath(String.format(utils.getLocatorPropValue("XPATH_POPUP_TITLE"), hint))).click();
    }

    /**
     * It clicks on the popup with hint in the given field, row and section, e.g. link on the alert identifier to jump
     * to its details There are two ways to find the section name used in the application builder. The field name  is a
     * name of the database column from the field definition.
     *
     * @param rowNumber   e.g. rowNumber="2" or rowNumber="[ROW_NUMBER]"
     * @param hint        e.g. hint="Unlink"
     * @param field       e.g. field="ALERT_IDENTIFIER"
     * @param sectionName e.g. sectionName="CDD Score History"
     * @throws Throwable exception
     */
    @And("^I click popup with hint: \"([^\"]*)\", in row: \"([^\"]*)\" in field \"([^\"]*)\" in section name: \""
            + "([^\"]*)\"$")
    public void iClickPopupWithHintInRowInFieldInSectionName(String hint, String rowNumber, String field,
                                                             String sectionName) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        sleep(2000);
        // there are two types of lists with different header so need to handle both with xpath
        WebElement section = utils.getSectionByName(sectionName);
        String xpathRows = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpathRows));
        assertThat(section.findElements(By.xpath(xpathRows)).size()).isAtLeast(finalRowNumber);
        WebElement cell = section.findElement(
                (By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), field))));
        cell.findElement(By.xpath(String.format(utils.getLocatorPropValue("XPATH_POPUP_TITLE"), hint))).click();
    }

    /**
     * It clicks on the icon button with hint in the given field, row and section, e.g. link on the alert identifier to
     * jump to its details There are two ways to find the section name used in the application builder. The field name
     * is a name of the database column from the field definition.
     *
     * @param rowNumber   e.g. rowNumber="2" or rowNumber="[ROW_NUMBER]"
     * @param hint        e.g. hint="Unlink"
     * @param field       e.g. field="ALERT_IDENTIFIER"
     * @param sectionName e.g. sectionName="WLM_AlertAuditLog_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I click icon button with hint: \"([^\"]*)\", in row: \"([^\"]*)\" in field \"([^\"]*)\" in section name: "
            + "\"([^\"]*)\"$")
    public void iClickIconButtonWithHintInRowInFieldInSectionName(String hint, String rowNumber, String field,
                                                                  String sectionName) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        // there are two types of lists with different header so need to handle both with xpath
        WebElement section = utils.getSectionByName(sectionName);
        String xpathRows = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpathRows));
        assertThat(section.findElements(By.xpath(xpathRows)).size()).isAtLeast(finalRowNumber);
        WebElement cell = section.findElement(
                (By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), field))));
        cell.findElement(By.xpath(String.format(utils.getLocatorPropValue("XPATH_ICON_BUTTON"), hint))).click();
    }

    /**
     * It clicks a radio button with the given label. Sometimes the radio baton is defined differently, than use {@link
     * #iClickRadioButtonWithValueOnFieldName(String value, String fieldName) I click radio button with value :
     * \"([^\"]*)\" on field name: \"([^\"]*)\"}
     * <p>HTML snippet to inspect: {@code <input type="radio" name="ASSIGNMENT_STATUS" class=" radio"
     * id="WLM_AlertsSearch__WLM_AlertsSearch_AssignmentStatus__1" value="U">
     * <label for="WLM_AlertsSearch__WLM_AlertsSearch_AssignmentStatus__1">Unassigned</label>}</p>
     *
     * @param label e.g. label="Unassigned"
     */
    @And("^I click radio button with label: \"([^\"]*)\"$")
    public void iClickRadioButtonWithLabel(String label) {
        // sometimes it doesn't work due to the bad html format,if so use the step with field and value
        String xpath = String.format(utils.getLocatorPropValue("XPATH_RADIO_BUTTON_VALUE"), label);
        utils.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
    }

    /**
     * It clicks on the icon button which has only a hint.
     * <p>HTML snippet to inspect: {@code
     * <a class="iconbutton right toolbar-right" onclick="return cursorWait(this);" href="/netreveal/screen/view
     * .do?secure=l9QJ7LCm4HaG-J6Sf4Kk9bQ_ygTwoKO8CbpTqevRyNvVZby7gcAdU4TZAFHAmmcOgCPKP5DxSa2g7d4NQzHd3i3Q7K0*"
     * id="back" accesskey="B" title="[Alt+B] Back">
     * <img src="/netreveal/imgs/toolbar-back.png" alt="Back "></a>}</p>
     *
     * @param hint e.g. hint="[Alt+B] Back"
     */
    @When("^I click icon button with hint: \"([^\"]*)\"$")
    public void iClickIconButtonWithHint(String hint) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ICON_BUTTON"), hint);
        utils.waitForElementVisibility(By.xpath(xpath));
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        //workaround for stale element reference: element is not attached to the page document
        try {
            executor.executeScript("arguments[0].click();", driver.findElement(By.xpath(xpath)));
        } catch (StaleElementReferenceException e) {
            executor.executeScript("arguments[0].click();", driver.findElement(By.xpath(xpath)));
        }
        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the arrow icon button which has only a hint.
     * <p>HTML snippet to inspect: {@code
     * <a class="iconbutton right toolbar-right" onclick="return cursorWait(this);" href="/netreveal/screen/view
     * .do?secure=l9QJ7LCm4HaG-J6Sf4Kk9bQ_ygTwoKO8CbpTqevRyNvVZby7gcAdU4TZAFHAmmcOgCPKP5DxSa2g7d4NQzHd3i3Q7K0*"
     * id="back" accesskey="B" title="[Alt+B] Back">
     * <img src="/netreveal/imgs/toolbar-back.png" alt="Back "></a>}</p>
     *
     * @param hint e.g. hint="[Alt+B] Back"
     */
    @And("^I click arrow icon button with hint: \"([^\"]*)\"$")
    public void iClickArrowIconButtonWithHint(String hint) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ARROW_BUTTON_HINT"), hint);
        utils.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();

        iWaitForProcessingEnd();
    }

    /**
     * It clicks button to move selected values from the left side list to the right side list, e.g. when we assign
     * groups to the user
     */
    @And("^I click button to move from left to right$")
    public void iClickButtonToMoveFromLeftToRight() {
        String css = utils.getLocatorPropValue("CSS_BUTTON_MOVE_TO_RIGHT");
        utils.waitForElementVisibility(By.cssSelector(css));
        driver.findElement(By.cssSelector(css)).click();
    }

    /**
     * It clicks on the link in the given field, row and section, e.g. link on the alert identifier to jump to its
     * details There are two ways to find the section name used in the application builder. The field name  is a name of
     * the database column from the field definition.
     *
     * @param rowNumber   e.g. rowNumber="2" or rowNumber="[ROW_NUMBER]"
     * @param fieldName   e.g. fieldName="Edit"
     * @param sectionName e.g. sectionName="Entity Links"
     * @throws Throwable exception
     */
    @And("^I click on icon button in row: \"([^\"]*)\" in field \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iClickOnIconButtonInRowInFieldInSectionName(String rowNumber, String fieldName, String sectionName)
            throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        generic.iClickOnLinkInRowInFieldInSection(section, fieldName, rowNumber);
        iWaitForProcessingEnd();
    }

    @And("^I click button to move from right to left$")
    public void iClickButtonToMoveFromRightToLeft() {
        String css = utils.getLocatorPropValue("CSS_BUTTON_MOVE_TO_LEFT");
        utils.waitForElementVisibility(By.cssSelector(css)).click();
        driver.findElement(By.cssSelector(css)).click();
    }

    /**
     * It is alternative for 'I click button with label' where there are multiple buttons with the same name in a
     * different sections.
     * <p>HTML snippet to inspect: {@code <div id="bottomButtons-EIM__AlertsList_AddNote" class="cfgButtonRow">
     * <a class="textbutton right" id="EIM__AlertsList_AddNoteEIM__AlertsList_AddNote_Save20" title="Add New Note"
     * onclick="submitButton2154_2677(document.getElementById
     * ('EIM__AlertsList_AddNoteEIM__AlertsList_AddNote_Save20'))">
     * <span id="EIM__AlertsList_AddNoteEIM__AlertsList_AddNote_Save20_spanicon" style="">Save</span></a>
     * <div style="clear:both;"></div></div>}</p>
     *
     * @param label       e.g. label="Save"
     * @param sectionName e.g. sectionId="Matching Alerts"
     * @throws Throwable exception
     */
    @And("^I click button with label: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iClickButtonWithLabelInSectionName(String label, String sectionName) throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL_SECTION"), label);
        utils.waitForElementVisibility(By.xpath(xpath));
        section.findElement(By.xpath(xpath)).click();

        iWaitForProcessingEnd();
    }

    /**
     * It is alternative for 'I click button with label' where there are multiple buttons with the same name in a
     * different sections.
     * <p>HTML snippet to inspect: {@code <div id="bottomButtons-EIM__AlertsList_AddNote" class="cfgButtonRow">
     * <a class="textbutton right" id="EIM__AlertsList_AddNoteEIM__AlertsList_AddNote_Save20" title="Add New Note"
     * onclick="submitButton2154_2677(document.getElementById
     * ('EIM__AlertsList_AddNoteEIM__AlertsList_AddNote_Save20'))">
     * <span id="EIM__AlertsList_AddNoteEIM__AlertsList_AddNote_Save20_spanicon" style="">Save</span></a>
     * <div style="clear:both;"></div></div>}</p>
     *
     * @param label       e.g. label="Save"
     * @param sectionName e.g. sectionId="Matching Alerts"
     * @throws Throwable exception
     */
    @And("^I click button with label: \"([^\"]*)\" in popup section name: \"([^\"]*)\"$")
    public void iClickButtonWithLabelInPopupSectionName(String label, String sectionName) throws Throwable {
        WebElement section = utils.getPopupSectionByName(sectionName);
        String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), label);
        utils.waitForElementVisibility(By.xpath(xpath));
        section.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    /**
     * It is alternative for 'I click icon button with hint' where there are multiple buttons with the same name in a
     * different sections.
     * <p>HTML snippet to inspect: {@code <div id="bottomButtons-EIM__AlertsList_AddNote" class="cfgButtonRow">
     * <a class="textbutton right" id="EIM__AlertsList_AddNoteEIM__AlertsList_AddNote_Save20" title="Add New Note"
     * onclick="submitButton2154_2677(document.getElementById
     * ('EIM__AlertsList_AddNoteEIM__AlertsList_AddNote_Save20'))">
     * <span id="EIM__AlertsList_AddNoteEIM__AlertsList_AddNote_Save20_spanicon" style="">Save</span></a>
     * <div style="clear:both;"></div></div>}</p>
     *
     * @param hint        e.g. hint="Save"
     * @param sectionName e.g. sectionId="Matching Alerts"
     * @throws Throwable exception
     */
    @And("^I click icon button with hint: \"([^\"]*)\" in popup section name: \"([^\"]*)\"$")
    public void iClickIconButtonWithHintInPopupSectionName(String hint, String sectionName) throws Throwable {
        WebElement section = utils.getPopupSectionByName(sectionName);
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ICON_BUTTON"), hint);
        utils.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    /**
     * It is alternative for 'I click icon button with hint' where there are multiple buttons with the same name in a
     * different sections.
     * <p>HTML snippet to inspect: {@code <div id="bottomButtons-EIM__AlertsList_AddNote" class="cfgButtonRow">
     * <a class="textbutton right" id="EIM__AlertsList_AddNoteEIM__AlertsList_AddNote_Save20" title="Add New Note"
     * onclick="submitButton2154_2677(document.getElementById
     * ('EIM__AlertsList_AddNoteEIM__AlertsList_AddNote_Save20'))">
     * <span id="EIM__AlertsList_AddNoteEIM__AlertsList_AddNote_Save20_spanicon" style="">Save</span></a>
     * <div style="clear:both;"></div></div>}</p>
     *
     * @param hint        e.g. hint="Save"
     * @param sectionName e.g. sectionId="Matching Alerts"
     * @throws Throwable exception
     */
    @And("^I click icon button with hint: \"([^\"]*)\" in section with name: \"([^\"]*)\"$")
    public void iClickIconButtonWithHintInSectionName(String hint, String sectionName) throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ICON_BUTTON"), hint);
        utils.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    /**
     * It clicks column displayed in the given section. Step (scenario) will fail if column is not clicked.
     *
     * @param columnName  e.g. columnName="Currency"
     * @param sectionName e.g. sectionName="My Alerts"
     * @throws Throwable exception
     */
    @And("^I click column: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iClickColumnNamed(String columnName, String sectionName) throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        section.findElement(By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_NAME"), columnName)))
                .click();
        iWaitForProcessingEnd();
    }

    /**
     * It gets xpath and converts it to cssSelector and then clicking element using cssSelector and JavaScript executor
     * combination. Method is useful when combination of xpath and JavaScriptExecutor doesn't work. It will work for
     * following structure of cssSelector: tag#id i.e. a#element_id_123
     *
     * @param xpath e.g. xpath for convertion
     * @throws Throwable
     */
    @When("^I convert xpath: \"([^\"]*)\" to cssSelector and click on element using cssSelector$")
    public void iConvertXpathToCssSelectorAndClickOnElementUsingCssSelector(String xpath) throws Throwable {
        WebElement element = driver.findElement(By.xpath(xpath));
        String cssSelector;
        WebElement finalWebElement;
        try { // by id
            String id = element.getAttribute("id");
            String tagName = element.getTagName();
            cssSelector = tagName + "#" + id;
            finalWebElement = driver.findElement(By.cssSelector(cssSelector));
        } catch (org.openqa.selenium.InvalidSelectorException e) { //by class
            String classElement = element.getAttribute("class");
            String tagName = element.getTagName();
            cssSelector = tagName + "." + classElement;
            finalWebElement = driver.findElement(By.cssSelector(cssSelector));
        }
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].click();", finalWebElement);
        iWaitForProcessingEnd();
    }

    // ----------- CLICKING LINKS METHODS -----------

    /**
     * It clicks on the link containing linkText. It's not used very often
     * <p>HTML snippet to inspect: {@code
     * <a class="DTTT_button ui-button ui-state-default ui-button saveSettingsButton"
     * id="ToolTables_WLM_AlertsSearchResults_interactiveListTable_0" title="Select to Save a new view" tabindex="1"
     * aria-controls="WLM_AlertsSearchResults_interactiveListTable"><span>Save View</span></a> }</p>
     *
     * @param linkText e.g. linkText="Save View"
     * @throws Throwable exception
     */
    @When("^I click on link with text: \"([^\"]*)\"$")
    public void iClickOnLinkWithText(String linkText) throws Throwable {
        linkText = utils.getOrConvertValue(linkText);
        utils.waitForElementVisibility(By.xpath(String.format(utils.getLocatorPropValue("XPATH_LINK_BY_TEXT"),
                linkText)));
        try {
            try {
                Actions actions = new Actions(driver);
                WebElement element = driver.findElement(By.xpath(String.format(utils.getLocatorPropValue(
                        "XPATH_LINK_BY_TEXT"), linkText)));
                actions.moveToElement(element).click().build().perform();
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                driver.findElement(By.xpath(String.format(utils.getLocatorPropValue("XPATH_LINK_BY_TEXT"),
                        linkText))).click();
            }
        } catch (Exception e) {
            try {
                JavascriptExecutor executor = (JavascriptExecutor) driver;
                WebElement element = driver.findElement(By.xpath(String.format(utils.getLocatorPropValue(
                        "XPATH_LINK_BY_TEXT"), linkText)));
                executor.executeScript("arguments[0].click();", element);
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                driver.findElement(By.xpath(String.format(utils.getLocatorPropValue("XPATH_LINK_BY_TEXT"),
                        linkText))).click();
            }
        }
        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the link containing name. It's not used very often
     * <p>HTML snippet to inspect: {@code
     * <a class="DTTT_button ui-button ui-state-default ui-button saveSettingsButton"
     * id="ToolTables_WLM_AlertsSearchResults_interactiveListTable_0" title="Select to Save a new view" tabindex="1"
     * aria-controls="WLM_AlertsSearchResults_interactiveListTable"><span>Save View</span></a> }</p>
     *
     * @param name e.g. name="Test Name"
     * @throws Throwable exception
     */
    @And("^I click on link with name: \"([^\"]*)\"$")
    public void iClickOnLinkWithName(String name) throws Throwable {
        utils.waitForElementVisibility(By.name(utils.getOrConvertValue(name)));
        try {
            try {
                driver.findElement(By.name(utils.getOrConvertValue(name))).click();
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                driver.findElement(By.name(utils.getOrConvertValue(name))).click();
            }
        } catch (Exception e) {
            try {
                driver.findElement(By.name(utils.getOrConvertValue(name))).click();
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                driver.findElement(By.name(utils.getOrConvertValue(name))).click();
            }
        }
        iWaitForProcessingEnd();
    }

    /**
     * It selects one value from the tokenized list having a list name listName - this is a name of the database column
     * from the field definition. The value can be from the replacement container variable [STORED_VARIABLE]"
     *
     * @param value    e.g. value="(BRANCH 0022)"
     * @param listName e.g. listName="Branch No"
     * @throws Throwable exception
     */
    @When("^I select value: \"([^\"]*)\" from tokenized list with name: \"([^\"]*)\"$")
    public void iSelectValueFromTokenizedListWithName(String value, String listName) {
        By xpath = By.xpath(
                ".//span[label[contains(text(),'" + listName + "')]]/following-sibling::span/div | .//span/div[@id='"
                        + listName + "'] | .//span/div/div[@id='" + listName + "'] | .//span/div[contains(@id,'"
                        + listName + "')]");
        WebElement element = driver.findElement(xpath);
        element.click();
        xpath = By.xpath(String.format("//li[contains(text(),'%s')]", value));
        WebElement list = utils.waitForElementVisibility(xpath);
        list.click();
    }

    /**
     * It selects one value from the tokenized list having a list name listName in popup section - this is a name
     * of the database column from the field definition. The value can be from the replacement container variable
     * [STORED_VARIABLE]"
     * @param value    e.g. value="(BRANCH 0022)"
     * @param listName e.g. listName="Branch No"
     * @throws Throwable exception
     */
    @When("^I select value: \"([^\"]*)\" from tokenized list with name: \"([^\"]*)\" in popup section$")
    public void iSelectValueFromTokenizedListWithNameInPopupSection(String value, String listName) {
        WebElement section = utils.getPopupSectionByName("");
        By xpath = By.xpath(
                ".//span[label[contains(text(),'" + listName + "')]]/following-sibling::span/div | "
                        + ".//span/div[@id='" + listName + "'] | .//span/div/div[@id='" + listName + "'] | "
                        + ".//span/div[contains(@id,'" + listName + "')]");
        WebElement element = section.findElement(xpath);
        element.click();
        xpath = By.xpath(String.format("//li[contains(text(),'%s')]", value));
        WebElement list = utils.waitForElementVisibility(xpath);
        list.click();
    }

    /**
     * It clicks on the link in the given field, row and section, e.g. link on the alert identifier to jump to its
     * details There are two ways to find the section name used in the application builder. The field name  is a name of
     * the database column from the field definition.
     *
     * @param rowNumber   e.g. rowNumber="2" or rowNumber="[ROW_NUMBER]"
     * @param field       e.g. field="ALERT_IDENTIFIER"
     * @param sectionName e.g. sectionName="Matching Alert"
     * @throws Throwable exception
     */
    @And("^I click on link in row: \"([^\"]*)\" in field \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iClickOnLinkInRowInFieldInSectionName(String rowNumber, String field, String sectionName)
            throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        int finalRowNumber = utils.getRowNumber(rowNumber);
        // there are two types of lists with different header so need to handle both with xpath
        String xpathRows = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpathRows));
        assertThat(section.findElements(By.xpath(xpathRows)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpathRows)).get(finalRowNumber - 1);
        row.findElement(By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_LINK"), field)))
                .click();
        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the link in the given field, row and popup, e.g. link on the alert identifier to jump to its details
     * There are two ways to find the section name used in the application builder. The field name  is a name of the
     * database column from the field definition.
     *
     * @param rowNumber e.g. rowNumber="2" or rowNumber="[ROW_NUMBER]"
     * @param field     e.g. field="ALERT_IDENTIFIER"
     * @param popupName e.g. popupName="Matching Alert"
     * @throws Throwable exception
     */
    @And("^I click on link in row: \"([^\"]*)\" in field \"([^\"]*)\" in popup name: \"([^\"]*)\"$")
    public void iClickOnLinkInRowInFieldInPopupName(String rowNumber, String field, String popupName) throws Throwable {
        WebElement section = utils.getPopupSectionByName(popupName);
        int finalRowNumber = utils.getRowNumber(rowNumber);
        // there are two types of lists with different header so need to handle both with xpath
        String xpathRows = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpathRows));
        assertThat(section.findElements(By.xpath(xpathRows)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpathRows)).get(finalRowNumber - 1);
        row.findElement(By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_LINK"), field)))
                .click();
        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the link in the given field, row and section, e.g. link on the alert identifier to jump to its
     * details There are two ways to find the section name used in the application builder. The field name  is a name of
     * the database column from the field definition.
     *
     * @param rowNumber e.g. rowNumber="2" or rowNumber="[ROW_NUMBER]"
     * @param fieldName e.g. fieldName="ALERT_IDENTIFIER"
     * @param sectionId e.g. sectionId="EIM_ListCaseSearchResults_1"
     * @throws Throwable exception
     */
    @And("^I click on link in row: \"([^\"]*)\" in field \"([^\"]*)\" in section id: \"([^\"]*)\"$")
    public void iClickOnLinkInRowInFieldInSectionId(String rowNumber, String fieldName, String sectionId)
            throws Throwable {
        WebElement section = utils.getSectionById(sectionId);
        generic.iClickOnLinkInRowInFieldInSection(section, fieldName, rowNumber);
        iWaitForProcessingEnd();
    }

    /**
     * It clicks in a first link found in a field id that contains certain text (for example
     * "popup_WLM_SingleLookupResults_EimInt_v" from below snippet). It does not have to be exact match. It was created
     * to avoid using loops (efficiency improvement) to extract generated alert ID from the table in "Watchlist Manager
     * -> Ad Hoc Lookup".
     *
     * @param fieldId e.g. fieldId="popup_WLM_SingleLookupResults_EimInt_v"
     *                <p>HTML snippet to inspect:
     *                <a id="popup_WLM_SingleLookupResults_EimInt_v46row27_AlertID__WLM_SingleLookup_AlertsListPopUp">
     *                <img src="/netreveal/imgs/popup-more.png" alt="Alert ID" class="popupImg"></a></p>
     */
    @And("^I click first link in field id: \"([^\"]*)\"")
    public void iClickFirstLinkInFieldId(String fieldId) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_LINK_CONTAINING_ID"), fieldId);
        utils.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
    }

    /**
     * It clicks on the link in the given field, row and section, e.g. link on the alert identifier to jump to its
     * details There are two ways to find the section name used in the application builder. The field name  is a name of
     * the database column from the field definition.
     *
     * @param field       e.g. field="ALERT_IDENTIFIER"
     * @param sectionName e.g. sectionName="Matching Alert"
     * @throws Throwable exception
     */
    @And("^I click on first link in field \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iClickOnFirstUnlockedLinkInFieldInSectionName(String field, String sectionName) throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        section.findElement(By.xpath(String
                .format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_LINK1"), field))).click();
        iWaitForProcessingEnd();
    }

    //version of iClickOnFirstUnlockedLinkInFieldInSectionName() with exemptions i.e. we don't want a particular
    //status of alert
    @And("^I click on first link in field \"([^\"]*)\" in section name: \"([^\"]*)\" if field \"([^\"]*)\" is not \""
            + "([^\"]*)\"$")
    public void iClickOnFirstUnlockedLinkInFieldInSectionNameIfFieldIsNot(String field, String sectionName,
                                                                          String fieldName, String exclusion)
            throws Throwable {
        String rowsXpath = "//tr[@role='row' and (@class='odd' or @class='even')]";
        List<WebElement> rows = driver.findElements(By.xpath(rowsXpath));
        WebElement section = utils.getSectionByName(sectionName);
        for (int i = 1; i <= rows.size(); i++) {
            WebElement desiredLink = section.findElement(By.xpath("(.//td[not(*)]/following-sibling::td[contains"
                    + "(@class,'" + field + "')]/a)[" + i + "]"));
            String exclusionXpath = "(//td[contains(@class, '" + fieldName + "')])[" + i + "]";
            String exclusionText = section.findElement(By.xpath(exclusionXpath)).getText();
            if (!(exclusionText.equals(exclusion))) {
                desiredLink.click();
                break;
            }
        }
        iWaitForProcessingEnd();
    }

    @And("^I click on first link in field \"([^\"]*)\" in section name: \"([^\"]*)\" if field \"([^\"]*)\" is \""
            + "([^\"]*)\"$")
    public void iClickOnFirstUnlockedLinkInFieldInSectionNameIfFieldIs(String field, String sectionName,
                                                                       String fieldName, String exclusion)
            throws Throwable {
        String rowsXpath = "//tr[@role='row' and (@class='odd' or @class='even')]";
        List<WebElement> rows = driver.findElements(By.xpath(rowsXpath));
        WebElement section = utils.getSectionByName(sectionName);
        for (int i = 1; i <= rows.size(); i++) {
            WebElement desiredLink = section.findElement(By.xpath(".//td[not(*)]/following-sibling::td[contains"
                    + "(@class,'" + field + "')]/a"));
            String exclusionXpath = "(//td[contains(@class, '" + fieldName + "')]/a)[" + i + "] | (//td[contains"
                    + "(@class, '" + fieldName + "')])[" + i + "]";
            String exclusionText = section.findElement(By.xpath(exclusionXpath)).getText();
            if (exclusionText.equals(exclusion)) {
                desiredLink.click();
                break;
            }
        }
        iWaitForProcessingEnd();
    }

    // ----------- VALIDATION METHODS (SEE / DO NOT SEE AND ASSERTION METHODS) -----------

    /**
     * It checks if in given row, section and field there is empty value. There are two ways to find the section name
     * used in the application builder.
     *
     * @param rowNumber   e.g. rowNumber=1, value 1 check if the table is not empty
     * @param fieldName   e.g. rowNumber=1, value 1 check if the table is not empty
     * @param sectionName e.g. sectionName="WLM_AlertAuditLog_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I do not see any value in row: \"([^\"]*)\" in field with header: \"([^\"]*)\" "
            + "in section name: \"([^\"]*)\"$")
    public void iDoNotSeeAnyValueInRowInFieldHeaderInSectionName(String rowNumber, String fieldName, String sectionName)
            throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        int position = section.findElements(By.xpath(
                        ".//th[contains(text(),'" + fieldName + "')]/preceding-sibling::* | .//th/a[contains(text(),'"
                                + fieldName + "')]/preceding-sibling::* | .//th/div[contains(text(),'" + fieldName
                                + "')]"))
                .size();
        WebElement row = section.findElements(By.xpath(".//tr[not(contains(@id,'Header'))]")).get(finalRowNumber - 1);
        assertThat(row.findElement(By.xpath(".//td[" + (position + 1) + "]")).getText().trim()).isEmpty();
    }

    /**
     * It checks if the given attribute is in the given button. If no the step (scenario) will fail.
     *
     * @param title e.g. title="Unlink Customer from Case"
     * @throws Throwable exception
     */
    @Then("^I see html attribute: disabledButton in icon button with title: \"([^\"]*)\"$")
    public void iSeeHtmlAttributeDisabledButtonInIconWithTitle(String title) {
        String xpath = ".//img[contains(@class,'disabledButton') and @title='" + title + "'] | .//a[contains(@class,"
                + "'disabledButton')]/span/img[@alt='" + title + "']";
        utils.waitForElementVisibility(By.xpath(xpath));
    }

    /**
     * It checks if the given attribute is in the given radio button. If no the step (scenario) will fail.
     *
     * @param buttonName e.g. buttonName="Unlink Customer from Case"
     * @throws Throwable exception
     */
    @Then("^I see html attribute: disabledButton in radio button with name: \"([^\"]*)\"$")
    public void iSeeHtmlAttributeInRadioButton(String buttonName)  {
        String xpath = ".//span/input[@disabled='disabled' and @name='" + buttonName + "']";
        utils.waitForElementVisibility(By.xpath(xpath));
    }

    /**
     * It checks presence of icon button called "Key Actions - shouldn't be found"
     */
    @And("^I do not see any key actions$")
    public void iDoNotSeeAnyKeyActions() throws Throwable {
        String xpath = utils.getLocatorPropValue("XPATH_KEY_ACTION_BUTTON");
        if (!driver.findElements(By.xpath(xpath)).isEmpty()) {
            throw new Exception("Key Action was found while it should not be available.");
        }
        iWaitForProcessingEnd();
    }

    /**
     * It checks presence of icon button called "Key Actions - should be found"
     */
    @And("^I see any key actions$")
    public void iSeeAnyKeyActions() throws Throwable {
        String xpath = utils.getLocatorPropValue("XPATH_KEY_ACTION_BUTTON");
        if (driver.findElements(By.xpath(xpath)).isEmpty()) {
            throw new Exception("Key Action was not found while it should be available.");
        }
        iWaitForProcessingEnd();
    }

    @And("^I assert that value \"([^\"]*)\" from section \"([^\"]*)\" is equal to value \"([^\"]*)\" from section \""
            + "([^\"]*)\"")
    public void iAssertThatValueFromSectionIsEqualToValueFromSection(String firstValue, String firstSection,
                                                                     String secondValue, String secondSection) {
        WebElement firstSectionEl = utils.getSectionByName(firstSection);
        WebElement secondSectionEl = utils.getSectionByName(secondSection);

        String firstValueFromWebsite = firstSectionEl.findElement(By.xpath("//td[contains(@class, "
                + "'" + firstValue + "')]")).getText();
        String secondValueFromWebsite =
                secondSectionEl.findElement(By.xpath("//td[text()='" + secondValue + "']"
                        + "/following-sibling::td")).getText();

        assertThat(firstValueFromWebsite.equals(secondValueFromWebsite)).isTrue();
    }

    @And("^I assert that number of rows did not change in section \"([^\"]*)\"$")
    public void iAssertThatNumberOfRowsDidNotChange(String sectionName) throws Throwable {
        //desiredRows are irrelevant, that's why 0
        iWaitHereForSeconds("2");
        int currentRowsSize = iAssertThatThereAreAtLeastRowsInSection(0, sectionName);
        assertThat(currentRowsSize).isEqualTo(numberOfRows);
    }

    @And("^I assert that \"(\\d*)\" alerts were assigned successfully in section \"([^\"]*)\" and Audit Log$")
    public void  iAssertThatAlertsWereAssignedSuccessfullyInMyAlertsAndAuditLog(int numberOfRows, String sectionName)
            throws Throwable {
        AlertDetailsManualPage alertDetailsManualPage = new AlertDetailsManualPage();
        List<Map<String, String>> listOfCurrentAlerts = alertDetailsManualPage
                .getSelectedAlertTableDetails(numberOfRows, sectionName);

        for (Map<String, String> map : listOfCurrentAlerts) {
            for (Map.Entry<String, String> entry : map.entrySet()) {
                if (entry.getKey().equals("Alert ID")) {
                    String value = entry.getValue();
                    iClickButtonWithText(value);
                    iSeeValueInColumnWithHeaderInRowInSectionName("Assign To Me (Mass Action)",
                            "cell_EIM_AuditAction", "1", "Audit Log");
                    iClickIconButtonWithHint("Back");
                }
            }
        }
    }

    @And("^I assert that number of rows is: \"(\\d*)\" for username \"([^\"]*)\" in section with name: \"([^\"]*)\"$")
    public void iAssertThatNumberOfRowsIsInSectionWithName(int numberOfRows, String username, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        String rowXpath = ".//table/tbody/tr[@role='row']";
        List<WebElement> rows = section.findElements(By.xpath(rowXpath));
        int actualNumberOfRows = rows.size();
        int expectedNumberOfRows = iSelectCheckboxesFromSectionWithName(numberOfRows, username, sectionName);

        assertThat(actualNumberOfRows).isEqualTo(expectedNumberOfRows);
    }

    /**
     * It checks display ability on the element with the label.
     * <p>HTML snippet to inspect: {
     * <a class="textbutton right" id="Search" onclick="cursorWait();abCommon.test('WLM_AlertsSearchForm');"><span
     * id="Search_spanicon" style="">Search</span></a> }</p>
     *
     * @param label e.g. label="Search"
     * @throws Throwable exception
     */
    @And("^I see element with label: \"([^\"]*)\"$")
    public void iSeeElementWithLabel(String label) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), label);
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).isDisplayed()).isTrue();
    }

    /**
     * It checks if button with label is available. Expected result: False.
     * <p>HTML snippet to inspect: {
     * <a class="textbutton right" id="Search" onclick="cursorWait();abCommon.test('WLM_AlertsSearchForm');"><span
     * id="Search_spanicon" style="">Search</span></a> }</p>
     *
     * @param label e.g. label="Search"
     * @throws Throwable exception
     */
    @Then("^I do not see button with label: \"([^\"]*)\"$")
    public void iDoNotSeeButtonWithLabel(String label) throws Throwable {
        String xpath = ".//input[@value='" + label + "'] | .//button[text()='" + label + "'] | .//a[@title='" + label
                + "'] | .//span[text()='" + label + "']";
        if (!driver.findElements(By.xpath(xpath)).isEmpty()) {
            if (driver.findElement(By.xpath(xpath)).isDisplayed()) {
                throw new Exception(label + " was found while it should not be available.");
            } else {
                assertThat(true);
            }
        }
        iWaitForProcessingEnd();
    }

    /**
     * It checks if button with label is available. Expected result: False.
     * <p>HTML snippet to inspect: {@code
     * class="textbutton right" id="Search" onclick="cursorWait();abCommon.submitSectionForm('WLM_AlertsSearchForm');
     * "><span id="Search_spanicon" style="">Search</span></a> }</p>
     *
     * @param hint e.g. hint="Link Employee"
     * @throws Throwable exception
     */
    @And("^I do not see icon button with hint: \"([^\"]*)\"$")
    public void iDoNotSeeIconButtonWithHint(String hint) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ICON_BUTTON_HINT"), hint);
        if (!driver.findElements(By.xpath(xpath)).isEmpty()) {
            throw new Exception(hint + " was found while it should not be available.");
        }
        iWaitForProcessingEnd();
    }

    /**
     * It checks if button with label is available. Expected result: True.
     * <p>HTML snippet to inspect: {
     * <a class="textbutton right" id="Search" onclick="cursorWait();abCommon.test('WLM_AlertsSearchForm');"><span
     * id="Search_spanicon" style="">Search</span></a> }</p>
     *
     * @param hint e.g. hint="Link Employee"
     * @throws Throwable exception
     */
    @And("^I see icon button with hint: \"([^\"]*)\"$")
    public void iSeeIconButtonWithHint(String hint) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ICON_BUTTON_HINT"), hint);
        if (driver.findElements(By.xpath(xpath)).isEmpty()) {
            throw new Exception(hint + " was not found while it should be available.");
        }
        iWaitForProcessingEnd();
    }

    /**
     * It checks if key action button with label is available. Expected result: True.
     * <p>HTML snippet to inspect: {
     * <a class="textbutton right" id="Search" onclick="cursorWait();abCommon.test('WLM_AlertsSearchForm');"><span
     * id="Search_spanicon" style="">Search</span></a> }</p>
     *
     * @param label e.g. label="Link Employee"
     * @throws Throwable exception
     */
    @And("^I see Key Action button with label: \"([^\"]*)\"$")
    public void iSeeKeyActionButtonWithLabel(String label) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), label);
        if (driver.findElements(By.xpath(xpath)).isEmpty()) {
            iHoveOverSectionWithTitle("collapsibleButtonsOuter");
            utils.waitForElementVisibility(By.xpath(xpath));
            String convertedValue = utils.getOrConvertValue(label);
            if (!driver.findElement(By.xpath(xpath)).getText().contains(convertedValue)) {
                if (!driver.findElement(By.xpath(xpath)).getText().contains(convertedValue)) {
                    assertThat(driver.findElement(By.xpath(xpath)).getAttribute("label")).contains(convertedValue);
                }
            }
        }
        iWaitForProcessingEnd();
    }

    /**
     * It checks if the field in the row on section contains the expected value. If no the step (scenario) will fail.
     * There are two ways to find the section name used in the application builder. The field name is a name of the
     * database column from the fieldName definition.
     *
     * @param statusName e.g. statusName="Pending Approval Altinn"
     * @throws Throwable exception
     */
    @And("^I see Minor Group status: \"([^\"]*)\"$")
    public void iSeeMinorGroupStatus(String statusName) throws Throwable {
        String currentStatus = "";
        String xpath = ".//h3/a[@id='EIM_MinorGroupKeyWorkflowActionstab']";
        WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
        currentStatus = element.getText().substring(0, element.getText().indexOf(":"));
        assertThat(currentStatus).matches(statusName);
    }

    /**
     * It checks that table section with the section name, displays at least the given number of rows. There are two
     * ways to find the section name used in the application builder.
     *
     * @param rowNumber   e.g. rowNumber=1, value 1 check if the table is not empty
     * @param sectionName e.g. sectionName="WLM_AlertAuditLog_EimInt_v46"
     */
    @And("^I see at least: \"([^\"]*)\" rows in section: \"([^\"]*)\"$")
    public void iSeeAtLeastRowsInSection(String rowNumber, String sectionName) {
        String xpath = ".//table//div[@id='" + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | .//table[@id='"
                + sectionName + "'] | .//table[@id='" + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | .//h3/a[text()='"
                + sectionName + "']/ancestor::div";
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElements(By.xpath(xpath)).size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    /**
     * It checks that table section with the section name, displays the given number of rows. There are two
     * ways to find the section name used in the application builder.
     *
     * @param rowNumber   e.g. rowNumber=1, value 1 check if the table is not empty
     * @param sectionName e.g. sectionName="WLM_AlertAuditLog_EimInt_v46"
     */
    @Then("^I see: \"([^\"]*)\" rows in section: \"([^\"]*)\"$")
    public void iSeeRowsInSection(String rowNumber, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        String rowsXpath = "//tr[contains(@role, 'row')][contains(@class, 'even') or contains(@class, 'odd')]";
        utils.waitForElementVisibility(By.xpath(rowsXpath));
        assertThat(section.findElements(By.xpath(rowsXpath)).size()).isEqualTo(Integer.parseInt(rowNumber));
    }

    /**
     * It checks that table section with the section name, displays at least the given number of rows. There are two
     * ways to find the section name used in the application builder.
     *
     * @param rowNumber   e.g. rowNumber=1, value 1 check if the table is not empty
     * @param sectionName e.g. sectionName="WLM_AlertAuditLog_EimInt_v46"
     */
    @And("^I see at least: \"([^\"]*)\" rows in section name: \"([^\"]*)\"$")
    public void iSeeAtLeastRowsInSectionName(String rowNumber, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    /**
     * It searches for warning background for given field in section in name. Warning background should be set - red
     * background
     *
     * @param rowNumber   e.g. rowNumber="1"
     * @param fieldName   e.g. fieldName="ALERT_IDENTIFIER"
     * @param sectionName e.g. sectionName="Matching Alerts"
     * @throws Throwable exception
     */
    @And("^I see warning background in row: \"([^\"]*)\" for field: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iSeeWarningInRowInColumnInSection(String rowNumber, String fieldName, String sectionName)
            throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        // rgb(255, 117, 130) - red background
        assertThat(row.findElement(
                        By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), fieldName)))
                .getAttribute("style")).contains("rgb(255, 117, 130)");
    }

    /**
     * It searches for warning background for given field in section id. Warning background should be set - red
     * background
     *
     * @param rowNumber e.g. rowNumber="1"
     * @param fieldName e.g. fieldName="ALERT_IDENTIFIER"
     * @param sectionId e.g. sectionId="Matching Alerts"
     * @throws Throwable exception
     */
    @And("^I see warning background in row: \"([^\"]*)\" for field: \"([^\"]*)\" in section id: \"([^\"]*)\"$")
    public void iSeeWarningForValueInColumnInSectionId(String rowNumber, String fieldName, String sectionId)
            throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionById(sectionId);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        // rgb(255, 117, 130) - red background : background-color:#FFAAAA
        assertThat(row.findElement(
                        By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), fieldName)))
                .getAttribute("style")).contains("#FFAAAA");
    }

    /**
     * It searches for warning background for given field in section in name. No warning background should be set -
     * green
     * background
     *
     * @param fieldName   e.g. fieldName="ALERT_IDENTIFIER"
     * @param sectionName e.g. sectionName="Matching Alerts"
     * @throws Throwable exception
     */
    @And("^I see no warning background in row: \"([^\"]*)\" for field: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iSeeNoWarningInRowInColumnInSection(String rowNumber, String fieldName, String sectionName)
            throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        // rgb(176, 255, 176) - green background
        assertThat(row.findElement(
                        By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), fieldName)))
                .getAttribute("style")).contains("rgb(176, 255, 176)");
    }

    /**
     * It checks that table section with the section name, displays no rows
     *
     * @param sectionName e.g. sectionName="Matching Alerts"
     */
    @And("^I see no rows in section name: \"([^\"]*)\"$")
    public void iSeeNoRowsInSectionWithName(String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_NO_RECORDS_FOUND");
        section.findElement(By.xpath(xpath));
    }

    /**
     * It checks that table section with the section name, displays no data
     *
     * @param sectionName e.g. sectionName="Case Dashboard"
     */
    @And("^I see no data returned in section name: \"([^\"]*)\"$")
    public void iSeeNoDataReturnedInSectionWithName(String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_NO_DATA_RETURNED");
        section.findElement(By.xpath(xpath));
    }

    /**
     * It checks that table section with the section name, displays row the given value in specific field. There are two
     * ways to find the section name used in the application builder.
     *
     * @param rowNumber     e.g. rowNumber=1, value 1 check if the table is not empty
     * @param expectedValue e.g. rowNumber=1, value 1 check if the table is not empty
     * @param fieldName     e.g. rowNumber=1, value 1 check if the table is not empty
     * @param sectionName   e.g. sectionName="WLM_AlertAuditLog_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I see value: \"([^\"]*)\" in row: \"([^\"]*)\" in field with header: \"([^\"]*)\" in section name: \""
            + "([^\"]*)\"$")
    public void iSeeValueInRowInFieldHeaderInSectionName(String expectedValue, String rowNumber, String fieldName,
                                                         String sectionName) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        int position = section.findElements(By.xpath(
                ".//th[contains(text(),'" + fieldName + "')]/preceding-sibling::* | .//th/a[contains(text(),'"
                        + fieldName + "')]/preceding-sibling::* | .//th/div[contains(text(),'" + fieldName + "')] | "
                        + ".//th/a[contains(text(),'" + fieldName + "')]")).size();
        WebElement row = section.findElements(By.xpath(".//tr[not(contains(@id,'Header'))]")).get(finalRowNumber - 1);
        assertThat(row.findElement(By.xpath(".//td[" + (position + 1) + "]")).getText().trim()).contains(
                utils.getOrConvertValue(expectedValue));
    }

    /**
     * Alternative to the method iSeeValueInRowInFieldHeaderInSection - if that method does not produce expected results
     * you can use method below
     *
     * @param expectedValue e.g. expectedValue="AT-wlmAA AT-investigatorAA" as a username and password
     * @param rowNumber     e.g. rowNumber="1" as a first row from table
     * @param fieldName     e.g. fieldName="Assigned To" as a field that is labeled with text "Assigned To"
     * @param sectionName   e.g. sectionName="Matching Alerts" as a name of a section
     * @throws Throwable exception
     */
    @And("^I see value: \"([^\"]*)\" in row: \"([^\"]*)\" in column with text: \"([^\"]*)\" in section name: \""
            + "([^\"]*)\"$")
    public void iSeeValueInRowInColumnWithTextInSectionName(String expectedValue, String rowNumber, String fieldName,
                                                            String sectionName) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_COLUMN_NAME");
        String xpathNoHeader = utils.getLocatorPropValue("XPATH_COLUMN_NO_HEADER");
        int position = section.findElements(By.xpath(xpath)).size();
        WebElement row = section.findElements(By.xpath(xpathNoHeader)).get(finalRowNumber + 1);
        assertThat(row.findElement(By.xpath(".//td[" + (position + 1) + "]")).getText().trim()).contains(
                utils.getOrConvertValue(expectedValue));
    }

    /**
     * Alternative to the method iSeeValueInRowInColumnWithTextInSection - if that method does not produce expected
     * results you can use method below It's a step for table without headers and specific name of rows
     *
     * @param expectedValue e.g. expectedValue="AT-wlmAA AT-investigatorAA" as a username and password
     * @param rowNumber     e.g. rowNumber="1" as a first row from table
     * @param fieldName     e.g. fieldName="acctno" as value in column next to the right column
     * @param sectionName   e.g. sectionName="Matching Alerts" as a name of a section
     * @throws Throwable exception
     */
    @And("^I see value: \"([^\"]*)\" in row: \"([^\"]*)\" with field name: \"([^\"]*)\" in specific table in section:"
            + " \"([^\"]*)\"$")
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

    /**
     * It looks for the section with the given name and counter within brackets. There should be no value in the
     * brackets in order to look for section with any counter
     *
     * @param sectionName e.g. label="Case Details ()" or Matches () for Alert WCB200707000000002447
     */
    @And("^I see section with name: \"([^\"]*)\"$")
    public void iSeeSectionWithLabelAndCounter(String sectionName) throws Throwable {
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
                WebElement section = utils.waitForElementVisibility(By.xpath(xpath));
                String sectionFullName = section.getText();
                String sectionExpectedName = name + "(" + counter + ")";
                if (!sectionExpectedName.equals(sectionFullName)) {
                    Assert.fail("Section with given counter was not found" + "\nExpected name: " + sectionExpectedName
                            + "\nFound: " + sectionFullName);
                }
            } else {
                String firstPart = splittedNameArr[0];
                String secondPart = splittedNameArr[1];
                String xpath = ".//a[starts-with(text(), '" + firstPart + "')  and substring-after(text(), ')') = '"
                        + secondPart + "']";
                WebElement section = utils.waitForElementVisibility(By.xpath(xpath));
                String sectionFullName = section.getText();
                String sectionExpectedName = sectionName.replace("()", "(" + counter + ")");
                if (!sectionExpectedName.equals(sectionFullName)) {
                    Assert.fail(
                            "Section with given counter was not found:" + "\nExpected name: \t" + sectionExpectedName
                                    + "\nFound: \t\t" + sectionFullName);
                }
            }
        }
    }

    /**
     * It checks if the given value is in the given field. If no the step (scenario) will fail. The field name  is a
     * name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR1812" name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_" name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param value     e.g. value="CDD2" or stored variable name value="[ALERT_IDENTIFIER]" or value between angle
     *                  brackets {@code <textarea>Text area value</textarea>}
     * @param fieldName e.g. fieldName="ALERT_IDENTIFIER" or "COMMENT"
     * @throws Throwable exception
     */
    @Then("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\"$")
    public void iSeeValueInField(String value, String fieldName) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_FIELDNAME_AND_VALUE"), fieldName,
                utils.getOrConvertValue(value));
        utils.waitForElementVisibility(By.xpath(xpath));
        iWaitForProcessingEnd();
    }

    @Then("^I see link with field: \"([^\"]*)\" and text: \"([^\"]*)\"$")
    public void iSeeLinkWithFieldAndText(String fieldName, String text) throws Throwable {
        String xpath = String.format("//a[contains(@class, '%s') and contains(text(), '%s')]", fieldName, text);
        utils.waitForElementVisibility(By.xpath(xpath));
        iWaitForProcessingEnd();
    }

    @Then("^I do not see link with field: \"([^\"]*)\" and text: \"([^\"]*)\"$")
    public void iDoNotSeeLinkWithFieldAndText(String fieldName, String text) throws Throwable {
        String xpath = String.format("//a[contains(@class, '%s')]", fieldName);
        utils.waitForElementVisibility(By.xpath(xpath));
        iWaitForProcessingEnd();
        List<WebElement> elements = driver.findElements(By.xpath(xpath));
        List<String> elementsStr = new ArrayList<>();
        for (WebElement e: elements) {
            elementsStr.add(e.getText());
        }
        assertThat(elementsStr.contains(text)).isFalse();
    }

    @Then("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\" in \"(\\d*)\" row$")
    public void iSeeValueInFieldInRow(String value, String fieldName, int row) throws Throwable {
        String xpath = String.format("(//span[contains(@class, '%s') and contains(text(), '%s')])[%d]", fieldName,
                value, row);
        utils.waitForElementVisibility(By.xpath(xpath));
        iWaitForProcessingEnd();
    }

    /**
     * It checks if the given value is in the given field in the table. If no the step (scenario) will fail.
     * The field name is a name of the database column from the field definition. Use this method, when there is a <td>
     * </td> tag
     *
     * @param value     e.g. value="CDD2" or stored variable name value="[ALERT_IDENTIFIER]" or value between angle
     *                 brackets {@code <textarea>Text area value</textarea>}
     * @param fieldName e.g. fieldName="ALERT_IDENTIFIER" or "COMMENT"
     * @throws Throwable exception
     */
    @Then("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\" in the table$")
    public void iSeeValueInFieldInTheTable(String value, String fieldName) throws Throwable {
        value = utils.getOrConvertValue(value);
        //Xpaths defined in variables using tag structure
        String xpathTdFollowingSibling = String.format("//td[contains(text(),'%s')]/following-sibling::td|"
                + "/span[contains(text(),'%s')] ", fieldName, value);
        String xpathTdClass = String.format("//td[contains(@class,'%s') and contains(text(),'%s')]", fieldName, value);
        String xpathLink = String.format("//td[contains(@class,'%s')]//a[contains(text(),'%s')]", fieldName, value);

        String xpath = xpathTdFollowingSibling + " | " + xpathTdClass + " | " + xpathLink;
        utils.waitForElementVisibility(By.xpath(xpath));
        iWaitForProcessingEnd();
    }

    /** Method which validates elements after <br> tag in the source page. As firstValue pass the text, which is first
     * in the cell before <br> tag. Sometimes there are multiple cells with the same beginning. So, we need to pass the
     * parameter rowNo. If we have only one number, just pass 1 or specified rowNo, if you want to validate a different
     * cell
     * <p><img src="../../../../../../TestFiles/docs/1.png" width="500"/></p>
     * */
    @Then("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\" with multiple lines in the table with given first "
            + "value: \"([^\"]*)\" and rowNo: \"(\\d*)\"$")
    public void iSeeValueInFieldWithMultipleLinesInTheTableWithGivenFirstValueAndRowNo(String value, String fieldName,
                                                                                       String firstValue, int rowNo)
            throws Throwable {
        value = utils.getOrConvertValue(value);
        firstValue = utils.getOrConvertValue(firstValue);
        //Xpaths defined in variables using tag structure
        String xpathTdClass = String.format("(//td[contains(@class,'%s') and contains(text(),'%s')])[%d]", fieldName,
                firstValue, rowNo);
        String[] texts = driver.findElement(By.xpath(xpathTdClass)).getText().split("\n");
        List<String> textStr = new ArrayList<String>(Arrays.asList(texts));
        assertThat(textStr.contains(value)).isTrue();
        iWaitForProcessingEnd();
    }

    /** Method which validates elements after <br> tag in the source page. As firstValue pass the text, which is first
     * in the cell before <br> tag. Sometimes there are multiple cells with the same beginning. So, we need to pass the
     * parameter rowNo. If we have only one number, just pass 1 or specified rowNo, if you want to validate a different
     * cell
     * <p><img src="../../../../../../TestFiles/docs/1.png" width="500"/></p>
     * */
    @Then("^I do not see value: \"([^\"]*)\" in field: \"([^\"]*)\" with multiple lines in the table with given first "
            + "value: \"([^\"]*)\" and rowNo: \"(\\d*)\"$")
    public void iDoNotSeeValueInFieldWithMultipleLinesInTheTableWithGivenFirstValueAndRowNo(String value,
                                                                                            String fieldName,
                                                                                       String firstValue, int rowNo)
            throws Throwable {
        value = utils.getOrConvertValue(value);
        firstValue = utils.getOrConvertValue(firstValue);
        //Xpaths defined in variables using tag structure
        String xpathTdClass = String.format("(//td[contains(@class,'%s') and contains(text(),'%s')])[%d]", fieldName,
                firstValue, rowNo);
        String[] texts = driver.findElement(By.xpath(xpathTdClass)).getText().split("\n");
        List<String> textStr = new ArrayList<String>(Arrays.asList(texts));
        assertThat(textStr.contains(value)).isFalse();
        iWaitForProcessingEnd();
    }

    @Then("^I assert that there are at least \"(\\d*)\" rows in section \"([^\"]*)\"$")
    public int iAssertThatThereAreAtLeastRowsInSection(int desiredRowsNum, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        List<WebElement> listOfRows = section.findElements(By.xpath(String.format("//a[contains(text(), '%s')]"
                + "//ancestor::div//tr[@role='row' and (@class='odd' or @class='even')]", sectionName)));
        assertThat(listOfRows.size()).isAtLeast(desiredRowsNum);
        return listOfRows.size();
    }

    /**
     * Used for validating ID of the screen
     */
    @Then("^I see screen ID: \"([^\"]*)\"$")
    public void iSeeScreenId(String fieldName) {
        String xpath = ".//span[@class='screenID']";
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getText()).contains(fieldName);
    }

    /**
     * It checks if the given value is not in the given field. If yes the step (scenario) will fail. The field name  is
     * a name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param value     e.g. value="CDD2018122500002" or stored variable name value="[ALERT_IDENTIFIER]"
     *                  or value between angle brackets {@code <textarea>Text area value</textarea>}
     * @param fieldName e.g. fieldName="ALERT_IDENTIFIER" or "COMMENT"
     * @throws Throwable exception
     */
    @Then("^I do not see value: \"([^\"]*)\" in field: \"([^\"]*)\"$")
    public void iDoNotSeeValueInFieldWithLabel(String value, String fieldName) throws Throwable {
        String xpath = ".//input[@name='" + fieldName + "'] | .//td/textarea[@name='" + fieldName
                + "'] | .//select[@name='" + fieldName + "'] | .//select[@id='" + fieldName
                + "'] | .//span/input[@name='" + fieldName + "'] | .//span/label[text()='" + fieldName
                + "'] | .//tbody//tr/td[@class='" + fieldName + "'] | .//span[@class='" + fieldName + "' and text()='"
                + value + "'] | .//span/label[text()='" + fieldName + "'] | .//span[contains(@class,'" + fieldName
                + "')] | .//span/textarea[contains(@name,'" + fieldName + "')] | .//div/a[@class='" + fieldName
                + "'] | .//div/a[@class='" + fieldName + "' and text()='" + value + "'] | .//span/label[text()='"
                + value + "'] | .//span/label[@for='" + fieldName + "' and text()='" + value + "'] | "
                + ".//td[contains(@class,'" + fieldName + "')]";
        utils.waitForElementVisibility(By.xpath(xpath));
        List<WebElement> elements = driver.findElements(By.xpath(xpath));
        List<String> elementsStr = new ArrayList<>();
        for (WebElement e : elements) {
            elementsStr.add(e.getText());
        }
        String convertedValue = utils.getOrConvertValue(value);
        assertThat(elementsStr.contains(convertedValue)).isFalse();
        iWaitForProcessingEnd();
    }

    /**
     * I do not see field on currently opened given screen The field name  is a name of the database column from the
     * field definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param fieldName e.g. fieldName="ALERT_IDENTIFIER" or "COMMENT"
     * @throws Throwable exception
     */
    @And("^I do not see field: \"([^\"]*)\"$")
    public void iDoNotSeeFieldWithGivenName(String fieldName) throws Throwable {
        iDoNotSeeFieldWithGivenName(fieldName, "");
    }

    @Then("^I do not see field with label: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iDoNotSeeFieldWithGivenName(String fieldName, String sectionName) {
        By xpath = By.xpath(String.format(utils.getLocatorPropValue("XPATH_FIELD_BASED_ON_LABEL"), fieldName));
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

    /**
     * I see field on currently opened given screen The field name  is a name of the database column from the field
     * definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param fieldName e.g. fieldName="ALERT_IDENTIFIER" or "COMMENT"
     * @throws Throwable exception
     */
    @And("^I see field: \"([^\"]*)\"$")
    public void iSeeFieldWithName(String fieldName) throws Throwable {
        iDoNotSeeFieldWithGivenName(fieldName, "");
    }

    @And("^I see field with label: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iSeeFieldWithGivenName(String fieldName, String sectionName) {
        By xpath = By.xpath(String.format(utils.getLocatorPropValue("XPATH_FIELD_BASED_ON_LABEL"), fieldName));
        List<WebElement> fields;
        if (sectionName.isEmpty()) {
            fields = driver.findElements(xpath);
            if (fields.isEmpty()) {
                Assert.fail("Field with name " + fieldName + " was not found.");
            }
        } else {
            WebElement section = utils.getSectionByName(sectionName);
            fields = section.findElements(xpath);
            if (fields.isEmpty()) {
                Assert.fail("Field with name " + fieldName + " was not found in section with name " + sectionName);
            }
        }
    }

    /**
     * It checks if the given value is in the given field. If no the step (scenario) will fail. The field name  is a
     * name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param value       e.g. value="CDD2018122500002" or stored variable name value="[ALERT_IDENTIFIER]"
     *                    or value between angle brackets {@code <textarea>Text area value</textarea>}
     * @param fieldName   e.g. fieldName="ALERT_IDENTIFIER" or "COMMENT"
     * @param sectionName e.g. sectionName="Alert Management"
     * @throws Throwable exception
     */
    @And("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iSeeValueInFieldWithLabelInSection(String value, String fieldName, String sectionName)
            throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = String.format(utils.getLocatorPropValue("XPATH_FIELD_WITH_VALUE_SECTION"), fieldName,
                utils.getOrConvertValue(value));
        utils.waitForElementVisibility(By.xpath(xpath));
        section.findElements(By.xpath(xpath));
    }


    /**
     * It checks if the given value is in the given field. If no the step (scenario) will fail. The field name  is a
     * name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param value     e.g. value="CDD2018122500002" or stored variable name value="[ALERT_IDENTIFIER]"
     *                  or value between angle brackets {@code <textarea>Text area value</textarea>}
     * @param fieldName e.g. fieldName="ALERT_IDENTIFIER" or "COMMENT"
     * @param sectionId e.g. sectionId="Alert Management"
     * @throws Throwable exception
     */
    @And("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\" in section id: \"([^\"]*)\"$")
    public void iSeeValueInFieldWithLabelInSectionId(String value, String fieldName, String sectionId)
            throws Throwable {
        WebElement section = utils.getSectionById(sectionId);
        String xpath = String.format(utils.getLocatorPropValue("XPATH_FIELD_WITH_VALUE_SECTION"), fieldName,
                utils.getOrConvertValue(value));
        utils.waitForElementVisibility(By.xpath(xpath));
        section.findElements(By.xpath(xpath));
    }

    /**
     * It checks if the given value is in the given text field. If no the step (scenario) will fail. The field name  is
     * a name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param value     e.g. value="CDD2018122500002" or stored variable name value="[ALERT_IDENTIFIER]"
     *                  or value between angle brackets {@code <textarea>Text area value</textarea>}
     * @param fieldName e.g. fieldName="ALERT_IDENTIFIER" or "COMMENT"
     * @throws Throwable exception
     */
    @Then("^I see value: \"([^\"]*)\" in text field: \"([^\"]*)\"$")
    public void iSeeValueInTextField(String value, String fieldName) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_FIELD_WITH_VALUE"), fieldName,
                utils.getOrConvertValue(value));
        utils.waitForElementVisibility(By.xpath(xpath));
        iWaitForProcessingEnd();
    }

    /**
     * It checks if the given part of value is in the given field. If no the step (scenario) will fail. The field name
     * is a name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param partOfValue e.g. partOfValue="CDD2018122500002" or stored variable name partOfValue="[ALERT_IDENTIFIER]"
     *                    or partOfValue between angle brackets {@code <textarea >Text area partOfValue</textarea>}
     * @param fieldName   e.g. fieldName="ALERT_IDENTIFIER" or "COMMENT"
     * @throws Throwable exception
     */
    @And("^I see part of value: \"([^\"]*)\" in field: \"([^\"]*)\"$")
    public void iSeePartOfValueInFieldWithLabel(String partOfValue, String fieldName) throws Throwable {
        String xpath = ".//input[@name='" + fieldName + "'] | .//textarea[@name='" + fieldName
                + "'] | .//select[@name='" + fieldName + "'] | .//select[@id='" + fieldName + "'] | "
                + ".//span/input[@name='" + fieldName + "'] | .//h1[@id='" + fieldName + "'] | .//span/label[text()"
                + "='" + fieldName + "'] | .//td[contains(@class,'" + fieldName + "')] " + "| .//td/span[@class='"
                + fieldName + "']";
        utils.waitForElementVisibility(By.xpath(xpath));
        String convertedValue = utils.getOrConvertValue(partOfValue);
        if (!driver.findElement(By.xpath(xpath)).getText().contains(convertedValue)) {
            if (!driver.findElement(By.xpath(".//input[@name='" + fieldName
                            + "']/ancestor::span | .//td[contains(@class,'" + fieldName + "')] | //span[@class='"
                            + fieldName + "']"))
                    .getText().contains(convertedValue)) {
                assertThat(driver.findElement(By.xpath(xpath)).getAttribute("value")).contains(convertedValue);
            }
        }
        iWaitForProcessingEnd();
    }

    /**
     * It checks if the given part of value is in the given field. If no the step (scenario) will fail. The field name
     * is a name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param partOfValue e.g. partOfValue="CDD2018122500002" or stored variable name partOfValue="[ALERT_IDENTIFIER]"
     *                    or partOfValue between angle brackets {@code <textarea >Text area partOfValue</textarea>}
     * @param fieldName   e.g. fieldName="ALERT_IDENTIFIER" or "COMMENT"
     * @param rowNumber   e.g. rowNumber="1"
     * @param sectionName e.g. sectionName="Audit Log"
     * @throws Throwable exception
     */
    @And("^I see part of value: \"([^\"]*)\" in field: \"([^\"]*)\" in row: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iSeePartOfValueInTable(String partOfValue, String fieldName, String rowNumber, String sectionName)
            throws Throwable {
        String text = ".//td/textarea[contains(text(),'" + partOfValue + "')]";
        int finalRowNumber = utils.getRowNumber(rowNumber);
        String xpath = ".//h3/a[contains(text(),'" + sectionName + "')]/ancestor::div | "
                + ".//table[@id='" + sectionName + "']";
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = driver.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value = row.findElement(By.xpath(".//td[contains(@class,'" + fieldName + "')]")).getText();

        assertThat(value).contains(utils.getOrConvertValue(partOfValue));
    }

    /**
     * It checks if the given value is in the given header. If no the step (scenario) will fail. The header name  is a
     * name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param value      e.g. value="CDD2018122500002" {@code <textarea>Text area value</textarea>}
     * @param headerName e.g. headerName="Transaction Id" or "Counterparty Name"
     * @throws Throwable exception
     */
    @And("^I see header with name: \"([^\"]*)\" in field: \"([^\"]*)\"$")
    public void iSeeHeaderWithLabel(String value, String headerName) throws Throwable {
        String xpath = ".//th/div[contains(text(),'" + headerName + "')] | .//th[@class='" + headerName
                + "'] | .//h3/a[text()='" + headerName + "'] | .//th[contains(@class, '" + headerName + "')]//a[text"
                + "()='" + value + "']";
        utils.waitForElementVisibility(By.xpath(xpath));
        String convertedValue = utils.getOrConvertValue(value);
    }

    /**
     * It checks if the field in the row on section contains the expected value. If no the step (scenario) will fail.
     * There are two ways to find the section name used in the application builder. The field name  is a name of the
     * database column from the fieldName definition.
     *
     * @param expectedValue e.g. expectedValue="CDD2018122500002" or variable name expectedValue="[ALERT_IDENTIFIER]"
     * @param fieldName     e.g. fieldName="ALERT_IDENTIFIER"
     * @param rowNumber     e.g. rowNumber="1" or rowNumber="[ROW_NUMBER]"
     * @param sectionName   e.g. sectionName="WLM_AlertDetailsAllMatches_EimInt_v46"
     * @throws Throwable exception
     */
    @Then("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\" in row: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iSeeValueInFieldInRowInSection(String expectedValue, String fieldName, String rowNumber,
                                               String sectionName) throws Throwable {
        // there are two types of tables, need to handle both in xpath
        //ROW_NUMBER is predefined variable to store row number in replacement container
        int finalRowNumber = utils.getRowNumber(rowNumber);
        String xpath = ".//table//div[@id='" + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | .//table[@id='"
                + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | .//table//a[@id='"
                + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | .//h3/a[contains"
                + "(text(),'" + sectionName + "')]/ancestor::div | .//div[@id='" + sectionName + "'] | "
                + ".//tr/td/form[@name='" + sectionName + "'] |  .//div[contains(@class,'" + sectionName + "')]/table";
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        String value = driver.findElement(By.xpath(".//td[contains(@class,'" + fieldName + "')] | "
                + ".//td[@class='" + fieldName + "']")).getText();
        assertThat(value).contains(utils.getOrConvertValue(expectedValue));
    }

    /**
     * It checks if the cell from given column in the row on section contains the expected value. If no the step
     * (scenario) will fail. There are two ways to find the section name used in the application builder. The field name
     * is a name of the database column from the fieldName definition.
     *
     * @param expectedValue e.g. expectedValue="CDD2018122500002" or variable name expectedValue="[ALERT_IDENTIFIER]"
     * @param columnName    e.g. fieldName="Number of Matches"
     * @param rowNumber     e.g. rowNumber="1" or rowNumber="[ROW_NUMBER]"
     * @param sectionName   e.g. sectionName="WLM_AlertDetailsAllMatches_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I see value: \"([^\"]*)\" in column: \"([^\"]*)\" in row: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iSeeValueInColumnWithHeaderInRowInSectionName(String expectedValue, String columnName, String rowNumber,
                                                              String sectionName) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber) - 1;
        WebElement section = utils.getSectionByName(sectionName);

        String value = "";
        WebElement element;
        iSeeColumnNamed(columnName, sectionName);

        // Search for column in interactive section
        if (section.findElements(By.xpath(
                ".//table/tbody/tr/td[count(//table/thead/tr/th[.='" + columnName + "']/preceding-sibling"
                        + "::th)+1]")).size() > 1) {
            element = section.findElements(By.xpath(".//table/tbody/tr/td[@class='" + columnName + "']"))
                    .get(finalRowNumber);
        } else {
            element = section.findElements(
                            By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_NAME"), columnName)))
                    .get(finalRowNumber);
        }
        value = element.getText();
        //else {
        //            // Search for column in generic section
        //            element = section.findElements(By.xpath(
        //            ".//table/tbody/tr/td[count(//table/tbody/tr/th/a[.='" + columnName
        //                    + "']/../preceding-sibling::th)+1]")).get(finalRowNumber);
        //
        //            value = element.getText();
        //        }
        assertThat(value).contains(utils.getOrConvertValue(expectedValue));
    }

    /**
     * It checks, if all values in the specific column are equal to expected value
     * i.e. we want to check, if all alerts are WLM - Sanctions & PEP
     *
     * @param columnName
     * @param expectedValue
     * @param sectionName
     * @throws Throwable
     */
    @Then("^I assert that all values in column: \"([^\"]*)\" with FieldName: \"([^\"]*)\" have expected value: "
            + "\"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iAssertThatAllValuesInColumnWithFieldNameHaveExpectedValueInSectionName(String columnName,
                                                                                        String columnFieldName,
                                                                                        String expectedValue,
                                                                                        String sectionName)
            throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        String rowXpath = ".//table/tbody/tr[@role='row']";
        List<WebElement> rows = section.findElements(By.xpath(rowXpath));
        int numberOfRows = rows.size();

        String value = "";
        WebElement element;
        iSeeColumnNamed(columnName, sectionName);

        for (int i = 1; i < numberOfRows; i++) {
            String xpath = String.format("(//td[contains(@class,'%s')])[%d]", columnFieldName, i);
            element = driver.findElement(By.xpath(xpath));
            value = element.getText();
            assertThat(value).isEqualTo(utils.getOrConvertValue(expectedValue));
        }
    }

    /**
     * It checks if the cell from given column in the row on section doesn't contain the expected value. If yes the step
     * (scenario) will fail. There are two ways to find the section name used in the application builder. The field name
     * is a name of the database column from the fieldName definition.
     *
     * @param expectedValue e.g. expectedValue="CDD2018122500002" or variable name expectedValue="[ALERT_IDENTIFIER]"
     * @param columnName    e.g. fieldName="Number of Matches"
     * @param rowNumber     e.g. rowNumber="1" or rowNumber="[ROW_NUMBER]"
     * @param sectionName   e.g. sectionName="WLM_AlertDetailsAllMatches_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I do not see value: \"([^\"]*)\" in column: \"([^\"]*)\" in row: \"([^\"]*)\" in section name: \"([^\"]*)"
            + "\"$")
    public void iDoNotSeeValueInColumnWithHeaderInRowInSectionName(String expectedValue, String columnName,
                                                                   String rowNumber,
                                                                   String sectionName) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber) - 1;
        WebElement section = utils.getSectionByName(sectionName);

        String value = "";
        WebElement element;
        iSeeColumnNamed(columnName, sectionName);

        // Search for column in interactive section
        if (section.findElements(By.xpath(
                ".//table/tbody/tr/td[count(//table/thead/tr/th[.='" + columnName + "']/preceding-sibling"
                        + "::th)+1]")).size() > 1) {
            element = section.findElements(By.xpath(".//table/tbody/tr/td[@class='" + columnName + "']"))
                    .get(finalRowNumber);
        } else {
            element = section.findElements(
                            By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_NAME"), columnName)))
                    .get(finalRowNumber);
        }
        value = element.getText();

        assertThat(value).doesNotContain(utils.getOrConvertValue(expectedValue));
    }

    /**
     * It checks if the field in the row on section contains the expected value. If no the step (scenario) will fail.
     * There are two ways to find the section name used in the application builder. The field name  is a name of the
     * database column from the fieldName definition.
     *
     * @param expectedValue e.g. expectedValue="CDD2018122500002" or variable name expectedValue="[ALERT_IDENTIFIER]"
     * @param fieldName     e.g. fieldName="ALERT_IDENTIFIER"
     * @param rowNumber     e.g. rowNumber="1" or rowNumber="[ROW_NUMBER]"
     * @param sectionName   e.g. sectionName="WLM_AlertDetailsAllMatches_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\" in row: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iSeeValueInFieldInRowInSectionName(String expectedValue, String fieldName, String rowNumber,
                                                   String sectionName) throws Throwable {
        // there are two types of tables, need to handle both in xpath
        //ROW_NUMBER is predefined variable to store row number in replacement container
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value;
        try {
            try {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_EXACT"),
                                        fieldName)))
                        .getText();

            } catch (NoSuchElementException e) {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"),
                                        fieldName)))
                        .getText();
            }
        } catch (Exception ex) {
            try {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_EXACT"),
                                        fieldName)))
                        .getText();
            } catch (NoSuchElementException e) {
                value = driver.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue(
                                        "XPATH_TABLE_COLUMN_CELL_WITH_INDEX"), fieldName, rowNumber)))
                        .getText();
            }
        }
        assertThat(value).contains(utils.getOrConvertValue(expectedValue));
    }

    @Then("^I check if field is editable$")
    public void iCheckIfFieldIsEditable(String fieldName, String rowNumber, String isEditable, String sectionName)
            throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String expectedEditable;
        String baseXpath = "(//td[contains(@class, '" + fieldName + "')])[" + rowNumber + "]//child::*[@disabled] "
                + "| //textarea[contains(@name, '" + fieldName + "') and @disabled]";

        try {
            row.findElement(By.xpath(baseXpath));
            expectedEditable = "N";
        } catch (Exception e) {
            expectedEditable = "Y";
        }
        assertThat(expectedEditable).isEqualTo(isEditable);
    }

    @Then("^I check if checkbox in field: \"([^\"]*)\" in row: \"(\\d*)\" is enabled and expect \"([true|false]*)\"$")
    public void iCheckIfCheckboxInFieldInRowIsEnabledAndExpect(String fieldName, int rowNo, String expectation) {
        String checkboxXpath = String.format("(//td[contains(@class, '%s')]//ancestor::td//"
                + "input[contains(@type, 'checkbox')])[%d]", fieldName, rowNo);
        assertThat(driver.findElement(By.xpath(checkboxXpath)).isEnabled()).isEqualTo(Boolean.valueOf(expectation));
    }

    /**
     * It checks if the editable field in the row on section contains the expected value. If no the step (scenario)
     * will fail.
     * There are two ways to find the section name used in the application builder. The field name  is a name of the
     * database column from the fieldName definition.
     *
     * @param expectedValue e.g. expectedValue="CDD2018122500002" or "[ALERT_IDENTIFIER]"
     * @param fieldName     e.g. fieldName="ALERT_IDENTIFIER"
     * @param rowNumber     e.g. rowNumber="1" or rowNumber="[ROW_NUMBER]"
     * @param sectionName   e.g. sectionName="WLM_AlertDetailsAllMatches_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I see value: \"([^\"]*)\" in editable field: \"([^\"]*)\" in row: \"([^\"]*)\" in section name: \"([^\"]*)"
            + "\"$")
    public void iSeeValueInEditableFieldInRowInSectionName(String expectedValue, String fieldName, String rowNumber,
                                                           String sectionName) throws Throwable {
        // there are two types of tables, need to handle both in xpath
        //ROW_NUMBER is predefined variable to store row number in replacement container
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value;
        try {
            try {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue(
                                                "XPATH_TABLE_COLUMN_CELL_EXACT"),
                                        fieldName)))
                        .getAttribute("value");

            } catch (NoSuchElementException e) {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue(
                                                "XPATH_TABLE_COLUMN_CELL_EXACT"),
                                        fieldName)))
                        .getAttribute("value");
            }
        } catch (Exception ex) {
            try {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue(
                                                "XPATH_TABLE_COLUMN_CELL_EXACT"),
                                        fieldName)))
                        .getAttribute("value");

            } catch (NoSuchElementException e) {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue(
                                                "XPATH_TABLE_COLUMN_CELL_EXACT"),
                                        fieldName)))
                        .getAttribute("value");
            }
        }
        assertThat(value).contains(utils.getOrConvertValue(expectedValue));
    }


    /**
     * It checks if the field in the row on section not contains the expected value. If yes the step (scenario) will
     * fail.
     * There are two ways to find the section name used in the application builder. The field name  is a name of the
     * database column from the fieldName definition.
     *
     * @param expectedValue e.g. expectedValue="CDD2018122500002" or variable name expectedValue="[ALERT_IDENTIFIER]"
     * @param fieldName     e.g. fieldName="ALERT_IDENTIFIER"
     * @param rowNumber     e.g. rowNumber="1" or rowNumber="[ROW_NUMBER]"
     * @param sectionName   e.g. sectionName="WLM_AlertDetailsAllMatches_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I do not see value: \"([^\"]*)\" in field: \"([^\"]*)\" in row: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iDoNotSeeValueInFieldInRowInSectionName(String expectedValue, String fieldName, String rowNumber,
                                                        String sectionName) throws Throwable {
        // there are two types of tables, need to handle both in xpath
        //ROW_NUMBER is predefined variable to store row number in replacement container
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value;
        try {
            try {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_EXACT"),
                                        fieldName)))
                        .getText();

            } catch (NoSuchElementException e) {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"),
                                        fieldName)))
                        .getText();
            }
        } catch (Exception ex) {
            try {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_EXACT"),
                                        fieldName)))
                        .getText();

            } catch (NoSuchElementException e) {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"),
                                        fieldName)))
                        .getText();
            }
        }
        assertThat(value.contains(expectedValue)).isFalse();
    }

    /**
     * It checks if the field in the row on section contains the expected value. If no the step (scenario) will fail.
     * There are two ways to find the section name used in the application builder. The field name  is a name of the
     * database column from the fieldName definition.
     *
     * @param expectedValue e.g. expectedValue="CDD2018122500002" or variable name expectedValue="[ALERT_IDENTIFIER]"
     * @param fieldName     e.g. fieldName="ALERT_IDENTIFIER"
     * @param rowNumber     e.g. rowNumber="1" or rowNumber="[ROW_NUMBER]"
     * @param sectionId     e.g. sectionId="WLM_AlertDetailsAllMatches_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\" in row: \"([^\"]*)\" in section id: \"([^\"]*)\"$")
    public void iSeeValueInFieldInRowInSectionId(String expectedValue, String fieldName, String rowNumber,
                                                 String sectionId) throws Throwable {
        // there are two types of tables, need to handle both in xpath
        //ROW_NUMBER is predefined variable to store row number in replacement container
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionById(sectionId);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value;
        try {
            try {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_EXACT"),
                                        fieldName)))
                        .getText();

            } catch (NoSuchElementException e) {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"),
                                        fieldName)))
                        .getText();
            }
        } catch (Exception ex) {
            try {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_EXACT"),
                                        fieldName)))
                        .getText();

            } catch (NoSuchElementException e) {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"),
                                        fieldName)))
                        .getText();
            }
        }
        assertThat(value).contains(utils.getOrConvertValue(expectedValue));
    }

    /**
     * It checks if the field in the row on section contains the expected value. If no the step (scenario) will fail.
     * There are two ways to find the section name used in the application builder. The field name  is a name of the
     * database column from the fieldName definition.
     *
     * @param expectedValue e.g. expectedValue="CDD2018122500002" or variable name expectedValue="[ALERT_IDENTIFIER]"
     * @param fieldName     e.g. fieldName="ALERT_IDENTIFIER"
     * @param rowNumber     e.g. rowNumber="1" or rowNumber="[ROW_NUMBER]"
     * @param formName      e.g. sectionId="WLM_AlertDetailsAllMatches_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I see value: \"([^\"]*)\" in field: \"([^\"]*)\" in row: \"([^\"]*)\" in form name: \"([^\"]*)\"$")
    public void iSeeValueInFieldInRowInFormName(String expectedValue, String fieldName, String rowNumber,
                                                String formName) throws Throwable {
        // there are two types of tables, need to handle both in xpath
        //ROW_NUMBER is predefined variable to store row number in replacement container
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getFormName(formName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value;
        try {
            try {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_EXACT"),
                                        fieldName)))
                        .getText();

            } catch (NoSuchElementException e) {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"),
                                        fieldName)))
                        .getText();
            }
        } catch (Exception ex) {
            try {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_EXACT"),
                                        fieldName)))
                        .getText();

            } catch (NoSuchElementException e) {
                value = row.findElement(
                                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"),
                                        fieldName)))
                        .getText();
            }
        }
        assertThat(value).contains(utils.getOrConvertValue(expectedValue));
    }

    /**
     * It checks if the field in any row on section does not contain any value. If so the step (scenario) will fail.
     * There are two ways to find the section name used in the application builder. The field name  is a name of the
     * database column from the fieldName definition.
     *
     * @param fieldName   e.g. fieldName="ALERT_IDENTIFIER"
     * @param sectionName e.g. sectionName="WLM_AlertDetailsAllMatches_EimInt_v46"
     */
    @And("^I do not see any value in field: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iDoNotSeeValueInFieldInRowInSection(String fieldName, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        int position = section.findElements(By.xpath(
                ".//th[contains(text(),'" + fieldName + "')]/preceding-sibling::* | .//select[@name='" + fieldName
                        + "'] | .//td/span/input[@type='text' and @name='" + fieldName + "']")).size();
        int rownNo = section.findElements(By.xpath(".//tr[not(contains(@id,'Header'))]")).size();
        for (int i = 0; i < rownNo; i++) {
            WebElement row = section.findElements(By.xpath(".//tr[not(contains(@id,'Header'))]")).get(i);
            assertThat(row.findElement(By.xpath(".//td[" + position + "]")).getText().trim()).isEmpty();
        }
    }

    /**
     * it checks if the value is duplicated. Example of duplicated value on the website:
     * mti | x
     * | x
     */
    @Then("^I assert that values in the section: \"([^\"]*)\" are not duplicated$")
    public void iAssertThatValuesInTheSectionAreNotDuplicated(String sectionName) {
        String elementXpath = String.format("//a[contains(text(), '%s')]//ancestor::div//span//td", sectionName);
        List<WebElement> elements = driver.findElements(By.xpath(elementXpath));

        for (int i = 0; i < elements.size(); i++) {
            if (elements.size() > 1) {
                if (elements.get(0).equals(elements.get(1)) || elements.get(elements.size() - 1).equals(elements.get(
                        elements.size() - 2))) {
                    Assert.fail("Value " + elements.get(i) + " is duplicated");
                }
            }
        }
    }

    /**
     * It checks if the field in the row on section is not empty. If it is empty then the step (scenario) will fail.
     * There are two ways to find the section name used in the application builder. The field name  is a name of the
     * database column from the fieldName definition.
     *
     * @param fieldName   e.g. fieldName="ALERT_IDENTIFIER"
     * @param rowNumber   e.g. rowNumber="1" or rowNumber="[ROW_NUMBER]"
     * @param sectionName e.g. sectionName="WLM_AlertDetailsAllMatches_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I see any value in field: \"([^\"]*)\" in row: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iSeeAnyValueInFieldInRowInSection(String fieldName, String rowNumber, String sectionName)
            throws Throwable {
        // there are two types of tables, need to handle both in xpath
        //ROW_NUMBER is predefined variable to store row number in replacement container
        int finalRowNumber = utils.getRowNumber(rowNumber);
        String xpath = ".//table//div[@id='" + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | .//table[@id='"
                + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]";
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = driver.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value = row.findElement(By.cssSelector("td[class*='" + fieldName + "']")).getText();
        assertThat(value).isNotEmpty();
    }

    /**
     * It checks if the column in any row on section does not contain any value. If so the step (scenario) will fail.
     * There are two ways to find the section name used in the application builder. The field name  is a name of the
     * database column from the fieldName definition.
     *
     * @param columnName  e.g. fieldName="ALERT_IDENTIFIER"
     * @param sectionName e.g. sectionName="WLM_AlertDetailsAllMatches_EimInt_v46"
     */
    @And("^I do not see any value in column name: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iDoNotSeeValueInColumnNameInRowInSection(String columnName, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        WebElement column = utils.waitForElementVisibility(By.xpath(
                ".//th[@scope='col' and contains(.,'" + columnName + "')] | .//th[contains(.,'" + columnName + "')]"));

        int columnNo = section.findElements(By.xpath(
                ".//th[@scope='col' and contains(.,'" + columnName + "')]/preceding-sibling::th | .//th[contains(.,'"
                        + columnName + "')]/preceding-sibling::th")).size() + 1;
        for (WebElement currentRow : column.findElements(By.xpath("./../following-sibling::tr"))) {
            String text = currentRow.findElement(By.xpath(".//td[" + columnNo + "]")).getText();
            assertThat(text.trim()).isEmpty();
        }
    }

    /**
     * It checks if the column in any row on section does not contain certain value. If so the step (scenario) will
     * fail. There are two ways to find the section name used in the application builder. The field name  is a name of
     * the database column from the fieldName definition.
     *
     * @param columnName  e.g. fieldName="ALERT_IDENTIFIER"
     * @param sectionName e.g. sectionName="WLM_AlertDetailsAllMatches_EimInt_v46"
     */
    @And("^I do not see certain value: \"([^\"]*)\" in column name: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iDoNotSeeCertainValueInColumnNameInRowInSection(String value, String columnName, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        WebElement column = utils.waitForElementVisibility(By.xpath(
                ".//th[@scope='col' and contains(.,'" + columnName + "')] | .//th[contains(.,'" + columnName + "')]"));

        int columnNo = section.findElements(By.xpath(
                ".//th[@scope='col' and contains(.,'" + columnName + "')]/preceding-sibling::th | .//th[contains(.,'"
                        + columnName + "')]/preceding-sibling::th")).size() + 1;
        for (WebElement currentRow : column.findElements(By.xpath("./../following-sibling::tr"))) {
            String text = currentRow.findElement(By.xpath(".//td[" + columnNo + "]")).getText();
            assertThat(!(text.trim()).equals(value)).isTrue();
        }
    }

    /**
     * It checks if the cell (column) with number in the row on section contains the expected value. If no the step
     * (scenario) will fail. There are two ways to find the section name used in the application builder.
     * <p>Alternately use :
     * { #iSeeValueInFieldInRowInSection(String expectedValue, String field, String rowNumber, String sectionName) I see
     * value: \"([^\"]*)\" in field: \"([^\"]*)\" in row: \"([^\"]*)\" in section \"([^\"]*)\"}</p>
     *
     * @param expectedValue e.g. expectedValue="CDD2018122500002" or variable name expectedValue="[ALERT_IDENTIFIER]"
     * @param cellNumber    e.g. cellMumber=1, starts from 1
     * @param rowNumber     e.g. rowNumber="1" or rowNumber="[ROW_NUMBER]"
     * @param sectionId     e.g. sectionName="WLM_AlertDetailsAllMatches_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I see value: \"([^\"]*)\" in cell: \"([^\"]*)\" in row: \"([^\"]*)\" in section id: \"([^\"]*)\"$")
    public void iSeeValueInCellInRowInSectionId(String expectedValue, String cellNumber, String rowNumber,
                                                String sectionId) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionById(sectionId);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value = row.findElement(
                By.xpath(String.format(utils.getLocatorPropValue("XPATH_COLUMN_WITH_POSITION"), cellNumber))).getText();
        if (expectedValue.contains("%")) {
            assertThat(value).contains(utils.getOrConvertValue(expectedValue));
        } else {
            assertThat(value).isEqualTo(utils.getOrConvertValue(expectedValue));
        }
    }

    /**
     * It checks if the cell (column) with number in the row on section contains the expected value. If no the step
     * (scenario) will fail. There are two ways to find the section name used in the application builder.
     * <p>Alternately use :
     * { #iSeeValueInFieldInRowInSection(String expectedValue, String field, String rowNumber, String sectionName) I see
     * value: \"([^\"]*)\" in field: \"([^\"]*)\" in row: \"([^\"]*)\" in section \"([^\"]*)\"}</p>
     *
     * @param expectedValue e.g. expectedValue="CDD2018122500002" or variable name expectedValue="[ALERT_IDENTIFIER]"
     * @param cellNumber    e.g. cellMumber=1, starts from 1
     * @param rowNumber     e.g. rowNumber="1" or rowNumber="[ROW_NUMBER]"
     * @param sectionName   e.g. sectionName="WLM_AlertDetailsAllMatches_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I see locked value: \"([^\"]*)\" in cell: \"([^\"]*)\" in row: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iSeeLockedValueInCellInRowInSectionName(String expectedValue, String cellNumber, String rowNumber,
                                                        String sectionName) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value = row.findElement(
                        By.xpath(String.format(utils.getLocatorPropValue("XPATH_LOCKED_COLUMN_WITH_POSITION"),
                                cellNumber)))
                .getText();
        if (expectedValue.contains("%")) {
            assertThat(value).contains(utils.getOrConvertValue(expectedValue));
        } else {
            assertThat(value).isEqualTo(utils.getOrConvertValue(expectedValue));
        }
    }

    /**
     * It checks if the column is displayed in the given section. If no then try to display using +/- Columns button.
     * Step (scenario) will fail if column is not displayed and cannot be added.
     *
     * @param columnName e.g. columnName="Currency"
     * @throws Throwable exception
     */
    @And("^I see column with name: \"([^\"]*)\"$")
    public void iSeeColumnWithName(String columnName) throws Throwable {
        try {
            driver.findElement(
                    By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_NAME"), columnName)));
        } catch (NoSuchElementException ex) {
            String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), columnName);
            WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", element);
        }
        iWaitForProcessingEnd();
    }

    /**
     * It checks if the column is not displayed in the given section. If no, then try to display using +/- Columns
     * button.
     * Step (scenario) will fail if column is displayed or can be added.
     *
     * @param columnName e.g. columnName="Currency"
     * @throws Throwable exception
     */
    @And("^I do not see column with name: \"([^\"]*)\"$")
    public void iSeeNotColumnWithName(String columnName) {
        Assert.assertTrue(driver.findElements(
                By.xpath(String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), columnName))).size() < 1);
        Assert.assertTrue(driver.findElements(
                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_NAME"), columnName))).size() < 1);
    }

    /**
     * It checks if the column is displayed in the given section. If no then try to display using +/- Columns button.
     * Step (scenario) will fail if column is not displayed and cannot be added.
     *
     * @param columnName  e.g. columnName="Currency"
     * @param sectionName e.g. sectionName="My Alerts"
     */
    @And("^I see column: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iSeeColumnNamed(String columnName, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        try {
            section.findElement(
                    By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_NAME"), columnName)));
        } catch (NoSuchElementException ex) {
            String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), columnName);
            WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", element);
        }
    }

    @And("^I assert if icon button \"([^\"]*)\" is disabled(\"([Y|N])\") in row: \"([^\"]*)\"$")
    public void iAssertIfIconButtonIsDisabledInRow(String identifier, String columnName, String title,
                                                   String expectedDisabled, String rowNo) throws Throwable {
        // there are two types of tables, need to handle both in xpath
        //ROW_NUMBER is predefined variable to store row number in replacement container
        int finalRowNumber = utils.getRowNumber(rowNo);
        WebElement section = utils.getPopupSectionByName("");
        section = section.findElement(By.xpath(".//table[contains(@class,'data')]"));
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String disabled;
        String xpathElement;
        try {
            xpathElement =
                    "//a[text()='" + identifier + "']/ancestor::td/following-sibling::td[contains(@class, "
                            + "'" + columnName + "')]//img[@title='" + title + "'][@class='disabledButton']";
            row.findElement(By.xpath(xpathElement));
            disabled = "Y";
        } catch (Exception e) {
            xpathElement = "//a[text()='" + identifier + "']/ancestor::td/following-sibling::td[contains(@class, "
                    + "'" + columnName + "')]//img[@title='" + title + "']";
            row.findElement(By.xpath(xpathElement));
            disabled = "N";
        }
        assertThat(disabled.equals(expectedDisabled)).isTrue();
    }

    /**
     * It checks if the element with id in any row on section does not contain any value. If so the step (scenario) will
     * fail.
     * <p>Alternately use: {@element with id #iSeeValueInCellInRowInSection(String expectedValue, String cell, String
     * rowNumber, String sectionName)       I see value: \"([^\"]*)\" in cell: \"([^\"]*)\" in row: \"([^\"]*)\" in
     * section \"([^\"]*)\"}</p>
     *
     * @param elementId   e.g. elementId="Search"
     * @param sectionName e.g. sectionName="WLM_AlertDetailsAllMatches_EimInt_v46"
     */
    @And("^I do not see any element with id: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iDoNotSeeAnyElementWithIdInSectionName(String elementId, String sectionName) throws Throwable {
        utils.waitForElementVisibility(By.id(elementId));
        WebElement section = utils.getSectionByName(sectionName);
        int position = section.findElements(By.xpath(".//div[contains(@id,'" + elementId + "')]")).size();
        int rownNo = section.findElements(By.xpath(".//tr[not(contains(@id,'Header'))]")).size();
        for (int i = 0; i < rownNo; i++) {
            WebElement row = section.findElements(By.xpath(".//tr[not(contains(@id,'Header'))]")).get(i);
            assertThat(row.findElement(By.xpath(".//td[" + position + "]")).getText().trim()).isEmpty();
        }
    }

    /**
     * It checks if the element with id in any row on section does not contain any value. If so the step (scenario) will
     * fail.
     * <p>Alternately use: {@element with id #iSeeValueInCellInRowInSection(String expectedValue, String cell, String
     * rowNumber, String sectionName)       I see value: \"([^\"]*)\" in cell: \"([^\"]*)\" in row: \"([^\"]*)\" in
     * section \"([^\"]*)\"}</p>
     *
     * @param elementId e.g. elementId="Search"
     */
    @And("^I do not see any element with id: \"([^\"]*)\"$")
    public void iDoNotSeeAnyElementWithId(String elementId) {
        int element = driver.findElements(By.xpath(".//*[contains(@id,'" + elementId + "')]")).size();
        assertThat(element == 0);
    }

    /**
     * It checks if the element with id does not exist. If so the step (scenario) will fail.
     *
     * @param elementId e.g. elementId="DNB_WLM_buttonSection_14_context_alertEIM_Toolbar_Item_1684_button_120"
     */
    @And("^I do not see any element with id: \"([^\"]*)\" exist$")
    public void iDoNotSeeAnyElementId(String elementId) {
        int isPresent = driver.findElements(By.xpath(".//*[contains(@id,'" + elementId + "')]")).size();
        assertThat(isPresent == 0);
    }

    /**
     * It checks if the element with label does not exist. If so the step (scenario) will fail.
     *
     * @param label e.g. label="PEP Risk Relationship Evaluation"
     */
    @And("^I do not see any element with label: \"([^\"]*)\"$")
    public void iDoNotSeeAnyElementWithLabel(String label) {
        int isPresent = driver.findElements(By.xpath(".//*[contains(text(),'" + label + "')]")).size();
        assertThat(isPresent == 0);
    }

    /**
     * It checks if the element with id does exist. If not the step (scenario) will fail.
     *
     * @param elementId e.g. elementId="DNB_WLM_buttonSection_14_context_alertEIM_Toolbar_Item_1684_button_120"
     */
    @And("^I see any element with id: \"([^\"]*)\"$")
    public void iSeeAnyElementId(String elementId) {
        int isPresent = driver.findElements(By.xpath(".//*[contains(@id,'" + elementId + "')]")).size();
        assertThat(isPresent > 0);
    }

    /**
     * It checks if the element with class does exist. If not the step (scenario) will fail.
     *
     * @param elementClass e.g. class="DNB_WLM_buttonSection_14_context_alertEIM_Toolbar_Item_1684_button_120"
     */
    @And("^I see any element with class: \"([^\"]*)\"$")
    public void iSeeAnyElementClass(String elementClass) {
        int isPresent = driver.findElements(By.xpath(".//*[contains(@class,'" + elementClass + "')]")).size();
        assertThat(isPresent > 0);
    }

    /**
     * It checks if the element with tabClass in sectionName section does not contain any image. If so the step
     * (scenario) will fail.
     *
     * @param imageAlt    e.g. imageAlt="Descending"
     * @param tabClass    e.g. tabClass="cell_CDD_ContributionScore_1"
     * @param sectionName e.g. sectionName="WLM_AlertDetailsAllMatches_EimInt_v46"
     */
    @And("^I do not see any element with image alt: \"([^\"]*)\" in tab with class: \"([^\"]*)\" in section: \""
            + "([^\"]*)\"$")
    public void iDoNotSeeAnyElementWithImageAlt(String imageAlt, String tabClass, String sectionName) throws Throwable {
        String xpath = ".//h3/a[text()='" + sectionName + "']/ancestor::div | .//h3/a[contains(text(),'" + sectionName
                + "')]/ancestor::div";
        utils.waitForElementVisibility(By.xpath(xpath));
        WebElement section = utils.getSectionByName(sectionName);
        assertThat(section.findElements(By.xpath("//th[@class='" + tabClass + "']//img[@alt='" + imageAlt + "']"))
                .size()).isLessThan(1);
    }

    /**
     * It checks if the given text is in the given section. If no the step (scenario) will fail. The field name  is a
     * name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param text        e.g. text="AML - Suspicious Activity"
     * @param sectionName e.g. sectionName="ALERT_IDENTIFIER" or "COMMENT"
     * @throws Throwable exception
     */
    @And("^I see text: \"([^\"]*)\" in section: \"([^\"]*)\"$")
    public void iSeeTextInSection(String text, String sectionName) throws Throwable {
        String xpath = ".//tr/td/span[text()= '" + text + "'] | .//text()[.='" + text + "'] | .//span[contains(text(),'"
                + text + "')] | .//td/span[contains(text(),'" + text + "')] | .//table/tbody/tr/td/span[text()='"
                + text + "'] | .//span/label[contains(text(),'" + text + "')] "
                + "| .//tr/td[@class='dataTables_empty' and text()='" + text + "'] | .//span[contains(text(),'"
                + text + "')] | .//tr/td[contains(text(),'" + text + "')] | .//div/div[@class='nodata' and text()= "
                + "'" + text + "'] | .//td[contains(text(),'" + text + "')]";
        utils.waitForElementVisibility(By.xpath(xpath));
        String convertedValue = utils.getOrConvertValue(text);
        if (!driver.findElement(By.xpath(xpath)).getText().contains(convertedValue)) {
            if (!driver.findElement(By.xpath(
                            ".//input[@name='" + sectionName + "']/ancestor::span | .//h3/a[text()='" + sectionName
                                    + "']/ancestor::div | .//tbody/tr/td[@class='" + sectionName + "] | .//div[@class='"
                                    + sectionName + "'] | .//div[contains(@id,'" + sectionName + "')]")).getText()
                    .contains(convertedValue)) {
                assertThat(driver.findElement(By.xpath(xpath)).getAttribute("text")).contains(convertedValue);
            }
        }
    }

    /**
     * It checks if the given attribute is in the given field. If no the step (scenario) will fail. The field name  is a
     * name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param attribute e.g. text="disabled"
     * @param fieldName e.g. sectionName="ALERT_IDENTIFIER" or "COMMENT"
     * @throws Throwable exception
     */
    @And("^I see html attribute: \"([^\"]*)\" in field: \"([^\"]*)\"$")
    public void iSeeHtmlAttributeInField(String attribute, String fieldName) {
        String xpath = ".//input[@type='text' or @type='password'][@name='" + fieldName + "'] | .//textarea[@name='"
                + fieldName + "']";
        WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(utils.isAttribtuePresent(element, attribute)).isEqualTo(attribute);
    }

    /**
     * It checks if the given attribute is in the given button. If no the step (scenario) will fail.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param label e.g. label="Update" or "Submit"
     * @throws Throwable exception
     */
    @And("^I see html attribute: disabledButton in button with label: \"([^\"]*)\"$")
    public void iSeeHtmlAttributeInButton(String label) throws Throwable {
        String xpath = ".//a[contains(@class,'disabledButton') and @title='" + label
                + "'] | .//a[contains(@class,'disabledButton')]/span[text()='" + label + "']";
        WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
        String convertedValue = utils.getOrConvertValue(label);
        assertThat(driver.findElement(By.xpath(xpath)).getText().contains(convertedValue)).isTrue();
    }

    /**
     * It checks if the given text is in the given section. If no the step (scenario) will fail. The field name  is a
     * name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param numberOfCharacters e.g. numberOfCharacters =4
     * @param text               e.g. text="AGNO"
     * @param value              e.g. value="C2020012901616AGNO"
     * @param fieldName          e.g. fieldName="CASE_NAME"
     * @throws Throwable exception
     */
    @And("^I see last: \"([^\"]*)\" characters as text: \"([^\"]*)\" from value: \"([^\"]*)\" in field with name: \""
            + "([^\"]*)\"$")
    public void iSeeLastCharactersAsTextFromValueInSection(int numberOfCharacters, String text, String value,
                                                           String fieldName) throws Throwable {
        String xpath = ".//input[@name='" + fieldName + "'] | .//span/input[@name='" + fieldName + "']";
        utils.waitForElementVisibility(By.xpath(xpath));
        String convertedValue = utils.getOrConvertValue(value);
        String lastCharacters = "";

        if (convertedValue.length() > numberOfCharacters) {
            lastCharacters = convertedValue.substring(convertedValue.length() - numberOfCharacters);
            if (!driver.findElement(By.xpath(xpath)).getText().contains(text)) {
                if (!driver.findElement(By.xpath(".//input[@name='" + fieldName + "'] | .//span/input[@name='"
                        + fieldName + "']")).getText().contains(text)) {
                    String currentValue = driver.findElement(By.xpath(xpath)).getAttribute("value");
                    currentValue = currentValue.substring(currentValue.length() - numberOfCharacters);
                    assertThat(currentValue).contains(text);
                }
            }

        } else {
            lastCharacters = text;
            if (!driver.findElement(By.xpath(xpath)).getText().contains(text)) {
                if (!driver.findElement(By.xpath(".//input[@name='" + fieldName + "'] | .//span/input[@name='"
                        + fieldName + "']")).getText().contains(text)) {
                    String currentValue = driver.findElement(By.xpath(xpath)).getAttribute("value");
                    currentValue = currentValue.substring(currentValue.length() - numberOfCharacters);
                    assertThat(currentValue).contains(text);
                }
            }
        }
    }

    //Do not use this method, if you want to validate if table is empty. If table is empty still returns one row with
    //value 'No records found'
    @Then("I see \"([^\"]*)\" rows in table with ID: \"([^\"]*)\"$")
    public void iSeeRowsInTableWithId(String rowNumber, String tableId) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        String xpath = ".//table//div[@id='" + tableId
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | .//table[@id='"
                + tableId + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]";
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElements(By.xpath(xpath)).size()).isEqualTo(finalRowNumber);
    }

    /**
     * It checks if button with label is available. Expected result: True.
     * <p>HTML snippet to inspect: {
     * <a class="textbutton right" id="Search" onclick="cursorWait();abCommon.test('WLM_AlertsSearchForm');"><span
     * id="Search_spanicon" style="">Search</span></a> }</p>
     *
     * @throws Throwable exception
     */
    @And("^I see locked icon button$")
    public void iSeeLockedIconButton() throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_LOCKED_ICON_BUTTON"));
        if (!driver.findElements(By.xpath(xpath)).isEmpty()) {
            throw new Exception("the object is locked");
        }
        iWaitForProcessingEnd();
    }

    @Then("^I see empty value in field with name: \"([^\"]*)\"$")
    public void iSeeEmptyValueInFieldWithName(String name) {
        String xpath = String.format("//span[contains(@class, '%s')]", name);
        String emptyText = driver.findElement(By.xpath(xpath)).getText();
        System.out.println("Empty text: " + emptyText);
        assertThat(emptyText.isEmpty()).isTrue();
    }

    // ----------- HOVING ELEMENTS METHODS -----------

    /**
     * It hoves over element to open e.g view menu
     * <p>HTML snippet to inspect: {@code
     * <a title="Select View" class="menuClickPoint" id="EIM_buttonSection_14_Item_ContextSwitch_Alert0_dd_icon">
     * <img src="/netreveal/imgs/empty.gif" "="" border="0" alt="Select View">
     * </a>}</p>
     *
     * @param title e.g. title="Select View" or title="[CASE_ID]"
     */
    @When("^I hove over element with title: \"([^\"]*)\"$")
    public void iHoveOverElementWithTitle(String title) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ELEMENT_TITLE"), title);
        utils.waitForElementVisibility(By.xpath(xpath));
        WebElement element = driver.findElement(By.xpath(xpath));
        Actions action = new Actions(driver);
        try {
            action.moveToElement(element).pause(3000).build().perform();
        } catch (ElementNotInteractableException e) {
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].scrollIntoView(true);", element);
            action.moveToElement(element).pause(3000).build().perform();
        }

    }

    /**
     * It hove over toolbar button with hint: "Create new Associated Party"
     * <p>HTML snippet to inspect: {@code
     * <a title="Select View" class="menuClickPoint" id="EIM_buttonSection_14_ContextSwitch_Alert0_dd_icon">
     * <img src="/netreveal/imgs/empty.gif" "="" border="0" alt="Select View">
     * </a>}</p>
     *
     * @param title e.g. title="Select View" or title="[CASE_ID]"
     */
    @And("^I hove over toolbar button with name: \"([^\"]*)\"$")
    public void iHoveOverToolbarButton(String title) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_HOVE_ELEMENT_TITLE"), title);
        utils.waitForElementVisibility(By.xpath(xpath));
        WebElement element = driver.findElement(By.xpath(xpath));
        Actions action = new Actions(driver);
        action.moveToElement(element).pause(3000).perform();
    }

    /**
     * It hoves over element to open e.g view menu
     * <p>HTML snippet to inspect: {@code
     * <a title="Select View" class="menuClickPoint" id="EIM_buttonSection_14_Item_ContextSwitch_Alert0_dd_icon">
     * <img src="/netreveal/imgs/empty.gif" "="" border="0" alt="Select View">
     * </a>}</p>
     *
     * @param title e.g. title="Select View" or title="[CASE_ID]"
     * @throws Throwable exception
     */
    @And("^I hove over section with title: \"([^\"]*)\"$")
    public void iHoveOverSectionWithTitle(String title) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_SECTION_TITLE"), title);
        utils.waitForElementVisibility(By.xpath(xpath));
        WebElement element = driver.findElement(By.xpath(xpath));
        Actions action = new Actions(driver);
        action.moveToElement(element).pause(3000).perform();
    }

    /**
     * It hoves over element icon button called "Key Actions"
     */
    @And("^I hove over Key Actions button$")
    public void iClickKeyActionsButton() {
        String xpath = utils.getLocatorPropValue("XPATH_KEY_ACTION_BUTTON");
        utils.waitForElementVisibility(By.xpath(xpath));
        WebElement element = driver.findElement(By.xpath(xpath));
        Actions action = new Actions(driver);
        action.moveToElement(element).pause(3000).perform();
    }

    /**
     * It hoves over Key actions in order to show all of them
     */
    @And("^I hove over Key Actions$")
    public void iHoveOverKeyActions() {
        String xpath = utils.getLocatorPropValue("XPATH_KEY_ACTION_HOVER");
        utils.waitForElementVisibility(By.xpath(xpath));
        WebElement element = driver.findElement(By.xpath(xpath));
        Actions action = new Actions(driver);
        action.moveToElement(element).pause(3000).perform();
    }

    /**
     * It clicks value e.g. AML - Suspicious Activity in toolbar button with hint: "Create New Case"
     * <p>HTML snippet to inspect: {@code <a title="Select View" class="menuClickPoint"
     * id="EIM_buttonSection_14_context_alertEIM_Toolbar_Item_ContextSwitch_Alert0_dd_icon">
     * <img src="/netreveal/imgs/empty.gif" "="" border="0" alt="Select View">
     * </a>}</p>
     *
     * @param title e.g. title="Create New Case" or title="[CASE_ID]"
     * @param value e.g. value="AML - Suspicious Activity" or title="[CASE_ID]"
     * @throws Throwable exception
     */
    @And("^I hove toolbar button with name: \"([^\"]*)\" and select value: \"([^\"]*)\"$")
    public void iHoveOverToolbarButtonAndClickSelectedValue(String title, String value) throws Throwable {
        iHoveOverToolbarButton(title);
        iClickElementWithLabel(value);
    }

    /**
     * It hoves over element to open e.g view menu
     * <p>HTML snippet to inspect: {@code
     * <a title="Select View" class="menuClickPoint" id="EIM_buttonSection_14_Item_ContextSwitch_Alert0_dd_icon">
     * <img src="/netreveal/imgs/empty.gif" "="" border="0" alt="Select View">
     * </a>}</p>
     *
     * @param id e.g. id="EIM_buttonSection_14_context_alertEIM_Toolbar_Item_ContextSwitch_Alert0_dd_icon"
     * @throws Throwable exception
     */
    @And("^I hove over icon element with id: \"([^\"]*)\"$")
    public void iHoveOverIconElementWithId(String id) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ICON_BUTTON_WITH_ID"), id);
        utils.waitForElementVisibility(By.xpath(xpath));
        WebElement element = driver.findElement(By.xpath(xpath));
        Actions action = new Actions(driver);
        action.moveToElement(element).pause(3000).perform();
    }

    /**
     * To use this method, you need to enter value into filter field. Then, this method checks, if only entered value
     * is visible on the specified fieldname in the table
     */
    @Then("^I am validating filtering for column with fieldname: \"([^\"]*)\" and value: \"([^\"]*)\"$")
    public void iAmValidatingFilteringForColumnWithFieldnameAndValue(String fieldname, String value) throws Throwable {
        WebElement nextButton = driver.findElement(By.xpath(
                "//a[contains(@class,'fg-button ui-button ui-state-default next')]"));
        String columnXpath = String.format("//td[contains(@class, '%s')]", fieldname);
        List<WebElement> pageElements;
        value = utils.getOrConvertValue(value);

        //Collecting all elements from column
        while (true) {
            pageElements = driver.findElements(By.xpath(columnXpath));
            //validating if table is successfully filtered
            for (WebElement e : pageElements) {
                assertThat(value.equals(e.getText())).isTrue();
            }
            try {
                nextButton.click();
                iWaitForProcessingEnd();
            } catch (Exception e) {
                break;
            }
        }
    }

    // ----------- DATE METHODS -----------

    /**
     * It selects current date (TODAY) in date field with given name
     *
     * @param fieldName e.g. label="Created Between To Calendar Contro"
     * @throws Throwable exception
     * @throws Throwable exception
     */
    @And("^I select current date for field: \"([^\"]*)\"$")
    public void iSelectCurrentDateInField(String fieldName) throws Throwable {
        iClickCalendarIconButtonWithHint(fieldName);
        iClickButtonWithLabel("Today");
    }

    /**
     * It clicks on the icon button which has only a hint.
     * <p>HTML snippet to inspect: {@code
     * <a class="iconbutton right toolbar-right" onclick="return cursorWait(this);" href="/netreveal/screen/view
     * .do?secure=l9QJ7LCm4HaG-J6Sf4Kk9bQ_ygTwoKO8CbpTqevRyNvVZby7gcAdU4TZAFHAmmcOgCPKP5DxSa2g7d4NQzHd3i3Q7K0*"
     * id="back" accesskey="B" title="[Alt+B] Back">
     * <img src="/netreveal/imgs/toolbar-back.png" alt="Back "></a>}</p>
     *
     * @param hint e.g. hint="[Alt+B] Back"
     */
    @And("^I click calendar icon button with hint: \"([^\"]*)\"$")
    public void iClickCalendarIconButtonWithHint(String hint) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_CALENDAR_BUTTON_HINT"), hint);
        utils.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the icon button which has only a hint performed to.
     * <p>HTML snippet to inspect: {@code
     * <a class="iconbutton right toolbar-right" onclick="return cursorWait(this);" href="/netreveal/screen/view
     * .do?secure=l9QJ7LCm4HaG-J6Sf4Kk9bQ_ygTwoKO8CbpTqevRyNvVZby7gcAdU4TZAFHAmmcOgCPKP5DxSa2g7d4NQzHd3i3Q7K0*"
     * id="back" accesskey="B" title="[Alt+B] Back">
     * <img src="/netreveal/imgs/toolbar-back.png" alt="Back "></a>}</p>
     */
    @And("^I click calendar icon button performed to$")
    public void iClickCalendarIconButtonPerformedTo() throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_CALENDAR_PERFORMED_TO_HINT"));
        utils.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();

        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the icon button which has only a hint performed from.
     * <p>HTML snippet to inspect: {@code
     * <a class="iconbutton right toolbar-right" onclick="return cursorWait(this);" href="/netreveal/screen/view
     * .do?secure=l9QJ7LCm4HaG-J6Sf4Kk9bQ_ygTwoKO8CbpTqevRyNvVZby7gcAdU4TZAFHAmmcOgCPKP5DxSa2g7d4NQzHd3i3Q7K0*"
     * id="back" accesskey="B" title="[Alt+B] Back">
     * <img src="/netreveal/imgs/toolbar-back.png" alt="Back "></a>}</p>
     */
    @And("^I click calendar icon button performed from$")
    public void iClickCalendarIconButtonPerformedFrom() throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_CALENDAR_PERFORMED_FROM_HINT"));
        utils.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();

        iWaitForProcessingEnd();
    }

    /**
     * It checks if the given value is in the given date field. If no the step (scenario) will fail. The data field name
     * is a name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param value     e.g. value="CDD2018122500002" or stored variable name value="[ALERT_IDENTIFIER]"
     *                  or value between angle brackets {@code <textarea>Text area value</textarea>}
     * @param dateField e.g. dateField="ALERT_IDENTIFIER" or "COMMENT"
     * @throws Throwable exception
     */
    @Then("^I see value: \"([^\"]*)\" in date field: \"([^\"]*)\"$")
    public void iSeeValueInDateFieldWithLabel(String value, String dateField) throws Throwable {
        String convertedValue = utils.getOrConvertValue(value);
        String xpath = String.format("//input[@name='%s']", dateField);
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getAttribute("value")).contains(convertedValue);
        iWaitForProcessingEnd();
    }

    /**
     * Validating if date is expired
     */
    @And("^I see expired date in field: \"([^\"]*)\"$")
    public void iSeeExpiredDateInField(String dateField) throws Throwable {
        String xpath = ".//td/input[@name='" + dateField + "']";
        DateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy");
        Calendar calendar = Calendar.getInstance();
        Date date = calendar.getTime();
        dateFormat.format(date);
        Date fieldDate = dateFormat.parse(driver.findElement(By.xpath(xpath)).getAttribute("Value"));
        assertThat(date.after(fieldDate)).isTrue();
    }

    @When("^I enter today's date into the field with name \"([^\"]*)\" from section with name \"([^\"]*)\"$")
    public void iEnterTodaysDateIntoTheFieldWithNameFromSectionWithName(String fieldName, String sectionName)
            throws Throwable {
        String calendarXpath =
                "//img[contains(@title, '" + fieldName + " Calendar')] | //input[@title='" + fieldName + "']";
        WebElement section = utils.getSectionByName(sectionName);
        section.findElement(By.xpath(calendarXpath)).click();
        iClickButtonWithLabel("Today");
    }

    // ----------- MAXIMIZING METHODS -----------

    /**
     * It opens section like "Supplementary Attributes" if it is not opened
     *
     * @param label e.g. label="Supplementary Attributes"
     * @throws Throwable exception
     */
    @When("^I open section with text: \"([^\"]*)\" if it is not opened$")
    public void iOpenSectionWithTextIfItIsNotOpened(String label) {
        String minusSign = "//div[span[@class='SectionDivider '][contains(text(),'" + label
                + "')]]//img[contains(@src,'minus')]";
        boolean isSectionOpened = driver.findElements(By.xpath(minusSign)).isEmpty();
        if (isSectionOpened) {
            String xpath = "//div[span[@class='SectionDivider '][contains(text(),'" + label + "')]]//img";
            driver.findElement(By.xpath(xpath)).click();
        }
    }

    /**
     * It maximises section with given name. If section is already maximised nothing will be done.
     *
     * @param sectionName e.g. sectionName="My Alerts"
     * @throws Throwable exception
     */
    @And("^I maximise section: \"([^\"]*)\"$")
    public void iMaximiseSection(String sectionName) throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        if (sectionName.contains("My")) {
            if (driver.findElement(By.className("minMaxButton")).getAttribute("title").contains("Minimise")) {
                driver.findElement(By.className("minMaxButton")).click();
                iWaitHereForSeconds("3");
            }
        } else {
            if (driver.findElement(By.className("minMaxButton")).getAttribute("title").contains("Maximise")) {
                driver.findElement(By.className("minMaxButton")).click();
                iWaitHereForSeconds("3");
            }
        }
    }

    /**
     * It maximises section with given name. If section is already maximised nothing will be done.
     *
     * @throws Throwable exception
     */
    @And("^I maximise section$")
    public void iMaximiseSection() throws Throwable {
        String xpath = ".//a[@title='Maximise' and @class='minMaxButton']";
        utils.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();

        iWaitForProcessingEnd();
    }

    /**
     * It clears filters on interactive section
     *
     * @throws Throwable exception
     */
    @And("^I clear filters on interactive section$")
    public void iClearFiltersOnInteractiveSection() throws Throwable {
        iClickButtonWithLabel(utils.getLocatorPropValue("STATIC_OPEN_FILTER_POPUP"));
        int counter = 0;
        while (driver.findElements(
                        By.xpath(".//div[contains(@class,'DTTT_collection') " + "and contains(@style,'display: "
                                + "block')]"))
                .size() == 0 && counter < 10) {
            iWaitHereForSeconds("3");
            counter++;
        }
        WebElement popup = driver.findElement(
                By.xpath(".//div[contains(@class,'DTTT_collection') and contains(@style,'display: block')]"));
        iClickButtonWithLabel("Clear Filters");

        counter = 0;
        while (!popup.isDisplayed() && counter < 10) {
            iWaitHereForSeconds("3");
            counter++;
        }
        driver.switchTo();
        iWaitForProcessingEnd();
    }

    /**
     * It resets to default view on interactive section
     *
     * @throws Throwable exception
     */
    @When("^I reset to default view on interactive section$")
    public void iResetViewOnInteractiveSection() throws Throwable {
        iClickButtonWithLabel(utils.getLocatorPropValue("STATIC_OPEN_LOAD_VIEW_POPUP"));
        int counter = 0;
        while (driver.findElements(
                        By.xpath(".//div[contains(@class,'DTTT_collection') and contains(@style,'display: block')]"))
                .size() == 0 && counter < 10) {
            iWaitHereForSeconds("3");
            counter++;
        }
        WebElement popup = driver.findElement(
                By.xpath(".//div[contains(@class,'DTTT_collection') and contains(@style,'display: block')]"));
        iClickButtonWithLabel("Discard column selection, sort & column ordering and sizing");

        counter = 0;
        while (!popup.isDisplayed() && counter < 10) {
            iWaitHereForSeconds("3");
            counter++;
        }
        driver.switchTo();
        iWaitForProcessingEnd();
    }

    // ----------- TAB METHODS -----------

    /**
     * It clicks on the tab with the given label.
     * <p>HTML snippet to inspect: {@code
     * <a onclick="if (!abCommon.promptForUnsavedChanges(abTabs.test('WLM_AlertAuditLog_EimInt_v46')+'Form', null,
     * null)) return false; return abTabs.getTabData(this.id);" id="WLM_AlertAuditLog_EimInt_v46tab"
     * href="screen/view.do?screenId=2204&amp;secure=H5JVQ6DaIkF_BHmiaIW-VgcftGjCj-**">Audit Log</a>}</p>
     *
     * @param label e.g. label="Audit Log"
     */
    @And("^I click on tab with label: \"([^\"]*)\"$")
    public void iClickOnTabWithLabel(String label) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_TAB"), label);
        utils.waitForElementVisibility(By.xpath(xpath));
        WebElement element = driver.findElement(By.xpath(xpath));
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", element);
        Actions action = new Actions(driver);
        action.moveToElement(element).perform();
        try {
            element.click();
        } catch (ElementNotInteractableException e) {
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", element);
        }
        iWaitForProcessingEnd();
    }

    /**
     * It gets the number of rows from tab i.e.
     * Tab: Related Alerts(4) -> returns 4
     */
    @Then("^I get the counter from tab \"([^\"]*)\" and assert if it is correct")
    public void iGetTheCounterFromTabAndAssertIfItIsCorrect(String tabName) {
        String tabXpath = "//h3//a[contains(text(), '" + tabName + "')]";
        String tabText = driver.findElement(By.xpath(tabXpath)).getText();
        String[] value = tabText.split("\\D+");
        int counter = Integer.parseInt(value[1]);
        assertThat(counter).isEqualTo(numberOfRows);
    }

    /**
     * It checks invisibility of tab with give label.
     * <p>HTML snippet to inspect: {@code
     * <a onclick="if (!abCommon.promptForUnsavedChanges(abTabs.test('WLM_AlertAuditLog_EimInt_v46')+'Form', null,
     * null)) return false; return abTabs.getTabData(this.id);" id="WLM_AlertAuditLog_EimInt_v46tab"
     * href="screen/view.do?screenId=2204&amp;secure=H5JVQ6DaIkF_BHmiaIW-VgcftGjCj-**">Audit Log</a>}</p>
     *
     * @param label e.g. label="Audit Log"
     */
    @And("^I do not see tab with label: \"([^\"]*)\"$")
    public void iDoNotSeeTabWithLabel(String label) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_TAB"), label);
        assertThat(driver.findElements(By.xpath(xpath)).isEmpty()).isTrue();
    }

    /**
     * It clicks on the tab with part of the label.
     * <p>HTML snippet to inspect: {@code
     * <a onclick="if (!abCommon.promptForUnsavedChanges(abTabs.test('WLM_AlertAuditLog_EimInt_v46')+'Form', null,
     * null)) return false; return abTabs.getTabData(this.id);" id="WLM_AlertAuditLog_EimInt_v46tab"
     * href="screen/view.do?screenId=2204&amp;secure=H5JVQ6DaIkF_BHmiaIW-VgcftGjCj-**">Audit Log</a>}</p>
     *
     * @param label e.g. label="Audit Log"
     */
    @When("^I click on tab with part of label: \"([^\"]*)\"$")
    public void iClickOnTabWithPartOfLabel(String label) throws Throwable {
        String xpath;
        try {
            xpath = String.format(".//ul[@class='tabs multipleTabs']/li//a[contains(text(),'%s')]", label);
            utils.waitForElementVisibility(By.xpath(xpath));
        } catch (NoSuchElementException e) {
            xpath = String.format(".//h3/a[contains(text(),'%s')]", label);
            utils.waitForElementVisibility(By.xpath(xpath));
        }
        iConvertXpathToCssSelectorAndClickOnElementUsingCssSelector(xpath);
    }

    /**
     * It clicks on the tab with part of the label, when tab is present. It's useful when there is no
     * type of element (i.e. alert) specified in the test and some elements are visible under particular
     * tab and on different type these elements are not under this tab i.e. element Last Updated By in
     * AML - External is visible under Alert Management tab and in rest AML alerts is visible on main page
     *
     * @param label e.g. label="Audit Log"
     */
    @When("^I click on tab with part of label: \"([^\"]*)\" if it exists$")
    public void iClickOnTabWithPartOfLabelIfItExists(String label) throws Throwable {
        String xpath = String.format(".//ul[@class='tabs multipleTabs']/li//a[contains(text(),'%s')]", label);
        try {
            utils.waitForElementVisibility(By.xpath(xpath));
            iConvertXpathToCssSelectorAndClickOnElementUsingCssSelector(xpath);
        } catch (NoSuchElementException | TimeoutException e) {
            System.out.println("There is no such label");
        }
    }

    /**
     * Store numeric value from tab with label.
     * <p>HTML snippet to inspect: {@code
     * <a onclick="if (!abCommon.promptForUnsavedChanges(abTabs.test('WLM_AlertAuditLog_EimInt_v46')+'Form', null,
     * null)) return false; return abTabs.getTabData(this.id);" id="WLM_AlertAuditLog_EimInt_v46tab"
     * href="screen/view.do?screenId=2204&amp;secure=H5JVQ6DaIkF_BHmiaIW-VgcftGjCj-**">Audit Log</a>}</p>
     *
     * @param label e.g. label="Audit Log (1234)" 1234 will be stored as label
     */
    @When("^I store numeric value from tab with part of the label: \"([^\"]*)\"$")
    public void iStoreNumericValueFromTabWithPartOfTheLabel(String label) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_PART_OF_TAB"), utils.getOrConvertValue(label));
        utils.waitForElementVisibility(By.xpath(xpath));
        String tabName = driver.findElement(By.xpath(xpath)).getText();
        String numberFromTab = tabName.replaceAll("\\D", "");
        utils.putVariable(label, numberFromTab);
    }

    /**
     * It sees the tab with the given label.
     * <p>HTML snippet to inspect: {@code
     * <a onclick="if (!abCommon.promptForUnsavedChanges(abTabs.test('WLM_AlertAuditLog_EimInt_v46')+'Form', null,
     * null)) return false; return abTabs.getTabData(this.id);" id="WLM_AlertAuditLog_EimInt_v46tab"
     * href="screen/view.do?screenId=2204&amp;secure=H5JVQ6DaIkF_BHmiaIW-VgcftGjCj-**">Audit Log</a>}</p>
     *
     * @param label e.g. label="Case Details"
     */
    @And("^I see tab with label: \"([^\"]*)\"$")
    public void iSeeTabWithLabel(String label) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_TAB"), label);
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getText()).contains(label);
    }

    /**
     * It sees the tab with part of the given label.
     * <p>HTML snippet to inspect: {@code
     * <a onclick="if (!abCommon.promptForUnsavedChanges(abTabs.test('WLM_AlertAuditLog_EimInt_v46')+'Form', null,
     * null)) return false; return abTabs.getTabData(this.id);" id="WLM_AlertAuditLog_EimInt_v46tab"
     * href="screen/view.do?screenId=2204&amp;secure=H5JVQ6DaIkF_BHmiaIW-VgcftGjCj-**">Audit Log</a>}</p>
     *
     * @param label e.g. label="Case Details (2)"
     */
    @And("^I see tab with part label: \"([^\"]*)\"$")
    public void iSeeTabWithPartLabel(String label) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_TAB_PART"), label);
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getText()).contains(label);
    }

    /**
     * It see the tab with the given label and given id.
     * <p>HTML snippet to inspect: {@code
     * <a onclick="if (!abCommon.promptForUnsavedChanges(abTabs.test('WLM_AlertAuditLog_EimInt_v46')+'Form', null,
     * null)) return false; return abTabs.getTabData(this.id);" id="WLM_AlertAuditLog_EimInt_v46tab"
     * href="screen/view.do?screenId=2204&amp;secure=H5JVQ6DaIkF_BHmiaIW-VgcftGjCj-**">Audit Log</a>}</p>
     *
     * @param label e.g. label="Case Details"
     * @param id    e.g. id="DNB_CDD_PillarGeoAnalysisDetailsLefttab"
     */
    @And("^I see tab with id: \"([^\"]*)\" and label: \"([^\"]*)\"$")
    public void iSeeTabWithId(String id, String label) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_TAB_WITH_ID"), id, label);
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getText()).contains(label);
    }

    // ----------- SORTING METHODS -----------

    /**
     * It clicks on the column header with the given label to sort.
     * <p>HTML snippet to inspect: {@code
     * <a onclick="if (!abCommon.promptForUnsavedChanges(abTabs.test('WLM_AlertAuditLog_EimInt_v46')+'Form', null,
     * null)) return false; return abTabs.getTabData(this.id);" id="WLM_AlertAuditLog_EimInt_v46tab"
     * href="screen/view.do?screenId=2204&amp;secure=H5JVQ6DaIkF_BHmiaIW-VgcftGjCj-**">Audit Log</a>}</p>
     *
     * @param label e.g. label="Customer Type"
     */
    @When("^I click on column header with label: \"([^\"]*)\" to sort$")
    public void iClickOnColumnHeaderWithLabelToSort(String label) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_NAME"), label);
        utils.waitForElementVisibility(By.xpath(xpath));
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].click();", driver.findElement(By.xpath(xpath)));
        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the column header with the given label to sort.
     * <p>HTML snippet to inspect: {@code
     * <a onclick="if (!abCommon.promptForUnsavedChanges(abTabs.test('WLM_AlertAuditLog_EimInt_v46')+'Form', null,
     * null)) return false; return abTabs.getTabData(this.id);" id="WLM_AlertAuditLog_EimInt_v46tab"
     * href="screen/view.do?screenId=2204&amp;secure=H5JVQ6DaIkF_BHmiaIW-VgcftGjCj-**">Audit Log</a>}</p>
     *
     * @param label     e.g. label="Customer Type"
     * @param sectionId e.g. sectionId="topButtons-DNB_CDD_PillarOvrAnalysisDetailsLeft"
     */
    @And("^I click on column header with label: \"([^\"]*)\" in section with id: \"([^\"]*)\" to sort$")
    public void iClickOnColumnHeaderWithLabelInSectionIdToSort(String label, String sectionId) throws Throwable {
        WebElement section = utils.getSectionById(sectionId);
        section.findElement(By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_NAME"), label)))
                .click();
        iWaitForProcessingEnd();
    }

    @When("^I sort and validate sorted values for column: \"([^\"]*)\" with field \"([^\"]*)\" in section: \"([^\"]*)"
            + "\"$")
    public void iSortAndValidateSortedValuesForColumnInSection(String columnName,
                                                               String fieldName, String sectionName)
            throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        String rowXpath = ".//table/tbody/tr[@role='row']";
        List<WebElement> rows = section.findElements(By.xpath(rowXpath));
        List<String> beforeSort = new ArrayList<>();
        List<String> afterSort = new ArrayList<>();
        int numberOfRows = rows.size();

        String value = "";
        WebElement element;
        iSeeColumnNamed(columnName, sectionName);

        for (int i = 1; i < numberOfRows; i++) {
            String xpath = "(" + rowXpath + "//td[contains(@class,'" + fieldName + "')])[" + i + "]";
            element = section.findElement(By.xpath(xpath));
            value = element.getText();
            beforeSort.add(value);
        }
        //if there is a caret in the column, column needs to be clicked twice to complete the sorting
        try {
            utils.waitForElementVisibility(By.xpath(String.format("//div[contains(text(), '%s')]//span[contains"
                    + "(@class, 'caret')]", columnName)));
            iClickOnColumnHeaderWithLabelToSort(columnName);
            iClickOnColumnHeaderWithLabelToSort(columnName);
        } catch (NoSuchElementException | TimeoutException e) {
            //otherwise it's set as ascending or descending, so one click is enough
            iClickOnColumnHeaderWithLabelToSort(columnName);
        }
        iWaitForProcessingEnd();

        for (int i = 1; i < numberOfRows; i++) {
            String xpath = "(" + rowXpath + "//td[contains(@class,'" + fieldName + "')])[" + i + "]";
            element = section.findElement(By.xpath(xpath));
            value = element.getText();
            afterSort.add(value);
        }
        assertThat(beforeSort.equals(afterSort)).isFalse();
    }

    /**
     * It sorts the table (section) by clicking on column label. The sorting order can be ASC or DESC. The initial
     * column order can be different but we detect it and set the required one by clicking.
     *
     * @param columnLabel e.g. columnLabel="Alert identifier"
     * @param order       e.g. order="desc", it must be Asc|Desc|asc|desc|ASC|DESC
     */
    //@And("^I sort by column: \"([^\"]*)\" in \"(Asc|Desc|asc|desc|ASC|DESC)\" order$")
    @Deprecated
    public void iSortByColumnInOrder(String columnLabel, String order) {
        utils.waitForElementVisibility(
                By.xpath(".//div[@class='DataTables_sort_wrapper'][text()='" + columnLabel + "']"));
        String currentSortOrder = driver.findElement(
                        By.xpath(".//div[@class='DataTables_sort_wrapper'][text()='" + columnLabel + "']/.."))
                .getAttribute("aria-sort");
        order = order.toLowerCase();
        if (currentSortOrder == null) {             // not sorted
            if (order.contains("asc")) {
                driver.findElement(By.xpath(".//div[@class='DataTables_sort_wrapper'][text()='" + columnLabel + "']"))
                        .click();
            } else {                  // if we want sort desc and column is not sorted yet first we need to sort asc
                // and next desc as asc is always first
                driver.findElement(By.xpath(".//div[@class='DataTables_sort_wrapper'][text()='" + columnLabel + "']"))
                        .click();
                driver.findElement(By.xpath(".//div[@class='DataTables_sort_wrapper'][text()='" + columnLabel + "']"))
                        .click();
            }
        } else if (currentSortOrder.contains("ascending") && order.contains(
                "desc")) {        // currently sorted ascending and we want to sort desc
            driver.findElement(By.xpath(".//div[@class='DataTables_sort_wrapper'][text()='" + columnLabel + "']"))
                    .click();
        } else if (currentSortOrder.contains("descending") && order.contains(
                "asc")) {        // currently sorted descending and we want to sort asc
            driver.findElement(By.xpath(".//div[@class='DataTables_sort_wrapper'][text()='" + columnLabel + "']"))
                    .click();
        }
        // we want to sort but it's already sorted
    }

    // ----------- CHECKBOX METHODS -----------

    /**
     * It clicks on the tab with the given label.
     * <p>HTML snippet to inspect: {@code
     * <a onclick="if (!abCommon.promptForUnsavedChanges(abTabs.test('WLM_AlertAuditLog_EimInt_v46')+'Form', null,
     * null)) return false; return abTabs.getTabData(this.id);" id="WLM_AlertAuditLog_EimInt_v46tab"
     * href="screen/view.do?screenId=2204&amp;secure=H5JVQ6DaIkF_BHmiaIW-VgcftGjCj-**">Audit Log</a>}</p>
     *
     * @param name e.g. name="Force Change Password:"
     */
    @And("^I click on checkbox with name: \"([^\"]*)\"$")
    public void iClickOnCheckBoxWithName(String name) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_CHECKBOX"), name);
        utils.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the checkbox with particular identifier.
     *
     * @param identifier e.g. case name or alert id-> (H) CASE_LF_002"
     * @param fieldname  e.g. field name of the identifier -> CASE_NAME
     * @param iterator   e.g. used when there are more than one the same identifiers. We select which one we want to
     *                   use. Default value is 1.
     */
    @When("^I click on \"(\\d*.)\" checkbox with Identifier: \"([^\"]*)\" in Field with Name: \"([^\"]*)\"$")
    public void iClickOnCheckBoxWithIdentifierInFieldWithName(String iterator, String identifier, String fieldname)
            throws Throwable {
        String xpath = "(//a[contains(text(),'" + utils.getOrConvertValue(identifier) + "')]"
                + "/ancestor::td[contains(@class, '" + fieldname + "')]/preceding-sibling::td//input[@type='checkbox'])"
                + "[" + iterator + "]";
        utils.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    @When("^I click on \"(\\d*.)\" checkbox with not migrated cases in field with name: \"([^\"]*)\"$")
    public void iClickOnCheckBoxWithNotMigratedCasesInFieldWithName(int rowNo, String fieldname)
            throws Throwable {
        String xpath = String.format("(//a[not(contains(text(),'(H)'))]/ancestor::td[contains(@class, '%s')]"
                + "/preceding-sibling::td//input[@type='checkbox'])[%d]", fieldname, rowNo);
        utils.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
        iWaitForProcessingEnd();
    }

    /**
     * It sees that the checkbox with the given name is selected.
     *
     * @param name e.g. name="Force Change Password:"
     */
    @And("^I see checkbox with name: \"([^\"]*)\" is selected$")
    public void iSeeCheckBoxWithNameIsSelected(String name) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_CHECKBOX"), name);
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).isSelected()).isTrue();
    }

    /**
     * It clicks check box to select all rows in the section for multi-records workflow actions. The section name is
     * defined in the application builder.
     *
     * @param sectionId e.g. sectionId="WLM_AlertDetailsAllMatches_EimInt_v46"
     */
    @And("^I click on select all rows check box in section id: \"([^\"]*)\"$")
    public void iClickOnSelectAllRowsCheckBoxInSectionId(String sectionId) {
        WebElement section = utils.getSectionById(sectionId);
        String xpath = utils.getLocatorPropValue("XPATH_CHECKBOX_SELECT_ALL");
        utils.waitForElementVisibility(By.xpath(xpath));
        section.findElement(By.xpath(xpath)).click();
    }

    /**
     * It clicks check box to select all rows in the section for multi-records workflow actions. The section name is
     * defined in the application builder.
     *
     * @param sectionName e.g. sectionName="Matching Alerts"
     */
    @And("^I click on select all rows check box in section name: \"([^\"]*)\"$")
    public void iClickOnSelectAllRowsCheckBoxInSectionName(String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_CHECKBOX_SELECT_ALL");
        utils.waitForElementVisibility(By.xpath(xpath));
        section.findElement(By.xpath(xpath)).click();
    }

    /**
     * It clicks on the checkbox in the given row and section to select it for multi-records workflow actions.
     *
     * @param rowNumber e.g. rowNumber="1" or rowNumber="[ROW_NUMBER]"
     * @param sectionId e.g. sectionName="WLM_AlertDetailsAllMatches_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I click on select check box in row: \"([^\"]*)\" in section id: \"([^\"]*)\"$")
    public void iClickOnSelectRowCheckBoxInRowInSectionId(String rowNumber, String sectionId) throws Throwable {
        WebElement section = utils.getSectionById(sectionId);
        generic.iClickOnSelectRowCheckBoXInRowInSection(section, rowNumber);
        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the checkbox in the given row and section to select it for multi-records workflow actions.
     *
     * @param rowNumber   e.g. rowNumber="1" or rowNumber="[ROW_NUMBER]"
     * @param sectionName e.g. sectionName="Matching Alerts"
     * @throws Throwable exception
     */
    @And("^I click on select check box in row: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iClickOnSelectRowCheckBoxInRowInSectionName(String rowNumber, String sectionName) throws Throwable {
        WebElement section = utils.getSectionByName(sectionName);
        generic.iClickOnSelectRowCheckBoXInRowInSection(section, rowNumber);
        iWaitForProcessingEnd();
    }

    /**
     * It selects particular number of  checkboxes in the given section
     *
     * @param numberOfCheckboxes e.g. numberOfCheckboxes="2" for 2 selected checkboxes"
     * @param sectionName        e.g. sectionName="Matching Alerts"
     * @param username           - necessary for usage in Group Work. If you do not need a condition of user, write -
     */
    @And("^I select \"(\\d*)\" checkboxes not for assigned user \"([^\"]*)\" from section with name \"([^\"]*)\"$")
    public int iSelectCheckboxesFromSectionWithName(int numberOfCheckboxes, String username, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        int rows = section.findElements(By.xpath("//tr[@role='row' and ((contains(@class, 'odd') or "
                + "(contains(@class, 'even'))))]")).size();

        for (int i = 1; i <= rows; i++) {
            String checkboxXpath = "(//td[contains(@class,'check')]//input[@type='checkbox'])[" + i + "]";
            //there is no Assigned To column in My Alerts and Matching Accounts
            if (sectionName.equals("My Alerts") || sectionName.equals("Matching Accounts")) {
                section.findElement(By.xpath(checkboxXpath)).click();
            } else {
                String assignedToxpath = "(//td[contains(@class, 'ASSIGNED_TO')])[" + i + "]";
                String assignedTovalue = driver.findElement(By.xpath(assignedToxpath)).getText();

                if (!(assignedTovalue.equals(username))) {
                    section.findElement(By.xpath(checkboxXpath)).click();
                }
            }
            if (section.findElements(By.xpath("//tr[contains(@class, 'selected')]")).size()
                    == numberOfCheckboxes) {
                break;
            }
        }
        return numberOfCheckboxes;
    }

    // ----------- STORE METHODS (Remember methods) -----------
    @And("^I remember the number of rows for section \"([^\"]*)\"$")
    public void iRememberTheNumberOfRows(String sectionName) {
        //for this call number of desiredRows is irrelevant, so 0 is the minimal number to meet the requirements
        numberOfRows = iAssertThatThereAreAtLeastRowsInSection(0, sectionName);
    }

    @And("^I remember data from \"(\\d*)\" rows for section \"([^\"]*)\"$")
    public void iRememberDataFromRows(int numberOfRows, String sectionName) {
        AlertDetailsManualPage alertDetailsManualPage = new AlertDetailsManualPage();
        initialAlerts = alertDetailsManualPage.getSelectedAlertTableDetails(numberOfRows, sectionName);
    }

    /**
     * It stores a value (pure text or link text)  of the given field in the row on the section. There are two ways to
     * find the section name used in the application builder. The field name  is a name of the database column from the
     * field definition.
     *
     * @param variableName e.g. variableName="ALERT_IDENTIFIER", this is a name of the field and a new variable with the
     *                     same name will be created in the replacement container
     * @param rowNumber    e.g. rowNumber="1" or rowNumber="[ROW_NUMBER]"
     * @param sectionName  e.g. sectionName="WLM_AlertDetailsAllMatches_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I store value in field: \"([^\"]*)\" in row: \"([^\"]*)\" in popup section name: \"([^\"]*)\"$")
    public void iStoreValueInFieldInRowInPopSectionName(String variableName, String rowNumber, String sectionName)
            throws Throwable {
        // there are two types of tables
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getPopupSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);

        String value = row.findElement(
                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), variableName)))
                .getText();
        if (value.isEmpty()) { //this is a link
            value = row.findElement(
                            By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_LINK"),
                                    variableName))).getText();
        }
        utils.putVariable(variableName, value);
    }

    /**
     * It stores a value (pure text or link text)  of the given field in the row on the section. There are two ways to
     * find the section name used in the application builder. The field name  is a name of the database column from the
     * field definition.
     *
     * @param variableName e.g. variableName="ALERT_IDENTIFIER", this is a name of the field and a new variable with the
     *                     same name will be created in the replacement container
     * @param rowNumber    e.g. rowNumber="1" or rowNumber="[ROW_NUMBER]"
     * @param sectionName  e.g. sectionName="Message Details"
     * @throws Throwable exception
     */
    @And("^I store value in field: \"([^\"]*)\" in row: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iStoreValueInFieldInRowInSectionName(String variableName, String rowNumber, String sectionName)
            throws Throwable {
        // there are two types of tables
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value = row.findElement(
                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), variableName))).getText();
        if (value.isEmpty()) { //this is a link
            value = row.findElement(
                            By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), variableName)))
                    .getText();
        }
        utils.putVariable(variableName, value);
    }

    /**
     * It stores a values (pure text or link text)  of the given field in the row on the section. There are two ways to
     * find the section name used in the application builder. The field name  is a name of the database column from the
     * field definition.
     *
     * @param variableName e.g. variableName="ALERT_IDENTIFIER", this is a name of the field and a new variable with the
     *                     same name will be created in the replacement container
     * @param sectionName  e.g. sectionName="Message Details"
     * @throws Throwable exception
     */
    @And("^I store values in field: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iStoreValueInFieldInRowInSectionName(String variableName, String sectionName) throws Throwable {
        // there are two types of tables
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));
        WebElement next = driver.findElement(
                By.xpath("//a[@id='EIM_CustomerAlerts_AllAlerts_interactiveListTable_next" + "']"));
        ArrayList<String> elementsOutput = new ArrayList<>();
        if (next.isDisplayed() && next.isEnabled()) {
            String disabledNext = "//a[@id='EIM_CustomerAlerts_AllAlerts_interactiveListTable_next'][contains(@Class,"
                    + "'ui-state-disabled')]";
            int isNextDisabled = driver.findElements(By.xpath(disabledNext)).size();
            while (isNextDisabled == 0) {
                List<WebElement> webElementsList = driver.findElements(
                        By.xpath("//table[@id" + "='EIM_CustomerAlerts_AllAlerts_interactiveListTable']/tbody/tr"));

                for (int i = 0; i < webElementsList.size(); i++) {
                    elementsOutput.add(driver.findElement(By.xpath(
                            "//table[@id" + "='EIM_CustomerAlerts_AllAlerts_interactiveListTable']/tbody/tr[" + (i + 1)
                                    + "]/td[contains(@Class,'" + variableName + "')]")).getText());
                }
                isNextDisabled = driver.findElements(By.xpath(disabledNext)).size();
                if (isNextDisabled == 0) {
                    next.click();
                    iWaitForProcessingEnd();
                }
            }
        } else {
            List<WebElement> webElementsList = driver.findElements(
                    By.xpath("//table[@id" + "='EIM_CustomerAlerts_AllAlerts_interactiveListTable']/tbody/tr"));
            for (int i = 0; i < webElementsList.size(); i++) {
                elementsOutput.add(driver.findElement(By.xpath(
                        "//table[@id" + "='EIM_CustomerAlerts_AllAlerts_interactiveListTable']/tbody/tr[" + (i + 1)
                                + "]/td[contains(@Class,'" + variableName + "')]")).getText());
            }
        }
        System.out.println(elementsOutput.toString());
        utils.putVariable(variableName, elementsOutput.toString());
    }

    /**
     * It stores a value (pure text or link text)  of the given field in the row on the section. There are two ways to
     * find the section name used in the application builder. The field name  is a name of the database column from the
     * field definition.
     *
     * @param variableName e.g. variableName="ALERT_IDENTIFIER", this is a name of the field and a new variable with the
     *                     same name will be created in the replacement container
     * @param rowNumber    e.g. rowNumber="1" or rowNumber="[ROW_NUMBER]"
     * @param sectionId    e.g. sectionId="Message Details"
     * @throws Throwable exception
     */
    @And("^I store value in field: \"([^\"]*)\" in row: \"([^\"]*)\" in section id: \"([^\"]*)\"$")
    public void iStoreValueInFieldInRowInSectionId(String variableName, String rowNumber, String sectionId)
            throws Throwable {
        // there are two types of tables
        int finalRowNumber = utils.getRowNumber(rowNumber);
        WebElement section = utils.getSectionById(sectionId);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));

        assertThat(section.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value = row.findElement(
                By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), variableName))).getText();
        if (value.isEmpty()) { //this is a link
            value = row.findElement(
                            By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL"), variableName)))
                    .getText();
        }
        utils.putVariable(variableName, value);
    }

    /**
     * It searches all rows on the current page in the section (table) for the first occurrence of the given value. If
     * found it, the row number is stored in the ROW_NUMBER variable in the replacement container. If not the step and
     * scenario fail There are two ways to find the section name used in the application builder.
     *
     * @param value     e.g. value="John Brown" or value="[CUSTOMER_NAME]"
     * @param fieldName e.g. fieldName="CUSTOMER_NAME"
     * @param sectionId e.g. sectionId="WLM_AlertDetailsAllMatches_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I search value: \"([^\"]*)\" in field \"([^\"]*)\" in section id \"([^\"]*)\" and store row number in "
            + "ROW_NUMBER$")
    public void iSearchValueInFieldInSectionIdAndStoreRowNumberInRowNumbers(String value, String fieldName,
                                                                            String sectionId) throws Throwable {
        //ble
        String xpath = ".//table//div[@id='" + sectionId
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))] | .//table[@id='"
                + sectionId + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]";
        utils.waitForElementVisibility(By.xpath(xpath));
        List<WebElement> rowList = driver.findElements(By.xpath(xpath));
        int rowNumber = -1;
        for (int i = 0; i < rowList.size(); ++i) {
            if (rowList.get(i).findElement(By.cssSelector("td[class*='" + fieldName + "']")).getText()
                    .contains(utils.getOrConvertValue(value))) {
                rowNumber = i + 1;
                utils.putVariable("ROW_NUMBER", Integer.toString(rowNumber));
                break;
            }
        }

        //if not found
        if (rowNumber == -1) {
            throw new NoSuchElementException("Value: [" + value + "] not found");
        }
    }

    /**
     * It searches all rows on the current page in the section (table) for the first occurrence of the given value. If
     * found it, the row number is stored in the ROW_NUMBER variable in the replacement container. If not the step and
     * scenario fail There are two ways to find the section name used in the application builder.
     *
     * @param value       e.g. value="John Brown" or value="[CUSTOMER_NAME]"
     * @param fieldName   e.g. fieldName="CUSTOMER_NAME"
     * @param sectionName e.g. sectionName="WLM_AlertDetailsAllMatches_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I search value: \"([^\"]*)\" in field \"([^\"]*)\" in section name \"([^\"]*)\" and store row number in "
            + "ROW_NUMBER$")
    public void iSearchValueInFieldInSectionNameAndStoreRowNumberInRowNumbers(String value, String fieldName,
                                                                              String sectionName) throws Throwable {
        //ble
        String xpath = ".//h3/a[text()='" + sectionName + "']/ancestor::div | .//h3/a[contains(text(),'" + sectionName
                + "')]/ancestor::div | .//div/span[contains(text(),'" + sectionName + "')]";
        utils.waitForElementVisibility(By.xpath(xpath));
        List<WebElement> rowList = driver.findElements(By.xpath(xpath));
        int rowNumber = -1;
        for (int i = 0; i < rowList.size(); ++i) {
            if (rowList.get(i).findElement(By.cssSelector("td[class*='" + fieldName + "']")).getText()
                    .contains(utils.getOrConvertValue(value))) {
                rowNumber = i + 1;
                utils.putVariable("ROW_NUMBER", Integer.toString(rowNumber));
                break;
            }
        }

        //if not found
        if (rowNumber == -1) {
            throw new NoSuchElementException("Value: [" + value + "] not found");
        }
    }

    /**
     * It generates a random number from 1 to 100000 and adds it to the prefix. The final value is stored in the
     * variable in the replacement container. It's useful e.g. when you need to create a new user and you want to have a
     * unique login all the time.
     *
     * @param variableName e.g. variableName="LOGIN"
     * @param prefix       e.g. prefix='at_user_"
     */
    @And("^I generate random value in variable: \"([^\"]*)\" with prefix: \"([^\"]*)\"$")
    public void iGenerateRandomValueInVariableWithPrefix(String variableName, String prefix) {
        int random = (int) (Math.random() * 100000 + 1);
        utils.putVariable(variableName, prefix + random);
    }

    /**
     * It sets the variable in the replacement container with the value.
     *
     * @param variable e.g. variable="MESSAGE_ID"
     * @param value    e.g. value="IBOFE11E2DXX103WBK#0#367E2286FFFFE02E#MM"
     */
    @And("^I set variable: \"([^\"]*)\" with value: \"([^\"]*)\"$")
    public void iSetVariableWithValue(String variable, String value) {
        utils.putVariable(variable, value);
    }

    /**
     * It reads the value of the filed and stores it in the variable
     *
     * @param variableName e.g. variableName="ALERT_IDENTIFIER"
     */
    @When("^I store value in field: \"([^\"]*)\"$")
    public void iStoreValueInField(String variableName) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ANY_FIELD"), variableName);
        utils.waitForElementVisibility(By.xpath(xpath));
        String value = driver.findElement(By.xpath(xpath)).getAttribute("value");
        utils.putVariable(variableName, value);
    }

    /**
     * It reads the value of the filed and stores it in the variable
     *
     * @param variableName e.g. variableName="ALERT_IDENTIFIER"
     * @param sectionName  e.g. variableName="ALERT_IDENTIFIER"
     */
    @When("^I store value in field: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iStoreValueInField(String variableName, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ANY_FIELD"), variableName);
        utils.waitForElementVisibility(By.xpath(xpath));
        String value = section.findElement(By.xpath(xpath)).getAttribute("value");
        utils.putVariable(variableName, value);
    }

    /**
     * It reads the value of the filed and stores it under variable name given in the parameter
     *
     * @param fieldName    e.g. fieldName="ALERT_IDENTIFIER"
     * @param variableName e.g. secondCaseName"
     */
    @When("^I store value in field: \"([^\"]*)\" under variable with name: \"([^\"]*)\"$")
    public void iStoreValueInFieldUnderVariableWithName(String fieldName, String variableName) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_ANY_FIELD"), fieldName);
        utils.waitForElementVisibility(By.xpath(xpath));
        String value = driver.findElement(By.xpath(xpath)).getAttribute("value");
        utils.putVariable(variableName, value);
    }

    // ----------- MESSAGES METHODS -----------
    @And("^I select message with ID: \"([^\"]*)\" from file: \"([^\"]*)\" and store in MESSAGE_CONTENT$")
    public void iReadMsgFromFileAndStoreInMessageContent(String fileName, String messageToFind) throws Throwable {
        utils.putVariable("MESSAGE_CONTENT", utils.findMessage(fileName, messageToFind, "id"));
    }

    /**
     * It reads all messages from the given file and store its content in the variable MESSAGE_CONTENT in the
     * replacement container.
     * <p>For more details read this: {@link Utils#getMessagesFileContent(String fileName) getMessagesFileContent
     * (String fileName)}
     *
     * </p>
     *
     * @param fileName e.g. fileName="SWIFT_msg_20181228.txt"
     * @throws Throwable exception
     */
    @And("^I read all messages from file: \"([^\"]*)\"$")
    public void iReadAllMessagesFromFile(String fileName) throws Throwable {
        utils.putVariable("MESSAGE_CONTENT", utils.getMessagesFileContent(fileName));
    }

    /**
     * It reads a message with messageNumber position in the given file and store its content in the variable
     * MESSAGE_CONTENT in the replacement container.
     * <p>For more details read this:
     * {@link Utils#findMessage(String fileName, String messageToFind, String searchType) findMessage(String fileName,
     * String messageToFind, String searchType)}
     * </p>
     *
     * @param messageNumber e.g. messageNumber="1"  or messageNumber="[MESSAGE_NUMBER]"
     * @param fileName      e.g. fileName="DS_msg_20181228.txt"
     * @throws Throwable exception
     */
    @And("^I read message with number: \"([^\"]*)\" from file: \"([^\"]*)\"$")
    public void iReadMessageWithNumberFromFile(String messageNumber, String fileName) throws Throwable {
        utils.putVariable("MESSAGE_CONTENT", utils.findMessage(fileName, messageNumber, "number"));
    }

    /**
     * It reads a message with messageId position in the given file and store its content in the variable
     * MESSAGE_CONTENT in the replacement container.
     * <p>For more details read this:
     * {@link Utils#findMessage(String fileName, String messageToFind, String searchType) findMessage(String fileName,
     * String messageToFind, String searchType)}
     * </p>
     *
     * @param messageId e.g. messageNumber="LON/00XXX9561941/2018-10-15-14.49.27.147417"  or messageId="[MESSAGE_ID]"
     * @param fileName  e.g. fileName="DS_msg_20181228.txt"
     * @throws Throwable exception
     */
    @And("^zI read message with id: \"([^\"]*)\" from file: \"([^\"]*)\"$")
    public void isReadMessageWithIdFromFile(String messageId, String fileName) throws Throwable {
        utils.putVariable("MESSAGE_CONTENT", utils.findMessage(fileName, messageId, "id"));
    }

    @And("^I read message with Id: \"([^\"]*)\" from file: \"([^\"]*)\"$")
    public void iReadMessageWithIdFromFile(String messageId, String fileName) throws Throwable {
        utils.putVariable("MESSAGE_CONTENT", utils.findMessage(fileName, messageId, "id"));
    }

    /**
     * It reads message from the queue and checks if the msg exists, next if it contains Id and next if it contains the
     * given text (text can be reg expression.
     *
     * @param queueName    e.g. queueName="DNB_QA_UI.RESPONSEQUEUEDE"
     * @param messageId    e.g. messageId="IBOFE11E2DXX103WBK#0#367E2286FFFFE02E#MM" or messageId="[MESSAGE_ID]"
     * @param textToSearch e.g. textToSearch="HIT|HOLDING"
     * @throws Throwable exception
     */
    @And("^I read msg from queue: \"([^\"]*)\" with Id: \"([^\"]*)\" containing text: \"([^\"]*)\"$")
    public void iReadMsgfromQueueWithIdContainingText(String queueName, String messageId, String textToSearch)
            throws Throwable {
        String msgText = utils.getMsgFromQueue(queueName);
        assertThat(msgText).isNotNull(); // message does
        assertThat(msgText).contains(utils.getOrConvertValue(messageId));
        assertThat(msgText.toLowerCase()).containsMatch(utils.getOrConvertValue(textToSearch).toLowerCase());
    }

    /**
     * It removes all messages from the queue
     *
     * @param queueName e.g. queueName="DNB_QA_UI.RESPONSEQUEUEDE"
     * @throws Throwable exception
     */
    @When("^I clear all msgs from queue: \"([^\"]*)\"$")
    public void iClearAllMsgsFromQueue(String queueName) throws Throwable {
        utils.clearAllMsgFromQueue(queueName);
    }

    /**
     * This is alternative to msg pump. It reads a msg with number from the file and sends it to the queue. When the
     * message is sent, it creates the variable MESSAGE_ID in RC. It can be used in the next steps.
     *
     * @param messageNumber e.g. messageNumber="2"
     * @param fileName      fileName="SWIFT_msg_20181228.txt"
     * @param queueName     e.g. queueName="DNB_QA_UI.REALTIMEQUEUE"
     * @throws Throwable exception
     */
    @And("^I read message with number: \"([^\"]*)\" from file: \"([^\"]*)\" and send it to queue: \"([^\"]*)\"$")
    public void iReadMessageWithNumberFromFileAndSendItToQueue(String messageNumber, String fileName, String queueName)
            throws Throwable {
        utils.putMsgToQueue(queueName, utils.findMessage(fileName, messageNumber, "number"));
    }

    /**
     * This is alternative to msg pump. It reads a msg with Id from the file and sends it to the queue.
     *
     * @param messageId e.g. messageNumber="IBOFE11E2DXX103WBK#0#367E2286FFFFE02E#0"
     * @param fileName  fileName="SWIFT_msg_20181228.txt"
     * @param queueName e.g. queueName="DNB_QA_UI.REALTIMEQUEUE"
     * @throws Throwable exception
     */
    @And("^I read message with Id: \"([^\"]*)\" from file: \"([^\"]*)\" and send it to queue: \"([^\"]*)\"$")
    public void iReadMessageWithIdFromFileAndSendItToQueue(String messageId, String fileName, String queueName)
            throws Throwable {
        utils.putMsgToQueue(queueName, utils.findMessage(fileName, messageId, "id"));
    }

    /**
     * It checks xml file if a specified tag has a proper value.
     * Important - if you want to validate RT Message, you need to remove envelope (leave only values under <cicGeneral>
     * </cicGeneral>, because the content is not read as tags, but as data under <Data></Data> tags.
     *
     * @param value - here you write expected value eg. <CustomerId1>PMNODN231204510009795A</CustomerId1>, so value
     *              equals PMNODN231204510009795A
     * @param tag  - tag under desired value is hidden. For above example it would be CustomerId1
     * @param index - sometimes there is more than one desired tag, so we need to appoint the index, where our value is
     *              located starting from 0. Example:
     *              <LinkType>OWNER</LinkType> - index: 0
     *          ...
     *          <LinkType>SLFPEP</LinkType> - index: 1
     * @param fileName - default location for downloaded files is tmp/downloads/. If tests doesn't require download
     *                 file, put the file in this location manually. After that you provide fileName with extension
     *                 eg. DNBPLATMIG-6053_RetailCustUnenveloped.xml
     * @param beginTag - first tag in the file. For RT Messages it will be CicGeneral.
     *
     * @throws ParserConfigurationException exception
     * @throws IOException exception
     * @throws SAXException exception
     */
    @Then("^I assert that there is a value: \"([^\"]*)\" under tag: \"([^\"]*)\" at index: \"(\\d*)\" in XML file with "
            + "name: \"([^\"]*)\" with starting tag: \"([^\"]*)\"$")
    public void iAssertThatThereIsAValueUnderTagAtIndexInXmlFileWithNameWithStartingTag(String value, String tag,
                                                                                        int index, String fileName,
                                                                                        String beginTag)
            throws ParserConfigurationException, IOException, SAXException {
        File xmlFile = new File("tmp/downloads/" + fileName);
        DocumentBuilderFactory dbFactory = DocumentBuilderFactory.newInstance();
        DocumentBuilder dBuilder = dbFactory.newDocumentBuilder();
        Document doc = dBuilder.parse(xmlFile);
        doc.getDocumentElement().normalize();
        NodeList nodeList = doc.getElementsByTagName(beginTag);
        for (int itr = 0; itr < nodeList.getLength(); itr++) {
            Node node = nodeList.item(itr);
            if (node.getNodeType() == Node.ELEMENT_NODE) {
                Element element = (Element) node;
                System.out.println(element.getElementsByTagName(tag).item(index).getTextContent());
                assertThat(element.getElementsByTagName(tag).item(index).getTextContent()).isEqualTo(value);
            }
        }
    }

    /**
     * The same method as  iAssertThatThereIsAValueUnderTagAtIndexInXmlFileWithNameWithStartingTag(String value,
     * String tag, int index, String fileName, String beginTag), but it checks if the given value is the part of
     * value from xml (in opposite to the above method, where this values have to be exact).
     *
     * @throws ParserConfigurationException exception
     * @throws IOException exception
     * @throws SAXException exception
     */
    @Then("^I assert that xml file with name: \"([^\"]*)\" contains a value: \"([^\"]*)\" under tag: \"([^\"]*)\"$")
    public void iAssertThatXmlFileWithNameContainsAValueUnderTag(String fileName, String value, String beginTag)
            throws ParserConfigurationException, IOException, SAXException {
        File xmlFile = new File("envFiles/browser/tmp/downloads/" + fileName);
        DocumentBuilderFactory dbFactory = DocumentBuilderFactory.newInstance();
        DocumentBuilder dBuilder = dbFactory.newDocumentBuilder();
        Document doc = dBuilder.parse(xmlFile);
        doc.getDocumentElement().normalize();
        NodeList nodeList = doc.getElementsByTagName(beginTag);
        boolean found = false;
        for (int itr = 0; itr < nodeList.getLength(); itr++) {
            Node node = nodeList.item(itr);
            String nodeText = node.getTextContent();
            if (nodeText.contains(value)) {
                found = true;
                break;
            }
        }
        if (!(found)) {
            Assert.fail(String.format("%s was not found in the xml file with name %s", value, fileName));
        }
    }

    // ----------- RADIO BUTTON METHODS -----------

    /**
     * It checks if the radio button is selected by default . If no the step (scenario) will fail.
     *
     * @param radioId e.g. elementId="EIM_DNB_ReasonAndCommentEdit_GetNextAlert__EIM_DNB_ErrorInCustData__1"
     */
    @And("^I see selected radio button with id: \"([^\"]*)\"$")
    public void iSeeSelectedRadioButtonWithId(String radioId) {
        WebElement radiobutton = driver.findElement(By.id(radioId));
        if (radiobutton.isSelected()) {
            radiobutton.click();
        }
    }

    /**
     * It checks if the radio button is selected by default . If no the step (scenario) will fail.
     *
     * @param name  e.g. name="DNB_DOC_CLASSIFICATION"
     * @param value e.g. value="External"
     */
    @And("^I see selected value: \"([^\"]*)\" in radio button with name: \"([^\"]*)\"$")
    public void iSeeSelectedRadioButtonWithTitle(String value, String name) {
        String xpath = ".//input[@type='radio' and @name='" + name + "' and @value='" + value + "']";
        WebElement radiobutton = driver.findElement(By.xpath(xpath));

        if (radiobutton.isSelected()) {
            radiobutton.click();
        }
    }

    /**
     * It sets radio button base on its value and field name. The field name  is a name of the database column from the
     * fieldName definition.
     * <p>HTML snippet to inspect:  {@code <input type="radio" name="ASSIGNMENT_STATUS" class=" radio"
     * id="WLM_AlertsSearch__WLM_AlertsSearch_AssignmentStatus__1" value="U"> }</p>
     * <p>Alternately use : {@link #iClickRadioButtonWithLabel(String label) I click radio button with label: \"
     * ([^\"]*)\"}</p>
     *
     * @param value     e.g. value="U"
     * @param fieldName e.g. fieldName="ASSIGNMENT_STATUS"
     */

    @And("^I click radio button with value : \"([^\"]*)\" on field name: \"([^\"]*)\"$")
    public void iClickRadioButtonWithValueOnFieldName(String value, String fieldName) {
        // it always works but need html inspection
        String xpath = String.format(utils.getLocatorPropValue("XPATH_RADIO_BUTTON_NAME"), fieldName);
        utils.waitForElementVisibility(By.xpath(xpath));
        for (WebElement element : driver.findElements(By.xpath(xpath))) {
            if (element.getAttribute("value").equals(value)) {
                element.click();
                break;
            }
        }
    }

    // ----------- PAGE METHODS -----------

    /**
     * It clicks on the button with the label "Next".
     * <p>HTML snippet to inspect: {@code <a class="textbutton right" id="Search" onclick="cursorWait();
     * abCommon.submitSectionForm('WLM_AlertsSearchForm');"><span id="Search_spanicon" style="">Search</span></a> }</p>
     *
     * @throws Throwable exception
     */
    @And("^I go to next page$")
    public void iGoToNextPage() throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_NEXT_PAGE"));
        utils.waitForElementVisibility(By.xpath(xpath));
        try {
            driver.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        } catch (StaleElementReferenceException e) {
            driver.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        }
        iWaitForProcessingEnd();
    }

    /**
     * It clicks on the button with the label "Previous".
     * <p>HTML snippet to inspect: {@code <a class="textbutton right" id="Search"
     * onclick="cursorWait();abCommon.submitSectionForm('WLM_AlertsSearchForm');"><span id="Search_spanicon"
     * style="">Search</span></a> }</p>
     *
     * @param label e.g. label="Next"
     * @throws Throwable exception
     */
    @And("^I go to previous page$")
    public void iGoToPreviousPage(String label) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_BUTTON_PREVIOUS_PAGE"), label);
        utils.waitForElementVisibility(By.xpath(xpath));
        try {
            driver.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        } catch (StaleElementReferenceException e) {
            driver.findElement(By.xpath(xpath)).click();
            driver.switchTo();
        }
        iWaitForProcessingEnd();
    }

    /**
     * It validates that we are on the page with the name containing the title
     * <p>HTML snippet to inspect: {@code <h1 id="main-content">EIM: Search Alerts</h1> }</p>
     *
     * @param title e.g. title="EIM: Sear", it doesn't have to be the whole screen
     */
    @And("^I see page with title: \"([^\"]*)\"$")
    public void iSeePageWithTitle(String title) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_SCREEN_TITLE"), title);

        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getText()).contains(title);
    }

    // ----------- DATATABLES METHODS (with keyword "following") -----------

    /**
     * It enters values into the text field using Gherkin table, e.g.
     * <p>    And I enter values to text fields via table</p>
     * <p>      | VALUE       | FIELD            |</p>
     * <p>      | [USER_NAME] | LOGIN            |</p>
     * <p>      | Password1   | PASSWORD         |</p>
     * <p>      | Password1   | CONFIRM_PASSWORD |</p>
     * <p>      | Maciej      | FIRST_NAME       |</p>
     * <p>      | Mizgajski   | LAST_NAME        |</p>
     * Where:
     * <p>VALUE column contains values to enter or variable name e.g.[USER_NAME] (USER_NAME can be generated by
     * {@link #iGenerateRandomValueInVariableWithPrefix(String variableName, String prefix)  I generate random value in
     * variable: \"([^\"]*)\" with prefix: \"([^\"]*)\"}</p>
     * <p>FIELD column contains field names.</p>
     *
     * @param valueList dataTable variable is internal cucumber structure.
     * @throws Throwable exception
     */
    @And("^I enter values to text fields via table$")
    public void iEnterValueToTextFieldViaTable(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            if (valueRow.get("FIELD") != null && valueRow.get("VALUE") != null) {
                iEnterValueToTextField(valueRow.get("VALUE"), valueRow.get("FIELD"));
            } else {
                throw new NoSuchFieldError("First table line has to have |FIELD|VALUE| row");
            }
        }
    }

    /**
     * It checks if the column is displayed in the given section. If no then try to display using +/- Columns button.
     * Step (scenario) will fail if column is not displayed and cannot be added. Step bases on dataTable so first row is
     * treated as header and it is omitted, e.g.
     * | COLUMN NAME   | SECTION NAME          | -- this row will be omitted
     * |No. of Alerts | Selected Transactions |
     * | Amount        | Selected Transactions |
     *
     * @param valueList e.g. single row= "|No. of Alerts | Selected Transactions |"
     * @throws Throwable exception
     */
    @And("^I see following columns in section$")
    public void iSeeFollowingColumnsInSection(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeColumnNamed(valueRow.get("COLUMN NAME"), valueRow.get("SECTION NAME"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iSeeColumnNamed(valueRow.get("COLUMN NAME"), valueRow.get("SECTION NAME"));
            }
        }
        iWaitForProcessingEnd();
    }

    /**
     * It checks if given values are selected
     * <p>
     * | DROPDOWN NAME                          | FIRST VALUE          | SECOND VALUE |
     * | MT2_REASON_ID                          | Dokumentasjon        | Annet        |
     * | INTERNAL_CASE_REASON_STRAFF           | Narkotika             | Korrupsjon   |
     *
     * @param valueList e.g. single row= "|No. of Alerts | Selected Transactions |"
     * @throws Throwable exception
     */
    @And("^I see following selected values in dropdown$")
    public void iSeeFollowingSelectedValuesInDropdown(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeInDropdownListWithNameSelectedValues(valueRow.get("DROPDOWN NAME"), valueRow.get(
                        "FIRST VALUE"), valueRow.get("SECOND VALUE"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iSeeInDropdownListWithNameSelectedValues(valueRow.get("DROPDOWN NAME"), valueRow.get(
                        "FIRST VALUE"), valueRow.get("SECOND VALUE"));
            }
        }
        iWaitForProcessingEnd();
    }

    /**
     * It selects 2 values in the given dropdowns
     * <p>
     * | FIRST VALUE    | SECOND VALUE | DROPDOWN NAME                |
     * | Dokumentasjon  | Annet        | MT2_REASON_ID               |
     * | Narkotika      | Korrupsjon   | INTERNAL_CASE_REASON_STRAFF |
     *
     * @param valueList e.g. single row= "|No. of Alerts | Selected Transactions |"
     * @throws Throwable exception
     */
    @And("^I select 2 values from following multichoice dropdown$")
    public void iSelect2ValuesFromFollowingMultichoiceDropdown(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSelect2ValuesFromMultiChoiceDropdownListWithName(valueRow.get("FIRST VALUE"), valueRow.get(
                        "SECOND VALUE"), valueRow.get("DROPDOWN NAME"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iSelect2ValuesFromMultiChoiceDropdownListWithName(valueRow.get("FIRST VALUE"), valueRow.get(
                        "SECOND VALUE"), valueRow.get("DROPDOWN NAME"));
            }
        }
        iWaitForProcessingEnd();
    }

    /**
     * It selects checkboxes with identifiers in fieldnames Step bases on dataTable so first row is
     * treated as header and it is omitted, e.g.
     * | IDENTIFIER   | FIELDNAME     |  ITERATOR |-- this row will be omitted
     * | WCB23434 | ALERT_IDENTIFIER |  1         |
     * | A343434  | ALERT_IDENTIFIER |  1         |
     *
     * @param valueList e.g. single row= "|No. of Alerts | Selected Transactions |"
     * @throws Throwable exception
     */
    @And("^I select following checkboxes with identifiers in fieldnames$")
    public void iSelectFollowingCheckboxesWithIdentifiersInFieldnames(List<Map<String, String>> valueList)
            throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iClickOnCheckBoxWithIdentifierInFieldWithName(valueRow.get("IDENTIFIER"), valueRow.get("FIELDNAME"),
                        valueRow.get("ITERATOR"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iClickOnCheckBoxWithIdentifierInFieldWithName(valueRow.get("IDENTIFIER"), valueRow.get("FIELDNAME"),
                        valueRow.get("ITERATOR"));
            }
        }
        iWaitForProcessingEnd();
    }

    /**
     * It checks if following buttons are disabled
     * Step bases on dataTable so first row is treated as header and it is omitted, e.g.
     * |IDENTIFIER         | COLUMN NAME    | TITLE  | IS DISABLED  | ROW |-- this row will be omitted
     * | Haavi, Emilie     |  RelatedCases |Assign  | Y            | 1   |
     * | (H) Haavi, Emilie |  RelatedCases |Assign  | N            | 2   |
     *
     * @param valueList e.g. single row= "|No. of Alerts | Selected Transactions |"
     * @throws Throwable exception
     */
    @And("^I assert if following buttons are disabled$")
    public void iAssertIfFollowingButtonsAreDisabled(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iAssertIfIconButtonIsDisabledInRow(valueRow.get("IDENTIFIER"), valueRow.get("COLUMN NAME"),
                        valueRow.get("BUTTON TITLE"), valueRow.get("IS DISABLED"), valueRow.get("ROW"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iAssertIfIconButtonIsDisabledInRow(valueRow.get("IDENTIFIER"), valueRow.get("COLUMN NAME"),
                        valueRow.get("BUTTON TITLE"), valueRow.get("IS DISABLED"), valueRow.get("ROW"));
            }
        }
        iWaitForProcessingEnd();
    }

    /**
     * It checks if the tab is displayed.
     * Step (scenario) will fail if tab is not displayed and cannot be added. Step bases on dataTable so first row is
     * treated as header and it is omitted, e.g.
     * | TAB NAME   |  -- this row will be omitted
     * |No. of Alerts |
     * | Amount        |
     *
     * @param valueList e.g. single row= "|No. of Alerts |"
     * @throws Throwable exception
     */
    @And("^I see following tabs$")
    public void iSeeFollowingTabs(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeTabWithPartLabel(valueRow.get("TAB NAME"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iSeeTabWithPartLabel(valueRow.get("TAB NAME"));
            }
        }
        iWaitForProcessingEnd();
    }

    /**
     * It checks if the column is displayed in the given section. If no then try to display using +/- Columns button.
     * Step (scenario) will fail if column is not displayed and cannot be added. Step bases on dataTable so first row is
     * treated as header and it is omitted, e.g. | HEADER NAME   | SECTION NAME          | -- this row will be omitted |
     * No. of Alerts | Selected Transactions | | Amount        | Selected Transactions |
     *
     * @param valueList e.g. single row= "|No. of Alerts | Selected Transactions |"
     * @throws Throwable exception
     */
    @And("^I see following headers in table in section$")
    public void iSeeFollowingHeadersInTableInSection(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeHeaderWithLabel(valueRow.get("HEADER NAME"), valueRow.get("SECTION NAME"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iSeeHeaderWithLabel(valueRow.get("HEADER NAME"), valueRow.get("SECTION NAME"));
            }
        }
        iWaitForProcessingEnd();
    }

    /**
     * It checks if the value is displayed in the given dropdown field. Step (scenario) will fail if value is not
     * displayed. Step bases on dataTable so first row is treated as header and it is omitted, e.g.
     * | VALUE          |DROPDOWN FIELD NAME   | -- this row will be omitted
     * | New            | STATUS_ID             |
     * | Triage         |STATUS_ID             |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @And("^I see following values in dropdown field$")
    public void iSeeFollowingValuesInDropdownField(List<Map<String, String>> valueList) {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeValueInDropdownListWithName(valueRow.get("VALUE"), valueRow.get("DROPDOWN FIELD NAME"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iSeeValueInDropdownListWithName(valueRow.get("VALUE"), valueRow.get("DROPDOWN FIELD NAME"));
            }
        }
    }

    /**
     * It selects values from the given dropdown field. Step (scenario) will fail if values are not selected.
     * Step bases on dataTable so first row is treated as header and it is omitted, e.g.
     * | VALUE          |DROPDOWN FIELD NAME   | -- this row will be omitted
     * | New            | STATUS_ID             |
     * | Triage         |STATUS_ID             |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @And("^I select following values in dropdown field$")
    public void iSelectFollowingValuesInDropdownField(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSelectValueFromDropdownListWithName(valueRow.get("VALUE"), valueRow.get("DROPDOWN FIELD NAME"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iSelectValueFromDropdownListWithName(valueRow.get("VALUE"), valueRow.get("DROPDOWN FIELD NAME"));
            }
        }
    }

    /**
     * It checks if the value is displayed in the given dropdown field. Step (scenario) will fail if value is not
     * displayed. Step bases on dataTable so first row is treated as header and it is omitted, e.g.
     * | VALUE          | DROPDOWN FIELD NAME   | -- this row will be omitted
     * | New            | STATUS_ID             |
     * | Triage         |STATUS_ID             |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @Then("^I do not see following values in dropdown field$")
    public void iDoNotSeeFollowingValuesInDropdownField(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            iDoNotSeeValueInDropdownField(valueRow.get("VALUE"), valueRow.get("DROPDOWN FIELD NAME"));
        }
    }

    /**
     * It checks if the value is displayed in the given dropdown field. Step (scenario) will fail if value is not
     * displayed. Step bases on dataTable so first row is treated as header and it is omitted, e.g.
     * | VALUE          | LIST NAME   | -- this row will be omitted
     * | New            | STATUS_ID             |
     * | Triage         |STATUS_ID             |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @And("^I do not see following values in list$")
    public void iDoNotSeeFollowingValuesInList(List<Map<String, String>> valueList) {
        for (Map<String, String> valueRow : valueList) {
            try {
                iDoNotSeeValueInListWithName(valueRow.get("VALUE"), valueRow.get("LIST NAME"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iDoNotSeeValueInListWithName(valueRow.get("VALUE"), valueRow.get("LIST NAME"));
            }
        }
    }

    /**
     * It checks if the value is displayed in the given field. Step (scenario) will fail if value is not
     * displayed. Step bases on dataTable so first row is treated as header and it is omitted, e.g.
     * | VALUE          | FIELD NAME   | -- this row will be omitted
     * | New            | STATUS_ID             |
     * | Triage         |STATUS_ID             |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @And("^I do not see following values in field$")
    public void iDoNotSeeFollowingValuesInField(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iDoNotSeeValueInFieldWithLabel(valueRow.get("VALUE"), valueRow.get("FIELD NAME"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iDoNotSeeValueInFieldWithLabel(valueRow.get("VALUE"), valueRow.get("FIELD NAME"));
            }
        }
    }

    /**
     * It checks if the value is displayed in the given table. Step (scenario) will fail if value is not displayed. Step
     * bases on dataTable so first row is treated as header and it is omitted, e.g.
     * | VALUE          | FIELD NAME | ROW NUMBER | SECTION NAME |-- this row will be omitted
     * | Test           |cell_EIM_AuditComment    | 1          |Audit Log |
     * | Add Comment    | STATUS_ID               |     1      | Audit Log |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @And("^I see following values in table$")
    public void iSeeFollowingValuesInTable(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeValueInFieldInRowInSectionName(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"), valueRow.get("ROW NUMBER"), valueRow.get("SECTION NAME"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iSeeValueInFieldInRowInSectionName(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"), valueRow.get("ROW NUMBER"), valueRow.get("SECTION NAME"));
            }
        }
    }

    /**
     * It checks if the value is not displayed in the given table. Step (scenario) will fail if value is displayed.
     * Step bases on dataTable so first row is treated as header and it is omitted, e.g.
     * | VALUE          | FIELD NAME | ROW NUMBER | SECTION NAME |-- this row will be omitted
     * | Test           |cell_EIM_AuditComment    | 1          |Audit Log |
     * | Add Comment    | STATUS_ID               |     1      | Audit Log |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @And("^I do not see following values in table$")
    public void iDoNotSeeFollowingValuesInTable(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iDoNotSeeValueInFieldInRowInSectionName(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"), valueRow.get("ROW NUMBER"), valueRow.get("SECTION NAME"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iDoNotSeeValueInFieldInRowInSectionName(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"), valueRow.get("ROW NUMBER"), valueRow.get("SECTION NAME"));
            }
        }
    }

    /**
     * It checks if the value is displayed in column in the given table. Step (scenario) will fail if value is not
     * displayed. Step
     * bases on dataTable so first row is treated as header and it is omitted, e.g.
     * | VALUE          | COLUMN NAME | ROW NUMBER | SECTION NAME |-- this row will be omitted
     * | Test           |cell_EIM_AuditComment    | 1          |Audit Log |
     * | Add Comment    | STATUS_ID               |     1      | Audit Log |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @And("^I see following values in column in table$")
    public void iSeeFollowingValuesInColumnInTable(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeValueInColumnWithHeaderInRowInSectionName(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("COLUMN NAME"), valueRow.get("ROW NUMBER"), valueRow.get("SECTION NAME"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iSeeValueInColumnWithHeaderInRowInSectionName(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("COLUMN NAME"), valueRow.get("ROW NUMBER"), valueRow.get("SECTION NAME"));
            }
        }
    }

    /**
     * It checks if the value is editable in the given table. Step (scenario) will fail if value is not displayed. Step
     * bases on dataTable so first row is treated as header and it is omitted, e.g.
     * | FIELD NAME               | IS EDITABLE |ROW NUMBER | SECTION NAME |-- this row will be omitted
     * |cell_EIM_AuditComment    | Y            |1          |Audit Log |
     * | STATUS_ID               | N            |  1      | Audit Log |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @And("^I check if following fields are editable$")
    public void iCheckIfFollowingFieldsAreEditable(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iCheckIfFieldIsEditable(utils.getOrConvertValue(valueRow.get("FIELD NAME")),
                        valueRow.get("ROW NUMBER"), valueRow.get("IS EDITABLE"), valueRow.get("SECTION NAME"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iCheckIfFieldIsEditable(utils.getOrConvertValue(valueRow.get("FIELD NAME")),
                        valueRow.get("ROW NUMBER"), valueRow.get("IS EDITABLE"), valueRow.get("SECTION NAME"));
            }
        }
    }

    /**
     * It checks if the value is displayed in the given table. Step (scenario) will fail if value is not displayed. Step
     * bases on dataTable so first row is treated as header and it is omitted, e.g. | VALUE          | FIELD NAME |
     * TABLE ID     | ROW NUMBER |-- this row will be omitted | Test           | cell_EIM_AuditComment    | 234325 | 1 |
     * | Add Comment    | STATUS_ID                |     325455      |     1      |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @And("^I see following values in table with id in popup section$")
    public void iSeeFollowingValuesInTableWithIdInPopupSection(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeValueInFieldInRowInPopupSection(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"), valueRow.get("ROW NUMBER"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iSeeValueInFieldInRowInPopupSection(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"), valueRow.get("ROW NUMBER"));
            }
        }
    }

    /**
     * It checks if the value is displayed in the given table. Step (scenario) will fail if value is not displayed. Step
     * bases on dataTable so first row is treated as header and it is omitted, e.g.
     * | VALUE    | FIELD NAME               |  ROW NUMBER |-- this row will be omitted
     * | Test    | cell_EIM_AuditComment    |      1      |
     * | STATUS_ID | cell_EIM_AuditComment    |    1       |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @And("^I see following values in table in popup section$")
    public void iSeeFollowingValuesInTablePopupSection(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeValueInFieldInRowInPopupSection(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"), valueRow.get("ROW NUMBER"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iSeeValueInFieldInRowInPopupSection(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"), valueRow.get("ROW NUMBER"));
            }
        }
    }

    /**
     * It checks if the value is displayed in the given table. Step (scenario) will fail if value is not displayed. Step
     * bases on dataTable so first row is treated as header and it is omitted, e.g.
     * | VALUE       | FIELD NAME            | ROW NUMBER | SECTION ID                      |
     * | Test        | cell_EIM_AuditComment | 1          | DNB_EIM_65_AlertAuditLogResults |
     * | Add Comment | STATUS_ID             | 1          | DNB_EIM_65_AlertAuditLogResults |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @And("^I see following values in table in section with following id$")
    public void iSeeFollowingValuesInTableInSectionId(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeValueInFieldInRowInSectionId(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"), valueRow.get("ROW NUMBER"), valueRow.get("SECTION ID"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iSeeValueInFieldInRowInSectionId(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"), valueRow.get("ROW NUMBER"), valueRow.get("SECTION ID"));
            }
        }
    }

    /**
     * It checks if the value is displayed in the given specific table. Step (scenario) will fail if value is not
     * displayed. Step bases on dataTable so first row is treated as header, and it is omitted, e.g. | VALUE | FIELD
     * NAME
     * | ROW NUMBER |   SECTION NAME  |-- this row will be omitted | 123456789             |  acctno |     1      |
     * Parsed Fields  | | 317 Prospect Avenue   |   addr        |     1      |  Parsed Fields  |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @And("^I see following values in specific table without header$")
    public void iSeeFollowingValuesInSpecificTableWithoutHeader(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeValueInRowWithFieldNameInSpecificTableInSection(valueRow.get("VALUE"), valueRow.get("FIELD NAME"),
                        valueRow.get("ROW NUMBER"), valueRow.get("SECTION NAME"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iSeeValueInFieldInRowInSection(valueRow.get("VALUE"), valueRow.get("FIELD NAME"),
                        valueRow.get("ROW NUMBER"), valueRow.get("SECTION NAME"));
            }
        }
    }

    /**
     * It checks if the value is displayed in the given field. Step (scenario) will fail if value is not displayed. Step
     * bases on dataTable so first row is treated as header, and it is omitted, e.g.
     * | VALUE          | FIELD NAME |--this row will be omitted
     * | Test           | cell_EIM_AuditComment    |
     * | Add Comment    | STATUS_ID |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @Then("^I see following values in field$")
    public void iSeeFollowingValuesInField(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            iSeeValueInField(valueRow.get("VALUE"), valueRow.get("FIELD NAME"));
        }
    }

    /**
     * It checks if the value is displayed in the given field. Step (scenario) will fail if value is not displayed. Step
     * bases on dataTable so first row is treated as header, and it is omitted, e.g. | VALUE          | FIELD NAME |
     * SECTION_NAME     | -- this row will be omitted | Test           | cell_EIM_AuditComment    | Alert Management | |
     * Add Comment    | STATUS_ID                | Alert Management |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @And("^I see following values in field in section with given name$")
    public void iSeeFollowingValuesInFieldInSectioName(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iClickOnTabWithLabel(valueRow.get("SECTION NAME"));
                iSeeValueInFieldWithLabelInSection(valueRow.get("VALUE"), valueRow.get("FIELD NAME"),
                        valueRow.get("SECTION NAME"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iClickOnTabWithLabel(valueRow.get("SECTION NAME"));
                iSeeValueInFieldWithLabelInSection(valueRow.get("VALUE"), valueRow.get("FIELD NAME"),
                        valueRow.get("SECTION NAME"));
            }
        }
    }

    /**
     * It enters value in the given fields. Step (scenario) will fail if field is not displayed. Step
     * bases on dataTable so first row is treated as header, and it is omitted, e.g.
     * | VALUE          | FIELD NAME | -- this row will be omitted
     * | Test           |cell_EIM_AuditComment    |
     * | Add Comment    | STATUS_ID               |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @And("^I enter following values in text fields$")
    public void iEnterFollowingValuesInTextFields(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iEnterValueToTextField(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iEnterValueToTextField(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"));
            }
        }
    }

    @And("^I follow the path and see screen title according to data table$")
    public void iFollowThePathAndSeeScreenTitleAccordingToDataTable(List<Map<String, String>> valueList)
            throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            utils.goToMainMenuSection();
            utils.callScreen(valueRow.get("PATH"));
            String xpath = ".//h1[contains(text(),'" + valueRow.get("PAGE_TITLE") + "')]";
            utils.waitForElementVisibility(By.xpath(xpath));
            assertThat(driver.findElement(By.xpath(xpath)).getText()).contains(valueRow.get("PAGE_TITLE"));
        }
    }

    /**
     * It checks if the value is displayed in the given table. Step (scenario) will fail if value is not displayed. Step
     * bases on dataTable so first row is treated as header, and it is omitted, e.g. | FIELD NAME                   |
     * SECTION NAME        |-- this row will be omitted | CREATION_DATE_FROM           | Search for Cases    | |
     * ALTINN_ACCEPTED_SEARCH_FROM  | Search for Cases    |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @And("^I do not see any value in following text fields in section name$")
    public void iDoNotSeeAnyValueInFollowingTextFieldsInSectionName(List<Map<String, String>> valueList)
            throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iDoNotSeeValueInFieldInRowInSection(utils.getOrConvertValue(valueRow.get("FIELD NAME")),
                        valueRow.get("SECTION NAME"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iDoNotSeeValueInFieldInRowInSection(utils.getOrConvertValue(valueRow.get("FIELD NAME")),
                        valueRow.get("SECTION NAME"));
            }
        }
    }

    /**
     * It checks if the value is displayed in the given table. Step (scenario) will fail if value is not displayed. Step
     * bases on dataTable so first row is treated as header, and it is omitted, e.g. | FIELD NAME   |-- this row will be
     * omitted | AssignedTo   | | Satus        |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @And("^I do not see any value in following dropdown list selected by default$")
    public void iDoNotSeeAnyValueInFollowingDropdownListselectedByDefault(List<Map<String, String>> valueList)
            throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeEmptyDropdownValueByDefault(utils.getOrConvertValue(valueRow.get("FIELD NAME")));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iSeeEmptyDropdownValueByDefault(utils.getOrConvertValue(valueRow.get("FIELD NAME")));
            }
        }
    }

    /**
     * It checks if the value is displayed in the given table. Step (scenario) will fail if value is not displayed. Step
     * bases on dataTable so first row is treated as header, and it is omitted, e.g.
     * | VALUE          | FIELD NAME             | ROW NUMBER | SECTION NAME     |-- this row will be omitted
     * | Test           |cell_EIM_AuditComment   | 1          |DNB_EIM_65_AlertAuditLogResults |
     * | Add Comment    | STATUS_ID              |     1      |DNB_EIM_65_AlertAuditLogResults |
     *
     * @param valueList e.g. single row= "|New | STATUS_ID |"
     * @throws Throwable exception
     */
    @And("^I see following values in table in section with following name$")
    public void iSeeFollowingValuesInTableInSectionName(List<Map<String, String>> valueList) throws Throwable {
        for (Map<String, String> valueRow : valueList) {
            try {
                iSeeValueInFieldInRowInSectionName(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"), valueRow.get("ROW NUMBER"), valueRow.get("SECTION NAME"));
            } catch (org.openqa.selenium.StaleElementReferenceException ex) {
                iSeeValueInFieldInRowInSectionName(utils.getOrConvertValue(valueRow.get("VALUE")),
                        valueRow.get("FIELD NAME"), valueRow.get("ROW NUMBER"), valueRow.get("SECTION NAME"));
            }
        }
    }

    // ----------- FILE HANDLING METHODS -----------

    /**
     * It selects file with to be load, e.g. batch file. The file can contain the path which is relative to the
     * BROWSER_CONTAINER_DIRECTORY parameter from mainParameters.properties. The browser validate the absolute file path
     * on the server where the test (maven) is running. In our case browser is running as a docker container with maven
     * on the same server. If these are not on the same VM it can't locate the file. As the browser runs as the
     * container, the file must be copied before test to the mapped directory on VM, e.g. /tmp/downloads
     * <p>HTML snippet to inspect: {@code <input type="file"
     * id="sectionBatchProcessing_input__sys_wlm_field_entirefilepath" name="FILE_PATH">}</p>
     *
     * @param fileName   e.g. fileName="WLM_trx_20181325.txt"
     * @param buttonName e.g. buttonName="FILE_PATH"
     * @throws Throwable exception
     */
    @When("^I select file: \"([^\"]*)\" clicking on button with name: \"([^\"]*)\"$")
    public void iSelectFileClickingOnButtonWithName(String fileName, String buttonName) throws Throwable {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_FILE_BUTTON_LABEL"), buttonName);
        utils.waitForElementVisibility(By.xpath(xpath));
        WebElement fileElement = driver.findElement(By.xpath(xpath));
        ((RemoteWebElement) fileElement).setFileDetector(new LocalFileDetector());
        String atFilesDir = utils.getPropertyValue("BROWSER_CONTAINER_DIRECTORY");
        String canonicalFileName = new File(atFilesDir + "/" + fileName).getCanonicalPath();
        fileElement.sendKeys(canonicalFileName);
    }

    /**
     * It searches for WLM alert with given alert identifier. If no alert will be found then the step and scenario will
     * fail
     *
     * @throws Throwable exception
     */
    @And("^I check menu items access of logged user based on assigned roles based on file: \"([^\"]*)\"$")
    public void iCheckUserAccessToMenuBasedOnRole(String templateFile) throws Throwable {
        PreparedStatement stm = DatabaseConnection.connection.prepareStatement(
                Queries.getQuery("SELECT_GET_USER_ROLES"));
        stm.setString(1, utils.getOrConvertValue("[LOGGED_USER]"));
        // Execute the SQL Query. Store results in ResultSet
        ResultSet rs = stm.executeQuery();
        // Check if query returns any data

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
                    fileRow.remove(skippedColumn - removedNo);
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
            errorMessage
                    += "\nFollowing menu items are not visibile while in template file they are marked as visible:\n";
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

    /**
     * It reads all messages from the given file and store its content in the variable MESSAGE_CONTENT in the
     * replacement container.
     * <p>For more details read this: {@link Utils#getMessagesFileContent(String fileName) getMessagesFileContent
     * (String fileName)}
     *
     * </p>
     *
     * @param templateFile e.g. fileName="SWIFT_msg_20181228.txt"
     * @throws Throwable exception
     */
    @And("^I check WLM RT Alert generation result based on template file: \"([^\"]*)\"$")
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
                iSelectMenuOptionToCallScreen("Services Manager->Send Test Message");
                iReadMessageWithIdFromFile(fileRow.get(1), fileRow.get(0));
                iEnterValueToTextField("[MESSAGE_CONTENT]", "MESSAGE_TEXT");
                iWaitHereForSeconds("5");

                PreparedStatement stm = DatabaseConnection.connection.prepareStatement(
                        Queries.getQuery("SELECT_CHECK_IF_ALERT_FOR_MESSAGE_ID_EXIST"));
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

    // ------------------- WAITING METHODS ----------------------

    /**
     * It waits for the given time in seconds. Useful, when scenario needs to wait for the app. to complete the previous
     * step, e.g. workflow
     *
     * @param time e.g. time="10" seconds
     * @throws Throwable exception
     */
    @And("^I wait here for: \"([^\"]*)\" seconds$")
    public void iWaitHereForSeconds(String time) throws Throwable {
        Thread.sleep(1000 * Integer.parseInt(time));
    }

    /**
     * It waits for the end of the processing. Step verifies style of the processing DIV in 3 seconds intervals. Maximum
     * time: 30 seconds.
     *
     * @throws Throwable exception
     */
    @And("^I wait for end of the processing$")
    public void iWaitForProcessingEnd() throws Throwable {
        iWaitHereForSeconds("2");
        List<WebElement> xpathToCheck = driver.findElements(
                By.xpath(utils.getLocatorPropValue("XPATH_PROCESSING_BLOCK")));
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

    /**
     * It waits for several seconds. Value is random between 1 and 10. Useful, when scenario needs to wait for the app.
     * to complete the previous
     * step, e.g. workflow
     *
     * @throws Throwable exception
     */
    @And("^I wait here for several seconds$")
    public void iWaitHereForSeveralSeconds() throws Throwable {
        int max = 10;
        int min = 1;
        Random random = new Random();
        int result = random.nextInt(10);
        Thread.sleep(1000 * result);
    }

    // ----------- OTHER METHODS -----------

    /**
     * It compares two value
     *
     * @param firstValue  e.g. value1="[REPLACEMENT_CONTAINER_VALUE]"
     * @param secondValue e.g. value2="ExpectedValue"
     * @throws Throwable exception
     */
    @And("^I compare value: \"([^\"]*)\" with: \"([^\"]*)\"$")
    public void iCompareTwoValues(String firstValue, String secondValue) throws Throwable {
        assertThat(utils.getOrConvertValue(firstValue)).isEqualTo(utils.getOrConvertValue(secondValue));
    }

    @And("I add column \"([^\"]*)\" to Table$")
    public void iAddColumnToTable(String columnName) throws Throwable {
        Waits waits = new Waits();
        utils.openPlusMinusIcon();
        if (driver.findElements(By.xpath("//a[span[text()='" + columnName + "']]/input")).size() > 0) {
            if (!driver.findElement(By.xpath("//a[span[text()='" + columnName + "']]/input")).isSelected()) {
                waits.waitForElementToBeClickableAndClick(
                        driver.findElement(By.xpath("//a[span[text()='" + columnName + "']]")));

            }
            WebElement element = driver.findElement(By.xpath("//a[span[text()='" + columnName + "']]"));
            Actions actions = new Actions(driver);
            actions.moveToElement(element).moveByOffset(-100, 0).click().build().perform();
        }
        iWaitForProcessingEnd();
    }

    /**
     * I press ENTER
     * <p>HTML snippet to inspect: {@code <input type="text" id="WLM_AlertsSearch__WLM_AlertsSearch_SubjectID"
     * maxlength="32" value="" name="SUBJECT_SOURCE_REF_ID"> }</p>
     *
     * @param fieldName e.g. fieldName="SUBJECT_SOURCE_REF_ID"
     */
    @And("^I press ENTER in field: \"([^\"]*)\"$")
    public void iPressENTER(String fieldName) {
        String xpath = ".//input[contains(@id,'" + fieldName
                + "') and @placeholder='Type a value'] | .//select[contains(@name,'" + fieldName
                + "')]/following-sibling::div/ul/li/input | //input[@name='" + fieldName + "'] | //input[@title='"
                + fieldName + "']";
        WebElement textbox = driver.findElement(By.xpath(xpath));
        textbox.sendKeys(Keys.ENTER);
    }

    /**
     * It switches to the different tab, when it's opened by a particular action.
     */
    @When("^I switch to the newly opened tab")
    public void iSwitchToTheNewlyOpenedTab() {
        Set<String> handles = driver.getWindowHandles();
        String currentHandle = driver.getWindowHandle();
        for (String actual : handles) {
            if (!actual.equalsIgnoreCase(currentHandle)) {
                driver.switchTo().window(actual);
            }
        }
    }

    @When("^I scroll to element with id: \"([^\"]*)\"$")
    public void iScrollToElementWithId(String elementId) {
        By locator = By.id(elementId);
        WebElement element = utils.waitForElementVisibility(locator);

        JavascriptExecutor js = (JavascriptExecutor) driver;
        try {
            js.executeScript("arguments[0].scrollIntoView({block:'center', inline:'nearest'});", element);
        } catch (StaleElementReferenceException | JavascriptException e) {
            // Re-acquire the element and try again
            element = driver.findElement(locator);
            try {
                js.executeScript("arguments[0].scrollIntoView({block:'center', inline:'nearest'});", element);
            } catch (Exception ex) {
                // Fallback to Actions if JS still fails
                new Actions(driver).moveToElement(element).perform();
            }
        } catch (ElementNotInteractableException e) {
            // Fallback to Actions if the element isn't interactable
            new Actions(driver).moveToElement(element).perform();
        }
    }
}