package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.Waits;

public abstract class AbstractEmailReportsPage extends BasePage<AbstractEmailReportsPage> {

    public abstract String getEmailReportsHeader();

    protected Waits waits = new Waits();

    public abstract void populateReportTemplateName();

    public abstract AbstractEmailBodyPage goToEmailBodyPage();
}
