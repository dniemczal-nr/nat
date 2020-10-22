package com.netreveal.glue;

import com.netreveal.pages.menuItems.commandAndControl.ReportBuilderPage;
import com.netreveal.support.SimpleSupport;
import cucumber.api.DataTable;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class CommandAndControlStepDefs {

    private ReportBuilderPage reportBuilderPage;

    @When("^I am providing and submitting a search criteria on Report Builder Page:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnReportBuilderPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.setReportBuilderList(list);
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        reportBuilderPage.fillAllReportBuilderFields(simpleSupport.getReportBuilder(), list);
    }

    @When("^I click plot on Report Builder Page$")
    public void iClickPlotOnReportBuilderPage() {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        reportBuilderPage.clickPlot();
    }

    @Then("^I assert that Graph is present on Report Builder Page$")
    public void iAssertThatGraphIsPresentOnReportBuilderPage() {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        assertThat(reportBuilderPage.isGraphPresent()).isTrue();
    }

    @When("^I navigate to \"(.*)\" tab on Report Builder Page$")
    public void iNavigateToTabOnReportBuilderPage(String tabName) {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        reportBuilderPage.navigateToTab(tabName);
    }

    @When("^I click search on Report Builder Page$")
    public void iClickSearchOnReportBuilderPage() {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        reportBuilderPage.clickSearch();
    }

    @Then("^I assert that Saved Reports Section is not empty on Report Builder Page$")
    public void iAssertThatSavedReportsSectionIsNotEmptyOnReportBuilderPage() {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        assertThat(reportBuilderPage.isSavedReportSectionEmpty()).isFalse();
    }

    @When("^I click on first Saved Report on Report Builder Page$")
    public void iClickOnFirstSavedReportOnReportBuilderPage() {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        reportBuilderPage.clickFirstSavedReport();
    }

    @When("^I save a report on Report Builder Page$")
    public void iSaveAReportOnReportBuilderPage() {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        reportBuilderPage.clickSave();
        reportBuilderPage.saveReportAsNew();
    }
}
