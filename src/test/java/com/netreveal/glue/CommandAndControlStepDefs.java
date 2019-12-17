package com.netreveal.glue;

import com.netreveal.pages.menuItems.CommandAndControl.ReportBuilderSavedReportsPage;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import static com.google.common.truth.Truth.assertThat;

public class CommandAndControlStepDefs {

    private ReportBuilderSavedReportsPage reportBuilderSavedReportsPage;

    @When("^I go to tab with label Saved Reports on Report Builder - Saved Reports screen$")
    public void iGoToTabWithLabelSavedReportsOnReportBuilderSavedReportsScreen() {
        reportBuilderSavedReportsPage = ReportBuilderSavedReportsPage.initReportBuilderSavedReportsPage();
        reportBuilderSavedReportsPage.selectSavedReportsTab();
    }

    @Then("^I select option \"(.*)\" from Channel dropdown list and search on Report Builder - Saved Reports screen$")
    public void iSelectOptionFromChannelDropdownListAndSearchOnReportBuilderSavedReportsScreen(String option) {
        reportBuilderSavedReportsPage.selectOptionFromChannelDropdown(option);
        reportBuilderSavedReportsPage.clickSearchButton();
    }

    @Then("^I assert that table in Saved Reports section on Report Builder - Saved Reports screen contains any data$")
    public void iAssertThatTableInTheSavedReportsSectionOnReportBuilderSavedReportsScreenContainsAnyData() {
        assertThat(reportBuilderSavedReportsPage.doesReportsTableContainsAnyRows()).isTrue();
    }
}