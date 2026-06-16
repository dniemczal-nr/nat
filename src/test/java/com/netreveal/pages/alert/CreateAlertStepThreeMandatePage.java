package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateAlertStepThreeMandatePage extends CommonNetRevealPage<CreateAlertStepThreeMandatePage> {
	@FindBy(xpath = "(//label[contains(normalize-space(),'Mandate ID')]/following::input[@type='text'][1])"
			+ " | ((//div[contains(normalize-space(),'Search for Mandates')]/ancestor::div[1])//input[@type='text'][1])")
	private WebElement mandateIdField;

	@FindBy(xpath = "(//button[normalize-space()='Search'])[1]"
			+ " | (//span[contains(@id,'Search') and normalize-space()='Search'])[1]")
	private WebElement searchButton;

	@FindBy(xpath = "(//a[contains(normalize-space(),'Select:')])[1]")
	private WebElement firstSelectLink;

    public static CreateAlertStepThreeMandatePage initCreateAlertStepThreeMandatePage() {
        return new CreateAlertStepThreeMandatePage().get();
    }

    public void searchAndSelectMandate(String mandateId) {
        waits.waitForElementVisibility(mandateIdField);
        mandateIdField.clear();
        mandateIdField.sendKeys(mandateId);
        waits.waitForElementToBeClickableAndClick(searchButton);

        By resultLinkForMandate = By.xpath("(//a[contains(normalize-space()," + escapeXpathLiteral(mandateId) + ")])[1]");
        try {
            waits.waitForElementToBeClickableAndClick(resultLinkForMandate);
        } catch (Exception ignored) {
            waits.waitForElementToBeClickableAndClick(firstSelectLink);
        }
    }

    private String escapeXpathLiteral(String value) {
        if (!value.contains("'")) {
            return "'" + value + "'";
        }
        return "concat('" + value.replace("'", "',\"'\",'") + "')";
    }
}


