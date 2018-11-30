package com.netreveal.common.factory;

import com.netreveal.NetRevealVersion;
import com.netreveal.common.pages.AbstractNetRevealLoginPage;
import com.netreveal.v6_1.pages.NetRevealLoginPageV6_1;
import com.netreveal.v7_6.pages.NetRevealLoginPageV7_6;
import com.utilities.PropertyManager;

import static com.netreveal.NetRevealVersion.VERSION_6_1;

public class NetRevealVersionFactory {

    public static AbstractNetRevealLoginPage getLoginPage(NetRevealVersion netRevealVersion) {
        if (netRevealVersion.equals(VERSION_6_1)) {
            return new NetRevealLoginPageV6_1();
        } else {
            return new NetRevealLoginPageV7_6();
        }
    }

    public static String setEnvironment(NetRevealVersion netRevealVersion) {
        String environment;
        switch (netRevealVersion) {
            case VERSION_6_1:
                environment = PropertyManager.getInstance().properties.getProperty("urlV6.1");
                break;
            case VERSION_7_6:
                environment = PropertyManager.getInstance().properties.getProperty("urlV7.6");
                break;
            default:
                environment = PropertyManager.getInstance().properties.getProperty("urlDefault");
        }

        return environment;
    }

}
