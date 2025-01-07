package com.netreveal.glue;

import com.netreveal.pages.menuItems.cdd.riskModelAdministration.RiskModelManagerCddPage;
import com.netreveal.pages.menuItems.cdd.scenarioManager.CddScenarioManagerPage;
import com.netreveal.pages.menuItems.cdd.scenarioManager.CddConfigurationPage;
import com.netreveal.pages.menuItems.scenarioManager.ScenarioManagerAmlSuspiciousActivityPage;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class ScenarioManagerStepDefs {

    private CddScenarioManagerPage cddScenarioManagerPage;
    private CddConfigurationPage cddConfigurationPage;
    private RiskModelManagerCddPage riskModelManagerCddPage;
    private ScenarioManagerAmlSuspiciousActivityPage scenarioManagerAmlSuspiciousActivityPage;

    @When("^I click on the Configuration in Production on CDD Scenario Manager Page$")
    public void iClickOnTheConfigurationInProductionOnCddScenarioManagerPage() {
        cddScenarioManagerPage = CddScenarioManagerPage.initCddScenarioManagerPage();
        cddScenarioManagerPage.clickConfigurationInProduction();
    }

    @When("^I click on the Configuration in Production on AML Scenario Manager Page$")
    public void iClickOnTheConfigurationInProductionOnAmlScenarioManagerPage() {
        scenarioManagerAmlSuspiciousActivityPage = ScenarioManagerAmlSuspiciousActivityPage
                .initScenarioManagerAmlSuspiciousActivityPage();
        scenarioManagerAmlSuspiciousActivityPage.clickConfigurationInProduction();
    }

    @Then("^I assert that error message is not displayed on AML Scenario Manager Page$")
    public void iAssertThatErrorMessageIsNotDisplayedOnAmlScenarioManagerPage() {
        scenarioManagerAmlSuspiciousActivityPage = ScenarioManagerAmlSuspiciousActivityPage
                .initScenarioManagerAmlSuspiciousActivityPage();
        assertThat(scenarioManagerAmlSuspiciousActivityPage.isErrorMessageDisplayed()).isFalse();
    }

    @When("I click on the {string} tab on CDD Configuration Page")
    public void iClickOnTheTabOnConfigurationPage(String tabName) {
        cddConfigurationPage = CddConfigurationPage.initCddConfigurationPage();
        cddConfigurationPage.clickTabWithName(tabName);
    }

    @Then("I assert that data field {string} is visible on Query Builder on CDD Configuration Page")
    public void iAssertThatDataFieldIsVisibleOnQueryBuilderOnConfigurationPage(String dataField) {
        cddConfigurationPage = CddConfigurationPage.initCddConfigurationPage();
        cddConfigurationPage.checkPresenceOfDataFieldInQueryBuilder(dataField);
    }

    @When("I get number of configuration currently in Production on CDD Configuration Page")
    public void iGetNumberOfConfigurationCurrentlyInProductionOnConfigurationPage() {
        cddConfigurationPage = CddConfigurationPage.initCddConfigurationPage();
        cddConfigurationPage.getConfigurationNumber();
    }

    @Then("I assert that scenarios are on or off on CDD Configuration Page")
    public void iAssertThatScenariosAreOnOrOffOnConfigurationPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        cddConfigurationPage = CddConfigurationPage.initCddConfigurationPage();
        cddConfigurationPage.checkIfScenariosAreOnOrOff(list);
    }

    @When("I click on the Risk Model Currently in Production on Risk Model Manager CDD Page")
    public void iClickOnTheRiskModelCurrentlyInProductionOnRiskModelManagerCddPage() {
        riskModelManagerCddPage = RiskModelManagerCddPage.initRiskModelManagerCddPage();
        riskModelManagerCddPage.clickRiskModelCurrentlyInProduction();
    }

    @Then("I assert that below Risk Model Table is present on Risk Model Manager CDD Page")
    public void iAssertThatBelowRiskModelTableIsPresentOnRiskModelManagerCddPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        riskModelManagerCddPage = RiskModelManagerCddPage.initRiskModelManagerCddPage();
        riskModelManagerCddPage.presentRiskModelTable(list);
    }

    @When("I get the Risk Model Currently in Production text on Risk Model Manager CDD Page")
    public void iGetTheRiskModelCurrentlyInProductionTextOnRiskModelManagerCddPage() {
        riskModelManagerCddPage = RiskModelManagerCddPage.initRiskModelManagerCddPage();
        riskModelManagerCddPage.getRiskModelCurrentlyInProductionText();
    }
}
