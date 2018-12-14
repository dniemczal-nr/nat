package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractNetRevealAssignAlertPage;
import com.netreveal.common.pages.AbstractNetRevealRealTimeAlertDetails;
import com.netreveal.v6_1.pages.NetRevealAssignAlertPageV6_1;
import com.netreveal.v6_1.pages.NetRevealRealTimeAlertDetailsV6_1;

public class NetRevealAssignAlertPageV7_6 extends AbstractNetRevealAssignAlertPage {

    @Override
    public String goToAssignToTab() {
        return null;
    }

    @Override
    public void selectAssignee(NetRevealAssignAlertPageV6_1 netRevealAssignAlertPageV6_1) {

    }

    @Override
    public AbstractNetRevealRealTimeAlertDetails assignAlertToUser() {
        return new NetRevealRealTimeAlertDetailsV6_1().get();
    }
}
