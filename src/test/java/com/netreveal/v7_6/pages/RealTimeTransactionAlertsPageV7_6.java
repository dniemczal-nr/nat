package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractRealTimeAlertDetailsPage;
import com.netreveal.common.pages.AbstractRealTimeTransactionAlertsPage;
import com.netreveal.common.support.RealTimeTransactionAlerts;

public class RealTimeTransactionAlertsPageV7_6 extends AbstractRealTimeTransactionAlertsPage {

    public void fillRealTimeTransactionAlerts(RealTimeTransactionAlerts realTimeTransactionAlerts){}

    public void searchRealTimeTransactionAlerts() {}

    @Override
    public AbstractRealTimeAlertDetailsPage selectRealTimeTransactionAlertFromList() {
        return new RealTimeAlertDetailsPageV7_6().get();
    }
}
