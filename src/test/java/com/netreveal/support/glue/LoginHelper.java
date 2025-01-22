package com.netreveal.support.glue;

import com.netreveal.pages.LoginPage;
import com.util.Config;

public class LoginHelper {

    public void iLogIntoNetRevealAs(String userType, LoginPage loginPage) {
        switch (userType.toLowerCase()) {
            case "80031_cdd_rnm_user", "80026_cdd_aml_fx_user", "admin" -> loginPage.loginToNetReveal(userType,
                    Config.getUserDataAdminPassword(), 2);
            case "80026_cdd_audit_user", "cdd_gov2_user", "itdispositive" ->
                    loginPage.loginToNetReveal(userType, Config.getUserDataPassword12(), 2);
            default -> {
                loginPage.loginToNetReveal(userType, Config.getUserDataDefaultPassword(), 2);
                System.out.println("Enter the user type: [admin, [...]] " + userType);
            }
        }
    }
}