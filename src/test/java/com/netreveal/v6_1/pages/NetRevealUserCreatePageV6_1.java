package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractNetRevealUserCreatePage;
import com.netreveal.common.pages.AbstractNetRevealUserDetailPage;
import com.netreveal.common.support.NetRevealUser;

public class NetRevealUserCreatePageV6_1 extends AbstractNetRevealUserCreatePage {

    public AbstractNetRevealUserDetailPage saveUserCreated() {
        super.clickSaveButton();
        return new NetRevealUserDetailPageV6_1().get();
    }

    public AbstractNetRevealUserCreatePage fillUserCreateFields(NetRevealUser netRevealUser) {
        super.fillInFields(netRevealUser);
        return new NetRevealUserCreatePageV6_1().get();
    }
}
