package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractNetRevealAssignAlertPage;
import com.netreveal.common.pages.AbstractNetRevealRealTimeAlertDetails;
import com.netreveal.common.support.RealTimeAlertDetails;

public class NetRevealRealTimeAlertDetailsV7_6 extends AbstractNetRevealRealTimeAlertDetails {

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
