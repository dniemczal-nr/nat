package com.netreveal.glue;

import com.netreveal.pages.alert.WlmRtAlertDetailsSwiftEimIntDetailsSection;
import com.netreveal.pages.alert.WlmTfRtAlDetSwiftEimIntMatchFileAuditNoteEmailSection;
import com.netreveal.support.CommonDataHolder;
import com.netreveal.support.helperRecords.AuditLogEntry;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.List;
import java.util.Optional;

import static com.google.common.truth.Truth.assertThat;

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
        logger.info("Running assertion for TF alert last updated by");
        wlmRtAlertDetailsSwiftEimInt =
                WlmRtAlertDetailsSwiftEimIntDetailsSection.initAlertDetailsManualPage();
        logger.debug("Expected last updated by: {}", lastUpdatedBy);
        logger.debug("Actual last updated by: {}", wlmRtAlertDetailsSwiftEimInt.getLastUpdatedBy());
        assertThat(wlmRtAlertDetailsSwiftEimInt.getLastUpdatedBy()).isEqualTo(lastUpdatedBy);
    }

    @Then("^I assert TF alert is assigned by \"([^\"]*)\"$")
    public void iAssertTfAlertIsAssignedBy(String assignedBy) {
        wlmRtAlertDetailsSwiftEimInt =
                WlmRtAlertDetailsSwiftEimIntDetailsSection.initAlertDetailsManualPage();
        logger.info("Expected assigned by: {}", assignedBy);
        logger.info("Actual assigned by: {}", wlmRtAlertDetailsSwiftEimInt.getAssignedTo());
        assertThat(wlmRtAlertDetailsSwiftEimInt.getAssignedBy()).isEqualTo(assignedBy);
    }

    @Then("^I assert TF alert is assigned to \"([^\"]*)\" if was unassigned$")
    public void iAssertTfAlertIsAssignedToIfWasUnassigned(String assignedTo) {
        commonDataHolder = CommonDataHolder.getInstance();
        if (commonDataHolder.getAssignedToUser().isBlank()) {
            iAssertTfAlertIsAssignedTo(assignedTo);
        }
    }

    @Then("^I assert TF alert is assigned by \"([^\"]*)\" if was unassigned$")
    public void iAssertTfAlertIsAssignedByIfWasUnassigned(String assignedBy) {
        commonDataHolder = CommonDataHolder.getInstance();
        Optional<String> assignedByUser = Optional.ofNullable(commonDataHolder.getAssignedByUser());
        if (assignedByUser.isEmpty() || assignedByUser.get().isBlank()) {
            iAssertTfAlertIsAssignedBy(assignedBy);
        }
    }

    @Then("^I assert TF alert assigned to not changed if was assigned$")
    public void iAssertTfAlertAssignedToNotChangedIfWasAssigned() {
        commonDataHolder = CommonDataHolder.getInstance();
        if (!commonDataHolder.getAssignedToUser().isBlank()) {
            iAssertTfAlertIsAssignedTo(commonDataHolder.getAssignedToUser());
        }
    }

    @Then("^I assert TF alert assigned by not changed if was assigned$")
    public void iAssertTfAlertAssignedByNotChangedIfWasAssigned() {
        commonDataHolder = CommonDataHolder.getInstance();
        if (!commonDataHolder.getAssignedByUser().isBlank()) {
            iAssertTfAlertIsAssignedBy(commonDataHolder.getAssignedByUser());
        }
    }

    @Then("^I assert TF alert assigned to not changed$")
    public void iAssertTfAlertAssignedToNotChanged() {
        commonDataHolder = CommonDataHolder.getInstance();
        iAssertTfAlertIsAssignedTo(commonDataHolder.getAssignedToUser());
    }

    @Then("^I assert TF alert assigned by not changed$")
    public void iAssertTfAlertAssignedByNotChanged() {
        commonDataHolder = CommonDataHolder.getInstance();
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
        for (AuditLogEntry actualEntry : actualEntries) {
            if (isEqual) {
                break;
            }
            if (actualEntry == null) {
                logger.warn("Actual entry is null");
                continue;
            }
            logger.info("Current entry: {}", actualEntry);
            logger.info("Expected entry: {}", expectedEntry);
            // If there was no comment specified, then we skip the comment check.
            if (expectedEntry.get(0) == null) {
                logger.debug("Actual isEqual: {}", isEqual);
                isEqual = true;
                logger.debug("Actual isEqual: {}", isEqual);
                logger.debug(
                        "Skipping comment check as expected entry comment is null: {}",
                        expectedEntry.get(0));
            } else {
                // If there was a comment specified, then we check if the comment contains the
                // expected comment substring.
                logger.debug(
                        "Checking if actual entry comment contains expected entry comment: {}",
                        expectedEntry.get(0));
                isEqual = actualEntry.comment().contains(expectedEntry.get(0));
                logger.debug("Actual isEqual: {}", isEqual);
            }
            // We then iterate over the rest of the expected entries and check if they are equal to
            // the
            // actual entries.
            logger.debug(
                    "Checking if actual entry action contains expected entry action: {}",
                    expectedEntry.get(1));
            logger.debug("Actual entry action: {}", actualEntry.action());
            isEqual = isEqual && actualEntry.action().contains(expectedEntry.get(1));

            logger.debug(
                    "Checking if actual entry performed by contains expected entry performed by: {}",
                    expectedEntry.get(2));
            logger.debug("Actual entry performed by: {}", actualEntry.performedBy());
            isEqual = isEqual && actualEntry.performedBy().contains(expectedEntry.get(2));

            logger.debug(
                    "Checking if actual entry from status contains expected entry from status: {}",
                    expectedEntry.get(3));
            logger.debug("Actual entry from status: {}", actualEntry.fromStatus());
            isEqual = isEqual && actualEntry.fromStatus().contains(expectedEntry.get(3));

            logger.debug(
                    "Checking if actual entry to status contains expected entry to status: {}",
                    expectedEntry.get(4));
            logger.debug("Actual entry to status: {}", actualEntry.toStatus());
            isEqual = isEqual && actualEntry.toStatus().contains(expectedEntry.get(4));
            
            if (expectedEntry.get(5) == null) {
                logger.debug("Actual isEqual: {}", isEqual);
                logger.debug(
                        "Skipping reason check as expected entry reason is null: {}",
                        expectedEntry.get(5));
                // reassignment not needed here
            } else {
                logger.debug(
                        "Checking if actual entry reason contains expected entry reason: {}",
                        expectedEntry.get(5));
                logger.debug("Actual entry reason: {}", actualEntry.reason());
                isEqual = isEqual && actualEntry.reason().contains(expectedEntry.get(5));
            }
        }
        if (!isEqual) {
            logger.error("Audit log entries are not equal");
            logger.error("Expected entry: {}", expectedEntry);
            logger.error("Actual entry: {}", actualEntries.toString());
            throw new AssertionError(
                    "Audit log entries are not equal. Expected: "
                            + expectedEntry
                            + ", Actual: "
                            + actualEntries);
        }
    }
    /** TF ALERT DETAILS ASSERTIONS END */
}
