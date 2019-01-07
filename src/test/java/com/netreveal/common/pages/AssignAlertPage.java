package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.AssignTo;
import com.netreveal.common.support.Waits;


public class AssignAlertPage extends BasePage<AssignAlertPage> {

    protected Waits waits = new Waits();

    public String goToAssignToTab() {
        return null;
    }

    public void selectAssignee(AssignTo assignTo) {

    }

    public RealTimeAlertDetailsPage assignAlertToUser() {
        return new RealTimeAlertDetailsPage().get();
    }
}
