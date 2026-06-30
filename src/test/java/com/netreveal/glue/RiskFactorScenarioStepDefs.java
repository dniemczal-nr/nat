package com.netreveal.glue;

import com.netreveal.support.DatabaseDataHandler;
import com.netreveal.support.RiskFactorScenarioState;
import com.netreveal.support.FileReaderSupport;
import java.util.Random;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.Waits;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class RiskFactorScenarioStepDefs {

    private final Waits waits = new Waits();
    private static final ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    @Then("I mark CDD risk-factor scenarios as ready for testing")
    public void markCddRiskFactorScenariosAsReadyForTesting() {
        RiskFactorScenarioState.setScenariosReadyForTesting(true);
    }

    @Given("CDD risk-factor scenarios are ready for testing")
    public void waitForCddRiskFactorScenariosToBeReady() {
        long timeoutMillis = 5 * 60_000L; // 5 minutes
        long intervalMillis = 5_000L; // 5 seconds
        long start = System.currentTimeMillis();

        while (!RiskFactorScenarioState.isScenariosReadyForTesting()) {
            if (System.currentTimeMillis() - start > timeoutMillis) {
                throw new AssertionError("CDD risk-factor scenarios never became ready for testing within timeout");
            }
            waits.waitForMilliseconds((int) intervalMillis);
        }
    }

    @Then("the following CDD risk-factor contributions are present:")
    public void theFollowingCddRiskFactorContributionsArePresent(DataTable dataTable) {
        List<Map<String, String>> rows = dataTable.asMaps(String.class, String.class);
        DatabaseDataHandler db = DatabaseDataHandler.initDatabaseDataHandler();

        int total = rows.size();
        int passed = 0;
        StringBuilder failures = new StringBuilder();

        for (int i = 0; i < rows.size(); i++) {
            Map<String, String> row = rows.get(i);
            String customerId = row.get("customerId");
            String riskFactorName = row.get("riskFactorName");
            String expectedContribution = row.get("expectedContribution");

            String query = String.format(
                    "SELECT CONTRIB.CONTRIBUTION AS CONTRIBUTION FROM CDD_CUSTOMER_SCORE_CONTRIB CONTRIB " +
                            "LEFT JOIN CDD_CUSTOMER_SCORE SCORE ON CONTRIB.SCORE_ID = SCORE.ID " +
                            "WHERE CUSTOMER_ID = '%s' AND UPPER(CHECK_NAME) = UPPER('%s')",
                    customerId, riskFactorName);

            String actualContribution = db.executeSelectStatementAndGetSpecificColumn(query, "CONTRIBUTION");

            boolean ok = actualContribution != null
                    && !actualContribution.isBlank()
                    && actualContribution.contains(expectedContribution);

            if (ok) {
                passed++;
            } else {
                if (!failures.isEmpty()) {
                    failures.append("\n");
                }
                failures.append(String.format(
                        "Row %d FAILED: customerId='%s', riskFactorName='%s', expected='%s', actual='%s', query=\"%s\"",
                        i + 1,
                        customerId,
                        riskFactorName,
                        expectedContribution,
                        actualContribution,
                        query
                ));
            }
        }

        if (!failures.isEmpty()) {
            String summary = String.format("Summary: %d/%d rows passed; %d failed.", passed, total, total - passed);
            String message = summary + "\nFailures:\n" + failures;
            throw new AssertionError(message);
        } else {
            assertThat(passed).isEqualTo(total);
        }
    }

    @Then("the following CDD risk-factor names are present for the customers:")
    public void theFollowingCddRiskFactorNamesArePresentForTheCustomers(DataTable dataTable) {
        List<Map<String, String>> rows = dataTable.asMaps(String.class, String.class);
        DatabaseDataHandler db = DatabaseDataHandler.initDatabaseDataHandler();

        int total = rows.size();
        int passed = 0;
        StringBuilder failures = new StringBuilder();

        for (int i = 0; i < rows.size(); i++) {
            Map<String, String> row = rows.get(i);
            String customerId = row.get("customerId");
            String expectedRiskFactorName = row.get("riskFactorName");

            String query = String.format(
                    "SELECT CONTRIB.CHECK_NAME AS CHECK_NAME FROM CDD_CUSTOMER_SCORE_CONTRIB CONTRIB " +
                            "LEFT JOIN CDD_CUSTOMER_SCORE SCORE ON CONTRIB.SCORE_ID = SCORE.ID " +
                            "WHERE CUSTOMER_ID = '%s' AND CHECK_NAME = '%s'",
                    customerId, expectedRiskFactorName);

            String actualRiskFactorName = db.executeSelectStatementAndGetSpecificColumn(query, "CHECK_NAME");

            boolean ok = actualRiskFactorName != null
                    && !actualRiskFactorName.isBlank()
                    && actualRiskFactorName.equals(expectedRiskFactorName);

            if (ok) {
                passed++;
            } else {
                if (!failures.isEmpty()) {
                    failures.append("\n");
                }
                failures.append(String.format(
                        "Row %d FAILED (strict name check): customerId='%s', expectedRiskFactorName='%s', actualRiskFactorName='%s', query=\"%s\"",
                        i + 1,
                        customerId,
                        expectedRiskFactorName,
                        actualRiskFactorName,
                        query
                ));
            }
        }

        if (!failures.isEmpty()) {
            String summary = String.format("Summary (strict name check): %d/%d rows passed; %d failed.", passed, total, total - passed);
            String message = summary + "\nFailures:\n" + failures;
            throw new AssertionError(message);
        } else {
            assertThat(passed).isEqualTo(total);
        }
    }

    @Given("^I build and store customer msg \"(.*)\"$")
    public void iBuildAndStoreCustomerMsg(String templateKey) {
        // Resolve envelope/payload paths from templateKey: templateKey is the payload file name.
        String envelopePath = "./testFiles/IFS-RT/example/example.json";
        String payloadPath = "./testFiles/IFS-RT/example/" + templateKey;

        String envelope = FileReaderSupport.read(envelopePath);
        String payload = FileReaderSupport.read(payloadPath);
        if (envelope.startsWith("Error:") || payload.startsWith("Error:")) {
            throw new AssertionError("Failed to read onboarding files. envelope='" + envelopePath
                    + "', payload='" + payloadPath + "'");
        }

        // Generate random customer id (max 32 chars), inject into payload where CustomerSourceUniqueId appears.
        String customerId = generateRandomCustomerId();
        payload = payload.replace("CUST-E2E-002", customerId);

        String message = envelope.replace("%payload%", payload).replace("%identifier%", customerId);

        scenarioDataContainer.putValue("message", message);
        scenarioDataContainer.putValue("customerId", customerId);
    }

    private String generateRandomCustomerId() {
        // Generate a 32-character hex-like ID seeded by current time.
        long now = System.currentTimeMillis();
        Random random = new Random(now);

        StringBuilder sb = new StringBuilder("API"); // optional prefix for easier spotting in logs
        while (sb.length() < 32) {
            sb.append(Integer.toHexString(random.nextInt(16)));
        }
        return sb.substring(0, 32);
    }

    @Then("I verify the following CDD risk-factor contribution is present for this customer within 1 minute:")
    public void iVerifyTheFollowingCddRiskFactorContributionIsPresentForThisCustomerWithin1Minute(DataTable dataTable) {
        List<Map<String, String>> rows = dataTable.asMaps(String.class, String.class);
        if (rows.size() != 1) {
            throw new AssertionError("Expected exactly one row in the contribution table, but got " + rows.size());
        }

        Map<String, String> row = rows.get(0);
        String riskFactorName = row.get("riskFactorName");
        String expectedContribution = row.get("expectedContribution");

        String customerId = scenarioDataContainer.getValue("customerId");
        if (customerId == null || customerId.isBlank()) {
            throw new AssertionError("No customerId found in ScenarioDataContainer for API risk-factor verification");
        }

        DatabaseDataHandler db = DatabaseDataHandler.initDatabaseDataHandler();

        long timeoutMillis = 60_000L; // 1 minute
        long intervalMillis = 5_000L; // 5 seconds
        long start = System.currentTimeMillis();

        while (true) {
            String query = String.format(
                    "SELECT CONTRIB.CONTRIBUTION AS CONTRIBUTION FROM CDD_CUSTOMER_SCORE_CONTRIB CONTRIB " +
                            "LEFT JOIN CDD_CUSTOMER_SCORE SCORE ON CONTRIB.SCORE_ID = SCORE.ID " +
                            "WHERE CUSTOMER_ID = '%s' AND UPPER(CHECK_NAME) = UPPER('%s')",
                    customerId, riskFactorName);

            String actualContribution = db.executeSelectStatementAndGetSpecificColumn(query, "CONTRIBUTION");

            if (actualContribution != null && !actualContribution.isBlank()) {
                boolean ok = actualContribution.contains(expectedContribution);
                if (!ok) {
                    String message = String.format(
                            "CDD contribution mismatch within 1 minute: customerId='%s', riskFactorName='%s', expected='%s', actual='%s', query=\"%s\"",
                            customerId,
                            riskFactorName,
                            expectedContribution,
                            actualContribution,
                            query
                    );
                    throw new AssertionError(message);
                }
                return;
            }

            if (System.currentTimeMillis() - start > timeoutMillis) {
                throw new AssertionError(String.format(
                        "No contribution found for customer '%s' and factor '%s' within 1 minute. ExpectedContribution='%s', lastQuery=\"%s\"",
                        customerId,
                        riskFactorName,
                        expectedContribution,
                        query
                ));
            }

            waits.waitForMilliseconds((int) intervalMillis);
        }
    }
}
