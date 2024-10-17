package com.netreveal.pages.menuItems.scenarioManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ScenarioManagerPage extends CommonNetRevealPage<ScenarioManagerPage> {
    public static ScenarioManagerPage initScenarioManagerPage() {
        return new ScenarioManagerPage().get();
    }

    @FindBy(xpath = ("//span[text()='In production']//ancestor::span//ancestor::td//preceding-sibling::td[1]//a"))
    private WebElement configurationInProduction;

    public void clickConfigurationInProduction() {
        waits.waitForElementToBeClickableAndClick(configurationInProduction);
    }
}
