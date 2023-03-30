package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.project_specific.ProjectWorklowActions;
import com.netreveal.support.Utils;
import io.cucumber.java.en.And;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.Select;
import org.testng.Assert;

import java.util.Arrays;
import java.util.LinkedList;
import java.util.List;

import static com.google.common.truth.Truth.assertThat;

public class GenericProjectWorkflowActions extends BasePage<GenericProjectWorkflowActions> {

    private final GenericStepDefs genericStep;
    public Utils utils;
    private final ProjectWorklowActions projectWorkflowActions;

    private final String confirm = "Confirm";

    private final List<String> projectActionsList = new LinkedList<>(Arrays.asList(confirm));

    public GenericProjectWorkflowActions(GenericStepDefs genericStep, ProjectWorklowActions projectWorkflowActions,
                                         Utils utils) {
        this.genericStep = genericStep;
        this.projectWorkflowActions = projectWorkflowActions;
        this.utils = utils;
    }

    public boolean checkIfActionIsProjectSpecific(String actionName) {
        return projectActionsList.contains(actionName);
    }

    @When("^I run Confirm action with reason: \"([^\"]*)\", PEP type: \"([^\"]*)\", on lists: \"([^\"]*)\" "
            + "and comment: \"([^\"]*)\"$")
    public void iRunConfirmWorkflowAction(String reason, String PEPType, String lists, String comment)
            throws Throwable {
        genericStep.iClickButtonWithLabel(confirm);
        genericStep.iSelectValueFromDropdownListWithName(reason, "REASON_CODE");
        genericStep.iSelectValueFromDropdownListWithName(PEPType, "PEP_TYPE");
        if (comment.isEmpty()) {
            comment = "AT Comment";
        }
        genericStep.iEnterValueToTextField(comment, "COMMENT");
        genericStep.iClickOnCheckBoxWithName("SANCTIONED_FLAG");
        genericStep.iClickButtonWithLabel("Save");
    }

    @When("^I run Confirm action with reason: \"([^\"]*)\" and comment: \"([^\"]*)\"$")
    public void iRunConfirmWorkflowAction(String reason, String comment) throws Throwable {
        iRunConfirmWorkflowAction(reason, "", "", comment);
    }

    @When("^I run project action: \"([^\"]*)\" with reason: \"([^\"]*)\" and comment: \"([^\"]*)\"$")
    public void iRunProjectActionWithReasonAndComment(String actionName, String reason, String comment)
            throws Throwable {
        switch (actionName) {
            case confirm:
                iRunConfirmWorkflowAction(reason, comment);
                break;
            default:
                break;
        }
    }

