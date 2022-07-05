package com.netreveal.glue;

import com.netreveal.pages.menuItems.scenarioManager.ScenarioManagerPage;
import io.cucumber.java.en.When;

public class ScenarioManagerStepDefs {
    private ScenarioManagerPage scenarioManagerPage;

    @When("^I upload configuration on Scenario Manager Page")
    public void iUploadConfigurationOnScenarioManager() {
        scenarioManagerPage = ScenarioManagerPage.initScenarioManagerPage();
        scenarioManagerPage.fillRequiredToImportConfiguration();
        scenarioManagerPage.clickUpload();
    }

    @When("^I import risk model on Risk Model Page")
    public void iImportRiskModelOnRiskModel() {
        scenarioManagerPage = ScenarioManagerPage.initScenarioManagerPage();
        scenarioManagerPage.fillRequiredToImportRiskModel();
        scenarioManagerPage.clickImport();
    }
}
