package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractEmailBodyPage;
import com.netreveal.common.pages.AbstractEmailReportsPage;

public class EmailReportsPageV7_6 extends AbstractEmailReportsPage {

    @Override
    public String getEmailReportsHeader() {
        return null;
    }

    @Override
    public void populateReportTemplateName() {

    }

    @Override
    public AbstractEmailBodyPage goToEmailBodyPage() {
        return new EmailBodyPageV7_6().get();
    }
}
