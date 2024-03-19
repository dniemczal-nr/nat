package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.project_specific.ProjectWorklowActions;
import com.netreveal.support.Utils;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.*;
import org.openqa.selenium.NoSuchElementException;

import java.util.*;

import static com.google.common.truth.Truth.assertThat;

/**
 * <h1>Handle all generic steps in BEAST</h1>
 * * The BusinessWorkflowStepDefs implements all Business Gherkin steps * to build AT scenarios. Steps mimic the
 * user-app interaction. * * <h2>List of steps </h2>
 * * <table border="1">
 * * <caption>
 * * Implemented business workflow steps
 * * </caption>
 * * <thead>
 * * <tr>
 * * <th>Area</th>
 * * <th>Test Steps</th>
 * * </tr>
 * * </thead>
 * * <tbody style="text-align: left">
 * * <tr>
 * * <th>
 * * Generic
 * * </th>
 * * <th>
 * * <ol>
 * *
 * <li
 * >
 * {@link #iCannotRunAction(String actionName)
 * I cannot run action: \"([^\"]*)\"$")}
 * *
 * <li
 * >
 * {@link #iRunPredefinedWorkflowAction(String actionName, String statusIn, String statusOut, String reason,
 * String assignTo)   I run action: "([^"]*)", status in: "([^"]*)", status out: "([^"]*)", reason: "([^"]*)"
 * , assign to: "([^"]*)"}
 * * </ol>
 * * </th>
 * * </tr>
 * * <tr>
 * * <th>
 * * Predefined actions
 * * </th>
 * * <th>
 * *<ol>
 * <li>{@link #iRunBlockWithReason(String reason)                                                               I run
 * Block action with reason "([^\"]*)"$}
 * <li>{@link #iRunActionBlockAndBackToDetails(String reason)                                                   I run
 * Block action with reason "([^\"]*)" and back to alert details$}
 * <li>{@link #iRunActionLinkToNewCase()} ()                                                                    I run
 * Link to New Case action$}
 * <li>{@link #iRunActionLinkToNewCaseAndBackToDetails()} ()                                                    I run
 * Link to New Case action and back to alert details$}
 * <li>{@link #iRunActionLinkToExistingCase()                                                                   I run
 * Link to Existing Case action$}
 * <li>{@link #iRunActionLinkToExistingCaseAndBackToDetails()                                                   I run
 * Link to Existing Case action and back to alert details$}
 * <li>{@link #iRunReassignForInvestigationActionAndAssignAlertToWithComment(String assignTo, String comment)
 * I
 * run Reassign for Investigation action and assign alert to: "([^\"]*)" with comment: "([^"]*)"$}
 * <li>{@link #iRunReassignForInvestigationActionAndAssignAlertToWithCommentAndBackToAlertDetails(String assignTo,
 * String comment)               I
 * run Reassign for Investigation action and assign alert to: "([^\"]*)" with comment: "([^"]*)" and back to alert
 * details$}
 * <li>{@link #iRunActionReassignForDualControl(String assignTo)                                                I run
 * Reassign for Dual Control action$}
 * <li>{@link #iRunActionReassignForDualControlAndBackToDetails(String assignTo)                                I run
 * Reassign for Dual Control action and back to alert details$}
 * <li>{@link #iRunActionRelease(String reason)                                                                 I run
 * Release action with reason "([^\"]*)"$}
 * <li>{@link #iRunActionReleaseAndBackToDetails(String reason)                                                 I run
 * Release action with reason "([^\"]*)" and back to alert details$}
 * <li>{@link #iRunRequestBlockAction()                                                                         I run
 * Request Block action$}
 * <li>{@link #iRunActionRequestTransactionInformation()                                                        I run
 * Request transaction information$}
 * <li>{@link #iRunActionRequestTransactionInformationAndBackToDetails()                                        I run
 * Request transaction information and back to alert details$}
 * <li>{@link #iRunUnlinkActionAndBack()} ()
 * I run
 * Unlink action$}
 * <li>{@link #iRunActionUnlinkActionAndBackToAlertDetails()} ()
 * I run
 * Unlink action and back to alert details$}
 * </ol>
 * </th>
 * </tr>
 * </tbody>
 * </table>
 *
 * <p>
 * The replacement container works in the same way as on screens or workflows. It allows to store and pass values
 * between steps by variables. To refer to the variable, put its name into square brackets.
 * In all parameters where the value is used e.g alert identifier: <strong>CDD2018122400001</strong>, we can use the
 * variable name <strong>[ALERT_IDENTIFIER]</strong>. It's name is stored in the replacement container.
 * The variable must be created/stored first in any previous step
 * </p>
 *
 * @author BAE Systems (Mariusz Wisniewski)
 * @version 1.0 for APPS 4.8
 * @since 25 Jan 2019
 */
public class BusinessWorkflowStepDefs extends BasePage<BusinessWorkflowStepDefs> {

    private final String actionBlock = "Block";
    private final String actionLinkToExistingCase = "Link To Existing Case";
    private final String actionLinkToNewCase = "Link to New Case";
    private final String actionReassignForDualControl = "Reassign for Dual Control";
    private final String actionRelease = "Release";
    private final String actionReassignForInvestigation = "Reassign for Investigation";
    private final String actionRequestBlock = "Request Block";
    private final String actionRequestTransationInformation = "Request Transaction Information";
    private final String actionUnlink = "Unlink";
    private final List<String> dataSourceWithDualcontrol = new ArrayList<>(
            Arrays.asList("DS_NO", "DS_FI", "DS_DK", "DS_SE"));
    public Utils utils;
    private final GenericStepDefs genericStep;
    public ProjectWorklowActions projectWorklowActions;

    public GenericProjectWorkflowActions genericProjectWorkflowActions;
    public BusinessWorkflowAmlStepDefs businessWorkflowAMLStep;

    public BusinessWorkflowStepDefs(Utils utils) {
        this.genericStep = new GenericStepDefs(utils);
        this.businessWorkflowAMLStep = new BusinessWorkflowAmlStepDefs(utils, this);
        this.projectWorklowActions = new ProjectWorklowActions(genericStep);
        this.genericProjectWorkflowActions = new GenericProjectWorkflowActions(genericStep, projectWorklowActions,
                utils);
        this.utils = utils;
    }

    //----------- ALERT METHODS -----------------------

    /**
     * It searches for WLM alert related to the message with gien ID.
     *
     * @param messageID e.g. fieldName="IBOFE11E2DXX103WBK#0#367E2286FFFFE02E#0"
     * @throws Throwable exception
     */
    @And("^I search for alert on home page related message: \"([^\"]*)\"$")
    public void iSearchHomePageForAlertsWithMessage(String messageID) throws Throwable {
        genericStep.iWaitHereForSeconds("5");
        try {
            String xpath = ".//h1[@id='main-content']";
            genericStep.utils.waitForElementVisibility(By.xpath(xpath));
            String pageTitle = driver.findElement(By.xpath(xpath)).getText();
            if (!pageTitle.contains("Payments Home Page")) {
                genericStep.utils.goToMainMenuSection();
                genericStep.utils.callScreen("Home Page");
            }
        } catch (TimeoutException e) {
            genericStep.utils.goToMainMenuSection();
            genericStep.utils.callScreen("Home Page");
        }
        driver.findElement(By.xpath(".//h1[contains(text(),'Home Page')]"));
        genericStep.iMaximiseSection("Search for Alerts");
        genericStep.iClickSectionWithLabel("Linked To");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(messageID, "AT_MESSAGE_IDENTIFIER");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iWaitHereForSeconds("2");
    }

