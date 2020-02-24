package com.util;

import com.netreveal.pages.LoginPage;

public class StepDefsLogin {

    /**
     * it would be good to improve it with use of collection later on
     * @param userType
     * @return
     */

    public boolean loginAsUser(String userType, LoginPage loginPage) {
        switch (userType) {
            case "admin":
                loginPage.loginToNetReveal(Config.getUserAdminUsername(),
                        Config.getUserAdminPassword());
                return true;
            case "motorinvestigator":
                loginPage.loginToNetReveal(Config.getUserMotorInvestigatorUsername(),
                        Config.getUserMotorInvestigatorPassword());
                return true;
            case "motorsupervisor":
                loginPage.loginToNetReveal(Config.getUserMotorSupervisorUsername(),
                        Config.getUserMotorSupervisorPassword());
                return true;
            case "canatics":
                loginPage.loginToNetReveal(Config.getUserCanaticsUsername(),
                        Config.getUserCanaticsPassword());
                return true;
            case "dgig":
                loginPage.loginToNetReveal(Config.getUserDgigUsername(),
                        Config.getUserDgigPassword());
                return true;
            case "int":
                loginPage.loginToNetReveal(Config.getUserIntUsername(),
                        Config.getUserIntPassword());
                return true;
            default:
                System.out.println("Enter the correct user type: [admin, motorinvestigator, motorsupervisor, [...]] "
                        + userType + " not found");
                return false;
        }
    }

}
