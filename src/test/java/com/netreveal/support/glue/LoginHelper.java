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
            case "groupsupervisor":
                loginPage.loginToNetReveal(Config.getUserDataGroupSupervisorUsername(),
                        Config.getUserDataGroupSupervisorPassword(),2);
                break;
            case "superuser":
                loginPage.loginToNetReveal(Config.getUserDataSuperuserUsername(),
                        Config.getUserDataSuperuserPassword(),2);
                break;
            case "ccinvestigator":
                loginPage.loginToNetReveal(Config.getUserDataCcInvestigatorUsername(),
                        Config.getUserDataCcInvestigatorPassword(),2);
                break;
            case "cddwlminvestigator":
                loginPage.loginToNetReveal(Config.getUserDataCddWlmInvestigatorUsername(),
                        Config.getUserDataCddWlmInvestigatorPassword(),2);
                break;
            case "investigator":
                loginPage.loginToNetReveal(Config.getUserDataInvestigatorUsername(),
                        Config.getUserDataInvestigatorPassword(),2);
                break;
            case "supervisor":
                loginPage.loginToNetReveal(Config.getUserDataSupervisorUsername(),
                        Config.getUserDataSupervisorPassword(),2);
                break;
            default:
                System.out.println("Enter the correct user type: [admin, AmlInquiry, [...]] " + userType);
                break;
        }
    }
}