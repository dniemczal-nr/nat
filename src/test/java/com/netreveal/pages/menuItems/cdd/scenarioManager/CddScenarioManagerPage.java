package com.netreveal.pages.menuItems.cdd.scenarioManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CddScenarioManagerPage extends CommonNetRevealPage<CddScenarioManagerPage> {
    public static CddScenarioManagerPage initCddScenarioManagerPage() {
        return new CddScenarioManagerPage().get();
    }

    @FindBy(xpath = "//span[contains(text(),'In production')]//ancestor::span//ancestor::td//"
            + "preceding-sibling::td[1]//a")
    private WebElement configurationInProduction;

    @FindBy(xpath = "//span[contains(text(),'Enter')]//ancestor::span//ancestor::td//"
            + "preceding-sibling::td[1]//a")
    private WebElement configurationEnteringProduction;

    public void clickConfigurationInProduction() {
        waits.waitForElementToBeClickableAndClick(configurationInProduction);
    }

    public boolean isConfigurationInStatusEnteringProductionPresent() {
        return utils.isElementPresent(configurationEnteringProduction);
    }
}
