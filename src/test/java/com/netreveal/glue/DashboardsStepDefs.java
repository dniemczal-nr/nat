package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.pages.menuItems.dashboards.alertsDashboards.WlmCddPepAlertsSlaDashboardPage;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.List;

import static com.google.common.truth.Truth.assertThat;

public class DashboardsStepDefs extends BasePage<DashboardsStepDefs> {

    @Then("^I see only alerts with status: \"(.*)\" on Dashboards Page$")
    public void iSeeOnlyAlertsWithStatusOnDashboardsPage(String status) {
        WlmCddPepAlertsSlaDashboardPage wlmCddPepAlertsSlaDashboardPage =
                WlmCddPepAlertsSlaDashboardPage.initWlmCddPepAlertsSlaDashboardPage();
        List<WebElement> statuses = wlmCddPepAlertsSlaDashboardPage.getStatuses();
        for (WebElement s: statuses) {
            assertThat(status.equals(s.getText())).isTrue();
        }
    }

    @Then("^I see only cases with type: \"(.*)\" on Dashboards Page$")
    public void iSeeOnlyCasesWithTypeOnDashboardsPage(String type) {
        WlmCddPepAlertsSlaDashboardPage wlmCddPepAlertsSlaDashboardPage =
                WlmCddPepAlertsSlaDashboardPage.initWlmCddPepAlertsSlaDashboardPage();
        List<WebElement> types = wlmCddPepAlertsSlaDashboardPage.getTypes();
        for (WebElement t: types) {
            assertThat(type.equals(t.getText())).isTrue();
        }
    }

    @Then("^I see \"(\\d*)\" bars in the chart with label: \"(.*)\" on Dashboard Page$")
    public void iSeeBarsInTheChartOnDashboardPage(int numberOfBars, String label) {
        WlmCddPepAlertsSlaDashboardPage wlmCddPepAlertsSlaDashboardPage =
                WlmCddPepAlertsSlaDashboardPage.initWlmCddPepAlertsSlaDashboardPage();
        String xpath = String.format(wlmCddPepAlertsSlaDashboardPage.getChartBarXpath(), label);
        List<WebElement> bars = driver.findElements(By.xpath(xpath));
        assertThat(numberOfBars).isEqualTo(bars.size());
    }

    @Then("^I see element with name: \"(.*)\" on the pie chart with title: \"(.*)\" on Dashboard Page$")
    public void iSeeElementWithNameOnThePieChartWithTitleOnDashboardPage(String elementName, String pieTitle) {
        WlmCddPepAlertsSlaDashboardPage wlmCddPepAlertsSlaDashboardPage =
                WlmCddPepAlertsSlaDashboardPage.initWlmCddPepAlertsSlaDashboardPage();
        String xpath = String.format(wlmCddPepAlertsSlaDashboardPage.getPartOfPieChartXpath(), pieTitle, elementName);
        driver.findElement(By.xpath(xpath));
    }

    @When("^I click on the bar with label: \"(.*)\" on the chart with the title: \"(.*)\"$")
    public void iClickOnTheBarWithLabelOnTheChartWithTheTitle(String barTitle, String label) {
        WlmCddPepAlertsSlaDashboardPage wlmCddPepAlertsSlaDashboardPage =
                WlmCddPepAlertsSlaDashboardPage.initWlmCddPepAlertsSlaDashboardPage();
        String xpath = String.format(wlmCddPepAlertsSlaDashboardPage.getChartBarXpathWithBarTitle(), label, barTitle);
        driver.findElement(By.xpath(xpath)).click();
        //JavascriptExecutor executor = (JavascriptExecutor) driver;
        //executor.executeScript("arguments[0].click();", driver.findElement(By.xpath(xpath)));
    }

    @When("^I click second search button on WLM/CDD PEP Alerts SLA Dashboard Page$")
    public void iClickSecondSearchButtonOnWlmCddPepAlertsSlaDashboardPage() {
        WlmCddPepAlertsSlaDashboardPage wlmCddPepAlertsSlaDashboardPage =
                WlmCddPepAlertsSlaDashboardPage.initWlmCddPepAlertsSlaDashboardPage();
        wlmCddPepAlertsSlaDashboardPage.getSecondSearchBtn().click();
    }
}