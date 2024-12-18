package com.netreveal.support.glue;

import com.netreveal.pages.LoginPage;
import com.util.Config;

public class LoginHelper {

    public void iLogIntoNetRevealAs(String userType, LoginPage loginPage) {
        switch (userType.toLowerCase()) {
            case "admin":
                loginPage.loginToNetReveal(Config.getUserDataAdminUsername(),
                        Config.getUserDataAdminPassword(),2);
                break;
            case "test-cddinvestigator":
                loginPage.loginToNetReveal(userType, Config.getUserDataInvestigatorPassword(), 2);
                break;
            case "test-cddsupervisor":
                loginPage.loginToNetReveal(userType, Config.getUserDataSupervisorPassword(), 2);
                break;
            default:
                loginPage.loginToNetReveal(userType, Config.getUserDataDefaultPassword(),2);
                System.out.println("Enter the user type: [admin, [...]] " + userType);
                break;
        }
    }
}