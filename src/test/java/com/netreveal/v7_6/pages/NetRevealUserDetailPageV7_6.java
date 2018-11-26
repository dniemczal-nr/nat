package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractNetRevealUserDetailPage;
import com.netreveal.common.pages.AbstractNetRevealUserPage;

public class NetRevealUserDetailPageV7_6 extends AbstractNetRevealUserDetailPage {

    public AbstractNetRevealUserDetailPage goToRolesTab() {
        super.clickRolesTab();
        return new NetRevealUserDetailPageV7_6().get();
    }

    public AbstractNetRevealUserDetailPage grantRoles(String role, String domain, String organization) {
        super.grantNewRole(role, domain, organization);
        return new NetRevealUserDetailPageV7_6().get();
    }

    public AbstractNetRevealUserPage goToUsers() {
        super.goBackToUser();
        return new NetRevealUserPageV7_6().get();
    }
}