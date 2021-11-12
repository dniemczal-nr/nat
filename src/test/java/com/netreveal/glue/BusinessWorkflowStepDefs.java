package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import io.cucumber.java.en.And;
import org.openqa.selenium.By;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebElement;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.MissingFormatArgumentException;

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
 * <li>{@link #iRunActionBlock(String reason)                                                                   I run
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
 * <li>{@link #iRunActionReassignForInvestigation(String assignTo, String comment)                               I
 * run Reassign for Investigation action and assign alert to: "([^\"]*)" with comment: "([^"]*)"$}
 * <li>{@link #iRunActionReassignForInvestigationAndBackToDetails(String assignTo, String comment)               I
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
 * <li>{@link #iRunActionRequestBlock()                                                                         I run
 * Request Block action$}
 * <li>{@link #iRunActionRequestTransactionInformation()                                                        I run
 * Request transaction information$}
 * <li>{@link #iRunActionRequestTransactionInformationAndBackToDetails()                                        I run
 * Request transaction information and back to alert details$}
 * <li>{@link #iRunActionUnlink()} ()                                                                           I run
 * Unlink action$}
 * <li>{@link #iRunActionUnlinkAndBackToDetails()} ()                                                           I run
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

    public BusinessWorkflowStepDefs(Utils utils) {
        this.genericStep = new GenericStepDefs(utils);
    }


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
    public void iHoveOverToolbarButtonAndClickselectedValue(String title, String value) throws Throwable {
        genericStep.iHoveOverToolbarButton(title);
        genericStep.iClickElementWithLabel(value);
    }

    private void iRunGenericActionBlock(String reason, boolean backToDetails) throws Throwable {
        if (genericStep.utils.getVariable("DATA_SOURCE_NAME") == null
                || genericStep.utils.getVariable("ALERT_IDENTIFIER") == null) {
            genericStep.iClickOnTabWithLabel("Alert Details");
            genericStep.iWaitHereForSeconds("1");
            genericStep.iWaitForProcessingEnd();
            genericStep.iStoreValueInField("DATA_SOURCE_NAME");
            genericStep.iStoreValueInField("ALERT_IDENTIFIER");
        }
        genericStep.iRunWorkflowActionWithReasonAndComment(actionBlock, reason, "AT comment text - Block action");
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
    public void iRunActionBlock(String reason) throws Throwable {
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

    private void iRunGenericActionLinkToNewCase(boolean backToDetails) throws Throwable {
        genericStep.iRunWorkflowActionWithReasonAndComment(actionLinkToNewCase, "",
                "AT comment text - Link to New Case action");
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
        genericStep.iRunWorkflowActionWithReasonAndComment(actionLinkToExistingCase, "",
                "AT comment text - Link to Existing Case action");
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

    private void iRunGenericActionReassignForInvestigation(String assignTo, String comment, boolean backToDetails)
            throws Throwable {
        String commentToEnter = (comment.isEmpty()) ? "AT - Reassign for Investigation" : comment;
        genericStep.iRunWorkflowActionWithReasonAndComment(actionReassignForInvestigation, "", commentToEnter);
        genericStep.iEnterValueToTextField(assignTo, "USER_NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "DNB_WLM_AlertUserNameResults", "Matching Users");
        //        if (backToDetails) {
        //            genericStep.iClickOnLinkWithText("[ALERT_IDENTIFIER]");
        //        }
    }

    /**
     * It runs Reassign for Investigation action workflow action
     *
     * @param assignTo e.g. assignTo="admin lastname"
     * @param comment e.g. comment="AT sample comment"
     * @throws Throwable exception
     */
    @And("^I run Reassign for Investigation action and assign alert to: \"([^\"]*)\" with comment: \"([^\"]*)\"$")
    public void iRunActionReassignForInvestigation(String assignTo, String comment) throws Throwable {
        iRunGenericActionReassignForInvestigation(assignTo, comment, false);
    }

    /**
     * It runs Reassign for Investigation action workflow action
     *
     * @param assignTo e.g. assignTo="admin lastname"
     * @param comment e.g. comment="AT sample comment"
     * @throws Throwable exception
     */
    @And("^I run Reassign for Investigation action and assign alert to: \"([^\"]*)\" with comment: \"([^\"]*)\" and "
            + "back to alert details$")
    public void iRunActionReassignForInvestigationAndBackToDetails(String assignTo, String comment) throws Throwable {
        iRunGenericActionReassignForInvestigation(assignTo, comment, true);
    }


    private void iRunGenericActionReassignForDualControl(String assignTo, boolean backToDetails) throws Throwable {
        genericStep.iClickOnTabWithLabel("Message Details");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iStoreValueInFieldInRowInSectionName("Currency", "1", "Message Details");
        genericStep.iRunWorkflowActionWithReasonAndComment(actionReassignForDualControl, "",
                "AT comment text - Reassign for Dual Control action");
        if (!genericStep.utils.getVariable("Currency").equals("USD")) {
            genericStep.iSeeWarningMessageWithText(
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
        genericStep.iStoreValueInFieldInRowInSectionName("Currency", "1", "Message Details");
        genericStep.iClickOnTabWithLabel("Alert Details");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iStoreValueInField("DATA_SOURCE_NAME");
        genericStep.iRunWorkflowActionWithReasonAndComment(actionRelease, reason, "AT comment text - Release action");


        if (genericStep.utils.getVariable("Currency").equals("USD") && genericStep.utils.getVariable("DATA_SOURCE_NAME")
                .startsWith("DS_")) {
            genericStep.iSeeWarningMessageWithText("Dual Control is required.");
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
    @And("^I run Request Block action$")
    public void iRunActionRequestBlock() throws Throwable {
        genericStep.iRunWorkflowActionWithReasonAndComment(actionRequestBlock, "",
                "AT comment text - Request Block action");

    }


    private void iRunGenericActionRequestTransactionInformation(boolean backToDetails) throws Throwable {
        genericStep.iRunWorkflowActionWithReasonAndComment(actionRequestTransationInformation, "",
                "AT comment text - Transaction Information action");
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
     * <span id="AML__uLinkAlerttoCurrentCase_spanicon" style="">Link to Current Case</span>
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
     * <span id="AML__uLinkAlerttoCurrentCase_spanicon" style="">Link to Current Case</span>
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
    @And("^I run action: \"([^\"]*)\", status in: \"([^\"]*)\", status out: \"([^\"]*)\", reason: \"([^\"]*)\", "
            + "assign to: \"([^\"]*)\"$")
    public void iRunPredefinedWorkflowAction(String actionName, String statusIn, String statusOut, String reason,
                                             String assignTo) throws Throwable {
        genericStep.iClickOnTabWithLabel("Alert Details");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iStoreValueInField("DATA_SOURCE_NAME");
        genericStep.iSeeValueInFieldWithLabel(statusIn, "STATUS_RESOURCE_KEY");
        genericStep.iClickOnTabWithLabel("Message Details");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iStoreValueInFieldInRowInSectionName("Currency", "1", "Message Details");
        switch (actionName) {
            case actionReassignForInvestigation:
                if (assignTo.isEmpty()) {
                    throw new MissingFormatArgumentException("AssignTo cannot be empty");
                }
                iRunActionReassignForInvestigationAndBackToDetails(assignTo, "");
                break;
            case actionRequestBlock:
                iRunActionRequestBlock();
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
                iRunActionUnlinkAndBackToDetails();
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
        //        genericStep.iClickOnTabWithLabel("Alert Details");
        //        genericStep.iWaitHereForSeconds("1");
        //        genericStep.iSeeValueInFieldWithLabel(statusOut, "STATUS_RESOURCE_KEY");
    }

    private void iRunGenericActionUnlink(boolean backToDetails) throws Throwable {
        genericStep.iRunWorkflowActionWithReasonAndComment(actionUnlink, "", "AT comment text - Unlink action");
        if (backToDetails) {
            genericStep.iClickOnLinkWithText("[ALERT_IDENTIFIER]");
        }
    }

    /**
     * It runs Unlink action
     *
     * @throws Throwable exception
     */
    @And("^I run Unlink action and back$")
    public void iRunActionUnlink() throws Throwable {
        //iRunGenericActionUnlink(false);
        genericStep.iRunWorkflowActionWithReasonAndComment(actionUnlink, "", "AT comment text - Unlink action");

    }

    /**
     * It runs Unlink action
     *
     * @throws Throwable exception
     */
    @And("^I run Unlink action and back to alert details$")
    public void iRunActionUnlinkAndBackToDetails() throws Throwable {
        //iRunGenericActionUnlink(true);
        genericStep.iRunWorkflowActionWithReasonAndComment(actionUnlink, "", "AT comment text - Unlink action");

    }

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
        genericStep.iSelectMenuOptionToCallPage("Administration->Authentication->Create User");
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
        genericStep.iClickButtonToMoveFromLeftToRigth();
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Save");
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
        genericStep.iSelectMenuOptionToCallPage("Administration->Authentication->Create User");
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
        genericStep.iClickButtonToMoveFromLeftToRigth();
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Save");
        //        genericStep.iClickOnTabWithLabel("Roles");
        //        genericStep.iClickIconButtonWithHint("Add New Role");
        //        genericStep.iSelectValueFromDropdownListWithName("DNB WLM Approver","ROLE_ID");
        //        genericStep.iSelectValueFromDropdownListWithName("Top Level","DOMAIN_ID");
        //        genericStep.iSelectValueFromDropdownListWithName("Group","ORGANIZATION_ID");
        //        genericStep.iClickOnTabWithLabel("Grant");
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
        genericStep.iSelectMenuOptionToCallPage("Administration->Authentication->Create User");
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
        genericStep.iClickButtonToMoveFromLeftToRigth();
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Save");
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
        genericStep.iSelectMenuOptionToCallPage("Administration->Authentication->Create User");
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
        genericStep.iClickButtonToMoveFromLeftToRigth();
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
    @And("^I run WLM action: \"([^\"]*)\"$")
    public void iRunWLMWorkflowAction(String actionName) throws Throwable {
        iRunWLMWorkflowActionWithReasonAndComment(actionName, "", "");
    }

    /**
     * It runs workflow action with given name, reason and comment
     * <p>HTML snippet to inspect:
     * {@code
     * <a class="textbutton left">
     * <span id="AML__uLinkAlerttoCurrentCase_spanicon" style="">Link to Current Case</span>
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
                                                                      String comment, String reasonLis)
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
}