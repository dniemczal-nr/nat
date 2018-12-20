package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.RealTimeTransactionAlerts;
import com.netreveal.common.support.Waits;

public abstract class AbstractRealTimeTransactionAlertsPage
        extends BasePage<AbstractRealTimeTransactionAlertsPage> {

    public abstract void fillRealTimeTransactionAlerts(RealTimeTransactionAlerts realTimeTransactionAlerts);

    public abstract void searchRealTimeTransactionAlerts();

    public abstract AbstractRealTimeAlertDetailsPage selectRealTimeTransactionAlertFromList();

    protected Waits waits = new Waits();

}