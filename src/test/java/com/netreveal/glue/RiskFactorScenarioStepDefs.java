package com.netreveal.glue;

import com.google.common.truth.Truth;
import com.netreveal.support.DatabaseDataHandler;
import com.netreveal.support.RiskFactorScenarioState;
import com.netreveal.support.Waits;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class RiskFactorScenarioStepDefs {

    private final Waits waits = new Waits();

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
            waits.waitForMilliseconds(intervalMillis);
        }
    }

    @Then("the following CDD risk-factor contributions are present:")
    public void theFollowingCddRiskFactorContributionsArePresent(DataTable dataTable) {
        List<Map<String, String>> rows = dataTable.asMaps(String.class, String.class);
        DatabaseDataHandler db = DatabaseDataHandler.initDatabaseDataHandler();

        for (Map<String, String> row : rows) {
            String customerId = row.get("customerId");
            String riskFactorName = row.get("riskFactorName");
            String expectedContribution = row.get("expectedContribution");

            String query = String.format(
                    "SELECT CONTRIB.CONTRIBUTION AS CONTRIBUTION FROM CDD_CUSTOMER_SCORE_CONTRIB CONTRIB " +
                            "LEFT JOIN CDD_CUSTOMER_SCORE SCORE ON CONTRIB.SCORE_ID = SCORE.ID " +
                            "WHERE CUSTOMER_ID = '%s' AND CHECK_NAME = '%s'",
                    customerId, riskFactorName);

            String actualContribution = db.executeSelectStatementAndGetSpecificColumn(query, "CONTRIBUTION");

            Truth.assertThat(actualContribution)
                    .named("Contribution for customer " + customerId + " and factor '" + riskFactorName + "'")
                    .contains(expectedContribution);
        }
    }
}
