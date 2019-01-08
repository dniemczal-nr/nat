package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.Waits;

public abstract class AbstractEmailBodyPage extends BasePage<AbstractEmailBodyPage> {

    public abstract String getEmailBodyHeader();

    protected Waits waits = new Waits();

    public abstract AbstractEmailAddressPage goToEmailAddressPage();
}
