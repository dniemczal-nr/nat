package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.RealTimeTransactionAlerts;

public abstract class AbstractNetRevealRealTimeTransactionAlerts
        extends BasePage<AbstractNetRevealRealTimeTransactionAlerts> {

    public abstract void fillRealTimeTransactionAlerts(RealTimeTransactionAlerts realTimeTransactionAlerts);

    public abstract void searchRealTimeTransactionAlerts();

    public abstract void selectRealTimeTransactionAlertFromList();

    public abstract AbstractNetRevealRealTimeAlertDetails goToRealTimeAlertDetails();

}