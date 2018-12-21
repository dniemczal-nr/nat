package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.Waits;

public abstract class AbstractShowMatchInformationPage extends BasePage<AbstractShowMatchInformationPage> {

    public abstract String getShowMatchInformationHeader();

    protected Waits waits = new Waits();

    public abstract AbstractRealTimeAlertDetailsPage goToRealTimeAlertDetailsPage();
}
