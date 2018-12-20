package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractSearchAlertsPage;

public class SearchAlertsPageV7_6 extends AbstractSearchAlertsPage {

    @Override
    public AbstractSearchAlertsPage getSearchAlertsPage() {
        return new SearchAlertsPageV7_6().get();
    }
}
