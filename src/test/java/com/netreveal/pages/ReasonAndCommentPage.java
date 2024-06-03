package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class ReasonAndCommentPage extends CommonNetRevealPage<ReasonAndCommentPage> {

    @FindBy(xpath = "//select[contains(@name,'REASON_CODE')]")
    private WebElement reasonSelect;

    @FindBy(xpath = "//textarea")
    private WebElement commentField;

    @FindBy(id = "Save")
    private WebElement saveButton;

    @FindBy(id = "checkbox_WLM__ReasonCommentFlags__WLM__Sanctioned")
    private WebElement sanctionedFlag;

    @FindBy(id = "checkbox_WLM__ReasonCommentFlags__WLM__PEP")
    private WebElement pepFlag;

    @FindBy(id = "checkbox_WLM__ReasonCommentFlags__WLM__RCA")
    private WebElement rcaFlag;

    @FindBy(id = "checkbox_WLM__ReasonCommentFlags__WLM__OnOtherWatchList")
    private WebElement otherFlag;


    public static ReasonAndCommentPage initAlertDetailsManualPage() {
        return new ReasonAndCommentPage().get();
    }

    public ReasonAndCommentPage selectReason(String reason) {
        new Select(reasonSelect).selectByVisibleText(reason);
        return this;
    }

    public ReasonAndCommentPage writeComment(String comment) {
        commentField.sendKeys(comment);
        return this;
    }

    public ReasonAndCommentPage writeComment() {
        return writeComment("Test comment");
    }

    public void submitWorkflow() {
        saveButton.click();
    }

    public void selectFlag(String flag) {
        switch (flag.toUpperCase()) {
            case "ON OTHER WATCHLIST" -> otherFlag.click();
            case "RCA" -> rcaFlag.click();
            case "PEP" -> pepFlag.click();
            case "SANCTIONED" -> sanctionedFlag.click();
            default -> {
            }
        }
    }
}
