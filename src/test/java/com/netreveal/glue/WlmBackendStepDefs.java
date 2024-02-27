package com.netreveal.glue;

import com.netreveal.support.CommonDataHolder;
import com.netreveal.support.WlmBackendSupport;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import static org.assertj.core.api.Assertions.*;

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
}
