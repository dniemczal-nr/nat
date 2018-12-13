package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.RealTimeTransactionAlerts;

public abstract class AbstractNetRevealRealTimeTransactionAlertsPage
        extends BasePage<AbstractNetRevealRealTimeTransactionAlertsPage> {

    public abstract void fillRealTimeTransactionAlerts(RealTimeTransactionAlerts realTimeTransactionAlerts);

    public abstract void searchRealTimeTransactionAlerts();

    public abstract void selectRealTimeTransactionAlertFromList();

    public abstract AbstractNetRevealRealTimeAlertDetails goToRealTimeAlertDetails();

}