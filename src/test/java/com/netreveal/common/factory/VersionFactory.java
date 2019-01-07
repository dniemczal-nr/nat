package com.netreveal.common.factory;

import com.netreveal.common.pages.LoginPage;
import com.utilities.PropertyManager;


public class VersionFactory {

    public static LoginPage getLoginPage() {
        return new LoginPage();
    }

    public static String setEnvironment() {
        return PropertyManager.getInstance().properties.getProperty("urlV7.6");
    }

}
