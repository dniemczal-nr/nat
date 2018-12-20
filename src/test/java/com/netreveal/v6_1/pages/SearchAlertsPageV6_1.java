package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractSearchAlertsPage;

public class SearchAlertsPageV6_1 extends AbstractSearchAlertsPage {

    @Override
    public AbstractSearchAlertsPage getSearchAlertsPage() {
        return new SearchAlertsPageV6_1().get();
    }
}
