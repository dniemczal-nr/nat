package com.netreveal.pages.menuItems.scenarioManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;

public class ScenarioManagerPage extends CommonNetRevealPage<ScenarioManagerPage> {

    @FindBy(xpath = "//div[contains(@id, 'IndividualCustomer-accordion-Detection')]//a[@role='button']")
    private List<WebElement> scenarioList;

    public static ScenarioManagerPage initScenarioManagerPage() {
        return new ScenarioManagerPage().get();
    }

    public List<String> getScenarioList() {
        List<String> scenarioListStr = new ArrayList<>();
        for (WebElement w: scenarioList) {
            scenarioListStr.add(w.getText());
        }
        return scenarioListStr;
    }
}
