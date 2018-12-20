package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractUserDetailPage;
import com.netreveal.common.pages.AbstractUserPage;

public class UserPageV7_6 extends AbstractUserPage {

    @Override
    public AbstractUserDetailPage findUser(String login) {
        super.searchUserByLogin(login);
        return new UserDetailPageV7_6().get();
    }
}