package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractUserDetailPage;
import com.netreveal.common.pages.AbstractUserPage;

public class UserPageV6_1 extends AbstractUserPage {

    @Override
    public AbstractUserDetailPage findUser(String login) {
        return new UserDetailPageV6_1().get();
    }
}
