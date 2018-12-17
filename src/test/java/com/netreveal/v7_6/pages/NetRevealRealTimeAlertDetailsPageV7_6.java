package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractNetRevealAssignAlertPage;
import com.netreveal.common.pages.AbstractNetRevealRealTimeAlertDetailsPage;
import com.netreveal.common.support.RealTimeAlertDetails;

public class NetRevealRealTimeAlertDetailsPageV7_6 extends AbstractNetRevealRealTimeAlertDetailsPage {

    @Override
    public String getRealTimeAlertDetailsHeader() {
        return null;
    }

    @Override
    public void selectWorkflowAction(RealTimeAlertDetails realTimeAlertDetails) {

    }

    @Override
    public AbstractNetRevealAssignAlertPage goToNetRevealAssignAlert() {
        return new NetRevealAssignAlertPageV7_6().get();
    }

    @Override
    public String verifyStatus() {
        return null;
    }

    @Override
    public String verifyAssignedUser() {
        return null;
    }
}
