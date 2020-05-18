package com.netreveal.pages;

import com.netreveal.support.CreateDisclosure;
import org.apache.commons.lang3.RandomStringUtils;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.stream.Collectors;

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

    public void createDisclosure(int numberOfCharacters) {
        editExplanation.clear();
        editExplanation.sendKeys(RandomStringUtils.randomAlphabetic(numberOfCharacters));
        saveButton.click();
    }

    public void cancelCreation() {
        waits.waitForElementToBeClickableAndClick(cancelButton);
    }

    public List<String> getScriptDropdownOptions() {
        waits.waitForElementVisibility(editScript);
        return new Select(editScript).getOptions()
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public boolean isExplanationTextAreaVisible() {
        return utils.isElementPresent(editExplanation);
    }
}
