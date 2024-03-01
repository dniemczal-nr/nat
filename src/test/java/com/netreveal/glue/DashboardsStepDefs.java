package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.pages.menuItems.dashboards.alertsDashboards.SlaDashboardInactivePage;
import com.netreveal.pages.menuItems.dashboards.alertsDashboards.SlaDashboardPage;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.List;

import static com.google.common.truth.Truth.assertThat;

public class DashboardsStepDefs extends BasePage<DashboardsStepDefs> {

    @Then("^I see only alerts with status: \"(.*)\" on Dashboards Page$")
    public void iSeeOnlyAlertsWithStatusOnDashboardsPage(String status) {
        SlaDashboardPage slaDashboardPage =
                SlaDashboardPage.initSlaDashboardPage();
        List<WebElement> statuses = slaDashboardPage.getStatuses();
        for (WebElement s: statuses) {
            assertThat(status.equals(s.getText())).isTrue();
        }
    }

    @Then("^I see only cases with type: \"(.*)\" on Dashboards Page$")
    public void iSeeOnlyCasesWithTypeOnDashboardsPage(String type) {
        SlaDashboardPage slaDashboardPage =
                SlaDashboardPage.initSlaDashboardPage();
        List<WebElement> types = slaDashboardPage.getTypes();
        for (WebElement t: types) {
            assertThat(type.equals(t.getText())).isTrue();
        }
    }

    @Then("^I see \"(\\d*)\" bars in the chart with label: \"(.*)\" on Dashboard Page$")
    public void iSeeBarsInTheChartWithLabelOnDashboardPage(int numberOfBars, String label) {
        SlaDashboardPage slaDashboardPage =
                SlaDashboardPage.initSlaDashboardPage();
        String xpath = String.format(slaDashboardPage.getChartBarXpath(), label);
        List<WebElement> bars = driver.findElements(By.xpath(xpath));
        assertThat(numberOfBars).isEqualTo(bars.size());
    }

    @Then("^I see element with name: \"(.*)\" on the pie chart with title: \"(.*)\" on Dashboard Page$")
    public void iSeeElementWithNameOnThePieChartWithTitleOnDashboardPage(String elementName, String pieTitle) {
        SlaDashboardPage slaDashboardPage =
                SlaDashboardPage.initSlaDashboardPage();
        String xpath = String.format(slaDashboardPage.getPartOfPieChartXpath(), pieTitle, elementName);
        driver.findElement(By.xpath(xpath));
    }

    @When("^I click on the bar with label: \"(.*)\" on the chart with the title: \"(.*)\"$")
    public void iClickOnTheBarWithLabelOnTheChartWithTheTitle(String barTitle, String label) {
        SlaDashboardPage slaDashboardPage =
                SlaDashboardPage.initSlaDashboardPage();
        String xpath = String.format(slaDashboardPage.getChartBarXpathWithBarTitle(), label, barTitle);
        driver.findElement(By.xpath(xpath)).click();
    }

    @When("^I click second search button on SLA Dashboard Page$")
    public void iClickSecondSearchButtonOnSlaDashboardPage() {
        SlaDashboardPage slaDashboardPage =
                SlaDashboardPage.initSlaDashboardPage();
        slaDashboardPage.getSecondSearchBtn().click();
    }

    @When("^I am getting amount of alerts on SLA Dashboard Page$")
    public void iAmGettingAmountOfAlertsOnSlaDashboardPage() {
        SlaDashboardPage slaDashboardPage =
                SlaDashboardPage.initSlaDashboardPage();
        slaDashboardPage.getAmountOfAlertsAndPutItInScenarioDataContainer();
    }

    @When("^I am getting amount of alerts on SLA Dashboard Inactive Page$")
    public void iAmGettingAmountOfAlertsOnSlaDashboardInactivePage() {
        SlaDashboardInactivePage slaDashboardInactivePage =
                SlaDashboardInactivePage.initSlaDashboardInactivePage();
        slaDashboardInactivePage.getAmountOfAlertsAndPutItInScenarioDataContainer();
    }

    @Then("^I see stored amount of alerts on Dashboard inactive pages$")
    public void iSeeStoredAmountOfAlertsOnDashboardInactivePages() {
        SlaDashboardPage slaDashboardPage =
                SlaDashboardPage.initSlaDashboardPage();
        SlaDashboardInactivePage slaDashboardInactivePage =
                SlaDashboardInactivePage.initSlaDashboardInactivePage();
        assertThat(slaDashboardPage.getAmountOfAlertsFromScenarioDataContainer().equals(slaDashboardInactivePage
                .getAmountOfAlertsFromScenarioDataContainer())).isTrue();
    }

    @Then("^I check if number of alerts shows correct value$")
    public void iCheckIfNumberOfAlertsShowsCorrectValue() {
        SlaDashboardPage slaDashboardPage =
                SlaDashboardPage.initSlaDashboardPage();
        slaDashboardPage.getSizeOfAlertsTableAndPutItInScenarioDataContainer();
        String tableSizeStr = slaDashboardPage.getSizeOfAlertsTableFromScenarioDataContainer();
        //There is a constaint in application to display 100 records
        int lengthOfAlertsTable = (slaDashboardPage.getAmountOfRows() > 100) ? 100 : slaDashboardPage.getAmountOfRows();
        assertThat(tableSizeStr.equals(String.valueOf(lengthOfAlertsTable))).isTrue();
    }

    @Then("^I assert that total sum from Dashboard Inactive Page is the same as on SLA Dashboard Page$")
    public void iAssertThatTotalSumFromDashboardInactivePageIsTheSameAsOnSlaDashboardPage() {
        SlaDashboardPage slaDashboardPage =
                SlaDashboardPage.initSlaDashboardPage();
        SlaDashboardInactivePage slaDashboardInactivePage =
                SlaDashboardInactivePage.initSlaDashboardInactivePage();
        assertThat(String.valueOf(slaDashboardInactivePage.getTotalSum()).equals(slaDashboardPage
                .getTotalSumFromScenarioDataContainer())).isTrue();
    }

    @When("^I am getting total sum from SLA Dashboard Page$")
    public void iAmGettingTotalSumFromSlaDashboardPage() {
        SlaDashboardPage slaDashboardPage =
                SlaDashboardPage.initSlaDashboardPage();
        slaDashboardPage.getTotalSumAndPutItInScenarioDataContainer();
    }

}