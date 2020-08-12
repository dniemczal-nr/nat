package com.netreveal.pages;

import com.netreveal.support.pages.CreateOrEditDisclosure;
import org.apache.commons.lang3.RandomStringUtils;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.stream.Collectors;

public class DisclosureNarrativePage extends CommonNetRevealPage<DisclosureNarrativePage> {

    @FindBy(xpath = "//select[contains(@id, 'SCRIPT')]")
    private WebElement editScript;

    @FindBy(xpath = "//textarea[contains(@id, 'Explanation')]")
    private WebElement editExplanation;

    @FindBy(xpath = "//span[text()='Save']")
    private WebElement saveButton;

    @FindBy(xpath = "//span[text()='Cancel']")
    private WebElement cancelButton;

    @FindBy(xpath = "//div[contains(@id, 'Disclosure_Key_Actions')]//div[contains(@id, 'section')]")
    private WebElement disclosureKeyActionsSection;

    @FindBy(xpath = "//select[contains(@id, 'CreateDisclosure')]")
    private WebElement sarTypes;

    public static DisclosureNarrativePage initDisclosureNarrativePage() {
        return new DisclosureNarrativePage().get();
    }

    public void createOrEditDisclosure(CreateOrEditDisclosure createOrEditDisclosure) {
        waits.waitForElementToBeClickable(editScript);
        utils.selectElementByVisibleText(editScript, createOrEditDisclosure.getScript());
        editExplanation.clear();
        editExplanation.sendKeys(createOrEditDisclosure.getDescription());
        saveButton.click();
    }

    public void createDisclosure(int numberOfCharacters) {
        waits.waitForElementToBeClickable(editScript);
        utils.selectElementByVisibleText(editScript, "Case Narrative");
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

    public void clickKeyActionButton(String actionText) {
        waits.waitForElementVisibility(disclosureKeyActionsSection);
        waits.waitForElementToBeClickableAndClick(disclosureKeyActionsSection.findElement(By.linkText(actionText)));
    }

    public boolean isKeyActionButtonVisible(String buttonText) {
        waits.waitForElementVisibility(disclosureKeyActionsSection);
        return utils.isElementPresent(By.linkText(buttonText));
    }

    public boolean isKeyActionSectionVisible() {
        return utils.isElementPresent(disclosureKeyActionsSection);
    }

    public List<String> getSarTypesOptions() {
        waits.waitForElementVisibility(sarTypes);
        return new Select(sarTypes).getOptions()
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }
}
