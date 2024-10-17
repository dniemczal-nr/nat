package com.netreveal.glue;

import com.netreveal.pages.menuItems.scenarioManager.ConfigurationPage;
import com.netreveal.pages.menuItems.scenarioManager.ScenarioManagerPage;
import io.cucumber.java.en.When;

public class ScenarioManagerStepDefs {

    private ScenarioManagerPage scenarioManagerPage;
    private ConfigurationPage configurationPage;

    @When("^I click on the Configuration in Production on Scenario Manager Page$")
    public void iClickOnTheConfigurationInProductionOnScenarioManagerPage() {
        ScenarioManagerPage scenarioManagerPage = ScenarioManagerPage.initScenarioManagerPage();
        scenarioManagerPage.clickConfigurationInProduction();
    }

    @When("I click on the {string} tab on Configuration Page")
    public void iClickOnTheTabOnConfigurationPage(String tabName) {
        ConfigurationPage configurationPage = ConfigurationPage.initConfigurationPage();
        configurationPage.clickTabWithName(tabName);
    }
}
