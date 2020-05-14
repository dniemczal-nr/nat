package com.netreveal.pages;

import com.netreveal.support.CreateDisclosure;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateDisclosurePage extends CommonNetRevealPage<CreateDisclosurePage> {
    @FindBy(xpath = "//select[contains(@id, 'SCRIPT')]")
    private WebElement editScript;

    @FindBy(xpath = "//textarea[contains(@id, 'Explanation')]")
    private WebElement editExplanation;

    @FindBy(xpath = "//span[text()='Save']")
    private WebElement saveButton;

    @FindBy(xpath = "//span[text()='Cancel']")
    private WebElement cancelButton;

    public static CreateDisclosurePage initCreateDisclosurePage() {
        return new CreateDisclosurePage().get();
    }

    public void createDisclosure(CreateDisclosure createDisclosure) {
        waits.waitForElementToBeClickable(editScript);
        utils.selectElementByVisibleText(editScript, createDisclosure.getScript());
        editExplanation.clear();
        editExplanation.sendKeys(createDisclosure.getDescription());
        saveButton.click();
    }
}