    /**
     * It runs Reassign for Investigation action workflow action
     *
     * @param assignTo e.g. assignTo="admin lastname"
     * @param comment e.g. comment="AT sample comment"
     * @throws Throwable exception
     */
    @When("^I run Reassign for Investigation action and assign alert to: \"([^\"]*)\" with comment: \"([^\"]*)\"$")
    public void iRunReassignForInvestigationActionAndAssignAlertToWithComment(String assignTo, String comment)
            throws Throwable {
        iRunGenericActionReassignForInvestigation(assignTo, comment);
    }

    /**
     * It runs Reassign for Investigation action workflow action
     *
     * @param assignTo e.g. assignTo="admin lastname"
     * @param comment e.g. comment="AT sample comment"
     * @throws Throwable exception
     */
    @When("^I run Reassign for Investigation action and assign alert to: \"([^\"]*)\" with comment: \"([^\"]*)\" and "
            + "back to alert details$")
    public void iRunReassignForInvestigationActionAndAssignAlertToWithCommentAndBackToAlertDetails(
            String assignTo, String comment) throws Throwable {
        iRunGenericActionReassignForInvestigation(assignTo, comment);
    }

    /**
     * It checks that only alerts with particular DOMAINS and ORG_UNITS are displayed.
     *
     * @param valueList - datatable in format
     * | SECTION NAME    | DOMAINS | ORG_UNIT       |
     * | Matching Alerts | AML     | Sweden Markets |
     */
    @And("I can see only alerts with DOMAINS and ORG_UNITS like:")
    public void iCanSeeOnlyAlertsWithDomainsAndOrgUnitsLike(List<Map<String, String>> valueList) {
        for (Map<String, String> valueRow : valueList) {
            String sectionName = valueRow.get("SECTION NAME");
            String domainName;
            if (sectionName.equals("Matching Alerts")) {
                domainName = " DOMAIN_NAME";
            } else {
                domainName = " DOMAIN_CODE";
            }
            int numberOfAlertsWithDomain = driver.findElements(
                    By.xpath("//tr//td[@class='" + domainName + "'][contains(text(),'"
                            + valueRow.get("DOMAINS") + "')]")).size();
            if (numberOfAlertsWithDomain > 0) {
                int numberOfAlertsWithDomainWithCorrectOrgUnit = driver.findElements(By.xpath(
                        "//tr//td[@class='" + domainName + "'][contains(text(),'" + valueRow.get("DOMAINS")
                                + "')]/td[@class=' ORGUNIT'][text()='" + valueRow.get("ORG_UNIT") + "']")).size();
                assertThat(numberOfAlertsWithDomain >= numberOfAlertsWithDomainWithCorrectOrgUnit).isTrue();
            }
        }
    }

    @And("I check if all alerts are on saved list: \"([^\"]*)\" in section name: \"([^\"]*)\"$")
    public void iCheckIfAllAlertsAreOnSavedListInSectionName(String savedList, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        String xpath = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        utils.waitForElementVisibility(By.xpath(xpath));

        for (int i = 0; i < section.findElements(By.xpath(xpath)).size(); i++) {
            String element = section.findElement(
                    By.xpath("(//td[contains(@class,'ALERT_IDENTIFIER ')])[" + i + 1 + "]")).getText();
            assertThat(savedList.contains(element)).isTrue();
        }
    }

    /**
     * It checks if the field in the row on section contains the expected value. If no the step (scenario) will fail.
     * There are two ways to find the section name used in the application builder. The field name  is a name of the
     * database column from the fieldName definition.
     *
     * @param statusName e.g. statusName="Pending Approval Altinn"
     */
    @Then("^I see alert status: \"([^\"]*)\"$")
    public void iSeeAlertStatus(String statusName) {
        String currentStatus = "";
        String xpath = ".//h3/a[contains(@id,'EIM_AlertKeyActiontab')] | "
                + ".//h3/a[contains(@id,'WLM_BatchAlert_Actions_EimInt_v47tab')] |"
                + " .//h3/a[contains(@id,'DNB_WLM_RTAlertDetails_DropDownActionstab')] | "
                + "//h3/a[contains(@id,'DNB_WLM_SingleTFActionWorkflowRTtab')]";
        WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
        currentStatus = element.getText().substring(0, element.getText().indexOf(":"));
        assertThat(currentStatus).matches(statusName);
    }

    @And("^I create \"([^\"]*)\" alert on customer with id: \"([^\"]*)\"$")
    public void iCreateAlertOnCustomerWithId(String typeSubType, String customerID) throws Throwable {
        businessWorkflowAMLStep.iGoToCustomerWithId(customerID);
        genericStep.iClickOnTabWithPartOfLabel("Alerts");
        genericStep.iClickOnTabWithPartOfLabel("All Alerts");
        genericStep.iClickIconButtonWithHint("Create an Alert on this customer");
        //Workflow 1 of 2
        genericStep.iEnterValueToTextField("AT Comment", "ALERT_TEXT");
        genericStep.iSelectValueFromDropdownList(typeSubType, "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownList("Bank", "ORGUNIT_ID");
        genericStep.iClickButtonWithLabel("Continue");
        //Workflow 2 of 2
        genericStep.iSeePageWithTitle("EIM: Create Alert");
        genericStep.iEnterValueToTextField("50", "ALERT_SCORE");
        genericStep.iSelectValueFromDropdownList("Other", "REASON_CODE");
        genericStep.iSelectValueFromDropdownList("Bank", "ORGUNIT_ID");
        genericStep.iClickButtonWithLabel("Save");
        //Assigning alert to the customer
        genericStep.iSeePageWithTitle("EIM: " + typeSubType + " Alert:");
        genericStep.iClickArrowIconButtonWithHint("People and businesses related to the alert");
        genericStep.iClickButtonWithLabel("Customers");
        genericStep.iClickOnTabWithPartOfLabel("Customers");
        genericStep.iClickOnLinkWithText("Make Main");
    }

    /**
     * It searches for WLM alert with given alert identifier. If no alert will be found then the step and scenario will
     * fail
     *
     * @param alertIdentifier e.g. alertIdentifier="A202006021409"
     * @throws Throwable exception
     */
    @And("^I go to details of the alert with identifier: \"([^\"]*)\"$")
    public void iGoToAlertDetailsBasedOnAlertID(String alertIdentifier) throws Throwable {
        try {
            String xpath = ".//h1[@id='main-content']";
            utils.waitForElementVisibility(By.xpath(xpath));
            String pageTitle = driver.findElement(By.xpath(xpath)).getText();
            if (!pageTitle.contains("EIM: Search Alerts")) {
                utils.goToMainMenuSection();
                utils.callScreen("Group Work->All Alerts");
            }
        } catch (TimeoutException e) {
            genericStep.iWaitForProcessingEnd();
            utils.goToMainMenuSection();
            utils.callScreen("Group Work->All Alerts");
        }
        genericStep.iHoveOverElementWithTitle("Select View");
        genericStep.iClickElementWithLabel("Generic");
        genericStep.iClickButtonWithLabel("Clear");
        driver.findElement(By.xpath(".//h1[contains(text(),'EIM: Search Alerts')]"));
        genericStep.iEnterValueToTextField(alertIdentifier, "ALERT_IDENTIFIER");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "ALERT_IDENTIFIER", "Matching Alerts");
    }