    /**
     * I enter long text into text field:
     *
     * @param fieldName e.g. fieldName="COMMENT_TEXT"
     * @throws Throwable exception
     */
    @And("^I enter long text into text field: \"([^\"]*)")
    public void iEnterLongTextToTextField(String fieldName) throws Throwable {
        genericStep.iEnterValueToTextField("Far far away, behind the word mountains, far from the countries Vokalia "
                + "and Consonantia, there live the blind texts. Separated they live in Bookmarksgrove right at the "
                + "coast of the Semantics, a large language ocean. A small river named Duden flows by their place and"
                + " supplies it with the necessary regelialia. It is a paradisematic country, in which roasted parts "
                + "of sentences fly into your mouth. Even the all-powerful Pointing has no control about the blind "
                + "texts it is an almost unorthographic life One day however a small line of blind text by the name "
                + "of Lorem Ipsum decided to leave for the far World of Grammar. The Big Oxmox advised her not to do "
                + "so, because there were thousands of bad Commas, wild Question Marks and devious Semikoli, but the "
                + "Little Blind Text didn’t listen. She packed her seven versalia, put her initial into the belt and "
                + "made herself on the way. When she reached the first hills of the Italic Mountains, she had a last "
                + "view back on the skyline of her hometown Bookmarksgrove, the headline of Alphabet Village and the "
                + "subline of her own road, the Line Lane. Pityful a rethoric question ran over her cheek, then she "
                + "continued her way. On her way she met a copy. The copy warned the Little Blind Text, that where it"
                + " came from it would have been rewritten a thousand times and everything that was left from its "
                + "origin would be the word \"and\" and the Little Blind Text should turn around and return to its "
                + "own, safe country. But nothing the copy said could convince her and so it didn’t take long until a"
                + " few insidious Copy Writers ambushed her, made her drunk with Longe and Parole and dragged her "
                + "into their agency, where they abused her for their projects again and again. And if she hasn’t "
                + "been rewritten, then they are still using her. Far far away, behind the word mountains, far from "
                + "the countries Vokalia and Consonantia, there live the blind texts. Separated they live in "
                + "Bookmarksgrove right at the coast of the Semantics, a large language ocean. A small river named "
                + "Duden flows by their place and supplies it with the necessary regelialia. It is a paradisematic "
                + "country, in which roasted parts of sentences fly into your mouth. Even the all-powerful Pointing "
                + "has no control about the blind texts it is an almost unorthographic life One day however a small "
                + "line of blind text by the name of Lorem Ipsum decided to leave for the far World of Grammar. The "
                + "Big Oxmox advised her not to do so, because there were thousands of bad Commas, wild Question "
                + "Marks and devious Semikoli, but the Little Blind Text didn’t listen. She packed her seven "
                + "versalia, put her initial into the belt and made herself on the way. When she reached the first "
                + "hills of the Italic Mountains, she had a last view back on the skyline of her hometown "
                + "Bookmarksgrove, the headline of Alphabet Village and the subline of her own road, the Line Lane. "
                + "Pityful a rethoric question ran over her cheek, then she continued her way. On her way she met a "
                + "copy. The copy warned the Little Blind Text, that where it came from it would have been rewritten "
                + "a thousand times and everything that was left from its origin would be the word \"and\" and the "
                + "Little Blind Text should turn around and return to its own, safe country. But nothing the copy "
                + "said could convince her and so it didn’t take long until a few insidious Copy Writers ambushed "
                + "her, made her drunk with Longe and Parole and dragged her into their agency, where they abused her"
                + " for their projects again and again. And if she hasn’t been rewritten, then they are still using "
                + "her. Far far away, behind the word mountains, far from the countries Vokalia and Consonantia, "
                + "there live the blind texts. Separated they live in Bookmarksgrove right at the coast of the "
                + "Semantics, a large language ocean. A small river named Duden flows by their place and supplies it "
                + "with the necessary regelialia. It is a paradisematic country, in which roasted parts of sentences "
                + "fly into your mouth. Even the all-powerful Pointing has no control about the blind texts it",
                fieldName);
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * It checks list of possible workflow actions reasons based on parameter List of possible workflow actions has to
     * be stored on configuration.parameters file Step make strict check: - All workflow action reasons added to
     * parameter have to be visible - User cannot by able to select any redundant workflow action reason that is not add
     * to paramater
     *
     * @param statusParameterName e.g. statusParameterName="WORKFLOW.CDD.ALERT.ACTION.RECOMMEND_TO_ACCEPT.REASONS"
     */
    @And("^I see workflow action reasons specified by configuration parameter: \"([^\"]*)\"$")
    public void iSeeWorkflowActionReasonsSpecifiedByConfParam(String statusParameterName)  {
        String expectedWorkflowActions = utils.getConfiguration(statusParameterName);

        List<String> expectedWWActionsList = new LinkedList<>(Arrays.asList(expectedWorkflowActions.split(",")));

        String listName = "REASON_CODE";
        utils.waitForElementVisibility(By.name(listName));
        Select ddList = new Select(driver.findElement(
                By.cssSelector(String.format(utils.getLocatorPropValue("CSS_DROPDOWN_LIST"), listName))));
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
    @And("^I run action: \"([^\"]*)\"$")
    public void iRunWorkflowAction(String actionName) throws Throwable {
        iRunWorkflowActionWithReasonAndComment(actionName, "", "");
    }

    /**
     * It runs workflow action with given name and reason
     * <p>HTML snippet to inspect:
     * {@code
     * <a class="textbutton left">
     * <span id="AML__uLinkAlerttoCurrentCase_spanicon" style="">Link to Current Case</span>
     * </a>}
     * </p>
     *
     * @param actionName e.g. actionName="Link to New Case"
     * @param reason e.g. reason="Real hit, transaction frozen"
     * @throws Throwable exception
     */
    @And("^I run action: \"([^\"]*)\" with reason: \"([^\"]*)\"$")
    public void iRunWorkflowActionWithReason(String actionName, String reason) throws Throwable {
        iRunWorkflowActionWithReasonAndComment(actionName, reason, "");
    }

    /**
     * It checks list of possible workflow actions on any entity (Case/Alert) List of possible workflow actions has to
     * be stored on configuration.parameters file Step make strict check: - All workflow actions added to parameter have
     * to be visible - User cannot be able to launch any redundant workflow action that is not add to paramater
     *
     * @param statusParameterName e.g. statusParameterName="WORKFLOW.CDD.ACTIONS.STATUS.UNDER_INVERSTIGATION"
     * @throws Throwable exception
     */
    @And("^I see workflow actions specified by configuration parameter: \"([^\"]*)\"$")
    public void iSeeWorkflowActionSpecifiedByConfParam(String statusParameterName) throws Throwable {
        genericStep.iHoveOverKeyActions();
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

        StringBuilder redundantErrorMessage = new StringBuilder("\nFollowing redundant workflow actions are visible:");
        StringBuilder missingErrorMessage = new StringBuilder("\nFollowing workflow actions are missing:");
        boolean testPassed = true;

        for (String redundantWWAction : redundantWWActions) {
            redundantErrorMessage.append("\n  - ").append(redundantWWAction);
            testPassed = false;
        }

        for (String missingWWAction : expectedWWActionsList) {
            missingErrorMessage.append("\n  - ").append(missingWWAction);
            testPassed = false;
        }

        if (!testPassed) {
            String expectedErrorMessage = "\n\nList of expected actions: " + expectedWorkflowActions;
            Assert.fail(redundantErrorMessage + missingErrorMessage.toString() + expectedErrorMessage);
        }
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
    @And("^I run action: \"([^\"]*)\" with reason: \"([^\"]*)\" and comment: \"([^\"]*)\"$")
    public void iRunWorkflowActionWithReasonAndComment(String actionName, String reason, String comment)
            throws Throwable {
        iRunWorkflowActionWithReasonAndCommentAndAssigment(actionName, "", reason, comment, "");
    }

    @And("^I run action: \"([^\"]*)\" with reason: \"([^\"]*)\" and comment: \"([^\"]*)\" and assign to: \"([^\"]*)\""
            + ". I check list of reasons: \"([^\"]*)\"$")
    public void iRunWorkflowActionWithReasonAndCommentAndAssigment(String actionName, String assignTo, String reason,
                                                                   String comment, String reasonList) throws Throwable {
        if (assignTo.isEmpty()) {
            assignTo = utils.getVariable("LOGGED_USER_FULLNAME");

            if (!projectWorkflowActions.checkIfActionIsProjectSpecific(actionName)) {
                if (comment.isEmpty()) {
                    comment = "AT Comment";
                }

                if (driver.findElements(By.xpath(utils.getLocatorPropValue("XPATH_WORKFLOW_ACTION_SECTION_HORIZONTAL")))
                        .size() > 0) {
                    genericStep.iSelectValueFromDropdownListWithName(actionName, "workflowActionId");
                    if (!reason.isEmpty()) {
                        genericStep.iSelectValueFromDropdownListWithName(reason, "workflowReasonCode");
                    }
                    genericStep.iEnterValueToTextField(comment, "workflowAuditComment");
                    genericStep.iClickButtonWithLabel("Perform");
                }
            }
        } else {
            projectWorkflowActions.iRunWorkflowActionWithReasonAndComment(actionName, reason, comment);
        }
    }

    @And("^I run action: \"([^\"]*)\" with reason: \"([^\"]*)\" and comment: \"([^\"]*)\" and assign to: \"([^\"]*)\"$")
    public void iRunWorkflowActionWithReasonAndCommentAndAssigment(String actionName, String assignTo, String reason,
                                                                   String comment) throws Throwable {
        iRunWorkflowActionWithReasonAndCommentAndAssigment(actionName, assignTo, reason, comment, "");
    }

    @And("^I run action: \"([^\"]*)\". I check list of reasons: \"([^\"]*)\"$")
    public void iRunWorkflowActionWithReasonAndCommentAndAssigmentList(String actionName, String reasonListParam)
            throws Throwable {
        iRunWorkflowActionWithReasonAndCommentAndAssigment(actionName, "", "", "", reasonListParam);
    }

    @And("^I see that active workflow item has following status: \"([^\"]*)\"$")
    public void iSeeThatWorkflowItemHasFollowingStatus(String status) throws Throwable {
        By xpath = By.xpath(".//div[contains(@id,'KeyAction')]//a[contains(text(),'Key Actions')]");
        WebElement element = driver.findElement(xpath);
        String currentStatus = element.getText().split(":")[0];

        if (!currentStatus.equals(status)) {
            Assert.fail(
                    String.format("Entity has wrong status. Current status: %s, expected: %s", currentStatus, status));
        }
    }

    // ----------- WORKFLOW MESSAGES METHODS -----------
    /**
     * It checks if the message with given text appeared. in the row on section is not empty. If message
     * did not appear then the step (scenario) will fail. Class of the message (warning/success/error) doesn't matter.
     *
     * @param message e.g. warningMessage="Dual Control is required. Reassign the alert for Dual Control."
     */
    @And("^I see message with text: \"([^\"]*)\"$")
    public void iSeeMessageWithText(String message) {
        String xpath = ".//div[@class='warning' or @class='success' or @class='error']";
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getText()).contains(message);
    }

    /**
     * It checks if the warning message with given text appeared. in the row on section is not empty. If warning message
     * did not appear then the step (scenario) will fail.
     *
     * @param warningMessage e.g. warningMessage="Dual Control is required. Reassign the alert for Dual Control."
     */
    @And("^I see warning containing message: \"([^\"]*)\"$")
    public void iSeeWarningMessageWithText(String warningMessage) {
        String xpath = ".//div[@class='warning'] | .//span[@class='validationError']";
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getText()).contains(warningMessage);
    }

    /**
     * It checks if the warning message with given text appeared. in the row on section is not empty. If warning message
     * did not appear then the step (scenario) will fail.
     *
     * @param warningMessage e.g. warningMessage="Dual Control is required. Reassign the alert for Dual Control."
     */
    @And("^I do not see warning containing message: \"([^\"]*)\"$")
    public void iDoNotSeeWarningMessageWithText(String warningMessage) {
        String xpath = ".//div[@class='warning'] | .//span[@class='validationError'] | .//span[@class='error']";
        int numOfWarningsDisplayed = driver.findElements(By.xpath(xpath)).size();
        if (numOfWarningsDisplayed < 1) {
            assertThat(true).isTrue();
        } else {
            assertThat(!(driver.findElement(By.xpath(xpath)).getText()).contains(warningMessage)).isTrue();
        }
    }

    /**
     * It checks if the warning message with given text appeared. in the row on section is not empty. If warning message
     * did not appear then the step (scenario) will fail.
     *
     * @param successMessage e.g. successMessage="Workflow action completed."
     */
    @And("^I see success containing message: \"([^\"]*)\"$")
    public void iSeeSuccessMessageWithText(String successMessage) {
        String xpath = ".//div[@class='success']";
        utils.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getText()).contains(successMessage);
    }
}