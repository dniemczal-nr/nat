package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.NewRealTimeAlerts;

public abstract class AbstractNetRevealRealTimeTransactionAlerts
        extends BasePage<AbstractNetRevealRealTimeTransactionAlerts> {

    public abstract void fillNewRealTimeAlerts(NewRealTimeAlerts newRealTimeAlerts);

    public abstract void searchNewRealTimeAlerts();

}