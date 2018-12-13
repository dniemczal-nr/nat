package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractNetRevealRealTimeAlertDetails;
import com.netreveal.common.pages.AbstractNetRevealRealTimeTransactionAlertsPage;
import com.netreveal.common.support.RealTimeTransactionAlerts;

public class NetRevealRealTimeTransactionAlertsPageV7_6 extends AbstractNetRevealRealTimeTransactionAlertsPage {

    public void fillRealTimeTransactionAlerts(RealTimeTransactionAlerts realTimeTransactionAlerts){}

    public void searchRealTimeTransactionAlerts() {}

    @Override
    public AbstractNetRevealRealTimeAlertDetails selectRealTimeTransactionAlertFromList() {
        return null;
    }

    @Override
    public void findUnlockedAlert() {}
}
