package com.netreveal.glue;

import static com.google.common.truth.Truth.assertThat;

import com.netreveal.pages.alert.WlmRtAlertDetailsSwiftEimInt;
import com.netreveal.support.CommonDataHolder;

import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class TfAlertsStepDefs {
    private WlmRtAlertDetailsSwiftEimInt wlmRtAlertDetailsSwiftEimInt;
    private CommonDataHolder commonDataHolder;

    @When("I remember the TF assigned to and assigned by users")
    public void iRememberTheTfAssignedToAndAssignedByUsers() {
        wlmRtAlertDetailsSwiftEimInt = new WlmRtAlertDetailsSwiftEimInt();
        commonDataHolder = CommonDataHolder.getInstance();
        commonDataHolder.setAssignedByUser(wlmRtAlertDetailsSwiftEimInt.getAssignedBy());
        commonDataHolder.setAssignedToUser(wlmRtAlertDetailsSwiftEimInt.getAssignedTo());
    }

    /** The following methods are broken into atomic chunks, not to go into too many variations. */
    /** TF ALERT DETAILS ASSERTIONS BEGIN */
    @Then("I assert TF alert is assigned to \"([^\"]*)\"")
    public void iAssertTfAlertIsAssignedTo(String assignedTo) {
        assertThat(assignedTo).isEqualTo(wlmRtAlertDetailsSwiftEimInt.getAssignedTo());
    }

    @Then("I assert TF alert is last updated by \"([^\"]*)\"")
    public void iAssertTfAlertIsLastUpdatedBy(String lastUpdatedBy) {
        assertThat(lastUpdatedBy).isEqualTo(wlmRtAlertDetailsSwiftEimInt.getAssignedTo());
    }

    @Then("I assert TF alert is assigned by \"([^\"]*)\"")
    public void iAssertTfAlertIsAssignedBy(String assignedBy) {
        assertThat(assignedBy).isEqualTo(wlmRtAlertDetailsSwiftEimInt.getAssignedTo());
    }

    @Then("I assert TF alert is assigned to \"([^\"]*)\" if was unassigned")
    public void iAssertTfAlertIsAssignedToIfWasUnassigned(String assignedTo) {
        if (commonDataHolder.getAssignedToUser().isEmpty()) {
            iAssertTfAlertIsAssignedTo(assignedTo);
        }
    }

    @Then("I assert TF alert is assigned by \"([^\"]*)\" if was unassigned")
    public void iAssertTfAlertIsAssignedByIfWasUnassigned(String assignedBy) {
        if (commonDataHolder.getAssignedByUser().isEmpty()) {
            iAssertTfAlertIsAssignedBy(assignedBy);
        }
    }

    @Then("I assert TF alert assigned to not changed if was assigned")
    public void iAssertTfAlertAssignedToNotChangedIfWasAssigned() {
        if (!commonDataHolder.getAssignedToUser().isEmpty()) {
            iAssertTfAlertIsAssignedTo(commonDataHolder.getAssignedToUser());
        }
    }

    @Then("I assert TF alert assigned by not changed if was assigned")
    public void iAssertTfAlertAssignedByNotChangedIfWasAssigned() {
        if (!commonDataHolder.getAssignedByUser().isEmpty()) {
            iAssertTfAlertIsAssignedBy(commonDataHolder.getAssignedByUser());
        }
    }

    @Then("I assert TF alert assigned to not changed")
    public void iAssertTfAlertAssignedToNotChanged() {
        iAssertTfAlertIsAssignedTo(commonDataHolder.getAssignedToUser());
    }

    @Then("I assert TF alert assigned by not changed")
    public void iAssertTfAlertAssignedByNotChanged() {
        iAssertTfAlertIsAssignedBy(commonDataHolder.getAssignedByUser());
    }
    /** TF ALERT DETAILS ASSERTIONS END */
}
