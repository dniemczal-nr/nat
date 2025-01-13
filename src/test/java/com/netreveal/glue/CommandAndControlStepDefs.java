package com.netreveal.glue;

import com.netreveal.pages.menuItems.commandAndControl.ReportBuilderPage;
import com.netreveal.support.TestDataHandler;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import static com.google.common.truth.Truth.assertThat;

public class CommandAndControlStepDefs {

    ReportBuilderPage reportBuilderPage;
    TestDataHandler testDataHandler = TestDataHandler.getInstance();

    @Then("I assert that column with name {string} is populated on Report Builder Page")
    public void iAssertThatColumnWithNameIsPopulatedOnReportBuilderPage(String columnName) {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        assertThat(reportBuilderPage.isColumnPopulated(columnName)).isTrue();
    }

    @When("I click on {string} view tab on Report Builder Page")
    public void iClickOnViewTabOnReportBuilderPage(String tabName) {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        reportBuilderPage.clickViewTab(tabName);
    }

    @Then("I assert that file {string} is downloaded from Report Builder Page")
    public void iAssertThatFileIsDownloadedFromReportBuilderPage(String fileName) {
        assertThat(testDataHandler.fileWithNameExistsInDownloadsDirectory(fileName)).isTrue();
    }

    @When("I rename already downloaded Detailed View.csv file to {string}")
    public void iRenameAlreadyDownloadedDetailedViewCsvFileTo(String newFileName) {
        testDataHandler.renameFileInDownloadsDirectory(newFileName);
    }
}
