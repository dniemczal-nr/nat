package com.netreveal.pages;

import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.stream.Collectors;

public class ReasonAndCommentPage extends CommonNetRevealPage<ReasonAndCommentPage> {

    @FindBy(xpath = "//select[contains(@name,'REASON_CODE')]")
    private WebElement reasonSelect;

    @FindBy(xpath = "//textarea")
    private WebElement commentField;

    @FindBy(id = "Save")
    private WebElement saveButton;

    @FindBy(xpath = "//*[contains(@class, 'fieldspan_WLM__Sanctioned')]/..")
    private WebElement sanctionedFlag;

    @FindBy(xpath = "//*[contains(@class, 'fieldspan_WLM__PEP')]/..")
    private WebElement pepFlag;

    @FindBy(xpath = "//*[contains(@id, 'WLM__ReasonCommentFlags__WLM__RCA')]/..")
    private WebElement rcaFlag;

    @FindBy(xpath = "//*[contains(@class, 'fieldspan_WLM__OnOtherWatchList')]/..")
    private WebElement otherFlag;


    public static ReasonAndCommentPage initAlertDetailsManualPage() {
        return new ReasonAndCommentPage().get();
    }

    public ReasonAndCommentPage selectReason(String reason) {
        try {
            new Select(reasonSelect).selectByVisibleText(reason);
        } catch (NoSuchElementException e) {
            var selectOptions = new Select(reasonSelect).getOptions();
            String options = selectOptions.stream()
                    .map(WebElement::getText)
                    .collect(Collectors.joining(";"));
            throw new RuntimeException("Reason mismatch. Expected: %s,%nActual: %s".formatted(reason, options));
        }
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
