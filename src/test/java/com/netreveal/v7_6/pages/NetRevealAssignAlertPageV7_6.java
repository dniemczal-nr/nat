package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractNetRevealAssignAlertPage;
import com.netreveal.common.pages.AbstractNetRevealRealTimeAlertDetailsPage;
import com.netreveal.common.support.AssignTo;
import com.netreveal.v6_1.pages.NetRevealRealTimeAlertDetailsPageV6_1;

public class NetRevealAssignAlertPageV7_6 extends AbstractNetRevealAssignAlertPage {

    @Override
    public String goToAssignToTab() {
        return null;
    }

    @Override
    public void selectAssignee(AssignTo assignTo) {

    }

    @Override
    public AbstractNetRevealRealTimeAlertDetailsPage assignAlertToUser() {
        return new NetRevealRealTimeAlertDetailsPageV6_1().get();
    }
}
