package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractNetRevealUserCreatePage;
import com.netreveal.common.pages.AbstractNetRevealUserDetailPage;

public class NetRevealUserCreatePageV6_1 extends AbstractNetRevealUserCreatePage {

    @Override
    public AbstractNetRevealUserDetailPage saveCreatedUser() {
        super.clickSaveButton();
        return new NetRevealUserDetailPageV6_1().get();
    }
}
