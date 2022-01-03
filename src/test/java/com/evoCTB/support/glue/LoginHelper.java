package com.evoCTB.support.glue;

import com.evoCTB.pages.LoginPage;
import com.util.Config;


public class LoginHelper {

    public void iLogIntoEvoCTBAs(String userType, LoginPage loginPage) {
        switch (userType.toLowerCase()) {
            case "admin":
                loginPage.loginToEvoCTB(Config.getUserDataAdminUsername(),
                        Config.getUserDataAdminPassword(),2);
                break;
            case "it_administrator_monitoring":
                loginPage.loginToEvoCTB(Config.getUserDataItAdministratorMonitoringUsername(),
                        Config.getUserDataItAdministratorMonitoringPassword(),2);
                break;
            default:
                System.out.println("Enter the correct user type: [admin, AmlInquiry, [...]] " + userType);
                break;
        }
    }
}