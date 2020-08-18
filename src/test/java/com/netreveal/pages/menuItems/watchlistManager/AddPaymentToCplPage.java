package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AddPaymentToCplPage extends CommonNetRevealPage<AddPaymentToCplPage> {

    @FindBy(xpath = "//textarea[@name='MESSAGE_TEXT']")
    private WebElement messageBox;

    @FindBy(xpath = "//span[text()='Process']")
    private WebElement processButton;

    @FindBy(xpath = "//span[text()='Cancel']")
    private WebElement cancelButton;

    @FindBy(xpath = "//span[text()='Submit']")
    private WebElement submitButton;

    @FindBy(xpath = "//textArea[@name='CONTENT']")
    private WebElement inputDataBox;

    @FindBy(xpath = "//textArea[@name='CPL_COMMENT']")
    private WebElement commentBox;

    public static AddPaymentToCplPage initAddPaymentToCplPage() {
        return new AddPaymentToCplPage().get();
    }

    public void clickButton(String button) {
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.xpath("//span[text()='" + button + "']")));
    }

    public void addRequestMessage(String message) {
        waits.waitForElementVisibility(messageBox);
        messageBox.sendKeys(message);
        waits.waitForElementToBeClickableAndClick(processButton);
    }

    public void addRequestComment(String comment) {
        waits.waitForElementInvisibility(commentBox);
        commentBox.sendKeys(comment);
        waits.waitForElementToBeClickableAndClick(submitButton);
    }

    public String getInputDataBoxText() {
        waits.waitForElementVisibility(inputDataBox);
        return inputDataBox.getText();
    }
}
