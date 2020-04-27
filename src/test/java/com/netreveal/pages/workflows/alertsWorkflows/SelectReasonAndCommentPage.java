package com.netreveal.pages.workflows.alertsWorkflows;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;

/**
 * This class is used in workflow screens for assigning and reopening alerts.
 */
public class SelectReasonAndCommentPage extends CommonNetRevealPage<SelectReasonAndCommentPage> {
    public static SelectReasonAndCommentPage initSelectReasonAndCommentPage() {
        return new SelectReasonAndCommentPage().get();
    }

    @FindBy(xpath = "//textarea['EIM_ReasonAndCommentEdit']")
    private WebElement commentField;

    @FindBy(xpath = "//span[contains(@id, 'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//span[@id = 'screenId']/a | //span[@id = 'screenId']")
    private WebElement screenId;

    @FindBy(xpath = "//select['REASON_CODE']")
    private WebElement reasonsDropdown;

    @FindBy(xpath = "//label[text() = 'Stay on this alert']")
    private WebElement stayOnThisAlertRadioButton;

    @FindBy(xpath = "//span[text() = 'Cancel']")
    private WebElement cancelButton;

    @FindBy(xpath = "//label[text() = 'Go to case details']")
    private WebElement goToCaseDetailsRadioButton;

    public void enterCommentAndClickSaveButton(String text) {
        waits.waitForElementVisibility(commentField);
        commentField.sendKeys(text);

        waits.waitForElementVisibility(saveButton);
        saveButton.click();
    }

    public void clickSaveButton() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void performLinkToExistingCaseWorkflow() {
        waits.waitForElementVisibility(screenId);
        waits.waitForElementToBeClickableAndClick(saveButton);
        waits.waitForElementVisibility(screenId);
        if (screenId.getText().equals("WLM__SelectReasonAndComment_Edit")) {
            waits.waitForElementToBeClickableAndClick(saveButton);
        }
    }

    public List<String> getAvailableReasons() {
        waits.waitForElementVisibility(reasonsDropdown);

        By xpath = By.xpath("//select[@name = 'REASON_CODE']//option");
        List<WebElement> listOfWebElements = driver.findElements(xpath);
        List<String> reasonsList = new ArrayList<>();

        for (WebElement element : listOfWebElements) {
            reasonsList.add(element.getText());
        }

        return reasonsList;
    }

    public void selectReason(String reason) {
        waits.waitForElementVisibility(reasonsDropdown);
        utils.selectElementByVisibleText(reasonsDropdown, reason);
    }

    public void selectStayOnThisAlertOption() {
        waits.waitForElementToBeClickableAndClick(stayOnThisAlertRadioButton);
    }

    public void selectGoToCaseDetailsOption() {
        waits.waitForElementToBeClickableAndClick(goToCaseDetailsRadioButton);
    }

    public void selectActionOnSave(String actionOnSave) {
        String actionOnSavePath = "//label[text() = '" + actionOnSave + "']";
        waits.waitForElementToBeClickableAndClick(By.xpath(actionOnSavePath));
    }

    public void clickCancelButton() {
        waits.waitForElementToBeClickableAndClick(cancelButton);
    }
}
