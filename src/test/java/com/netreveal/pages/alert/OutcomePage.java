package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

/**
 * Designed with accordance to FOP - fluent object pattern, to improve code flexibility, readability and ease of
 * maintenance.
 */
@SuppressWarnings("unused")
public class OutcomePage extends CommonNetRevealPage<OutcomePage> {
    @FindBy(xpath = "//label[contains(text(),'field.WLM_AddToExclusionListMass.caption')]")
    private WebElement addToExclusionListLabel;
    @FindBy(xpath = "//*[contains(@id,'WLM_AddToExclusionListMass') and contains(@type, 'hidden')]")
    private WebElement hiddenInputExcluded;
    @FindBy(id = "WLM_OutcomeReasonMass_tokenised_dropdown_WLM_OutcomeActionFromAllMatches_select_tokenised")
    private WebElement selectOutcome;
    @FindBy(id = "WLM_OutcomeActionFromAllMatches__WLM_Outcome_CommentMass")
    private WebElement commentTextField;
    @FindBy(xpath = "//label[contains(@for,'FMGetNextSPAlert__1')]")
    private WebElement stayOnThisAlertRadio;
    @FindBy(xpath = "//label[contains(@for,'FMGetNextSPAlert__0')]")
    private WebElement getNextAlertRadio;
    @FindBy(id = "WLM_OutcomeActionFromAllMatchesWLM_SaveOutcomeActionFromAllMatches5_spanicon")
    private WebElement saveButton;
    @FindBy(id = "WLM_OutcomeActionFromAllMatchesWLM_ClosePopup10")
    private WebElement cancelButton;
    @FindBy(xpath = "//div[contains(@id,'WLM_OutcomeReasonMass_tokenised_dropdown_WLM_OutcomeActionFrom')]")
    private WebElement areaOutcome;
    @FindBy(css = ".chosen-search-input.default")
    private WebElement areaOutcomeWritable;
    @FindBy(css = ".chosen-results > li")
    private WebElement firstOption;


    public static OutcomePage initOutcomePage() {
        return new OutcomePage().get();
    }

    public OutcomePage deselectAddToExclusion() {
        String value = hiddenInputExcluded.getAttribute("value");
        if (value.equals("Y")) {
            utils.clickUsingJavascript(addToExclusionListLabel);
        }
        return this;
    }

    public OutcomePage selectOutcomeByText(String toSelect) {
        areaOutcome.click();
        areaOutcomeWritable.sendKeys(toSelect);
        firstOption.click();
        return this;
    }
    
    public OutcomePage selectOutcomeByText() {
        return selectOutcomeByText("(01)");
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
    
    public OutcomePage selectGetNextAlertRadio() {
        waits.waitForElementToBeClickableAndClick(getNextAlertRadio);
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
