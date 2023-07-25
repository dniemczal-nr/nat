package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;

public class PerfRequestBlockStepDefs extends BasePage<PerfRequestBlockStepDefs> {

    public Utils utils;
    public BusinessWorkflowAmlStepDefs businessWorkflowAmlStepDefs;
    private final GenericStepDefs genericStep;

    public PerfRequestBlockStepDefs(Utils utils, BusinessWorkflowAmlStepDefs businessWorkflowAmlStepDefs) {
        this.utils = utils;
        this.businessWorkflowAmlStepDefs = businessWorkflowAmlStepDefs;
        this.genericStep = new GenericStepDefs(utils);
    }

    public void iPerformRequestBlockActionOnAlert() {

    }
}
