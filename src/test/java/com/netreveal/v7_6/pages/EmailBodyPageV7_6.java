package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractEmailAddressPage;
import com.netreveal.common.pages.AbstractEmailBodyPage;

public class EmailBodyPageV7_6 extends AbstractEmailBodyPage {
    @Override
    public String getEmailBodyHeader() {
        return null;
    }

    @Override
    public AbstractEmailAddressPage goToEmailAddressPage() {
        return new EmailAddressPageV7_6().get();
    }
}
