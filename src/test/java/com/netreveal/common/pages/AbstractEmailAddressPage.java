package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.Waits;

public abstract class AbstractEmailAddressPage extends BasePage<AbstractEmailAddressPage> {

    public abstract String getEmailAddressHeader();

    protected Waits waits = new Waits();

    public abstract AbstractShowMatchInformationPage goToShowMatchInformationPage();
}
