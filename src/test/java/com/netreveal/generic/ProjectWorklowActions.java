package com.netreveal.generic;

import com.frameworkium.core.ui.pages.BasePage;
import cucumber.api.java.en.And;

import java.util.Arrays;
import java.util.LinkedList;
import java.util.List;


public class ProjectWorklowActions extends BasePage<ProjectWorklowActions> {

    private GenericStepDefs genericStep;

    private final String ACTION_CONFIRM = "Confirm";

    private final List<String> projectActionsList = new LinkedList<>(Arrays.asList(ACTION_CONFIRM));

    public ProjectWorklowActions(GenericStepDefs genericStep) {
        this.genericStep = genericStep;
    }

    /**
     * Method is used to determine if for action with given name project custom set of step should be used
     * Method looks for action with given name on list projectActionsList.
     *     - When method returns FALSE then default workflow step will be used.
     *     - WHen method returns TRUE then iRunWorkflowActionWithReasonAndComment will be used.
     *
     */
    public boolean checkIfActionIsProjectSpecific(String actionName) {
        return projectActionsList.contains(actionName);
    }



    @And("^I run Confirm action with reason: \"([^\"]*)\", PEP type: \"([^\"]*)\", on lists: \"([^\"]*)\" and comment: \"([^\"]*)\"$")
    public void iRunConfirmWorkflowAction(String reason, String PEPType, String lists, String comment) throws Throwable {
        genericStep.iClickButtonWithLabel(ACTION_CONFIRM);
        genericStep.iSelectValueFromDropdownListWithName(reason,"REASON_CODE");
        genericStep.iSelectValueFromDropdownListWithName(PEPType,"PEP_TYPE");
        if (comment.isEmpty()) {
            comment = "AT Comment";
        }
        genericStep.iEnterValueToTextField(comment, "COMMENT");
        genericStep.iClickOnCheckBoxWithName("SANCTIONED_FLAG");
        genericStep.iClickButtonWithLabel("Save");
    }

    @And("^I run Confirm action with reason: \"([^\"]*)\" and comment: \"([^\"]*)\"$")
    public void iRunConfirmWorkflowAction(String reason, String comment) throws Throwable {
        iRunConfirmWorkflowAction(reason,"","", comment);

    }


    @And("^I run project action: \"([^\"]*)\" with reason: \"([^\"]*)\" and comment: \"([^\"]*)\"$")
    public void iRunWorkflowActionWithReasonAndComment(String actionName, String reason, String comment) throws Throwable {
            switch (actionName) {
                case ACTION_CONFIRM:
                    iRunConfirmWorkflowAction(reason, comment);
                    break;
            }
    }


}