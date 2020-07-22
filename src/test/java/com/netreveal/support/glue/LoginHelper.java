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
            case "aml read-only":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlReadOnlyUsername(),
                        Config.getUserDataQaAmlReadOnlyPassword(), 3);
                break;
            case "aml quality assurance":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlQualityAssuranceUsername(),
                        Config.getUserDataQaAmlQualityAssurancePassword(), 3);
                break;
            case "system administration":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlSystemAdministrationUsername(),
                        Config.getUserDataQaAmlSystemAdministrationPassword(), 3);
                break;
            case "user administration":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlUserAdministrationUsername(),
                        Config.getUserDataQaAmlUserAdministrationPassword(), 3);
                break;
            case "administration role":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlAdministrationRoleUsername(),
                        Config.getUserDataQaAmlAdministrationRolePassword(), 3);
                break;
            case "enterprise investigation administrator":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlEnterpriseInvestigationAdministratorUsername(),
                        Config.getUserDataQaAmlEnterpriseInvestigationAdministratorPassword(), 3);
                break;
            case "aml scenario manager":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlScenarioManagerUsername(),
                        Config.getUserDataQaAmlScenarioManagerPassword(), 3);
                break;
            case "nordea local administrator":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlNordeaLocalAdministratorUsername(),
                        Config.getUserDataQaAmlNordeaLocalAdministratorPassword(), 3);
                break;
            case "group cro role":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlGroupCroRoleUsername(),
                        Config.getUserDataQaAmlGroupCroRolePassword(), 3);
                break;
            case "command and control report builder":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlCommandAndControlReportBuilderUsername(),
                        Config.getUserDataQaAmlCommandAndControlReportBuilderPassword(), 3);
                break;
            case "command and control administrator":
                loginPage.loginToNetReveal(Config.getUserDataQaAmlCommandAndControlAdministratorUsername(),
                        Config.getUserDataQaAmlCommandAndControlAdministratorPassword(), 3);
                break;
            case "scenario manager lists - denmark":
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
            case "qa_l1_investigator":
                loginPage.loginToNetReveal("qa_l1_investigator",
                        "Password123!", 3);
                break;
            case "qa_l2_investigator":
                loginPage.loginToNetReveal("qa_l2_investigator",
                        "Password123!", 3);
                break;
            case "qa_l3_fraud_investigator":
                loginPage.loginToNetReveal("qa_l3_fraud_investigator",
                        "Password123!", 3);
                break;
            case "qa_l3_sanctions_investigator":
                loginPage.loginToNetReveal("qa_l3_sanctions_investigator",
                        "Password123!", 3);
                break;
            case "qa_l1_trainee":
                loginPage.loginToNetReveal("qa_l1_trainee",
                        "Password123!", 3);
                break;
            case "qa_l2_trainee":
                loginPage.loginToNetReveal("qa_l2_trainee",
                        "Password123!", 3);
                break;
            case "qa_l3_sanctions_trainee":
                loginPage.loginToNetReveal("qa_l3_sanctions_trainee",
                        "Password123!", 3);
                break;
            case "qa_l3_fraud_trainee":
                loginPage.loginToNetReveal("qa_l3_fraud_trainee",
                        "Password123!", 3);
                break;
            case "qa_l1_supervisor":
                loginPage.loginToNetReveal("qa_l1_supervisor",
                        "Password123!", 3);
                break;
            case "qa_l2_supervisor":
                loginPage.loginToNetReveal("qa_l2_supervisor",
                        "Password123!", 3);
                break;
            case "qa_l3_supervisor":
                loginPage.loginToNetReveal("qa_l3_supervisor",
                        "Password123!", 3);
                break;
            default:
                throw new IllegalArgumentException("Enter the correct user type: [admin, amlinvestigator]");
        }
    }
}