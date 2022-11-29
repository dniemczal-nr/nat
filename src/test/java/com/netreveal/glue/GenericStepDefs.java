package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.*;
import cucumber.api.DataTable;
import cucumber.api.java.en.And;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.StaleElementReferenceException;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.Select;

import java.io.File;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.*;
import java.util.concurrent.TimeUnit;

import static com.google.common.truth.Truth.assertThat;

/**
 * @author BAE Systems (Maciej Mizgajski)
 * @version 1.0 for APPS 4.8
 * @since 2018
 */

public class GenericStepDefs extends BasePage<GenericStepDefs> {

    private CommonNetRevealPage commonNetRevealPage;
    private Waits waits = new Waits();
    private Utils utils;

    public GenericStepDefs() {
        this.utils = new Utils();
    }

    @Given("^I open environment$")
    public void iOpenEnvironment() {
        String environment = System.getProperty("env");
        driver.get(environment);
    }

    @When("^I log into application by login: \"(.*)\" and password: \"(.*)\"$")
    public void iLogIntoApplicationByLoginAndPassword(String login, String password) throws Throwable {
        driver.findElement(By.id("username")).sendKeys(login);
        driver.findElement(By.id("password")).sendKeys(password);
        driver.findElement(By.id("loginButton")).click();
    }

    @When("^I try tp log into application by login: \"(.*)\" and password: \"(.*)\"$")
    public void iTryToLogIntoApplicationByLoginAndPassword(String login, String password) throws Throwable {
        int loginAtempts = 0;
        do {
            loginAtempts++;
            iSetVariableWithValue("LOGGED_USER", utils.getOrConvertValue(login).toLowerCase());

            PreparedStatement stm = DatabaseConnection.connection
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

    @And("^I select menu option: \"(.*)\" to call screen")
    public void iSelectMenuOptionToCallPage(String menuItem) throws Throwable {
        utils.goToMainMenuSection();
        utils.callScreen(menuItem);
    }

    @Then("^I am on login page$")
    public void iAmOnLoginPage() {
        String xpath = "//body[@class='loginPage']/h1";
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getText()).contains("Login");
    }

    @And("^I see page with title: \"(.*)\"$")
    public void iSeePageWithTitle(String title) {
        String xpath = ".//h1[contains(text(),'" + title + "')]";
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getText()).contains(title);
    }

