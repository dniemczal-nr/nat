package com.netreveal.glue;

import com.netreveal.pages.menuItems.cdd.riskModelAdministration.RiskModelManagerCddPage;
import com.netreveal.pages.menuItems.cdd.scenarioManager.CddScenarioManagerPage;
import com.netreveal.pages.menuItems.cdd.scenarioManager.CddConfigurationPage;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.util.List;
import java.util.Map;

public class ScenarioManagerStepDefs {

    private CddScenarioManagerPage cddScenarioManagerPage;
    private CddConfigurationPage cddConfigurationPage;
    private RiskModelManagerCddPage riskModelManagerCddPage;

    @When("^I click on the Configuration in Production on CDD Scenario Manager Page$")
    public void iClickOnTheConfigurationInProductionOnCddScenarioManagerPage() {
        CddScenarioManagerPage cddScenarioManagerPage = CddScenarioManagerPage.initCddScenarioManagerPage();
        cddScenarioManagerPage.clickConfigurationInProduction();
    }

    @When("I click on the {string} tab on CDD Configuration Page")
    public void iClickOnTheTabOnConfigurationPage(String tabName) {
        CddConfigurationPage cddConfigurationPage = CddConfigurationPage.initCddConfigurationPage();
        cddConfigurationPage.clickTabWithName(tabName);
    }

    @Then("I assert that data field {string} is visible on Query Builder on CDD Configuration Page")
    public void iAssertThatDataFieldIsVisibleOnQueryBuilderOnConfigurationPage(String dataField) {
        CddConfigurationPage cddConfigurationPage = CddConfigurationPage.initCddConfigurationPage();
        cddConfigurationPage.checkPresenceOfDataFieldInQueryBuilder(dataField);
    }

    @When("I get number of configuration currently in Production on CDD Configuration Page")
    public void iGetNumberOfConfigurationCurrentlyInProductionOnConfigurationPage() {
        CddConfigurationPage cddConfigurationPage = CddConfigurationPage.initCddConfigurationPage();
        cddConfigurationPage.getConfigurationNumber();
    }

    @Then("I assert that scenarios are on or off on CDD Configuration Page")
    public void iAssertThatScenariosAreOnOrOffOnConfigurationPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        CddConfigurationPage cddConfigurationPage = CddConfigurationPage.initCddConfigurationPage();
        cddConfigurationPage.checkIfScenariosAreOnOrOff(list);
    }

    @When("I click on the Risk Model Currently in Production on Risk Model Manager CDD Page")
    public void iClickOnTheRiskModelCurrentlyInProductionOnRiskModelManagerCddPage() {
        RiskModelManagerCddPage riskModelManagerCddPage = RiskModelManagerCddPage.initRiskModelManagerCddPage();
        riskModelManagerCddPage.clickRiskModelCurrentlyInProduction();
    }

    @Then("I assert that below Risk Model Table is present on Risk Model Manager CDD Page")
    public void iAssertThatBelowRiskModelTableIsPresentOnRiskModelManagerCddPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        RiskModelManagerCddPage riskModelManagerCddPage = RiskModelManagerCddPage.initRiskModelManagerCddPage();
        riskModelManagerCddPage.presentRiskModelTable(list);
    }

    @When("I get the Risk Model Currently in Production text on Risk Model Manager CDD Page")
    public void iGetTheRiskModelCurrentlyInProductionTextOnRiskModelManagerCddPage() {
        RiskModelManagerCddPage riskModelManagerCddPage = RiskModelManagerCddPage.initRiskModelManagerCddPage();
        riskModelManagerCddPage.getRiskModelCurrentlyInProductionText();
    }
}
