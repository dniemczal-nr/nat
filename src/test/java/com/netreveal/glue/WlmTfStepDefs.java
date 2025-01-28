package com.netreveal.glue;

import com.netreveal.pages.alert.TransactionFilteringDatasourcesTable;
import com.netreveal.support.FileReaderSupport;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.util.HashMap;
import java.util.HashSet;

public final class WlmTfStepDefs {
    @SuppressWarnings("FieldCanBeLocal")
    private HashMap<String, HashSet<String>> datasourceDataExpected;
    private HashMap<String, HashSet<String>> datasourceDataActual;

    @When("^I read the expected datasources from file \"(.*)\"$")
    public void iReadTheExpectedDatasourcesFromFileDatasourcesFile(String datasources) {
        String datasourcesInformation = FileReaderSupport.read(datasources);
        datasourceDataExpected = new HashMap<>();
        for (String datasourceRow : datasourcesInformation.split("\n")) {
            String key = datasourceRow.split(":")[0];
            if (datasourceDataExpected.containsKey(key)) {
                int i = datasourceDataExpected.get(key).size() + 1;
                datasourceDataExpected.get(key).add(key + "_" + i);
            } else {
                int i = 1;
                HashSet<String> values = new HashSet<>();
                values.add(key + "_" + i);
                datasourceDataExpected.put(key, values);
            }
        }
    }

    @When("I read the actual datasources from the alert")
    public void iReadTheActualDatasourcesFromTheAlert() {
        var table = TransactionFilteringDatasourcesTable.initTransactionFilteringDatasourcesTable();
        table.setParsedData();
        datasourceDataActual =
                TransactionFilteringDatasourcesTable.initTransactionFilteringDatasourcesTable().getParsedData();
    }

    @Then("I assert that the expected datasources are equal to the actual datasources")
    public void iAssertThatTheExpectedDatasourcesAreEqualToTheActualDatasources() {
        var expectedKeys = datasourceDataExpected.keySet();
        var actualKeys = datasourceDataActual.keySet();
        if (!expectedKeys.equals(actualKeys)) {
            throw new AssertionError("Expected datasources keys are not equal to the actual datasources keys");
        } else {
            boolean subsetEqual =
                    expectedKeys.stream().allMatch(key -> datasourceDataActual.get(key).equals(datasourceDataExpected.get(key)));
            if (!subsetEqual) {
                throw new AssertionError("Expected datasources values are not equal to the actual datasources values");
            }
        }
    }
}
