package com.netreveal.common.factory;

import com.netreveal.NetRevealVersions;
import com.netreveal.common.pages.AbstractNetRevealLoginPage;
import com.netreveal.v6_1.pages.NetRevealLoginPageV6_1;
import com.netreveal.v7_6.pages.NetRevealLoginPageV7_6;

public class NetRevealVersionFactory {

    public static AbstractNetRevealLoginPage getLoginPage(String netRevealVersion) {
        if (netRevealVersion.equals(NetRevealVersions.VERSION_6_1.versionNumber())) {
            return new NetRevealLoginPageV6_1();
        } else {
            return new NetRevealLoginPageV7_6();
        }
    }
}
