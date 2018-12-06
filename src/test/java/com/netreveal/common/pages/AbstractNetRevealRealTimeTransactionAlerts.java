package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.RealTimeAlertsNew;

public abstract class AbstractNetRevealRealTimeTransactionAlerts
        extends BasePage<AbstractNetRevealRealTimeTransactionAlerts> {

    public abstract void fillNewRealTimeAlerts(RealTimeAlertsNew realTimeAlertsNew);

    public abstract void searchNewRealTimeAlerts();

}