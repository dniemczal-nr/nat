package com.netreveal.pages;

import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.By;
import org.openqa.selenium.support.ui.Select;

import java.util.HashSet;
import java.util.Set;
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

    @FindBy(xpath = "//label[text()='Action on Save']")
    private WebElement actionOnSaveHeader;

    @FindBy(xpath = "//select[contains(@name,'REVIEWER_ID')]")
    private WebElement reviewerSelect;

    @FindBy(xpath = "//select[contains(@name,'SUPERVISOR_ID')]")
    private WebElement approverSelect;

    @FindBy(id = "Perform")
    private WebElement performButton;

    @FindBy(id = "Approve")
    private WebElement approveButton;

    @FindBy(id = "Revoke")
    private WebElement revokeButton;

    @FindBy(id = "Rework")
    private WebElement reworkButton;

    @FindBy(id = "Decline")
    private WebElement declineButton;


    public static ReasonAndCommentPage initReasonAndCommentPage() {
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

    public void isReasonCommentMandatory(String isReasonMandatory, String isCommentMandatory) {
        boolean reasonExpected = Boolean.parseBoolean(isReasonMandatory);
        waits.waitForElementVisibility(reasonSelect);
        boolean reasonActualMandatory = reasonSelect.getAttribute("class").contains("mandatory");
        if (reasonExpected && !reasonActualMandatory) {
            throw new RuntimeException("Reason field is expected to be mandatory, but it's not.");
        } else if (!reasonExpected && reasonActualMandatory) {
            throw new RuntimeException("Reason field is not expected to be mandatory, but it is.");
        }

        boolean commentExpected = Boolean.parseBoolean(isCommentMandatory);
        waits.waitForElementVisibility(commentField);
        boolean commentActualMandatory = commentField.getAttribute("class").contains("mandatory");
        if (commentExpected && !commentActualMandatory) {
            throw new RuntimeException("Comment field is expected to be mandatory, but it's not.");
        } else if (!commentExpected && commentActualMandatory) {
            throw new RuntimeException("Comment field is not expected to be mandatory, but it is.");
        }
    }

    public void actionOnSaveVerification(String isActionOnSavePresent, String availableActions, String selectedActionOnSave) {
        boolean shouldBePresent = Boolean.parseBoolean(isActionOnSavePresent);
        if (shouldBePresent) {
            waits.waitForElementVisibility(actionOnSaveHeader);
            String[] actionsArray = availableActions.split("\\s*,\\s*");
            for (String action : actionsArray) {
                By actionLocator = By.xpath("//label[contains(text(),'" + action + "')]");
                WebElement actionElement = driver.findElement(actionLocator);
                if (!actionElement.isDisplayed()) {
                    throw new RuntimeException("Action '" + action + "' is not visible on the page.");
                }
            }
            By selectedActionLocator = By.xpath("//label[contains(text(),'" + selectedActionOnSave + "')]");
            driver.findElement(selectedActionLocator).click();
        } else {
            try {
                if (actionOnSaveHeader.isDisplayed()) {
                    throw new RuntimeException("Action on Save is visible on the page when it should not be.");
                }
            } catch (NoSuchElementException e) {
                // Section is not present — which is exactly what we expect, so do nothing
            }
        }
    }

    public boolean isActionVisibleOnReasonAndCommentPage(String actionName) {
        By actionLabel = By.xpath("//label[contains(normalize-space(),'" + actionName + "')]");
        return !driver.findElements(actionLabel).isEmpty();
    }

    public void validateReasonIsNotEmptyFillTheCommentIfMandatoryAndClickOnSaveButton() {
        waits.waitForElementVisibility(reasonSelect);
        String selectedReason = new Select(reasonSelect).getFirstSelectedOption().getText();
        if (selectedReason == null || selectedReason.trim().isEmpty()) {
            throw new RuntimeException("Reason should not be empty");
        }
        if (commentField.getAttribute("class").contains("mandatory") && (commentField.getText() == null || commentField.getText().trim().isEmpty())) {
            writeComment();
        }
        saveButton.click();
    }

    public void selectActionOnSaveIfPresent(Boolean actionOnSavePresent, String selectedActionOnSave) {
        if (actionOnSavePresent) {
            waits.waitForElementVisibility(actionOnSaveHeader);
            By selectedActionLocator = By.xpath("//label[contains(text(),'" + selectedActionOnSave + "')]");
            driver.findElement(selectedActionLocator).click();
        }
    }

    public boolean isActionOnSavePresent(String keyAction) {
        Set<String> keyActionsWithActionOnSave = Set.of("Link to New Case", "Link to Existing Case", "Link to Current Case", "Closed", "2nd Level Review");
        return keyActionsWithActionOnSave.contains(keyAction);
    }

    public void selectReasonIfEmptyFillCommentIfMandatoryAndClickOnSave(String reason) {
        waits.waitForElementVisibility(reasonSelect);
        String selectedReason = new Select(reasonSelect).getFirstSelectedOption().getText();
        if (selectedReason == null || selectedReason.trim().isEmpty()) {
            selectReason(reason);
        }
        if (commentField.getAttribute("class").contains("mandatory") && (commentField.getText() == null || commentField.getText().trim().isEmpty())) {
            writeComment();
        }
        saveButton.click();
    }

    public void validateReasonFillTheCommentIfMandatoryAndClickOnSaveButton(String reason) {
        waits.waitForElementVisibility(reasonSelect);
        String selectedReason = new Select(reasonSelect).getFirstSelectedOption().getText();
        if (!selectedReason.equalsIgnoreCase(reason)) {
            throw new RuntimeException("Actual reason: " + selectedReason + " does not match the expected value: " + reason);
        }
        if (commentField.getAttribute("class").contains("mandatory") && (commentField.getText() == null || commentField.getText().trim().isEmpty())) {
            writeComment();
        }
        saveButton.click();
    }

    public void fillReasonFillCommentIfMandatorySelectReviewerAndClickOnPerform(String reason, String reviewer) {
        fillReasonAndCommentIfMandatory(reason);
        new Select(reviewerSelect).selectByVisibleText(reviewer);
        performButton.click();
    }

    public void fillReasonFillCommentIfMandatoryAndClickOnSave(String reason) {
        fillReasonAndCommentIfMandatory(reason);
        saveButton.click();
    }

    public void fillReasonFillCommentIfMandatoryAndClickOnRevoke(String reason) {
        fillReasonAndCommentIfMandatory(reason);
        revokeButton.click();
    }

    public void fillReasonFillCommentIfMandatoryAndClickOnRework(String reason) {
        fillReasonAndCommentIfMandatory(reason);
        reworkButton.click();
    }

    public void fillReasonFillCommentIfMandatoryAndClickOnDecline(String reason) {
        fillReasonAndCommentIfMandatory(reason);
        declineButton.click();
    }

    public void fillReasonFillCommentIfMandatorySelectApproverAndClickOnPerform(String reason, String approver) {
        fillReasonAndCommentIfMandatory(reason);
        new Select(approverSelect).selectByVisibleText(approver);
        performButton.click();
    }

    private void fillReasonAndCommentIfMandatory(String reason) {
        waits.waitForElementVisibility(reasonSelect);
        String selectedReason = new Select(reasonSelect).getFirstSelectedOption().getText();
        if (selectedReason == null || selectedReason.trim().isEmpty() || !selectedReason.equalsIgnoreCase(reason)) {
            selectReason(reason);
        }
        if (commentField.getAttribute("class").contains("mandatory") && (commentField.getText() == null || commentField.getText().trim().isEmpty())) {
            writeComment();
        }
    }

    public void fillReasonFillCommentIfMandatoryAndClickOnApprove(String reason) {
        fillReasonAndCommentIfMandatory(reason);
        approveButton.click();
    }
}
