package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import io.cucumber.java.en.When;

public class PerfRequestBlockStepDefs extends BasePage<PerfRequestBlockStepDefs> {

    public Utils utils;
    public BusinessWorkflowAmlStepDefs businessWorkflowAmlStepDefs;
    private final GenericStepDefs genericStep;

    public PerfRequestBlockStepDefs(Utils utils, BusinessWorkflowAmlStepDefs businessWorkflowAmlStepDefs) {
        this.utils = utils;
        this.businessWorkflowAmlStepDefs = businessWorkflowAmlStepDefs;
        this.genericStep = new GenericStepDefs(utils);
    }

    @When("^I perform block action on alert \"(\\d*)\" times with reason: \"(.*)\"$")
    public void iPerformBlockActionOnAlertTimesWithReason(int iterations, String reason) throws Throwable {
        for (int i = 1; i <= iterations; i++) {
            genericStep.iClickOnTabWithLabel("WLM Payments");
            genericStep.iEnterValueToFilterField("New", "Status");
            genericStep.iClickOnFirstUnlockedLinkInFieldInSectionName("ALERT_IDENTIFIER",
                    "WLM Payments");
            genericStep.iSelectValueFromDropdownListWithName("Request Block", "workflowActionId");
            genericStep.iClickButtonWithLabel("Perform");
            genericStep.iSelectValueFromDropdownListWithName("Block", "workflowActionId");
            genericStep.iSelectValueFromDropdownListWithName(reason, "workflowReasonCode");
            genericStep.iClickButtonWithLabel("Perform");
            genericStep.iClickButtonWithLabel("Save");
        }
    }
}
