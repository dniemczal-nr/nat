package com.netreveal.glue;

import com.netreveal.support.CommonDataHolder;
import com.netreveal.support.DatabaseDataHandler;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import static org.assertj.core.api.Assertions.assertThat;

public final class WlmBackendStepDefs {
    private final CommonDataHolder commonDataHolder = CommonDataHolder.getInstance();
    private DatabaseDataHandler databaseDataHandler;

    @When("^I fetch the number of reasons for \"(.*)\" and \"(.*)\" and store it$")
    public void iFetchTheNumberOfReasonsForAndAndStoreIt(String customer, String reasonGroup) {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = """
                select count(1) as reasons from alert_reasons
                where reason_entity_id = '%s'
                and UPPER(reason_group) = '%s'""".formatted(customer, reasonGroup);
        commonDataHolder.setNumberOfMatchingReasons(Integer.parseInt(
                databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "reasons")));

    }

    @Then("^I assert that the number of reasons stored is higher or equal \"(.*)\"$")
    public void iAssertThatTheNumberOfReasonsStoredIsHigherThan(String expected) {
        assertThat(commonDataHolder.getNumberOfMatchingReasons()).isGreaterThanOrEqualTo(Integer.parseInt(expected));
    }

    @Then("^I assert that the number of reasons stored is equal zero$")
    public void iAssertThatTheNumberOfReasonsStoredIsEqualZero() {
        assertThat(commonDataHolder.getNumberOfMatchingReasons()).isEqualTo(0);
    }
}
