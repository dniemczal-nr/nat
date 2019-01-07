package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.RealTimeAlertDetails;
import com.netreveal.common.support.Waits;

public class RealTimeAlertDetailsPage extends BasePage<RealTimeAlertDetailsPage> {

    protected Waits waits = new Waits();

    public String getRealTimeAlertDetailsHeader() {
        return null;
    }

    public void selectWorkflowAction(RealTimeAlertDetails realTimeAlertDetails) {

    }

    public AssignAlertPage goToAssignAlert() {
        return new AssignAlertPage().get();
    }

    public String verifyStatus() {
        return null;
    }

    public String verifyAssignedUser() {
        return null;
    }
}
