package com.netreveal.pages.menuItems.scenarioManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ScenarioManagerAmlSuspiciousActivityPage extends
        CommonNetRevealPage<ScenarioManagerAmlSuspiciousActivityPage> {
    public static ScenarioManagerAmlSuspiciousActivityPage initScenarioManagerAmlSuspiciousActivityPage() {
        return new ScenarioManagerAmlSuspiciousActivityPage().get();
    }

    @FindBy(xpath = "//span[contains(text(),'In production')]//ancestor::span//ancestor::td//"
            + "preceding-sibling::td[1]//a")
    private WebElement configurationInProduction;

    @FindBy(xpath = "//span[contains(text(),'Enter')]//ancestor::span//ancestor::td//"
            + "preceding-sibling::td[1]//a")
    private WebElement configurationEnteringProduction;

    @FindBy(xpath = "//div[contains(@class, 'error')]")
    private WebElement errorMessage;

    public void clickConfigurationInProduction() {
        waits.waitForElementToBeClickableAndClick(configurationInProduction);
    }

    public boolean isConfigurationInStatusEnteringProductionPresent() {
        return utils.isElementPresent(configurationEnteringProduction);
    }

    public boolean isErrorMessageDisplayed() {
        try {
            waits.waitForElementVisibility(errorMessage);
        } catch (Exception e) {
            return false;
        }
        return utils.isElementPresent(errorMessage);
    }
}
