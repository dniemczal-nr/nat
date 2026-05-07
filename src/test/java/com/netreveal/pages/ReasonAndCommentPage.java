package com.netreveal.pages;

import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.HashSet;
import java.util.stream.Collectors;

public class ReasonAndCommentPage extends CommonNetRevealPage<ReasonAndCommentPage> {

    @FindBy(xpath = "//select[contains(@name,'REASON_CODE')]")
    private WebElement reasonSelect;

    @FindBy(xpath = "//textarea")
    private WebElement commentField;

    @FindBy(id = "Save")
    private WebElement saveButton;

    @FindBy(xpath = "//*[contains(@class, 'fieldspan_WLM__Sanctioned')]/label")
    private WebElement sanctionedFlag;

    @FindBy(xpath = "//*[contains(@class, 'fieldspan_WLM__PEP')]/../label")
    private WebElement pepFlag;

    @FindBy(xpath = "//*[contains(@id, 'WLM__ReasonCommentFlags__WLM__RCA')]/../label")
    private WebElement rcaFlag;

    @FindBy(xpath = "//*[contains(@class, 'fieldspan_WLM__OnOtherWatchList')]/../label")
    private WebElement otherFlag;

    @FindBy(xpath = "//label[contains(text(), 'Stay on this alert')]")
    private WebElement stayOnThisAlert;


    public static ReasonAndCommentPage initAlertDetailsManualPage() {
        return new ReasonAndCommentPage().get();
    }

    public ReasonAndCommentPage selectReason(String reason) {
        waits.waitForElementVisibility(reasonSelect);
        try {
            new Select(reasonSelect).selectByVisibleText(reason);
        } catch (NoSuchElementException e) {
            var selectOptions = new Select(reasonSelect).getOptions();
            String options = selectOptions.stream()
                    .map(WebElement::getText)
                    .collect(Collectors.joining(";"));
            throw new RuntimeException(String.format("Reason mismatch. Expected: %s,%nActual: %s", reason, options));
        }
        return this;
    }

    public HashSet<String> getReasons() {
        var selectOptions = new Select(reasonSelect).getOptions();
        return selectOptions.stream()
                .map(WebElement::getText)
                .collect(Collectors.toCollection(HashSet<String>::new));
    }

    public ReasonAndCommentPage writeComment(String comment) {
        commentField.sendKeys(comment);
        return this;
    }

    public ReasonAndCommentPage writeComment() {
        return writeComment("Test comment");
    }

    public void submitWorkflow() {
        try {
            stayOnThisAlert.click();
        } catch (NoSuchElementException ignored) {
        }
        saveButton.click();
    }

    public void selectFlag(String flag) {
        String upperFlag = flag.toUpperCase();

        switch (upperFlag) {
            case "ON OTHER WATCHLIST":
                utils.clickUsingJavascript(otherFlag);
                break;
            case "RCA":
                utils.clickUsingJavascript(rcaFlag);
                break;
            case "PEP":
                utils.clickUsingJavascript(pepFlag);
                break;
            case "SANCTIONED":
                utils.clickUsingJavascript(sanctionedFlag);
                break;
            default:
        }
    }
}
