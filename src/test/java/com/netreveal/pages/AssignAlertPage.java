package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.AssignTo;
import com.netreveal.support.Waits;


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
