package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractAssignAlertPage;
import com.netreveal.common.pages.AbstractEmailReportsPage;
import com.netreveal.common.pages.AbstractRealTimeAlertDetailsPage;
import com.netreveal.common.support.RealTimeAlertDetails;

public class RealTimeAlertDetailsPageV7_6 extends AbstractRealTimeAlertDetailsPage {

    @Override
    public String getRealTimeAlertDetailsHeader() {
        return null;
    }

    @Override
    public void selectWorkflowAction(RealTimeAlertDetails realTimeAlertDetails) {

    }

    @Override
    public AbstractAssignAlertPage goToAssignAlert() {
        return new AssignAlertPageV7_6().get();
    }

    @Override
    public AbstractEmailReportsPage goToEmailReports() {
        return new EmailReportsPageV7_6().get();
    }

    @Override
    public String verifyStatus() {
        return null;
    }

    @Override
    public String verifyAssignedUser() {
        return null;
    }

    @Override
    public void populateAuditComment() {

    }

    @Override
    public String verifySelectWorkflowAction() {
        return null;
    }
}
