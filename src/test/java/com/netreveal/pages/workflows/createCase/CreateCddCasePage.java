package com.netreveal.pages.workflows.createCase;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateCddCasePage extends CommonNetRevealPage<CreateCddCasePage> {
    public static CreateCddCasePage initCreateCddCasePage() {
        return new CreateCddCasePage().get();
    }

    @FindBy(xpath = "//input[contains(@id, 'NameCreateCase')]")
    private WebElement name;

    @FindBy(id = "//textarea[contains(@id, 'DescriptionCreateCase')]")
    private WebElement description;

    @FindBy(id = "Continue_spanicon")
    private WebElement continueButton;

    @FindBy(xpath = "//input[contains(@id, 'DueDate')]")
    private WebElement dueDate;

    @FindBy(id = "Save")
    private WebElement saveButton;

    public void enterNameOfTheCase(String caseName) {
        waits.waitForElementToBeClickable(name);
        name.sendKeys(caseName);
    }

    public void enterDescription(String text) {
        waits.waitForElementToBeClickable(description);
        description.sendKeys(text);
    }

    public void clickContinueButton() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public boolean isSectionPresent(String sectionName) {
        return utils.isElementPresent(By.xpath("//h3/a[text() = '" + sectionName + "']"));
    }

    public void enterDueDate(String date) {
        waits.waitForElementToBeClickable(dueDate);
        dueDate.sendKeys(date);
    }

    public void clickSaveButton() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }
}
