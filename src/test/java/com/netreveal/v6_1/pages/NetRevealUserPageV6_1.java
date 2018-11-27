package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractNetRevealUserDetailPage;
import com.netreveal.common.pages.AbstractNetRevealUserPage;

public class NetRevealUserPageV6_1 extends AbstractNetRevealUserPage {

    @Override
    public AbstractNetRevealUserDetailPage findUser(String login) {
        return new NetRevealUserDetailPageV6_1().get();
    }
}
