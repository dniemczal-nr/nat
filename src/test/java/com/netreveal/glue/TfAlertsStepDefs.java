package com.netreveal.glue;

import static com.google.common.truth.Truth.assertThat;

import com.netreveal.pages.alert.WlmRtAlertDetailsSwiftEimIntDetailsSection;
import com.netreveal.pages.alert.WlmTfRtAlDetSwiftEimIntMatchFileAuditNoteEmailSection;
import com.netreveal.support.CommonDataHolder;
import com.netreveal.support.helperRecords.AuditLogEntry;

import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.List;

public class TfAlertsStepDefs {
    private final Logger logger = LogManager.getLogger();
    private WlmRtAlertDetailsSwiftEimIntDetailsSection wlmRtAlertDetailsSwiftEimInt;
    private CommonDataHolder commonDataHolder;

    @When("I remember the TF assigned to and assigned by users")
    public void iRememberTheTfAssignedToAndAssignedByUsers() {
        wlmRtAlertDetailsSwiftEimInt =
                WlmRtAlertDetailsSwiftEimIntDetailsSection.initAlertDetailsManualPage();
        commonDataHolder = CommonDataHolder.getInstance();
        commonDataHolder.setAssignedByUser(wlmRtAlertDetailsSwiftEimInt.getAssignedBy());
        commonDataHolder.setAssignedToUser(wlmRtAlertDetailsSwiftEimInt.getAssignedTo());
    }

    /** The following methods are broken into atomic chunks, not to go into too many variations. */
    /** TF ALERT DETAILS ASSERTIONS BEGIN */
    @Then("^I assert TF alert is assigned to \"([^\"]*)\"$")
    public void iAssertTfAlertIsAssignedTo(String assignedTo) {
        wlmRtAlertDetailsSwiftEimInt =
                WlmRtAlertDetailsSwiftEimIntDetailsSection.initAlertDetailsManualPage();
        assertThat(wlmRtAlertDetailsSwiftEimInt.getAssignedTo()).isEqualTo(assignedTo);
    }

    @Then("^I assert TF alert is last updated by \"([^\"]*)\"$")
    public void iAssertTfAlertIsLastUpdatedBy(String lastUpdatedBy) {
        wlmRtAlertDetailsSwiftEimInt =
                WlmRtAlertDetailsSwiftEimIntDetailsSection.initAlertDetailsManualPage();
        assertThat(wlmRtAlertDetailsSwiftEimInt.getLastUpdatedBy()).isEqualTo(lastUpdatedBy);
    }

    @Then("^I assert TF alert is assigned by \"([^\"]*)\"$")
    public void iAssertTfAlertIsAssignedBy(String assignedBy) {
        wlmRtAlertDetailsSwiftEimInt =
                WlmRtAlertDetailsSwiftEimIntDetailsSection.initAlertDetailsManualPage();
        logger.info("Expected assigned by: {}", assignedBy);
        logger.info("Actual assigned by: {}", wlmRtAlertDetailsSwiftEimInt.getAssignedTo());
        assertThat(wlmRtAlertDetailsSwiftEimInt.getAssignedTo()).isEqualTo(assignedBy);
    }

    @Then("^I assert TF alert is assigned to \"([^\"]*)\" if was unassigned$")
    public void iAssertTfAlertIsAssignedToIfWasUnassigned(String assignedTo) {
        if (commonDataHolder.getAssignedToUser().isBlank()) {
            iAssertTfAlertIsAssignedTo(assignedTo);
        }
    }

    @Then("^I assert TF alert is assigned by \"([^\"]*)\" if was unassigned$")
    public void iAssertTfAlertIsAssignedByIfWasUnassigned(String assignedBy) {
        if (commonDataHolder.getAssignedByUser().isBlank()) {
            iAssertTfAlertIsAssignedBy(assignedBy);
        }
    }

    @Then("^I assert TF alert assigned to not changed if was assigned$")
    public void iAssertTfAlertAssignedToNotChangedIfWasAssigned() {
        if (!commonDataHolder.getAssignedToUser().isBlank()) {
            iAssertTfAlertIsAssignedTo(commonDataHolder.getAssignedToUser());
        }
    }

    @Then("^I assert TF alert assigned by not changed if was assigned$")
    public void iAssertTfAlertAssignedByNotChangedIfWasAssigned() {
        if (!commonDataHolder.getAssignedByUser().isBlank()) {
            iAssertTfAlertIsAssignedBy(commonDataHolder.getAssignedByUser());
        }
    }

    @Then("^I assert TF alert assigned to not changed$")
    public void iAssertTfAlertAssignedToNotChanged() {
        iAssertTfAlertIsAssignedTo(commonDataHolder.getAssignedToUser());
    }

    @Then("^I assert TF alert assigned by not changed$")
    public void iAssertTfAlertAssignedByNotChanged() {
        iAssertTfAlertIsAssignedBy(commonDataHolder.getAssignedByUser());
    }

    @Then("I assert audit log contains the following entries")
    public void iAssertAuditLogContainsTheFollowingEntries(List<String> expectedEntry) {
        // expectedEntry will contain the comment, action, performedBy, from status, to status and
        // reason.
        // The order of the entries is important.
        // Reason is actually not mandatory, so can be empty.
        AuditLogEntry[] actualEntries =
                WlmTfRtAlDetSwiftEimIntMatchFileAuditNoteEmailSection
                        .initWlmTfRtAlDetSwiftEimIntMatchFileAuditNoteEmailSection()
                        .getAuditLogEntries();

        boolean isEqual = false;
        for (int i = 0; i < expectedEntry.size() && !isEqual; i++) {
            logger.info("Current entry: {}", actualEntries[i]);
            if (expectedEntry.get(0) == null) {
                isEqual = true;
            } else if (!(actualEntries[i].comment() == null)) {
                isEqual = actualEntries[i].comment().contains(expectedEntry.get(0));
            } else {
                isEqual = true;
            }
            isEqual = isEqual && actualEntries[i].action().contains(expectedEntry.get(1));
            isEqual = isEqual && actualEntries[i].performedBy().contains(expectedEntry.get(2));
            isEqual = isEqual && actualEntries[i].fromStatus().contains(expectedEntry.get(3));
            isEqual = isEqual && actualEntries[i].toStatus().contains(expectedEntry.get(4));
            isEqual = isEqual && actualEntries[i].reason().contains(expectedEntry.get(5));
        }
    }
    /** TF ALERT DETAILS ASSERTIONS END */
}
