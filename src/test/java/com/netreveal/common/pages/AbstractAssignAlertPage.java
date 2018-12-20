package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.AssignTo;
import com.netreveal.common.support.Waits;

public abstract class AbstractAssignAlertPage extends BasePage<AbstractAssignAlertPage> {

    public abstract String goToAssignToTab();

    public abstract void selectAssignee(AssignTo assignTo);

    public abstract AbstractRealTimeAlertDetailsPage assignAlertToUser();

    protected Waits waits = new Waits();
}
