package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractNetRevealUserCreatePage;
import com.netreveal.common.pages.AbstractNetRevealUserDetailPage;
import com.netreveal.common.support.NetRevealUser;

public class NetRevealUserCreatePageV7_6 extends AbstractNetRevealUserCreatePage {

    public AbstractNetRevealUserDetailPage saveUserCreated() {
        super.clickSaveButton();
        return new NetRevealUserDetailPageV7_6().get();
    }

    public AbstractNetRevealUserCreatePage fillUserCreateFields(NetRevealUser netRevealUser) {
        super.fillInFields(netRevealUser);
        return new NetRevealUserCreatePageV7_6().get();
    }
}