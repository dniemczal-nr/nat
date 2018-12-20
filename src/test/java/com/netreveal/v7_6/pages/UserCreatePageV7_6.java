package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractUserCreatePage;
import com.netreveal.common.pages.AbstractUserDetailPage;

public class UserCreatePageV7_6 extends AbstractUserCreatePage {

    @Override
    public AbstractUserDetailPage saveCreatedUser() {
        super.clickSaveButton();
        return new UserDetailPageV7_6().get();
    }
}