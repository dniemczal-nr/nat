package com.netreveal.glue;

import com.netreveal.support.TestResultsReportGenerator;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.When;
import io.cucumber.java.en.Then;
import io.cucumber.datatable.DataTable;
import java.util.List;

public class TestReportStepDefs {
    private TestResultsReportGenerator reportGenerator;

    @Given("I create a new CSV file {string}")
    public void createNewCsvFile(String outputFile) {
        reportGenerator = new TestResultsReportGenerator(outputFile);
    }

    @When("I collect all test results from output files in {string}")
    public void collectTestResults(String outputFilesPattern) throws Exception {
        reportGenerator.collectTestResults(outputFilesPattern);
    }

    @When("I read test configurations from {string}")
    public void readTestConfigurations(String configFile) throws Exception {
        reportGenerator.loadTestConfigurations(configFile);
    }

    @Then("I generate a report with columns:")
    public void generateReportWithColumns(DataTable dataTable) {
        List<String> expectedColumns = dataTable.asList();
        for (String column : expectedColumns) {
            if (!column.matches("Test ID|Message Type|Field Name|Check Name|Status|Alert ID|Timestamp")) {
                throw new IllegalArgumentException("Nieznana kolumna w raporcie: " + column);
            }
        }
    }

    @Then("I save the report to {string}")
    public void saveReport(String outputFile) throws Exception {
        reportGenerator.generateReport();
    }
}