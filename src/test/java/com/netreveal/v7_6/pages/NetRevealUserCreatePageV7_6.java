package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractNetRevealUserCreatePage;
import com.netreveal.common.pages.AbstractNetRevealUserDetailPage;

public class NetRevealUserCreatePageV7_6 extends AbstractNetRevealUserCreatePage {

    @Override
    public AbstractNetRevealUserDetailPage saveCreatedUser() {
        super.clickSaveButton();
        return new NetRevealUserDetailPageV7_6().get();
    }
}