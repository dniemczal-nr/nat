package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.RealTimeTransactionAlerts;
import com.netreveal.support.Waits;

public class RealTimeTransactionAlertsPage extends BasePage<RealTimeTransactionAlertsPage> {

    protected Waits waits = new Waits();

    public void fillRealTimeTransactionAlerts(RealTimeTransactionAlerts realTimeTransactionAlerts) {
    }

    public void searchRealTimeTransactionAlerts() {
    }

    public RealTimeAlertDetailsPage selectRealTimeTransactionAlertFromList() {
        return new RealTimeAlertDetailsPage().get();
    }
}
