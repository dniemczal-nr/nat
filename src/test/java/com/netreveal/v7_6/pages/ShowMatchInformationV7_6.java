package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractRealTimeAlertDetailsPage;
import com.netreveal.common.pages.AbstractShowMatchInformationPage;

public class ShowMatchInformationV7_6 extends AbstractShowMatchInformationPage {

    @Override
    public String getShowMatchInformationHeader() {
        return null;
    }

    @Override
    public AbstractRealTimeAlertDetailsPage goToRealTimeAlertDetailsPage() {
        return new RealTimeAlertDetailsPageV7_6().get();
    }
}
