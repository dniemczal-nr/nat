package com.netreveal.support.glue;

import com.netreveal.pages.LoginPage;
import com.util.Config;

public class LoginHelper {

    /**
     * Method that logs into application by username (1)
     *
     * @param userName  name of user that is converted to lowerCase.
     * @param loginPage page that is used for login
     */
    public void loginAsUser(String userName, LoginPage loginPage) {
        switch (userName.toLowerCase()) {
            case "admin":
                loginPage.loginToNetReveal(Config.getUserDataAdminUsername(),
                        Config.getUserDataAdminPassword(), 3);
                break;
            case "aml investigator":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlInvestigatorUsername(),
                        Config.getUserDataQaAmlInvestigatorPassword(), 3);
                break;
            case "aml supervisor":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlSupervisorUsername(),
                        Config.getUserDataQaAmlSupervisorPassword(), 3);
                break;
            case "AML Read-Only":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlReadOnlyUsername(),
                        Config.getUserDataQaAmlReadOnlyPassword(), 3);
                break;
            case "AML Quality Assurance":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlQualityAssuranceUsername(),
                        Config.getUserDataQaAmlQualityAssurancePassword(), 3);
                break;
            case "System Administration":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlSystemAdministrationUsername(),
                        Config.getUserDataQaAmlSystemAdministrationPassword(), 3);
                break;
            case "User Administration":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlUserAdministrationUsername(),
                        Config.getUserDataQaAmlUserAdministrationPassword(), 3);
                break;
            case "Administration Role":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlAdministrationRoleUsername(),
                        Config.getUserDataQaAmlAdministrationRolePassword(), 3);
                break;
            case "Enterprise Investigation Administrator":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlEnterpriseInvestigationAdministratorUsername(),
                        Config.getUserDataQaAmlEnterpriseInvestigationAdministratorPassword(), 3);
                break;
            case "AML Scenario Manager":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlScenarioManagerUsername(),
                        Config.getUserDataQaAmlScenarioManagerPassword(), 3);
                break;
            case "Nordea Local Administrator":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlNordeaLocalAdministratorUsername(),
                        Config.getUserDataQaAmlNordeaLocalAdministratorPassword(), 3);
                break;
            case "Group CRO Role":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlGroupCroRoleUsername(),
                        Config.getUserDataQaAmlGroupCroRolePassword(), 3);
                break;
            case "Command and Control Report Builder":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlCommandAndControlReportBuilderUsername(),
                        Config.getUserDataQaAmlCommandAndControlReportBuilderPassword(), 3);
                break;
            case "Command and Control Administrator":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlCommandAndControlAdministratorUsername(),
                        Config.getUserDataQaAmlCommandAndControlAdministratorPassword(), 3);
                break;
            case "Scenario Manager Lists - Denmark":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlScenarioManagerListsDenmarkUsername(),
                        Config.getUserDataQaAmlScenarioManagerListsDenmarkPassword(), 3);
                break;
            case "WLM Real-Time L1 Investigator (4-eyes ON)":
                loginPage.loginToNetReveal(Config.getUserDataWlmRtL1Investigator4EyesOnUsername(),
                        Config.getUserDataWlmRtL1Investigator4EyesOnPassword(), 3);
                break;
            case "WLM Real-Time L1 Investigator (4-eyes OFF)":
                loginPage.loginToNetReveal(Config.getUserDataWlmRtL1Investigator4EyesOffUsername(),
                        Config.getUserDataWlmRtL1Investigator4EyesOffPassword(), 3);
                break;
            case "WLM Real-Time L1 Investigator 4-eyes Required":
                loginPage.loginToNetReveal(Config.getUserDataWlmRtL1Investigator4EyesRequiredUsername(),
                        Config.getUserDataWlmRtL1Investigator4EyesRequiredPassword(), 3);
                break;
            case "WLM Real-Time L1 Supervisor":
                loginPage.loginToNetReveal(Config.getUserDataWlmRtL1SupervisorUsername(),
                        Config.getUserDataWlmRtL1SupervisorPassword(), 3);
                break;
            default:
                throw new IllegalArgumentException("Enter the correct user type: [admin, amlinvestigator]");
        }
    }
}