package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import io.cucumber.java.en.When;

import java.util.Arrays;
import java.util.LinkedList;
import java.util.List;

public class GenericProjectWorkflowActions extends BasePage<GenericProjectWorkflowActions> {

    private final GenericStepDefs genericStep;

    private final String confirm = "Confirm";

    private final List<String> projectActionsList = new LinkedList<>(Arrays.asList(confirm));

    public GenericProjectWorkflowActions(GenericStepDefs genericStep) {
        this.genericStep = genericStep;
    }

    public boolean checkIfActionIsProjectSpecific(String actionName) {
        return projectActionsList.contains(actionName);
    }

    @When("^I run Confirm action with reason: \"([^\"]*)\", PEP type: \"([^\"]*)\", on lists: \"([^\"]*)\" "
            + "and comment: \"([^\"]*)\"$")
    public void iRunConfirmWorkflowAction(String reason, String PEPType, String lists, String comment)
            throws Throwable {
        genericStep.iClickButtonWithLabel(confirm);
        genericStep.iSelectValueFromDropdownListWithName(reason, "REASON_CODE");
        genericStep.iSelectValueFromDropdownListWithName(PEPType, "PEP_TYPE");
        if (comment.isEmpty()) {
            comment = "AT Comment";
        }
        genericStep.iEnterValueToTextField(comment, "COMMENT");
        genericStep.iClickOnCheckBoxWithName("SANCTIONED_FLAG");
        genericStep.iClickButtonWithLabel("Save");
    }

    @When("^I run Confirm action with reason: \"([^\"]*)\" and comment: \"([^\"]*)\"$")
    public void iRunConfirmWorkflowAction(String reason, String comment) throws Throwable {
        iRunConfirmWorkflowAction(reason, "", "", comment);

    }

    @When("^I run project action: \"([^\"]*)\" with reason: \"([^\"]*)\" and comment: \"([^\"]*)\"$")
    public void iRunWorkflowActionWithReasonAndComment(String actionName, String reason, String comment)
            throws Throwable {
        switch (actionName) {
            case confirm:
                iRunConfirmWorkflowAction(reason, comment);
                break;
            default:
                break;
        }
    }
}