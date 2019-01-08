package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.RealTimeAlertDetails;
import com.netreveal.common.support.Waits;

public abstract class AbstractRealTimeAlertDetailsPage extends
        BasePage<AbstractRealTimeAlertDetailsPage> {

    public abstract String getRealTimeAlertDetailsHeader();

    public abstract void selectWorkflowAction(RealTimeAlertDetails realTimeAlertDetails);

    public abstract AbstractAssignAlertPage goToAssignAlert();

    public abstract AbstractEmailReportsPage goToEmailReports();

    public abstract String verifyStatus();

    public abstract String verifyAssignedUser();

    protected Waits waits = new Waits();

    public abstract void populateAuditComment();

    public abstract String verifySelectWorkflowAction();
}
