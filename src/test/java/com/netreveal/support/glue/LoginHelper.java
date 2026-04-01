package com.netreveal.support.glue;

import com.netreveal.pages.LoginPage;
import com.util.Config;

public class LoginHelper {

    public void iLogIntoNetRevealAs(String userType, LoginPage loginPage) {
        switch (userType.toLowerCase()) {
            case "admin":
                loginPage.loginToNetReveal(Config.getUserDataAdminUsername(),
                        Config.getUserDataAdminPassword());
                break;
            default:
                loginPage.loginToNetReveal(userType, Config.getUserDataDefaultPassword());
                System.out.println("Enter the user type: [admin, [...]] " + userType);
                break;
        }
    }
}