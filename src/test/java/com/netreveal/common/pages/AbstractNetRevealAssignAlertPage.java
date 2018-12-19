package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.AssignTo;

public abstract class AbstractNetRevealAssignAlertPage extends BasePage<AbstractNetRevealAssignAlertPage> {

    public abstract String goToAssignToTab();

    public abstract void selectAssignee(AssignTo assignTo);

    public abstract AbstractNetRevealRealTimeAlertDetailsPage assignAlertToUser();

}
