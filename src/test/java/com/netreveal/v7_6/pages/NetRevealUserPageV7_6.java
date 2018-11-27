package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractNetRevealUserDetailPage;
import com.netreveal.common.pages.AbstractNetRevealUserPage;

public class NetRevealUserPageV7_6 extends AbstractNetRevealUserPage {

    @Override
    public AbstractNetRevealUserDetailPage findUser(String login) {
        super.searchUserByLogin(login);
        return new NetRevealUserDetailPageV7_6().get();
    }

}