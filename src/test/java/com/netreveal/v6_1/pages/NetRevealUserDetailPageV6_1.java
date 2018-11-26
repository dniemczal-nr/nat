package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractNetRevealUserDetailPage;
import com.netreveal.common.pages.AbstractNetRevealUserPage;

public class NetRevealUserDetailPageV6_1 extends AbstractNetRevealUserDetailPage {

    public AbstractNetRevealUserDetailPage goToRolesTab() {
        super.clickRolesTab();
        return new NetRevealUserDetailPageV6_1().get();
    }

    public AbstractNetRevealUserDetailPage grantRoles(String role, String domain, String organization) {
        super.grantNewRole(role, domain, organization);
        return new NetRevealUserDetailPageV6_1().get();
    }

    public AbstractNetRevealUserPage goToUsers() {
        super.goBackToUser();
        return new NetRevealUserPageV6_1().get();
    }
}
