package com.netreveal.glue;

import com.netreveal.support.CommonDataHolder;
import com.netreveal.support.Waits;
import com.netreveal.support.WlmBackendSupport;
import com.util.Constants;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.junit.jupiter.api.Assertions;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

public final class WlmBackendStepDefs {
    private final CommonDataHolder commonDataHolder = CommonDataHolder.getInstance();

    @When("^I fetch the number of reasons for \"(.*)\" and \"(.*)\" and store it$")
    public void iFetchTheNumberOfReasonsForAndAndStoreIt(String customer, String reasonGroup) {
        WlmBackendSupport wlmBackendSupport = new WlmBackendSupport();
        int numberOfReasons = wlmBackendSupport.getNumberOfReasonsForDetection(customer, reasonGroup);
        commonDataHolder.setNumberOfMatchingReasons(numberOfReasons);
    }

    @Then("^I assert that the number of reasons stored is higher or equal \"(.*)\"$")
    public void iAssertThatTheNumberOfReasonsStoredIsHigherThan(String expected) {
        assertThat(commonDataHolder.getNumberOfMatchingReasons()).isGreaterThanOrEqualTo(Integer.parseInt(expected));
    }

    @Then("^I assert that the number of reasons stored is equal zero$")
    public void iAssertThatTheNumberOfReasonsStoredIsEqualZero() {
        assertThat(commonDataHolder.getNumberOfMatchingReasons()).isEqualTo(0);
    }

    @When("^I wait to have \"(.*)\" imported within last two hours for \"(.*)\" seconds at maximum$")
    public void iWaitToHaveImportedWithinLastTwoHoursForSecondsAtMaximum(String listName, String waitFor) throws Exception {
        WlmBackendSupport wlmBackendSupport = new WlmBackendSupport(listName);
        wlmBackendSupport.iterateCheckingToCheckImportResults(waitFor);
        wlmBackendSupport.assertInternalListImportWasFine();
    }

    @When("I check the number of successful batches and store it")
    public void iCheckTheNumberOfSuccessfulBatchesAndStoreIt() {
        WlmBackendSupport wlmBackendSupport = new WlmBackendSupport();
        int numberOfSuccessfulBatches = wlmBackendSupport.getNumberOfSuccessfulBatches();
        commonDataHolder.setNumberOfSuccessfulBatches(numberOfSuccessfulBatches);
    }

    @When("^I wait for the number of successful batches to increase by at least \"(.*)\"$")
    public void iWaitForTheNumberOfSuccessfulBatchesToIncreaseByAtLeast(String numberOfBatches) throws InterruptedException {
        int timeoutSeconds = Constants.BATCHWATCH_TIMEOUT_SECONDS;
        int numberOfBatchesExpectedInt =
                CommonDataHolder.getInstance().getNumberOfSuccessfulBatches() + Integer.parseInt(numberOfBatches);
        WlmBackendSupport wlmBackendSupport = new WlmBackendSupport();
        long endTime = System.currentTimeMillis() + timeoutSeconds * 1000;
        boolean increased = false;
        Waits waits = new Waits();
        while (System.currentTimeMillis() < endTime) {
            if (wlmBackendSupport.getNumberOfSuccessfulBatches() >= numberOfBatchesExpectedInt) {
                increased = true;
                break;
            }
            waits.waitForSeconds("1");
        }
        Assertions.assertTrue(increased, String.format(
                "The number of successful batches has not increased by at least %s within %d seconds.",
                numberOfBatches, timeoutSeconds
        ));
    }

    @When("I fetch the number of reasons for customers and reason groups and check they have at least one")
    public void iFetchTheNumberOfReasonsForCustomerAndReasonGroupsAndCheckTheyHaveAtLeastOne(List<List<String>> rows) {
        assertThat(rows.isEmpty()).isFalse();
        WlmBackendSupport wlmBackendSupport = new WlmBackendSupport();
        wlmBackendSupport.verifyNumberOfReasonsForDetectionForCustomerGroup(rows);
    }

    @When("I fetch the number of reasons for customers and reason groups and check they do not have any")
    public void iFetchTheNumberOfReasonsForCustomerAndReasonGroupsAndStoreThem(List<List<String>> rows) {
        assertThat(rows.isEmpty()).isFalse();
        WlmBackendSupport wlmBackendSupport = new WlmBackendSupport();
        wlmBackendSupport.verifyNumberOfReasonsForDetectionForCustomerGroup(rows, false);
    }
}
