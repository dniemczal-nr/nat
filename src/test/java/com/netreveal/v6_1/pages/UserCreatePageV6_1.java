package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractUserCreatePage;
import com.netreveal.common.pages.AbstractUserDetailPage;

public class UserCreatePageV6_1 extends AbstractUserCreatePage {

    @Override
    public AbstractUserDetailPage saveCreatedUser() {
        super.clickSaveButton();
        return new UserDetailPageV6_1().get();
    }
}
