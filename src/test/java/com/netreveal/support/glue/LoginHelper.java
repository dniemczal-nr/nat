package com.netreveal.support.glue;

import com.netreveal.pages.LoginPage;
import com.util.Config;

public class LoginHelper {

    public void iLogIntoNetRevealAs(String userType, LoginPage loginPage) {
        switch (userType.toLowerCase()) {
            case "admin" -> loginPage.loginToNetReveal(userType, Config.getUserDataAdminPassword(), 2);
            case "nm_aml_compliance_audit_group", "nm_governance_2", "ispadministrator", "0100871_nm_l2_fiuac_ho_1" ->
                    loginPage.loginToNetReveal(userType, Config.getUserDataPassword1(), 2);
            case "0100871_nm_l3_aml_officer_1" ->
                    loginPage.loginToNetReveal(userType, Config.getUserDataPassword2(), 2);
            default -> loginPage.loginToNetReveal(userType, Config.getUserDataDefaultPassword(), 2);
        }
    }
}