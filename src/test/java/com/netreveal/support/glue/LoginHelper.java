package com.netreveal.support.glue;

import com.netreveal.pages.LoginPage;
import com.util.Config;

public class LoginHelper {

    public void iLogIntoNetRevealAsISP(String userType, LoginPage loginPage) {
        switch (userType.toLowerCase()) {
            case "admin":
                loginPage.loginToNetRevealISP(Config.getUserDataAdminUsername(),2);
                break;
            default:
                System.out.println("Enter the correct user type: [admin, AmlInquiry, [...]] " + userType);
                break;
        }
    }

    public void iLogIntoNetRevealAs(String userType, LoginPage loginPage) {
        switch (userType.toLowerCase()) {
            case "admin":
                loginPage.loginToNetReveal(Config.getUserDataAdminUsername(),
                        Config.getUserDataAdminPassword(),2);
                break;
            default:
                loginPage.loginToNetReveal(userType, Config.getUserDataDefaultPassword(),2);
                System.out.println("Enter the user type: [admin, [...]] " + userType);
                break;
        }
    }
}