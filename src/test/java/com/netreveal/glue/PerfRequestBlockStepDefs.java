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
            // selecting alert from WLM Payments tab
            //            genericStep.iClickOnTabWithLabel("WLM Payments");
            //            genericStep.iEnterValueToFilterField("New", "Status");
            //            genericStep.iWaitForProcessingEnd();
            //            genericStep.iClickOnFirstUnlockedLinkInFieldInSectionName("ALERT_IDENTIFIER",
            //                                "WLM Payments");

            //selecting alert from Group Work-> All Alerts
            genericStep.iSelectMenuOptionToCallScreen("Group Work->All Alerts");
            businessWorkflowAmlStepDefs.iSelectViewWithScreenName("Watch List Manager");
            genericStep.iEnterValueToTextField("* ","ALERT_IDENTIFIER");
            genericStep.iEnterValueToTextField("22/02/2023","CREATION_TIMESTAMP_FROM");
            genericStep.iOpenSectionWithTextIfItIsNotOpened("Supplementary Attributes");
            genericStep.iSelectValueFromDropdownListWithName("Active", "ACTIVE_FLAG");
            genericStep.iSelectValueFromDropdownListWithName("New", "STATUS_ID");
            genericStep.iSelectValueFromDropdownListWithName("WLM - Filtering Transactions", "DOMAIN_ID");
            genericStep.iSelectValueFromDropdownListWithName("WLM Denmark", "ORGUNIT_ID");
            genericStep.iClickButtonWithLabel("Search");
            genericStep.iClickOnFirstUnlockedLinkInFieldInSectionName("ALERT_IDENTIFIER",
                                                    "Matching WLM Alerts");

            genericStep.iSelectValueFromDropdownListWithName("Request Block", "workflowActionId");
            genericStep.iClickButtonWithLabel("Perform");
            genericStep.iSelectValueFromDropdownListWithName("Block", "workflowActionId");
            genericStep.iSelectValueFromDropdownListWithName(reason, "workflowReasonCode");
            genericStep.iClickButtonWithLabel("Perform");
            genericStep.iClickButtonWithLabel("Save");
        }
    }
}
