package com.netreveal.glue;

import com.netreveal.pages.menuItems.cdd.riskModelAdministration.RiskModelManagerCddPage;
import com.netreveal.pages.menuItems.cdd.scenarioManager.CddScenarioManagerPage;
import com.netreveal.pages.menuItems.cdd.scenarioManager.CddConfigurationPage;
import com.netreveal.pages.menuItems.scenarioManager.AmlOperationsPage;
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
    private AmlOperationsPage amlOperationsPage;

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

    @Then("^I assert that Configuration in Status Entering Production is not present on AML Scenario Manager Page$")
    public void iAssertThatConfigurationInStatusEnteringProductionIsNotPresentOnAmlScenarioManagerPage() {
        scenarioManagerAmlSuspiciousActivityPage = ScenarioManagerAmlSuspiciousActivityPage
                .initScenarioManagerAmlSuspiciousActivityPage();
        assertThat(scenarioManagerAmlSuspiciousActivityPage.isConfigurationInStatusEnteringProductionPresent())
                .isFalse();
    }

    @Then("^I assert that Configuration in Status Entering Production is not present on CDD Scenario Manager Page$")
    public void iAssertThatConfigurationInStatusEnteringProductionIsNotPresentOnCddScenarioManagerPage() {
        cddScenarioManagerPage = CddScenarioManagerPage.initCddScenarioManagerPage();
        assertThat(cddScenarioManagerPage.isConfigurationInStatusEnteringProductionPresent())
                .isFalse();
    }

    @Then("^I assert that error message is not displayed on AML Scenario Manager Page$")
    public void iAssertThatErrorMessageIsNotDisplayedOnAmlScenarioManagerPage() {
        scenarioManagerAmlSuspiciousActivityPage = ScenarioManagerAmlSuspiciousActivityPage
                .initScenarioManagerAmlSuspiciousActivityPage();
        assertThat(scenarioManagerAmlSuspiciousActivityPage.isErrorMessageDisplayed()).isFalse();
    }

    @When("^I enter value from last processing date into processing input field on AML Operations Page$")
    public void iEnterValueFromLastProcessingDateIntoProcessingInputFieldOnAmlOperationsPage() {
        amlOperationsPage = AmlOperationsPage.initAmlOperationsPage();
        amlOperationsPage.enterValueInProcessingDate();
    }

    @When("I enter date {string} in format DD-MM-YYYY into processing input field on AML Operations Page")
    public void iEnterDateInFormatDdMmYyyyIntoProcessingInputFieldOnAmlOperationsPage(String date) {
        amlOperationsPage = AmlOperationsPage.initAmlOperationsPage();
        amlOperationsPage.enterDateInProcessingDate(date);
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
}
