package com.netreveal.glue;

import com.netreveal.pages.alert.TransactionFilteringDatasourcesTable;
import com.netreveal.support.CommonDataHolder;
import com.netreveal.support.DatasourceInformationReader;
import com.netreveal.support.FileReaderSupport;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.*;

public final class WlmTfStepDefs {
    @SuppressWarnings("FieldCanBeLocal")
    private HashMap<String, HashSet<String>> datasourceDataExpected;
    private HashMap<String, HashSet<String>> datasourceDataActual;
    private final Logger logger = LogManager.getLogger();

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

    @Then("I verify the parsed fields against the expected values for swift message file {string}")
    public void iVerifyTheParsedFieldsAgainstTheExpectedValuesForSwiftMessageFile(String fileName) {
        String messageType = DatasourceInformationReader.getMessageTypeFromFilename(fileName);
        Map<String, List<String>> expectedFields =
                DatasourceInformationReader.getRequiredFieldsForMessageType(messageType);
        HashMap<String, HashSet<String>> parsedFields = CommonDataHolder.getInstance().getParsedFieldsAlert();
        List<String> mismatches = new ArrayList<>();

        for (Map.Entry<String, List<String>> entry : expectedFields.entrySet()) {
            String key = entry.getKey();
            List<String> expectedValues = entry.getValue();

            HashSet<String> actualValue = parsedFields.get(key);
            logger.debug("Checking field '{}'. Expected values: {}, Actual value: {}", key, expectedValues,
                    actualValue);

            // Check if the field exists
            if (!parsedFields.containsKey(key)) {
                String error = String.format("Key '%s' not found in parsed fields", key);
                logger.warn(error);
                mismatches.add(error);
                continue;
            }

            // Check if the value is not null
            if (actualValue == null) {
                String error = String.format("Value for key '%s' is null, expected values: %s", key, expectedValues);
                logger.warn(error);
                mismatches.add(error);
                continue;
            }

            // Check if all expected values are present
            for (String expectedValue : expectedValues) {
                if (!actualValue.contains(expectedValue)) {
                    String error = String.format("Missing value for key '%s'. Expected value '%s' not found in actual" +
                                                 " value: '%s'", key, expectedValue, actualValue);
                    logger.warn(error);
                    mismatches.add(error);
                }
            }
        }
        if (!mismatches.isEmpty()) {
            throw new AssertionError("Parsed fields do not match expected values:\n" + String.join("\n", mismatches));
        } else {
        }
    }
}
