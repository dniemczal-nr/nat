package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractNetRevealUserDetailPage;
import com.netreveal.common.pages.AbstractNetRevealUserPage;

public class NetRevealUserDetailPageV7_6 extends AbstractNetRevealUserDetailPage {

    @Override
    public AbstractNetRevealUserPage goToUsers() {
        super.clickOnUsersLabel();
        return new NetRevealUserPageV7_6().get();
    }
}