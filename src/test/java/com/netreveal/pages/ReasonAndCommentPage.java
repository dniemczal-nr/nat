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

    @FindBy(xpath = "(//label[contains(@for, 'checkbox_WLM__ReasonCommentFlags__WLM__PEP')])[2]")
    private WebElement pepFlag;

    @FindBy(xpath = "//*[contains(@id, 'WLM__ReasonCommentFlags__WLM__RCA')]/../label")
    private WebElement rcaFlag;

    @FindBy(xpath = "(//label[contains(@for, 'checkbox_WLM__ReasonCommentFlags__WLM__PEP')])[2]")
    private WebElement otherFlag;

    @FindBy(xpath = "//label[contains(text(), 'Stay on this alert')]")
    private WebElement stayOnThisAlert;
    
    @FindBy(xpath = "//label[contains(text(), 'Get next alert')]")
    private WebElement getNextAlert;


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

    public void submitWorkflowAndStayOnThisAlert() {
        try {
            stayOnThisAlert.click();
        } catch (NoSuchElementException ignored) {
            logger.info("Stay on this alert button not found");
        }
        saveButton.click();
    }

    public void submitWorkflowAndGetNextAlert() {
        try {
            getNextAlert.click();
        } catch (NoSuchElementException ignored) {
            logger.info("Get next alert button not found");
        }
        saveButton.click();
    }
    
    public void selectFlag(String flag) {
        switch (flag.toUpperCase()) {
            case "ON OTHER WATCHLIST" -> utils.clickUsingJavascript(otherFlag);
            case "RCA" -> utils.clickUsingJavascript(rcaFlag);
            case "PEP" -> utils.clickUsingJavascript(pepFlag);
            case "SANCTIONED" -> utils.clickUsingJavascript(sanctionedFlag);
            default -> {
            }
        }
    }

    public void submitWorkflow() {
        saveButton.click();
    }
}
