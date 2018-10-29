package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractNetRevealSearchAlertsPage;

public class NetRevealSearchAlertsPageV6_1 extends AbstractNetRevealSearchAlertsPage {

    @Override
    public AbstractNetRevealSearchAlertsPage getNetRevealSearchAlertsPage() {
        return new NetRevealSearchAlertsPageV6_1().get();
    }
}
