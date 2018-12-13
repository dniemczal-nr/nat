package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.AssignTo;

public abstract class AbstractNetRevealAssignAlert extends BasePage<AbstractNetRevealAssignAlert> {

    public abstract String goToAssignToTab();

    public abstract void selectAssignee(AssignTo assignTo);

    public abstract AbstractNetRevealRealTimeAlertDetails assignAlertToUser();

}
