package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.RealTimeAlertDetails;

public abstract class AbstractNetRevealRealTimeAlertDetails extends BasePage<AbstractNetRevealRealTimeAlertDetails> {

    public abstract String getRealTimeAlertDetailsHeader();

    public abstract void selectWorkflowAction(RealTimeAlertDetails realTimeAlertDetails);

    public abstract AbstractNetRevealAssignAlertPage goToNetRevealAssignAlert();

    public abstract String verifyStatus();

    public abstract String verifyAssignedUser();

}