    @And("^I enter value: \"(.*)\" to text filed: \"(.*)\"$")
    public void iEnterValueToTextFiled(String value, String fieldName) throws Throwable {
        String xpath = "//input[@type!='hidden'][@name='" + fieldName + "'] | .//textarea[@name='"
                + fieldName + "']";
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).clear();
        driver.findElement(By.xpath(xpath)).sendKeys(utils.getOrConvertValue(value));
    }

    @And("^I click element by id: \"(.*)\"$")
    public void iClickElementById(String elementId) {
        waits.waitForElementVisibility(By.id(elementId));
        driver.findElement(By.id(elementId)).click();
    }

    @And("^I click on link with text: \"(.*)\"$")
    public void iClickOnLinkWithText(String linkText) throws Throwable {
        try {
            driver.manage().timeouts().implicitlyWait(3, TimeUnit.SECONDS);
            WebElement filter = driver.findElement(By.xpath("//input[contains(@class, \"il_filter\")]"));
            waits.waitForElementToBeClickableAndClick(filter);
            filter.sendKeys(linkText);
            waits.waitForElementVisibility(By.partialLinkText(utils.getOrConvertValue(linkText)));
            driver.findElement(By.partialLinkText(utils.getOrConvertValue(linkText))).click();
        } catch (StaleElementReferenceException exeption) {
            driver.manage().timeouts().implicitlyWait(3, TimeUnit.SECONDS);
            WebElement filter = driver.findElement(By.xpath("//input[contains(@class, \"il_filter\")]"));
            waits.waitForElementToBeClickableAndClick(filter);
            filter.sendKeys(linkText);
            waits.waitForElementVisibility(By.partialLinkText(utils.getOrConvertValue(linkText)));
            driver.findElement(By.partialLinkText(utils.getOrConvertValue(linkText))).click();
        }
    }

    @And("^I select value: \"(.*)\" from dropdown list with name: \"(.*)\"$")
    public void iSelectValueFromDropdownListWithName(String value, String listName) throws Throwable {
        waits.waitForElementVisibility(By.name(listName));
        Select ddList = new Select(driver.findElement(By.cssSelector("select[name='" + listName + "']")));
        ddList.selectByVisibleText(utils.getOrConvertValue(value));
    }

    @And("^I select values: \"(.*)\" from multi-choice list with name: \"(.*)\"$")
    public void iSelectValuesFromListWithName(String values, String listName) throws Throwable {
        waits.waitForElementVisibility(By.name(listName));
        List<String> valueList = new ArrayList<String>(Arrays.asList(values.split("\\|")));
        Select List = new Select(driver.findElement(By.cssSelector("select[name='" + listName + "']")));
        for (String singleValue : valueList) {
            List.selectByVisibleText(utils.getOrConvertValue(singleValue));
        }
    }

    @And("^I hover over element with title: \"(.*)\"$")
    public void iHoverOverElementById(String title) throws Throwable {
        String css = "a[title='" + title + "']>img[alt='" + utils.getOrConvertValue(title) + "']";
        waits.waitForElementVisibility(By.cssSelector(css));
        WebElement element = driver.findElement(By.cssSelector(css));
        Actions action = new Actions(driver);
        action.moveToElement(element).pause(3000).perform();
    }

    @And("^I click button with label: \"(.*)\"$")
    public void iClickButtonWithLabel(String label) {
        String xpath = ".//span[text()='" + label + "']";
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
    }

    @And("^I click section with label: \"(.*)\"$")
    public void iClickSectionWithLabel(String label) {
        String xpath = ".//span[@class='SectionDivider '][text()='" + label + "']/../a";
        waits.waitForElementVisibility(By.xpath(xpath));
        //click only if the section is closed
        if (driver.findElement(By.xpath(xpath + "/img")).getAttribute("src").contains("plus.gif")) {
            driver.findElement(By.xpath(xpath)).click();
        }
    }

    @And("^I click element with label: \"(.*)\"$")
    public void iClickElementWithLabel(String label) {
        String xpath = ".//a/span[text()='" + label + "']";
        waits.waitForElementVisibility(By.xpath(xpath));
        Actions action = new Actions(driver);
        action.moveToElement(driver.findElement(By.xpath(xpath))).click().perform();
    }

    @And("^I see at least: \"(.*)\" rows in section: \"(.*)\"$")
    public void iSeeAtLeastRowsInSection(String rowNumber, String sectionName) {
        String xpath = ".//table//div[@id='" + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))]"
                + "[not(contains(@id,'Limiter'))] | .//table[@id='" + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]";
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElements(By.xpath(xpath)).size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    @And("^I click on link in row: \"(.*)\" in field \"(.*)\" in section: \"(.*)\"$")
    public void iClickOnLinkInRowInFieldInSection(String rowNumber, String field, String sectionName) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        // there are (AT LEAST) two types of lists with different header so need to handle both with xpath
        String xpathRows = ".//table//div[@id='" + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))]"
                + "[not(contains(@id,'Limiter'))] | .//table[@id='" + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]";
        waits.waitForElementVisibility(By.xpath(xpathRows));
        assertThat(driver.findElements(By.xpath(xpathRows)).size()).isAtLeast(finalRowNumber);
        WebElement row = driver.findElements(By.xpath(xpathRows)).get(finalRowNumber - 1);
        row.findElement(By.cssSelector("td[class*='" + field + "']>a")).click();
    }

    @And("^I click radio button with label: \"(.*)\"$")
    public void iClickRadioButtonWithLabel(String label) {
        // sometimes it doesn't work due to the bad html format,if so use the step with field and value
        String xpath = ".//input[@type='radio']/following-sibling::label[text()='" + label + "']";
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
    }

    @And("^I click icon button with hint: \"(.*)\"$")
    public void iClickIconButtonWithHint(String hint) {
        try {
            //first search by title
            waits.waitForElementVisibility(By.cssSelector("a[class^='iconbutton'][title='" + hint + "'"));
            driver.findElement(By.cssSelector("a[class^='iconbutton'][title='" + hint + "'")).click();
        } catch (TimeoutException e) {
            // if doesn't exist I try by alt
            driver.findElement(By.cssSelector("a[class^='iconbutton'][alt='" + hint + "'")).click();
        }
    }

    @When("^I click on tab with label: \"(.*)\"$")
    public void iClickOnTabWithLabel(String label) {
        String xpath = ".//a[contains(@id, 'tab')][contains(text(),'" + label + "')]";
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
    }

    @When("^I click on select all rows check box in section: \"(.*)\"$")
    public void iClickOnSelectAllRowsCheckBoxInSection(String sectionName) {
        String xpath = ".//table//div[@id='" + sectionName + "']//input[@class='checkAll']";
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
    }

    @When("^I click on select check box in row: \"(.*)\" in section: \"(.*)\"$")
    public void iClickOnSelectRowCheckBoXInRowInSection(String rowNumber, String sectionName) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        String xpath = ".//table//div[@id='" + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))]"
                + "[not(contains(@id,'Limiter'))] | .//table[@id='" + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]";
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = driver.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        row.findElement(By.xpath(".//input[@type='checkbox']")).click();
    }

    @Then("^I see value: \"(.*)\" in field: \"(.*)\"$")
    public void iSeeValueInFieldWithLabel(String value, String fieldName) throws Throwable {
        String xpath = ".//input[@name='" + fieldName + "']";
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getAttribute(value)).contains(utils.getOrConvertValue(value));
    }

    @And("^I store value in field: \"(.*)\" in row: \"(.*)\" in section: \"(.*)\"$")
    public void iStoreValueInFieldInRowInSection(String variableName, String rowNumber,
                                                 String sectionName) throws Throwable {
        // there are two types of tables
        int finalRowNumber = utils.getRowNumber(rowNumber);
        String xpath = ".//table//div[@id='" + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))]"
                + "[not(contains(@id,'Limiter'))] | .//table[@id='" + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]";
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = driver.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value = row.findElement(By.cssSelector("td[class*='" + variableName + "']")).getText();
        if (value.isEmpty()) { //this is a link
            value = row.findElement(By.cssSelector("td[class*='" + variableName + "']>a")).getText();
        }
        utils.putVariable(variableName, value);
    }

    @When("^I click button to move from left to right$")
    public void iClickButtonToMoveFromLeftToRigth() {
        waits.waitForElementVisibility(By.cssSelector("input[alt='Move option to the right select list']"));
        driver.findElement(By.cssSelector("input[alt='Move option to the right select list']")).click();
    }

    @When("^I see value: \"(.*)\" in field: \"(.*)\" in row: \"(.*)\" in section: \"(.*)\"$")
    public void iSeeValueInFieldInRowInSection(String expectedValue, String fieldName,
                                               String rowNumber, String sectionName) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        String xpath = ".//table//div[@id='" + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))]"
                + "[not(contains(@id,'Limiter'))] | .//table[@id='" + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]";
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = driver.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value = row.findElement(By.cssSelector("td[class*='" + fieldName + "']")).getText();
        assertThat(value).contains(utils.getOrConvertValue(expectedValue));
    }

    @When("^I wait here for: \"(.*)\" seconds$")
    // Why would you ever do that?!
    public void iWaitHereForSeconds(String time) throws Throwable {
        Thread.sleep(1000 * Integer.parseInt(time));
    }

    @When("^I see value: \"(.*)\" in cell: \"(.*)\" in row: \"(.*)\" in section: \"(.*)\"$")
    public void iSeeValueInCellInRowInSection(String expectedValue, String cellNumber,
                                              String rowNumber, String sectionName) throws Throwable {
        // there are two types of tables, need to handle both in xpath
        int finalRowNumber = utils.getRowNumber(rowNumber);
        String xpath = ".//table//div[@id='" + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))]"
                + "[not(contains(@id,'Limiter'))] | .//table[@id='" + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]";
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElements(By.xpath(xpath)).size()).isAtLeast(finalRowNumber);
        WebElement row = driver.findElements(By.xpath(xpath)).get(finalRowNumber - 1);
        String value = row.findElement(By.xpath(".//td[position()=" + Integer.parseInt(cellNumber) + "]")).getText();
        if (expectedValue.contains("%")) {
            assertThat(value).contains(utils.getOrConvertValue(expectedValue));
        } else {
            assertThat(value).isEqualTo(utils.getOrConvertValue(expectedValue));
        }
    }

    @When("^I click radio button with value : \"(.*)\" on field name: \"(.*)\"$")
    public void iClickRadioButtonWithValueOnFieldName(String value, String fieldName) {
        // it always works but need html inspection
        String xpath = ".//input[@type='radio'][@value='" + value + "'][@name='" + fieldName + "']";
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();

    }

    @When("^I search value: \"(.*)\" in field \"(.*)\" in in section \"(.*)\" "
            + "and store row number in ROW_NUMBER$")
    public void iSearchValueInFieldInInSectionAndStoreRowNumber(String value, String fieldName,
                                                                String sectionName) throws Throwable {
        String xpath = ".//table//div[@id='" + sectionName + "']//tbody/tr[not(contains(@id,'HeaderRow'))]"
                + "[not(contains(@id,'Limiter'))] | .//table[@id='" + sectionName
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]";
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
        //if not found
        if (rowNumber == -1) {
            throw new NoSuchElementException("Value: [" + value + "] not found");
        }
    }

    @When("^I generate random value in variable: \"(.*)\" with prefix: \"(.*)\"$")
    public void iGenerateRandomValueInVariableWithPrefix(String variableName, String prefix) {
        int random = (int) (Math.random() * 100000 + 1);
        utils.putVariable(variableName, prefix + Integer.toString(random));
    }

    @When("^I enter values to text fields via table$")
    public void iEnterValueToTextFiledViaTable(DataTable dataTable) throws Throwable {
        List<Map<String, String>> valueList = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> valueRow : valueList) {
            if (valueRow.get("FIELD") != null && valueRow.get("VALUE") != null) {
                waits.waitForElementVisibility(By.name(valueRow.get("FIELD")));
                driver.findElement(By.name(valueRow.get("FIELD"))).clear();
                driver.findElement(By.name(valueRow.get("FIELD")))
                        .sendKeys(utils.getOrConvertValue(valueRow.get("VALUE")));
            } else {
                throw new NoSuchFieldError("First table line has to have |FIELD|VALUE| row");
            }
        }
    }

    @When("^I select file: \"(.*)\" clicking on button with name: \"(.*)\"$")
    public void iSelectFileClickingOnButtonWithName(String fileName, String buttonName) throws Throwable {
        waits.waitForElementVisibility(By.xpath(".//input[@type='file'][@name='" + buttonName + "']"));
        String atFilesDir = utils.getPropertyValue("BROWSER_CONTAINER_DIRECTORY");
        String canonicalFileName = new File(atFilesDir + "/" + fileName).getCanonicalPath();
        WebElement fileElement = driver.findElement(By.xpath(".//input[@type='file'][@name='" + buttonName + "']"));
        fileElement.sendKeys(canonicalFileName);
    }

    @When("^I sort by column: \"(.*)\" in \"(Asc|Desc|asc|desc|ASC|DESC)\" order$")
    public void iSortByColumnInOrder(String columnLabel, String order) {
        String columnLabelXpath = ".//div[@class='DataTables_sort_wrapper'][text()='";
        waits.waitForElementVisibility(By.xpath(".//div[@class='DataTables_sort_wrapper'][text()='"
                + columnLabel + "']"));
        String currentSortOrder = driver.findElement(By.xpath(columnLabelXpath + columnLabel
                + "']/..")).getAttribute("aria-sort");
        order = order.toLowerCase();
        if (currentSortOrder == null) {
            if (order.contains("asc")) {
                driver.findElement(By.xpath(columnLabelXpath + columnLabel + "']")).click();
            } else {
                driver.findElement(By.xpath(columnLabelXpath + columnLabel + "']")).click();
                driver.findElement(By.xpath(columnLabelXpath + columnLabel + "']")).click();
            }
        } else if (currentSortOrder.contains("ascending") && order.contains("desc")) {
            driver.findElement(By.xpath(columnLabelXpath + columnLabel + "']")).click();
        } else if (currentSortOrder.contains("descending") && order.contains("asc")) {
            driver.findElement(By.xpath(columnLabelXpath + columnLabel + "']")).click();
        }
        utils.waitForTableProcessingToFinish();
    }

    @When("^I select value: \"(.*)\" from multi-choice dropdown list with name: \"(.*)\"$")
    public void iSelectValueFromMultiChoiceDropdownListWithName(String value, String listName) throws Throwable {
        waits.waitForElementVisibility(By.xpath(".//select[@name='" + listName
                + "']/following-sibling::div//input[@type='text']"));
        // need to drop down list first
        driver.findElement(By.xpath(".//select[@name='" + listName
                + "']/following-sibling::div//input[@type='text']")).click();
        driver.findElement(By.xpath(".//select[@name='" + listName + "']/..//div[@class='chosen-drop']//li[text()='"
                + utils.getOrConvertValue(value) + "']")).click();
    }

    @When("^I set variable: \"(.*)\" with value: \"(.*)\"$")
    public void iSetVariableWithValue(String variable, String value) {
        utils.putVariable(variable, value);
    }

    @When("^I read message with Id: \"(.*)\" from file: \"(.*)\"$")
    public void iReadMessageWithIdFromFile(String messageId, String fileName) throws Throwable {
        utils.putVariable("MESSAGE_CONTENT", utils.findMessage(fileName, messageId, "id"));
    }

    @When("^I read message with number: \"(.*)\" from file: \"(.*)\"$")
    public void iReadMessageWithNumberFromFile(String messageNumber, String fileName) throws Throwable {
        utils.putVariable("MESSAGE_CONTENT", utils.findMessage(fileName, messageNumber, "number"));
    }

    @When("^I read msg from queue: \"(.*)\" with Id: \"(.*)\" containing text: \"(.*)\"$")
    public void iReadMsgfromQueueWithIdContainingText(String queueName, String messageId, String textToSearch)
            throws Throwable {
        String msgText = utils.getMsgFromQueue(queueName, messageId);
        assertThat(msgText).isNotNull();
        assertThat(msgText.toLowerCase()).contains(utils.getOrConvertValue(textToSearch).toLowerCase());
    }

    @When("^I clear all msgs from queue: \"(.*)\"$")
    public void iClearAllMsgsFromQueue(String queueName) throws Throwable {
        utils.clearAllMsgFromQueue(queueName);
    }

    @When("^I read message with number: \"(.*)\" from file: \"(.*)\" and send it to queue: \"(.*)\"$")
    public void iReadMessageWithNumberFromFileAndSendItToQueue(String messageNumber, String fileName,
                                                               String queueName) throws Throwable {
        utils.putMsgToQueue(queueName, utils.findMessage(fileName, messageNumber, "number"));
    }

    @When("^I read message with Id: \"(.*)\" from file: \"(.*)\" and send it to queue: \"(.*)\"$")
    public void iReadMessageWithIdFromFileAndSendItToQueue(String messageId, String fileName,
                                                           String queueName) throws Throwable {
        utils.putMsgToQueue(queueName, utils.findMessage(fileName, messageId, "id"));
    }

    @When("^I send files from SVN to queue \"(.*)\"$")
    public void iSendFilesFromSvnToQueueManagerAndQueue(DataTable dataTable, String qName) throws Throwable {
        List<String> fileNames = dataTable.asList(String.class);
        SvnClient svnClient = new SvnClient();
        Utils utils = new Utils();
        for (String filename : fileNames) {
            utils.putMsgToQueue(qName, svnClient.getMessageFromFileFromSvn(filename));
        }
    }

    @And("^I store value in field: \"(.*)\"$")
    public void iStoreValueInField(String variableName) {
        String xpath = ".//input[@type='hidden'][@name='" + variableName + "']";
        waits.waitForElementVisibility(By.xpath(xpath));
        String value = driver.findElement(By.xpath(xpath)).getAttribute("value");
        utils.putVariable(variableName, value);
    }

    @When("^I minimize \"(.*)\" section$")
    public void iMinimizeSection(String sectionName) {
        Utils utils = new Utils();
        utils.minimiseSection(sectionName);
    }

    @When("^I maximize \"(.*)\" section$")
    public void iMaximizeSection(String sectionName) {
        Utils utils = new Utils();
        utils.maximiseSection(sectionName);
    }

    @Then("^I assert that \"(.*)\" button is disabled$")
    public void iAssertThatButtonIsDisabled(String buttonName) {
        Utils utils = new Utils();
        assertThat(utils.isButtonDisabled(buttonName)).isTrue();
    }

    @Then("^I assert that \"(.*)\" button is not present in \"(.*)\" section$")
    public void iAssertThatButtonIsNotPresent(String buttonCaption, String sectionCaption) {
        assertThat(utils.isButtonPresentInSection(buttonCaption, sectionCaption)).isFalse();
    }

    @Then("^I assert that \"(.*)\" button is present in \"(.*)\" section$")
    public void iAssertThatButtonIsPresent(String buttonCaption, String sectionCaption) {
        assertThat(utils.isButtonPresentInSection(buttonCaption, sectionCaption)).isTrue();
    }

    @When("^I click button with description: \"(.*)\"$")
    public void iClickButtonWithDescription(String buttonDescriptionOnMouseHover) {
        By xpath = By.xpath("//a[@title = '" + buttonDescriptionOnMouseHover + "']"
                + " | //img[@alt = '" + buttonDescriptionOnMouseHover + "']/parent::a");
        waits.waitForElementToBeClickableAndClick(driver.findElement(xpath));
    }

    @Then("^I assert that button with label \"(.*)\" is present on Common NetReveal screen$")
    public void iAssertThatButtonWithLabelIsPresentOnCommonNetRevealScreen(String label) {
        By xpath = By.xpath("//span[text()='" + label + "']");
        assertThat(utils.isElementPresent(xpath)).isTrue();
    }

    @Then("^I assert that buttons with following labels are present on Common NetReveal screen:$")
    public void iAssertThatButtonsWithFollowingLabelsArePresentOnCommonNetRevealScreen(DataTable dataTable) {
        List<String> buttonsList = dataTable.asList(String.class);
        for (String buttonLabel : buttonsList) {
            By xpath = By.xpath("//span[text()='" + buttonLabel + "']");
            assertThat(utils.isElementPresent(xpath));
        }
    }

    @Then("^I assert that \"(.*)\" buttons with label \"(.*)\" are present on Common NetReveal screen$")
    public void iAssertThatButtonsWithLabelArePresentOnCommonNetRevealScreen(int amount, String label) {
        By xpath = By.xpath("//span[text()='" + label + "']");
        List<WebElement> webElements = driver.findElements(xpath);
        assertThat(webElements.size()).isEqualTo(amount);
    }

    @When("^I enter a comment \"(.*)\" on Common NetReveal screen$")
    public void iEnterACommentOnCommonNetRevealScreen(String text) {
        By commentFieldXpath = By.xpath("//textarea[@name = 'COMMENT' or @name = 'Comment' or @name = 'comment']");
        utils.fillTextField(driver.findElement(commentFieldXpath), text);
    }

    @When("^I enter a comment \"(.*)\" and submit on Common NetReveal screen$")
    public void iEnterACommentAndSubmitOnCommonNetRevealScreen(String text) {
        By commentFieldXpath = By.xpath("//textarea[@name = 'COMMENT' or @name = 'Comment' or @name = 'comment']");
        By saveButtonXpath = By.xpath("//span[text() = 'Save']");
        utils.fillTextField(driver.findElement(commentFieldXpath), text);
        waits.waitForElementToBeClickableAndClick(saveButtonXpath);
    }

    @Then("^I assert that \"(.*)\" button is enabled and is displayed on Common NetReveal screen$")
    public void iAssertThatButtonIsEnabledAndIsDisplayedOnCommonNetRevealScreen(String label) {
        assertThat(utils.isButtonEnabledAndDisplayed(label)).isTrue();
    }

    @Then("^I assert that \"(.*)\" column is present on Common NetReveal screen$")
    public void iAssertThatColumnIsPresentOnCommonNetRevealScreen(String columnName) {
        By xpath = By.xpath("//div[@class = 'DataTables_sort_wrapper'][text() = '" + columnName + "']");
        assertThat(utils.isElementPresent(xpath)).isTrue();
    }

    @Then("^I assert that \"(.*)\" column is not present on Common NetReveal screen$")
    public void iAssertThatColumnIsNotPresentOnCommonNetRevealScreen(String columnName) {
        By xpath = By.xpath("//div[@class = 'DataTables_sort_wrapper'][text() = '" + columnName + "']");
        assertThat(utils.isElementPresent(xpath)).isFalse();
    }

    @Then("^I assert that I see following error or warning message on Common NetReveal screen:$")
    public void iAssertThatISeeFollowingErrorOrWarningMessageOnCommonNetRevealScreen(DataTable dataTable) {
        List<String> message = dataTable.asList(String.class);
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(message.get(0)).isEqualTo(commonNetRevealPage.getWarning().getText());
    }

    @Then("^I assert that toolbar does not contain \"(.*)\" button on Common NetReveal screen$")
    public void iAssertThatToolbarDoesNotContainButtonOnCommonNetRevealScreen(String buttonName) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.isToolbarButtonPresent(buttonName)).isFalse();
    }

    @Then("^I assert that toolbar does not contain button with label \"(.*)\" on Common NetReveal screen$")
    public void iAssertThatToolbarDoesNotContainButtonWithLabelOnCommonNetRevealScreen(String buttonLabel) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.isToolbarButtonWithLabelPresent(buttonLabel)).isFalse();
    }

    @Then("^I assert that button with title \"(.*)\" is not present on Common NetReveal screen$")
    public void iAssertThatButtonWithTitleIsNotPresentOnCommonNetRevealScreen(String buttonTitle) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.isButtonWithTitlePresent(buttonTitle)).isFalse();
    }

    @Then("^I assert that below options in Main Action Button dropdown are not clickable on Common NetReveal screen:$")
    public void iAssertThatBelowOptionsInMainActionButtonDropdownAreNotClickableOnCommonNetRevealScreen(
            DataTable dataTable) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        List<String> options = dataTable.asList(String.class);
        options.forEach(option -> assertThat(
                commonNetRevealPage.isOptionFromMainActionButtonDropdownClickable(option)).isFalse());
    }

    @Then("^I assert that tab with label \"(.*)\" is not present on Common NetReveal screen$")
    public void iAssertThatTabWithLabelIsNotPresentOnCommonNetRevealScreen(String label) {
        By xpath = By.xpath("//a[text()='" + label + "']");
        assertThat(utils.isElementPresent(xpath)).isFalse();
    }
}