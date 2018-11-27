package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractNetRevealUserDetailPage;
import com.netreveal.common.pages.AbstractNetRevealUserPage;

public class NetRevealUserDetailPageV6_1 extends AbstractNetRevealUserDetailPage {

    @Override
    public AbstractNetRevealUserPage goToUsers() {
        super.clickOnUsersLabel();
        return new NetRevealUserPageV6_1().get();
    }
}
