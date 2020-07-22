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
                loginPage.loginToNetReveal(Config.getUserDataAmlInvestigatorUsername(),
                        Config.getUserDataAmlInvestigatorPassword(), 3);
                break;
            case "aml supervisor":
                loginPage.loginToNetReveal(Config.getUserDataAmlSupervisorUsername(),
                        Config.getUserDataAmlSupervisorPassword(), 3);
                break;
            case "aml read-only":
                loginPage.loginToNetReveal(Config.getUserDataAmlReadOnlyUsername(),
                        Config.getUserDataAmlReadOnlyPassword(), 3);
                break;
            case "aml quality assurance":
                loginPage.loginToNetReveal(Config.getUserDataAmlQualityAssuranceUsername(),
                        Config.getUserDataAmlQualityAssurancePassword(), 3);
                break;
            case "system administration":
                loginPage.loginToNetReveal(Config.getUserDataAmlSystemAdministrationUsername(),
                        Config.getUserDataAmlSystemAdministrationPassword(), 3);
                break;
            case "user administration":
                loginPage.loginToNetReveal(Config.getUserDataAmlUserAdministrationUsername(),
                        Config.getUserDataAmlUserAdministrationPassword(), 3);
                break;
            case "administration role":
                loginPage.loginToNetReveal(Config.getUserDataAmlAdministrationRoleUsername(),
                        Config.getUserDataAmlAdministrationRolePassword(), 3);
                break;
            case "enterprise investigation administrator":
                loginPage.loginToNetReveal(Config.getUserDataAmlEnterpriseInvestigationAdministratorUsername(),
                        Config.getUserDataAmlEnterpriseInvestigationAdministratorPassword(), 3);
                break;
            case "aml scenario manager":
                loginPage.loginToNetReveal(Config.getUserDataAmlScenarioManagerUsername(),
                        Config.getUserDataAmlScenarioManagerPassword(), 3);
                break;
            case "nordea local administrator":
                loginPage.loginToNetReveal(Config.getUserDataAmlNordeaLocalAdministratorUsername(),
                        Config.getUserDataAmlNordeaLocalAdministratorPassword(), 3);
                break;
            case "group cro role":
                loginPage.loginToNetReveal(Config.getUserDataAmlGroupCroRoleUsername(),
                        Config.getUserDataAmlGroupCroRolePassword(), 3);
                break;
            case "command and control report builder":
                loginPage.loginToNetReveal(Config.getUserDataAmlCommandAndControlReportBuilderUsername(),
                        Config.getUserDataAmlCommandAndControlReportBuilderPassword(), 3);
                break;
            case "command and control administrator":
                loginPage.loginToNetReveal(Config.getUserDataAmlCommandAndControlAdministratorUsername(),
                        Config.getUserDataAmlCommandAndControlAdministratorPassword(), 3);
                break;
            case "scenario manager lists - denmark":
                loginPage.loginToNetReveal(Config.getUserDataAmlScenarioManagerListsDenmarkUsername(),
                        Config.getUserDataAmlScenarioManagerListsDenmarkPassword(), 3);
                break;
            case "wlm real-time l1 investigator (4-eyes on)":
                loginPage.loginToNetReveal(Config.getUserDataWlmRtL1Investigator4EyesOnUsername(),
                        Config.getUserDataWlmRtL1Investigator4EyesOnPassword(), 3);
                break;
            case "wlm real-time l1 investigator (4-eyes off)":
                loginPage.loginToNetReveal(Config.getUserDataWlmRtL1Investigator4EyesOffUsername(),
                        Config.getUserDataWlmRtL1Investigator4EyesOffPassword(), 3);
                break;
            case "wlm real-time l1 investigator 4-eyes required":
                loginPage.loginToNetReveal(Config.getUserDataWlmRtL1Investigator4EyesRequiredUsername(),
                        Config.getUserDataWlmRtL1Investigator4EyesRequiredPassword(), 3);
                break;
            case "wlm real-time l1 supervisor":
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
            case "sepa l1 investigator":
                loginPage.loginToNetReveal(Config.getUserDataSepaL1InvestigatorUsername(),
                        Config.getUserDataSepaL1InvestigatorPassword(), 3);
                break;
            case "sepa l1 supervisor":
                loginPage.loginToNetReveal(Config.getUserDataSepaL1SupervisorUsername(),
                        Config.getUserDataSepaL1SupervisorPassword(), 3);
                break;
            case "sepa l1 trainee":
                loginPage.loginToNetReveal(Config.getUserDataSepaL1TraineeUsername(),
                        Config.getUserDataSepaL1TraineePassword(), 3);
                break;
            case "sepa l2 investigator":
                loginPage.loginToNetReveal(Config.getUserDataSepaL2InvestigatorUsername(),
                        Config.getUserDataSepaL2InvestigatorPassword(), 3);
                break;
            case "sepa l2 supervisor":
                loginPage.loginToNetReveal(Config.getUserDataSepaL2SupervisorUsername(),
                        Config.getUserDataSepaL2SupervisorPassword(), 3);
                break;
            case "sepa l2 trainee":
                loginPage.loginToNetReveal(Config.getUserDataSepaL2TraineeUsername(),
                        Config.getUserDataSepaL2TraineePassword(), 3);
                break;
            case "sepa l3 sanction investigator":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3SanctionInvestigatorUsername(),
                        Config.getUserDataSepaL3SanctionInvestigatorPassword(), 3);
                break;
            case "sepa l3 fraud investigator":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3FraudInvestigatorUsername(),
                        Config.getUserDataSepaL3FraudInvestigatorPassword(), 3);
                break;
            case "sepa l3 supervisor":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3SupervisorUsername(),
                        Config.getUserDataSepaL3SupervisorPassword(), 3);
                break;
            case "sepa l3 sanction trainee":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3SanctionTraineeUsername(),
                        Config.getUserDataSepaL3SanctionTraineeUsername(), 3);
                break;
            case "sepa l3 fraud trainee":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3FraudTraineeUsername(),
                        Config.getUserDataSepaL3FraudTraineePassword(), 3);
                break;
            default:
                throw new IllegalArgumentException("Enter the correct user type: [admin, amlinvestigator]");
        }
    }
}