package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractEmailAddressPage;
import com.netreveal.common.pages.AbstractShowMatchInformationPage;

public class EmailAddressPageV7_6 extends AbstractEmailAddressPage {

    @Override
    public String getEmailAddressHeader() {
        return null;
    }

    @Override
    public AbstractShowMatchInformationPage goToShowMatchInformationPage() {
        return new ShowMatchInformationV7_6().get();
    }
}
