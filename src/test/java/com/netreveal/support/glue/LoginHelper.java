package com.netreveal.support.glue;

import com.netreveal.pages.LoginPage;
import com.util.Config;

public class LoginHelper {

    public void iLogIntoNetRevealAs(String userName, LoginPage loginPage, boolean ssoEnabled) {
        if (!ssoEnabled) {
            switch (userName.toLowerCase()) {
                case "admin":
                    loginPage.loginToNetReveal(Config.getUserDataAdminUsername(ssoEnabled),
                            Config.getUserDataAdminPassword(ssoEnabled), 2);
                    break;
                default:
                    loginPage.loginToNetReveal(userName, Config.getUserDataDefaultPassword(), 2);
                    break;
            }
        } else {
            switch (userName.toLowerCase()) {
                case "admin":
                    loginPage.loginWithSsoToNetReveal(Config.getUserDataAdminUsername(ssoEnabled),
                            Config.getUserDataAdminPassword(ssoEnabled), 2);
                    break;
                default:
                    loginPage.loginWithSsoToNetReveal(userName, Config.getUserDataDefaultPassword(), 2);
                    break;
            }
        }
    }
}