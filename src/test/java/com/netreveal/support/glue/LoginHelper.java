package com.netreveal.support.glue;

import com.netreveal.pages.LoginPage;
import com.util.Config;

public class LoginHelper {

    public void iLogIntoNetRevealAs(String userType, LoginPage loginPage) {
        switch (userType.toLowerCase()) {
            case "80031_cdd_rnm_user":
            case "80026_cdd_aml_fx_user":
            case "admin":
                loginPage.loginToNetReveal(Config.getUserDataAdminUsername(),
                        Config.getUserDataAdminPassword(),2);
                break;

            case "80026_cdd_audit_user":
            case "cdd_gov2_user":
                loginPage.loginToNetReveal(userType, Config.getUserDataPassword1(), 2);
                break;

            default:
                loginPage.loginToNetReveal(userType, Config.getUserDataDefaultPassword(),2);
                System.out.println("Enter the user type: [admin, [...]] " + userType);
                break;
        }
    }
}