    /**
     * It searches for WLM alert related to the message with gien ID.
     *
     * @param messageID e.g. fieldName="IBOFE11E2DXX103WBK#0#367E2286FFFFE02E#0"
     * @throws Throwable exception
     */
    @And("^I search for alert details related to message \"([^\"]*)\"$")
    public void iSearchForAlertDetailsRelatedToMessage(String messageID) throws Throwable {
        try {
            String xpath = ".//h1[@id='main-content']";
            utils.waitForElementVisibility(By.xpath(xpath));
            String pageTitle = driver.findElement(By.xpath(xpath)).getText();
            if (!pageTitle.contains("EIM: Search Alerts")) {
                utils.goToMainMenuSection();
                utils.callScreen("Group Work->All Alerts");
            }
        } catch (TimeoutException e) {
            genericStep.iWaitForProcessingEnd();
            utils.goToMainMenuSection();
            utils.callScreen("Group Work->All Alerts");
        }
        driver.findElement(By.xpath(".//h1[contains(text(),'EIM: Search Alerts')]"));
        genericStep.iHoveOverElementWithTitle("Select View");
        genericStep.iClickElementWithLabel("Watch List Manager");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iOpenSectionWithTextIfItIsNotOpened("Supplementary Attributes");
        //Not in 7.7 version
        //iSelectValueFromDropdownListWithName("Active","allWlmAlerts.ACTIVE_FLAG");
        //iSelectValueFromDropdownListWithName("New","STATUS_ID");
        genericStep.iOpenSectionWithTextIfItIsNotOpened("Linked To");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(messageID, "AT_MESSAGE_IDENTIFIER");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * It searches for WLM alert related to the message with given ID. If found it, the alert ID is stored in the
     * ALERT_IDENTIFIER variable in the replacement container and open alert details. If no alert will be found then the
     * step and scenario will fail
     *
     * @param messageID e.g. fieldName="IBOFE11E2DXX103WBK#0#367E2286FFFFE02E#0"
     * @throws Throwable exception
     */
    @And("^I go to alert details related to message \"([^\"]*)\" and store alert ID in ALERT_IDENTIFIER$")
    public void iGoToPaymentAlertDetailsBasedOnMessageId(String messageID) throws Throwable {
        iSearchForAlertDetailsRelatedToMessage(messageID);
        genericStep.iStoreValueInFieldInRowInSectionName("ALERT_IDENTIFIER", "1", "Matching WLM Alerts");
        genericStep.iClickOnFirstUnlockedLinkInFieldInSectionName("ALERT_IDENTIFIER","Matching WLM Alerts");
    }

    public void findUnlockedAlert(int row, String sectionName) {
        WebElement section = utils.getSectionByName(sectionName);
        List<WebElement> tableRows = section.findElements(By.xpath(".//tr"));
        for (int i = row; i < tableRows.size(); i++) {
            if (isAlertUnlocked(tableRows.get(i))) {
                tableRows.get(i).findElement(By.xpath(".//td[contains(@class,'ALERT_IDENTIFIER')]/span/a")).click();
                break;
            }
        }
    }

    private boolean isAlertUnlocked(WebElement row) {
        return row.findElements(By.xpath(".//td[2]//img")).isEmpty();
    }

    /**
     * It opens first unlocked object in section with proper name.
     *
     * @param sectionName e.g. sectionName="WLM_AlertAuditLog_EimInt_v46"
     * @throws Throwable exception
     */
    @And("^I open first unlocked object in section name: \"([^\"]*)\"$")
    public void iOpenFirstUnlockedObject(String sectionName) throws Throwable {
        boolean found = false;
        int i = 1;
        while (!found) {
            findUnlockedAlert(i, sectionName);
            utils.waitForElementVisibility(By.xpath("//h1[contains(text(), 'EIM:')]"));
            if (utils.isElementPresent(By.xpath("//div[@class='warning']"))) {
                genericStep.iClickIconButtonWithHint("[Alt+B] Back");
                i++;
            } else {
                found = true;
            }
        }
    }

    // ------------ WORKFLOW ACTIONS ----------------

    private void iRunGenericActionBlock(String reason, boolean backToDetails) throws Throwable {
        if (genericStep.utils.getVariable("DATA_SOURCE_NAME") == null
                || genericStep.utils.getVariable("ALERT_IDENTIFIER") == null) {
            genericStep.iClickOnTabWithLabel("Alert Details");
            genericStep.iWaitHereForSeconds("1");
            genericStep.iWaitForProcessingEnd();
            genericStep.iStoreValueInField("DATA_SOURCE_NAME");
            genericStep.iStoreValueInField("ALERT_IDENTIFIER");
        }
        genericProjectWorkflowActions.iRunActionWithReasonAndComment(actionBlock, reason,
                "AT comment text - Block action", "");
        if (genericStep.utils.getVariable("DATA_SOURCE_NAME").contains("DS_")) {
            genericStep.iClickButtonWithLabel("Save");
        }
        if (backToDetails) {
            genericStep.iClickOnLinkWithText("[ALERT_IDENTIFIER]");
        }
    }

    /**
     * It runs Block action workflow action
     *
     * @param reason e.g. reason="False match, but potential hit"
     * @throws Throwable exception
     */
    @And("^I run Block action with reason \"([^\"]*)\"$")
    public void iRunBlockWithReason(String reason) throws Throwable {
        iRunGenericActionBlock(reason, false);
    }

    /**
     * It runs Block action workflow action and back to alert details
     *
     * @param reason e.g. reason="False match, but potential hit"
     * @throws Throwable exception
     */
    @And("^I run Block action with reason \"([^\"]*)\" and back to alert details$")
    public void iRunActionBlockAndBackToDetails(String reason) throws Throwable {
        iRunGenericActionBlock(reason, true);
    }

    private void iRunGenericActionReassignForInvestigation(String assignTo, String comment) throws Throwable {
        String commentToEnter = (comment.isEmpty()) ? "AT - Reassign for Investigation" : comment;
        genericProjectWorkflowActions.iRunActionWithReasonAndComment(actionReassignForInvestigation, "",
                "Reassign for investigation", commentToEnter);
        genericStep.iEnterValueToTextField(assignTo, "USER_NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "cell_DNB_WLM_AlertUserNameResults",
                "Matching Users");
    }

    private void iRunGenericActionReassignForDualControl(String assignTo, boolean backToDetails) throws Throwable {
        genericStep.iClickOnTabWithLabel("Message Details");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iStoreValueInFieldInRowInSectionName("Currency", "1", "Message Details");
        genericProjectWorkflowActions.iRunActionWithReasonAndComment(actionReassignForDualControl, "",
                "AT comment text - Reassign for Dual Control action", "");
        if (!genericStep.utils.getVariable("Currency").equals("USD")) {
            genericProjectWorkflowActions.iSeeWarningMessageWithText(
                    "Alerted transaction currency is not USD or Dual Control is not required for this Data Source");
            return;
        }
        // Assign  alert to new user
        genericStep.iEnterValueToTextField(assignTo, "USER_NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "DNB_WLM_AlertDCApproverNameResults", "Matching Users");
        if (backToDetails) {
            genericStep.iClickOnLinkWithText("[ALERT_IDENTIFIER]");
        }
    }

    /**
     * It runs Reassign for Dual Control action
     *
     * @param assignTo e.g. user fullname="admin lastname"
     * @throws Throwable exception
     */
    @And("^I run Reassign for Dual Control action, assign to: \"([^\"]*)\"$")
    public void iRunActionReassignForDualControl(String assignTo) throws Throwable {
        iRunGenericActionReassignForDualControl(assignTo, false);
    }

    /**
     * It runs Reassign for Dual Control action
     *
     * @param assignTo e.g. user fullname="admin lastname"
     * @throws Throwable exception
     */
    @And("^I run Reassign for Dual Control action, assign to: \"([^\"]*)\" and back to alert details$")
    public void iRunActionReassignForDualControlAndBackToDetails(String assignTo) throws Throwable {
        iRunGenericActionReassignForDualControl(assignTo, true);
    }

    private void iRunGenericActionRelease(String reason, boolean backToDetails) throws Throwable {
        genericStep.iClickOnTabWithLabel("Message Details");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iStoreValueInFieldInRowInSectionName("Currency", "1",
                "Message Details");
        genericStep.iClickOnTabWithLabel("Alert Details");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iStoreValueInField("DATA_SOURCE_NAME");
        genericProjectWorkflowActions.iRunActionWithReasonAndComment(actionRelease, reason,
                "AT comment text - Release action", "");

        if (genericStep.utils.getVariable("Currency").equals("USD") && genericStep.utils.getVariable("DATA_SOURCE_NAME")
                .startsWith("DS_")) {
            genericProjectWorkflowActions.iSeeWarningMessageWithText("Dual Control is required.");
            return;
        }
        if (backToDetails) {
            genericStep.iClickOnLinkWithText("[ALERT_IDENTIFIER]");
        }
    }

    /**
     * It runs Release action workflow action
     *
     * @param reason e.g. reason row= "Real hit, transaction frozen"
     * @throws Throwable exception
     */
    @And("^I run Release action with reason \"([^\"]*)\"$")
    public void iRunActionRelease(String reason) throws Throwable {
        iRunGenericActionRelease(reason, false);
    }

    /**
     * It runs Release action workflow action
     *
     * @param reason e.g. reason row= "Real hit, transaction frozen"
     * @throws Throwable exception
     */
    @And("^I run Release action with reason \"([^\"]*)\" and back to alert details$")
    public void iRunActionReleaseAndBackToDetails(String reason) throws Throwable {
        iRunGenericActionRelease(reason, true);
    }

    /**
     * It runs Request Block action workflow action
     *
     * @throws Throwable exception
     */
    @When("^I run Request Block action$")
    public void iRunRequestBlockAction() throws Throwable {
        genericProjectWorkflowActions.iRunActionWithReasonAndComment(actionRequestBlock, "",
                "Not mentioned", "AT comment text - Request Block action");
    }

    private void iRunGenericActionRequestTransactionInformation(boolean backToDetails) throws Throwable {
        genericProjectWorkflowActions.iRunActionWithReasonAndComment(actionRequestTransationInformation, "",
                "AT comment text - Transaction Information action", "");
        if (backToDetails) {
            genericStep.iClickOnLinkWithText("[ALERT_IDENTIFIER]");
        }
    }

    /**
     * It runs Request transaction information ation
     *
     * @throws Throwable exception
     */
    @And("^I run Request transaction information$")
    public void iRunActionRequestTransactionInformation() throws Throwable {
        iRunGenericActionRequestTransactionInformation(false);
    }

    /**
     * It runs Request transaction information ation
     *
     * @throws Throwable exception
     */
    @And("^I run Request transaction information and back to alert details$")
    public void iRunActionRequestTransactionInformationAndBackToDetails() throws Throwable {
        iRunGenericActionRequestTransactionInformation(true);
    }

    /**
     * It checks if user do not have access to action with given name. If user has access then test will fail.
     * <p>HTML snippet to inspect:
     * {@code
     * <a class="textbutton left">
     * <span id="AML__uLinkAlerttoCurrentCase_spanicon" style="">Link To Current Case</span>
     * </a>}
     * </p>
     *
     * @param actionName e.g. actionName="Request Block"
     * @throws Throwable exception
     */
    @And("^I cannot run action: \"([^\"]*)\"$")
    public void iCannotRunAction(String actionName) throws Throwable {
        String xpath = ".//form[contains(@name,'KeyAction')]";
        genericStep.utils.waitForElementVisibility(By.xpath(xpath));
        List<WebElement> rowList = driver.findElements(By.xpath(xpath));
        for (WebElement element : rowList) {
            if (element.findElement(By.xpath(".//a/span")).getText()
                    .contains(genericStep.utils.getOrConvertValue(actionName))) {
                throw new Exception("Action with name [" + actionName + "] found.");
            }
        }
    }

    /**
     * It runs workflow action with given name
     * <p>HTML snippet to inspect:
     * {@code
     * <a class="textbutton left">
     * <span id="AML__uLinkAlerttoCurrentCase_spanicon" style="">Link To Current Case</span>
     * </a>}
     * </p>
     *
     * @param actionName e.g. actionName="Request Block"
     * @param statusIn e.g. statusIn="New"
     * @param statusOut e.g. statusOut="Blocked"
     * @param reason e.g. reason="Transaction Information Required"
     * @param assignTo e.g. assignTo="admin lastname"
     * @throws Throwable exception
     */
    @When("^I run action: \"([^\"]*)\", status in: \"([^\"]*)\", status out: \"([^\"]*)\", reason: \"([^\"]*)\", "
            + "assign to: \"([^\"]*)\"$")
    public void iRunPredefinedWorkflowAction(String actionName, String statusIn, String statusOut, String reason,
                                             String assignTo) throws Throwable {
        genericStep.iClickOnTabWithLabel("Alert Details");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iStoreValueInField("DATA_SOURCE_NAME");
        genericStep.iSeeValueInField(statusIn, "pairRight fieldspan_WLM_AlertDetails_Status");
        genericStep.iClickOnTabWithLabel("Message Details");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iStoreValueInFieldInRowInSectionName("Currency", "1", "Message Details");
        switch (actionName) {
            case actionReassignForInvestigation:
                if (assignTo.isEmpty()) {
                    throw new MissingFormatArgumentException("AssignTo cannot be empty");
                }
                iRunReassignForInvestigationActionAndAssignAlertToWithCommentAndBackToAlertDetails(assignTo, "");
                break;
            case actionRequestBlock:
                iRunRequestBlockAction();
                break;
            case actionRelease:
                iRunActionReleaseAndBackToDetails(reason);
                break;
            case actionBlock:
                iRunActionBlockAndBackToDetails(reason);
                break;
            case actionRequestTransationInformation:
                iRunActionRequestTransactionInformationAndBackToDetails();
                break;
            case actionLinkToExistingCase:
                iRunActionLinkToExistingCaseAndBackToDetails();
                break;
            case actionLinkToNewCase:
                iRunActionLinkToNewCaseAndBackToDetails();
                break;
            case actionUnlink:
                iRunActionUnlinkActionAndBackToAlertDetails();
                break;
            case actionReassignForDualControl:
                if (assignTo.isEmpty()) {
                    throw new MissingFormatArgumentException("AssignTo cannot be empty");
                }
                iRunActionReassignForDualControlAndBackToDetails(assignTo);
                break;
            default:
                throw new Exception("Unknown action.");
        }
    }

    /**
     * It runs Unlink action
     *
     * @throws Throwable exception
     */
    @When("^I run Unlink action and back$")
    public void iRunUnlinkActionAndBack() throws Throwable {
        genericProjectWorkflowActions.iRunActionWithReasonAndComment(actionUnlink, "",
                "AT comment text - Unlink action", "");
    }

    /**
     * It runs Unlink action
     *
     * @throws Throwable exception
     */
    @When("^I run Unlink action and back to alert details$")
    public void iRunActionUnlinkActionAndBackToAlertDetails() throws Throwable {
        genericProjectWorkflowActions.iRunActionWithReasonAndComment(actionUnlink, "",
                "AT comment text - Unlink action", "");
    }

    /**
     * It runs workflow action with given name
     * <p>HTML snippet to inspect:
     * {@code
     * <a class="textbutton left">
     * <span id="AML__uLinkAlerttoCurrentCase_spanicon" style="">Link To Current Case</span>
     * </a>}
     * </p>
     *
     * @param actionName e.g. actionName="Link to New Case"
     * @throws Throwable exception
     */
    @And("^I run WLM action: \"([^\"]*)\"$")
    public void iRunWLMWorkflowAction(String actionName) throws Throwable {
        iRunWLMWorkflowActionWithReasonAndComment(actionName, "", "");
    }

    /**
     * It runs workflow action with given name, reason and comment
     * <p>HTML snippet to inspect:
     * {@code
     * <a class="textbutton left">
     * <span id="AML__uLinkAlerttoCurrentCase_spanicon" style="">Link To Current Case</span>
     * </a>}
     * </p>
     *
     * @param actionName e.g. actionName="Link to New Case"
     * @param reason e.g. reason="Real hit, transaction frozen"
     * @param comment e.g. comment="AT comment text"
     * @throws Throwable exception
     */
    @And("^I run WLM action: \"([^\"]*)\" with reason: \"([^\"]*)\" and comment: \"([^\"]*)\"$")
    public void iRunWLMWorkflowActionWithReasonAndComment(String actionName, String reason, String comment)
            throws Throwable {
        iRunWLMWorkflowActionWithReasonAndCommentAndAssigment(actionName, "", reason, comment, "");
    }

    /**
     * It runs workflow action with given name
     * <p>HTML snippet to inspect:
     * {@code
     * <a class="textbutton left">
     * <span id="AML__uLinkAlerttoCurrentCase_spanicon" style="">Link to Current Case</span>
     * </a>}
     * </p>
     *
     * @param actionName e.g. actionName="Link to New Case"
     * @throws Throwable exception
     */
    @And("^I run WLM action with name: \"([^\"]*)\"$")
    public void iRunWLMWorkflowActionWithReasonAndCommentAndAssigment(String actionName, String assignTo, String reason,
                                                                      String comment, String reasonList)
            throws Throwable {
        if (assignTo.isEmpty()) {

            genericStep.iHoveOverElementWithTitle("Assign");
            genericStep.iClickButtonWithLabel("Assign To Me");
        }
        if (!assignTo.isEmpty()) {
            genericStep.iHoveOverElementWithTitle("Assign");
            genericStep.iClickButtonWithLabel(actionName);

            String xpathSectionName = utils.getLocatorPropValue("XPATH_SECTION_NAME");
            if (driver.findElements(By.xpath(String.format(xpathSectionName, "Action Comment Section"))).size() > 0) {
                genericStep.iSelectFirstValueFromDropdownListWithName("REASON_CODE");
                String pepType = utils.getLocatorPropValue("XPATH_DROPDOWN_FIELD");
                if (driver.findElements(By.xpath(String.format(pepType, "PEP_TYPE"))).size() > 0) {
                    genericStep.iClickOnCheckBoxWithName("PEP_FLAG");
                }
                genericStep.iEnterValueToTextField("Test comment", "COMMENT");
                genericStep.iClickButtonWithLabel("Save");
            }
            if (driver.findElements(By.xpath(String.format(xpathSectionName, "Search for Cases"))).size() > 0) {
                genericStep.iEnterValueToTextField("%2%", "CASE_IDENTIFIER");
                genericStep.iClickButtonWithLabel("Search");
                genericStep.iClickOnLinkInRowInFieldInSectionName("1", "SELECT_CASE", "Matching Cases");
            }
            if (driver.findElements(By.xpath(String.format(xpathSectionName, "Create Case"))).size() > 0) {
                genericStep.iEnterValueToTextField("Test comment", "CASE_NARRATIVE");
                genericStep.iSelectCurrentDateInField("Due Date Calendar Control");
                genericStep.iEnterValueToTextField("BA86763", "DNB_REPORTING_EMPLOYEE");
                genericStep.iClickButtonWithLabel("Save");
            }
            if (driver.findElements(By.xpath(String.format(xpathSectionName, "Find User"))).size() > 0) {
                genericStep.iEnterValueToTextField(utils.getOrConvertValue(assignTo), "USER_NAME");
                genericStep.iClickButtonWithLabel("Search");
                genericStep.iClickOnLinkWithText(utils.getOrConvertValue(assignTo));
                genericStep.iSelectFirstValueFromDropdownListWithName("REASON_CODE");
                genericStep.iEnterValueToTextField("Test comment", "COMMENT");
                genericStep.iClickButtonWithLabel("Save");
            }
            if (driver.findElements(By.xpath(String.format(xpathSectionName, "Action Comment Section"))).size() > 0) {
                genericStep.iSelectFirstValueFromDropdownListWithName("REASON_CODE");
                String pepType = utils.getLocatorPropValue("XPATH_DROPDOWN_FIELD");
                if (driver.findElements(By.xpath(String.format(pepType, "PEP_TYPE"))).size() > 0) {
                    genericStep.iClickOnCheckBoxWithName("PEP_FLAG");
                }
                genericStep.iEnterValueToTextField("Test comment", "COMMENT");
                genericStep.iClickButtonWithLabel("Save");
            }
        }
    }

    // ------------------- CASES METHODS -----------------------------
    private void iRunGenericActionLinkToNewCase(boolean backToDetails) throws Throwable {
        genericProjectWorkflowActions.iRunActionWithReasonAndComment(actionLinkToNewCase, "",
                "AT comment text - Link to New Case action", "");
        int random = (int) (Math.random() * 100000 + 1);
        genericStep.iEnterValueToTextField("AT - Link to New Case" + random, "CASE_NAME");
        genericStep.iEnterValueToTextField("AT - Link to New Case", "CASE_DESCRIPTION");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Continue");
        genericStep.iEnterValueToTextField("AT - Link to New Case", "CASE_DESCRIPTION");
        genericStep.iEnterValueToTextField("31/12/2059", "DUE_DATE");
        genericStep.iClickButtonWithLabel("Save");
        if (backToDetails) {
            genericStep.iClickOnLinkWithText("[ALERT_IDENTIFIER]");
        }
    }

    /**
     * It runs Link to New Case action
     *
     * @throws Throwable exception
     */
    @And("^I run Link to New Case action$")
    public void iRunActionLinkToNewCase() throws Throwable {
        iRunGenericActionLinkToNewCase(false);
    }

    /**
     * It runs Link to New Case action
     *
     * @throws Throwable exception
     */
    @And("^I run Link to New Case action and back to alert details$")
    public void iRunActionLinkToNewCaseAndBackToDetails() throws Throwable {
        iRunGenericActionLinkToNewCase(true);
    }

    private void iRunGenericActionLinkToExistingCase(boolean backToDetails) throws Throwable {
        genericProjectWorkflowActions.iRunActionWithReasonAndComment(actionLinkToExistingCase, "",
                "AT comment text - Link to Existing Case action", "");
        genericStep.iSelectValueFromDropdownListWithName("Under Investigation", "STATUS_ID");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionId("1", "SELECT_CASE", "EIM__SearchCase_SearchResult");
        if (backToDetails) {
            genericStep.iClickOnLinkWithText("[ALERT_IDENTIFIER]");
        }
    }

    /**
     * It runs Link to Existing Case action
     *
     * @throws Throwable exception
     */
    @And("^I run Link to Existing Case action$")
    public void iRunActionLinkToExistingCase() throws Throwable {
        iRunGenericActionLinkToExistingCase(false);
    }

    /**
     * It runs Link to Existing Case action
     *
     * @throws Throwable exception
     */
    @And("^I run Link to Existing Case action and back to alert details$")
    public void iRunActionLinkToExistingCaseAndBackToDetails() throws Throwable {
        iRunGenericActionLinkToExistingCase(true);
    }

    @When("^I close the Case from Key Action$")
    public void iCloseTheCaseFromKeyAction() throws Throwable {
        genericStep.iSelectValueFromDropdownListWithName("Activity that warrants close follow-up.", "REASON_CODE");
        genericStep.iEnterValueToTextField("Test", "COMMENT");
        genericStep.iClickButtonWithLabel("Save");
    }

    /**
     * It checks if the field in the row on section contains the expected value. If no the step (scenario) will fail.
     * There are two ways to find the section name used in the application builder. The field name  is a name of the
     * database column from the fieldName definition.
     *
     * @param statusName e.g. statusName="Pending Approval Altinn"
     * @throws Throwable exception
     */
    @And("^I see case status: \"([^\"]*)\"$")
    public void iSeeCaseStatus(String statusName) {
        String currentStatus = "";
        String xpath = ".//h3/a[@id='EIM_CaseKeyActiontab'] | .//h3/a[@id='WLM_BatchAlert_Actions_EimInt_v47tab']";
        WebElement element = utils.waitForElementVisibility(By.xpath(xpath));
        currentStatus = element.getText().substring(0, element.getText().indexOf(":"));
        assertThat(currentStatus).matches(statusName);
    }

    @And("^I assign case to the user: \"([^\"]*)\" from Case Details Page$")
    public void iAssignCaseToTheUserFromCaseDetailsPage(String username) throws Throwable {
        businessWorkflowAMLStep.iClickKeyActionButtonWithLabel("Assign");
        iFulfillSearchEIMUserPageWithUser(username);
        genericStep.iSeePageWithTitle("EIM:");
        genericStep.iClickButtonWithLabel("Save");
    }

    @And("^I create a new task from All Cases Page$")
    public void iCreateANewTaskFromAllCasesPage() throws Throwable {
        genericStep.iClickIconButtonWithHint("Create New Task");
        genericStep.iSeePageWithTitle("EIM: Create New Task");
        genericStep.iEnterValueToTextField("AT Comment", "DESCRIPTION");
        genericStep.iEnterValueToTextField("16/02/2025 00:00:00", "DUEDATE");
        genericStep.iClickButtonWithLabel("Save");
    }

    // ----------------------  CREATING USERS ------------------------
    /**
     * I create new user
     *
     * @param login e.g. login="Request Block"
     * @param firstName e.g. firstName="New"
     * @param lastName e.g. lastName="Blocked"
     * @param password e.g. password="Transaction Information Required"
     * @param group e.g. group="Transaction DNB_NR_United_Kingdom_Payment Required"
     * @throws Throwable exception
     */
    @And("^I create user with login: \"([^\"]*)\", firstName: \"([^\"]*)\", lastName: \"([^\"]*)\", password: \""
            + "([^\"]*)\", group: \"([^\"]*)\"$")
    public void iCreateNewUser(String login, String firstName, String lastName, String password, String group)
            throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Administration->Authentication->Create User");
        genericStep.iEnterValueToTextField(login, "LOGIN");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(password, "PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(password, "CONFIRM_PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(firstName, "FIRST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(lastName, "LAST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName("DNB_GenericHomePage", "HOME_PAGE_ID");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iStoreValueInField("LOGIN");
        genericStep.iClickOnLinkWithText("Save");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickElementWithLabel("Groups");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValuesFromListWithName(group, "LIST_FROM");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonToMoveFromLeftToRight();
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Save");
        // ADDING ROLES
        //        genericStep.iClickOnTabWithLabel("Roles");
        //        genericStep.iClickIconButtonWithHint("Add New Role");
        //        genericStep.iSelectValueFromDropdownListWithName("DNB WLM Approver","ROLE_ID");
        //        genericStep.iSelectValueFromDropdownListWithName("Top Level","DOMAIN_ID");
        //        genericStep.iSelectValueFromDropdownListWithName("Group","ORGANIZATION_ID");
        //        genericStep.iClickOnTabWithLabel("Grant");
    }

    /**
     * I create new user with many groups
     *
     * @param login     e.g. login="Request Block"
     * @param firstName e.g. firstName="New"
     * @param lastName  e.g. lastName="Blocked"
     * @param password  e.g. password="Transaction Information Required"
     * @param groups     e.g. group="Transaction DNB_NR_United_Kingdom_Payment Required"
     * @throws Throwable exception
     */
    @And("^I create user with login: \"([^\"]*)\", firstName: \"([^\"]*)\", lastName: \"([^\"]*)\", password: \""
            + "([^\"]*)\", groups: \"([^\"]*)\"$")
    public void iCreateNewUserWithManyGroups(String login, String firstName, String lastName, String password,
                                             String groups) throws Throwable {
        login = utils.getOrConvertValue(login);
        genericStep.iSelectMenuOptionToCallScreen("Administration->Authentication->Create User");
        genericStep.iEnterValueToTextField(login, "LOGIN");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(password, "PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(password, "CONFIRM_PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(firstName, "FIRST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(lastName, "LAST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName("DNB_GenericHomePage", "HOME_PAGE_ID");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iStoreValueInField("LOGIN");
        genericStep.iClickOnLinkWithText("Save");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickElementWithLabel("Groups");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValuesFromListWithName(groups, "LIST_FROM");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonToMoveFromLeftToRight();
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Save");
        // ADDING ROLES
        //        genericStep.iClickOnTabWithLabel("Roles");
        //        genericStep.iClickIconButtonWithHint("Add New Role");
        //        genericStep.iSelectValueFromDropdownListWithName("DNB WLM Approver","ROLE_ID");
        //        genericStep.iSelectValueFromDropdownListWithName("Top Level","DOMAIN_ID");
        //        genericStep.iSelectValueFromDropdownListWithName("Group","ORGANIZATION_ID");
        //        genericStep.iClickOnTabWithLabel("Grant");
    }

    /**
     * Extended method iCreateNewUserWithManyGroups() for situation when list of users doesn't load successfully and
     * here is workaround to create this user to not fail tests on the login level.
     */
    @When("^I create user with login: \"([^\"]*)\", firstName: \"([^\"]*)\", lastName: \"([^\"]*)\", password: \""
            + "([^\"]*)\", groups: \"([^\"]*)\" if I can't login$")
    public void iCreateUserWithLoginFirstNameLastNamePasswordGroupsIfICantLogin(String login, String firstName,
                                                                                String lastName, String password,
                                                                                String groups) throws Throwable {
        try {
            genericProjectWorkflowActions.iSeeWarningMessageWithText("CBP-10012 - Login authentication failed.");
            genericStep.iLogIntoApplicationByLoginAndPassword("admin", "password");
            iCreateNewUserWithManyGroups(login, firstName, lastName, password,  groups);
            genericStep.iLogoutFromApplication();
            genericStep.iLogIntoApplicationByLoginAndPassword(login, password);
        }  catch (Exception | AssertionError e) {
            System.out.println(String.format("User with %s login already exists", login));
        }
    }


    /**
     * I create random new user
     *
     * @param firstName e.g. firstName="New"
     * @param lastName e.g. lastName="Blocked"
     * @param password e.g. password="Transaction Information Required"
     * @param group e.g. group="Transaction DNB_NR_United_Kingdom_Payment Required"
     * @throws Throwable exception
     */
    @And("^I create random user with firstName: \"([^\"]*)\", lastName: \"([^\"]*)\", password: \"([^\"]*)\", group: "
            + "\"([^\"]*)\"$")
    public void iCreateRandomNewUser(String firstName, String lastName, String password, String group)
            throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Administration->Authentication->Create User");
        genericStep.iGenerateRandomValueInVariableWithPrefix("LOGIN", "DNB_USER_");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("[LOGIN]", "LOGIN");
        genericStep.iEnterValueToTextField(password, "PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(password, "CONFIRM_PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(firstName, "FIRST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(lastName, "LAST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName("DNB_GenericHomePage", "HOME_PAGE_ID");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkWithText("Save");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickElementWithLabel("Groups");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValuesFromListWithName(group, "LIST_FROM");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonToMoveFromLeftToRight();
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Save");
        // ADDING ROLES
        //        genericStep.iClickOnTabWithLabel("Roles");
        //        genericStep.iClickIconButtonWithHint("Add New Role");
        //        genericStep.iSelectValueFromDropdownListWithName("DNB WLM Approver","ROLE_ID");
        //        genericStep.iSelectValueFromDropdownListWithName("Top Level","DOMAIN_ID");
        //        genericStep.iSelectValueFromDropdownListWithName("Group","ORGANIZATION_ID");
        //        genericStep.iClickOnTabWithLabel("Grant");
    }

    /**
     * I create random new user with particular Home Page
     *
     * @param firstName e.g. firstName="New"
     * @param lastName e.g. lastName="Blocked"
     * @param password e.g. password="Transaction Information Required"
     * @param group e.g. group="Transaction DNB_NR_United_Kingdom_Payment Required"
     * @param homePage e.g. homePage="DNB_GenericHomePage"
     * @throws Throwable exception
     */
    @And("^I create random user with firstName: \"([^\"]*)\", lastName: \"([^\"]*)\", password: \"([^\"]*)\", group: "
            + "\"([^\"]*)\", Home Page: \"([^\"]*)\"$")
    public void iCreateRandomNewUserWithHomePage(String firstName, String lastName, String password, String group,
                                                 String homePage) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Administration->Authentication->Create User");
        genericStep.iGenerateRandomValueInVariableWithPrefix("LOGIN", "DNB_USER_");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("[LOGIN]", "LOGIN");
        genericStep.iEnterValueToTextField(password, "PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(password, "CONFIRM_PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(firstName, "FIRST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(lastName, "LAST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName(homePage, "HOME_PAGE_ID");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkWithText("Save");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickElementWithLabel("Groups");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValuesFromListWithName(group, "LIST_FROM");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonToMoveFromLeftToRight();
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Save");
        // ADDING ROLES
        //        genericStep.iClickOnTabWithLabel("Roles");
        //        genericStep.iClickIconButtonWithHint("Add New Role");
        //        genericStep.iSelectValueFromDropdownListWithName("DNB WLM Approver","ROLE_ID");
        //        genericStep.iSelectValueFromDropdownListWithName("Top Level","DOMAIN_ID");
        //        genericStep.iSelectValueFromDropdownListWithName("Group","ORGANIZATION_ID");
        //        genericStep.iClickOnTabWithLabel("Grant");
    }

    /**
     * I create random new user with groups
     *
     * @param firstName e.g. firstName="New"
     * @param lastName e.g. lastName="Blocked"
     * @param groups e.g. group="Transaction DNB_NR_United_Kingdom_Payment Required"
     * @throws Throwable exception
     */
    @And("^I create random user with firstName: \"([^\"]*)\", lastName: \"([^\"]*)\", groups: \"([^\"]*)\"$")
    public void iCreateRandomNewUserWithParticularDataAndGroups(String firstName, String lastName, String groups)
            throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Administration->Authentication->Create User");
        genericStep.iGenerateRandomValueInVariableWithPrefix("LOGIN", "DNB_USER_");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("[LOGIN]", "LOGIN");
        genericStep.iEnterValueToTextField("Password1", "PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("Password1", "CONFIRM_PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(firstName, "FIRST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(lastName, "LAST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName("DNB_GenericHomePage", "HOME_PAGE_ID");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkWithText("Save");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickElementWithLabel("Groups");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValuesFromListWithName(groups, "LIST_FROM");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonToMoveFromLeftToRight();
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Save");
        // ADDING ROLES
        //        genericStep.iClickOnTabWithLabel("Roles");
        //        genericStep.iClickIconButtonWithHint("Add New Role");
        //        genericStep.iSelectValueFromDropdownListWithName("DNB WLM Approver","ROLE_ID");
        //        genericStep.iSelectValueFromDropdownListWithName("Top Level","DOMAIN_ID");
        //        genericStep.iSelectValueFromDropdownListWithName("Group","ORGANIZATION_ID");
        //        genericStep.iClickOnTabWithLabel("Grant");
    }

    /**
     * I create new random user with groups
     *
     * @param groups e.g. group="Transaction DNB_NR_United_Kingdom_Payment Required"
     * @throws Throwable exception
     */
    @And("^I create random user with groups: \"([^\"]*)\"$")
    public void iCreateRandomUserWithGroups(String groups)
            throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Administration->Authentication->Create User");
        genericStep.iGenerateRandomValueInVariableWithPrefix("LOGIN", "DNB_USER_");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("[LOGIN]", "LOGIN");
        genericStep.iEnterValueToTextField("Password1", "PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("Password1", "CONFIRM_PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("USER", "FIRST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("[LOGIN]", "LAST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName("DNB_GenericHomePage", "HOME_PAGE_ID");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkWithText("Save");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickElementWithLabel("Groups");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValuesFromListWithName(groups, "LIST_FROM");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonToMoveFromLeftToRight();
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Save");
    }

    /**
     * I create new random user with groups
     *
     * @throws Throwable exception
     */
    @And("^I create random user$")
    public void iCreateRandomUser() throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Administration->Authentication->Create User");
        genericStep.iGenerateRandomValueInVariableWithPrefix("LOGIN", "DNB_USER_");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("[LOGIN]", "LOGIN");
        genericStep.iEnterValueToTextField("Password1", "PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("Password1", "CONFIRM_PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("USER", "FIRST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("[LOGIN]", "LAST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName("DNB_GenericHomePage", "HOME_PAGE_ID");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkWithText("Save");
    }

    /**
     * I create random new user with groups
     *
     * @param firstName e.g. firstName="New"
     * @param lastName e.g. lastName="Blocked"
     * @param password e.g. password="Transaction Information Required"
     * @param groups e.g. group="Transaction DNB_NR_United_Kingdom_Payment Required"
     * @param homePage e.g. homePage="DNB_GenericHomePage"
     * @throws Throwable exception
     */
    @And("^I create random user with firstName: \"([^\"]*)\", lastName: \"([^\"]*)\", password: \"([^\"]*)\", groups: "
            + "\"([^\"]*)\" with Home Page: \"([^\"]*)\"$")
    public void iCreateRandomNewUserWithGroupsWithHomePage(String firstName, String lastName, String password,
                                                       String groups, String homePage) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Administration->Authentication->Create User");
        genericStep.iGenerateRandomValueInVariableWithPrefix("LOGIN", "DNB_USER_");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("[LOGIN]", "LOGIN");
        genericStep.iEnterValueToTextField(password, "PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(password, "CONFIRM_PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(firstName, "FIRST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(lastName, "LAST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName(homePage, "HOME_PAGE_ID");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkWithText("Save");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickElementWithLabel("Groups");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValuesFromListWithName(groups, "LIST_FROM");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonToMoveFromLeftToRight();
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Save");
        // ADDING ROLES
        //        genericStep.iClickOnTabWithLabel("Roles");
        //        genericStep.iClickIconButtonWithHint("Add New Role");
        //        genericStep.iSelectValueFromDropdownListWithName("DNB WLM Approver","ROLE_ID");
        //        genericStep.iSelectValueFromDropdownListWithName("Top Level","DOMAIN_ID");
        //        genericStep.iSelectValueFromDropdownListWithName("Group","ORGANIZATION_ID");
        //        genericStep.iClickOnTabWithLabel("Grant");
    }

    /**
     * I create random new user with some groups and roles.
     *
     * @param firstName e.g. firstName="New"
     * @param lastName e.g. lastName="Blocked"
     * @param password e.g. password="Transaction Information Required"
     * @param group e.g. group="Transaction DNB_NR_United_Kingdom_Payment Required"
     * @param role e.g. role="DNB Read only Case Comment"
     * @throws Throwable exception
     */
    @And("^I create random user with firstName: \"([^\"]*)\", lastName: \"([^\"]*)\", password: \"([^\"]*)\", group: "
            + "\"([^\"]*)\", role: \"([^\"]*)\"$")
    public void iCreateRandomNewUserWithRole(String firstName, String lastName, String password, String group,
                                             String role) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Administration->Authentication->Create User");
        genericStep.iGenerateRandomValueInVariableWithPrefix("LOGIN", "DNB_USER_");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("[LOGIN]", "LOGIN");
        genericStep.iEnterValueToTextField(password, "PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(password, "CONFIRM_PASSWORD");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(firstName, "FIRST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(lastName, "LAST_NAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName("DNB_AML_HomePage", "HOME_PAGE_ID");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkWithText("Save");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickElementWithLabel("Groups");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValuesFromListWithName(group, "LIST_FROM");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonToMoveFromLeftToRight();
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iClickOnTabWithLabel("Roles");
        genericStep.iClickIconButtonWithHint("Add New Role");
        genericStep.iSelectValueFromDropdownListWithName(role, "ROLE_ID");
        genericStep.iSelectValueFromDropdownListWithName("Top Level", "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName("Group", "ORGANIZATION_ID");
        genericStep.iClickOnTabWithLabel("Grant");
    }

    /**
     * It checks if the given value is in the given field in Altinn Form. If no the step (scenario) will fail. The field
     * name  is a name of the database column from the field definition.
     * <p>HTML snippet to inspect: {@code <input type="hidden" value="WSR181227000000001000"
     * name="ALERT_IDENTIFIER">}</p>
     * <p>HTML snippet to inspect: {@code <textarea id="DNB_WLM_RTAlertComment__DNB_WLM_RTAlertCommentBox"
     * name="COMMENT" >Text area value</textarea>}</p>
     *
     * @param value e.g. value="CDD2018122500002" or stored variable name value="[ALERT_IDENTIFIER]" or value between
     * angle brackets {@code <textarea>Text area value</textarea>}
     */

    // --------------- OTHER METHODS ---------------------------
    @And("^I see value: \"([^\"]*)\" in Altinn Form$")
    public void iSeeValueInAltinnForm(String value) {
        String xpath = ".//span[@class='fieldvalue' and text()='" + value
                + "'] | .//tbody/tr[@class='columnvalue']/td[text()='" + value + "'] | .//span[@class='fieldvalue' "
                + "and contains(text(),'" + value + "')]";
        utils.waitForElementVisibility(By.xpath(xpath));
    }

    @When("^I fulfill Search EIM User page with user: \"([^\"]*)\"$")
    public void iFulfillSearchEIMUserPageWithUser(String username) throws Throwable {
        genericStep.iEnterValueToTextField(username, "USER_NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "AlertUserNameResults",
                "Matching Users");
    }

    @When("^I send notification to the user: \"([^\"]*)\" as Mass Action$")
    public void iSendNotificationToTheUserAsMassAction(String username) throws Throwable {
        String xpath;
        WebElement element;
        try {
            xpath = ".//a//img[contains(@alt,'Send Notification')]";
            element = driver.findElement(By.xpath(xpath));
        } catch (NoSuchElementException e) {
            xpath = ".//a//img[contains(@alt,'Send notification')]";
            element = driver.findElement(By.xpath(xpath));
        }
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].click();", element);

        genericStep.iWaitForProcessingEnd();

        genericStep.iSeePageWithTitle("Search EIM User");
        genericStep.iEnterValueToTextField(username, "USER_NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1",
                "cell_EIM_SelectEIMUserResults_userName_1", "Matching Users");

        genericStep.iSeePageWithTitle("EIM: Notifications");
        genericStep.iEnterValueToTextField("AT Comment", "NOTIFICATION");
        genericStep.iClickButtonWithLabel("Send");
    }
}