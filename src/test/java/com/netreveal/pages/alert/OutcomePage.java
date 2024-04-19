package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

/**
 * Designed with accordance to FOP - fluent object pattern, to improve code flexibility, readability and ease of
 * maintenance.
 */
public class OutcomePage extends CommonNetRevealPage<OutcomePage> {
    @FindBy(css = "#WLM_OutcomeActionFromAllMatches .cs-checkbox.ab-label.sr-only")
    private WebElement addToExclusionListLabel;
    @FindBy(id = "WLM_OutcomeActionFromAllMatches__WLM_AddToExclusionListMass")
    private WebElement hiddenInputExcluded;
    @FindBy(id = "#WLM_OutcomeActionFromAllMatches__REASON_OUTCOME_ID_MASS")
    private WebElement selectOutcome;
    @FindBy(id = "WLM_OutcomeActionFromAllMatches__WLM_Outcome_CommentMass")
    private WebElement commentTextField;
    @FindBy(id = "WLM_OutcomeActionFromAllMatches__WLM_FMGetNextSPAlert__1")
    private WebElement stayOnThisAlertRadio;
    @FindBy(id = "WLM_OutcomeActionFromAllMatches__WLM_FMGetNextSPAlert__0")
    private WebElement getNextAlertRadio;
    @FindBy(id = "WLM_OutcomeActionFromAllMatchesWLM_SaveOutcomeActionFromAllMatches5_spanicon")
    private WebElement saveButton;
    @FindBy(id = "WLM_OutcomeActionFromAllMatchesWLM_ClosePopup10")
    private WebElement cancelButton;

    public static OutcomePage initOutcomePage() {
        return new OutcomePage().get();
    }

    public OutcomePage selectAddToExclusions() {
        String value = hiddenInputExcluded.getAttribute("value");
        if (value.equals("N")) {
            waits.waitForElementToBeClickableAndClick(addToExclusionListLabel);
        }
        return this;
    }

    public OutcomePage deselectAddToExclusion() {
        String value = hiddenInputExcluded.getAttribute("value");
        if (value.equals("Y")) {
            waits.waitForElementToBeClickableAndClick(addToExclusionListLabel);
        }
        return this;
    }

    public OutcomePage selectOutcomeByText(String toSelect) {
        utils.chooseValueFromSelectDropdown(selectOutcome, toSelect);
        return this;
    }

    public OutcomePage fillComment(String comment) {
        commentTextField.clear();
        commentTextField.sendKeys(comment);
        return this;
    }

    public OutcomePage selectStayOnThisAlertRadio() {
        waits.waitForElementToBeClickableAndClick(stayOnThisAlertRadio);
        return this;
    }

    public OutcomePage getNextAlertRadio() {
        waits.waitForElementToBeClickableAndClick(getNextAlertRadio);
        return this;
    }

    /**
     * Clicking save button terminates the page - no action should be taken on it
     */
    public void clickSaveButton() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void clickCancelButton() {
        waits.waitForElementToBeClickableAndClick(cancelButton);
    }
}