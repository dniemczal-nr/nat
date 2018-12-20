package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractAssignAlertPage;
import com.netreveal.common.pages.AbstractRealTimeAlertDetailsPage;
import com.netreveal.common.support.AssignTo;
import com.netreveal.v6_1.pages.RealTimeAlertDetailsPageV6_1;

public class AssignAlertPageV7_6 extends AbstractAssignAlertPage {

    @Override
    public String goToAssignToTab() {
        return null;
    }

    @Override
    public void selectAssignee(AssignTo assignTo) {

    }

    @Override
    public AbstractRealTimeAlertDetailsPage assignAlertToUser() {
        return new RealTimeAlertDetailsPageV6_1().get();
    }
}
