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
            case "aml Supervisor":
                loginPage.loginToNetReveal(Config.getUserDataAmlSupervisorUsername(),
                        Config.getUserDataAmlSupervisorPassword(), 3);
                break;
            case "AML Read-Only":
                loginPage.loginToNetReveal(Config.getUserDataAmlReadOnlyUsername(),
                        Config.getUserDataAmlReadOnlyPassword(), 3);
                break;
            case "AML Quality Assurance":
                loginPage.loginToNetReveal(Config.getUserDataAmlQualityAssuranceUsername(),
                        Config.getUserDataAmlQualityAssurancePassword(), 3);
                break;
            case "System Administration":
                loginPage.loginToNetReveal(Config.getUserDataAmlSystemAdministrationUsername(),
                        Config.getUserDataAmlSystemAdministrationPassword(), 3);
                break;
            case "User Administration":
                loginPage.loginToNetReveal(Config.getUserDataAmlUserAdministrationUsername(),
                        Config.getUserDataAmlUserAdministrationPassword(), 3);
                break;
            case "Administration Role":
                loginPage.loginToNetReveal(Config.getUserDataAmlAdministrationRoleUsername(),
                        Config.getUserDataAmlAdministrationRolePassword(), 3);
                break;
            case "Enterprise Investigation Administrator":
                loginPage.loginToNetReveal(Config.getUserDataAmlEnterpriseInvestigationAdministratorUsername(),
                        Config.getUserDataAmlEnterpriseInvestigationAdministratorPassword(), 3);
                break;
            case "AML Scenario Manager":
                loginPage.loginToNetReveal(Config.getUserDataAmlScenarioManagerUsername(),
                        Config.getUserDataAmlScenarioManagerPassword(), 3);
                break;
            case "Nordea Local Administrator":
                loginPage.loginToNetReveal(Config.getUserDataAmlNordeaLocalAdministratorUsername(),
                        Config.getUserDataAmlNordeaLocalAdministratorPassword(), 3);
                break;
            case "Group CRO Role":
                loginPage.loginToNetReveal(Config.getUserDataAmlGroupCroRoleUsername(),
                        Config.getUserDataAmlGroupCroRolePassword(), 3);
                break;
            case "Command and Control Report Builder":
                loginPage.loginToNetReveal(Config.getUserDataAmlCommandAndControlReportBuilderUsername(),
                        Config.getUserDataAmlCommandAndControlReportBuilderPassword(), 3);
                break;
            case "Command and Control Administrator":
                loginPage.loginToNetReveal(Config.getUserDataAmlCommandAndControlAdministratorUsername(),
                        Config.getUserDataAmlCommandAndControlAdministratorPassword(), 3);
                break;
            case "Scenario Manager Lists - Denmark":
                loginPage.loginToNetReveal(Config.getUserDataAmlScenarioManagerListsDenmarkUsername(),
                        Config.getUserDataAmlScenarioManagerListsDenmarkPassword(), 3);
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
            case "tss l1 investigator":
                loginPage.loginToNetReveal(Config.getUserDataSepaL1InvestigatorUsername(),
                        Config.getUserDataSepaL1InvestigatorPassword(), 3);
                break;
            case "tss l1 supervisor":
                loginPage.loginToNetReveal(Config.getUserDataSepaL1SupervisorUsername(),
                        Config.getUserDataSepaL1SupervisorPassword(), 3);
                break;
            case "tss l1 trainee":
                loginPage.loginToNetReveal(Config.getUserDataSepaL1TraineeUsername(),
                        Config.getUserDataSepaL1TraineePassword(), 3);
                break;
            case "tss l2 investigator":
                loginPage.loginToNetReveal(Config.getUserDataSepaL2InvestigatorUsername(),
                        Config.getUserDataSepaL2InvestigatorPassword(), 3);
                break;
            case "tss l2 supervisor":
                loginPage.loginToNetReveal(Config.getUserDataSepaL2SupervisorUsername(),
                        Config.getUserDataSepaL2SupervisorPassword(), 3);
                break;
            case "tss l2 trainee":
                loginPage.loginToNetReveal(Config.getUserDataSepaL2TraineeUsername(),
                        Config.getUserDataSepaL2TraineePassword(), 3);
                break;
            case "tss l3 sanction investigator":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3SanctionInvestigatorUsername(),
                        Config.getUserDataSepaL3SanctionInvestigatorPassword(), 3);
                break;
            case "tss l3 fraud investigator":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3FraudInvestigatorUsername(),
                        Config.getUserDataSepaL3FraudInvestigatorPassword(), 3);
                break;
            case "tss l3 supervisor":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3SupervisorUsername(),
                        Config.getUserDataSepaL3SupervisorPassword(), 3);
                break;
            case "tss l3 sanction trainee":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3SanctionTraineeUsername(),
                        Config.getUserDataSepaL3SanctionTraineeUsername(), 3);
                break;
            case "tss l3 fraud trainee":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3FraudTraineeUsername(),
                        Config.getUserDataSepaL3FraudTraineePassword(), 3);
                break;
            case "watchlist administrator":
                loginPage.loginToNetReveal(Config.getUserDataWachlistAdministratorUsername(),
                        Config.getUserDataWachlistAdministratorPassword(), 3);
                break;
            case "match exclusion administrator":
                loginPage.loginToNetReveal(Config.getUserDataMatchExclusionAdministratorUsername(),
                        Config.getUserDataMatchExclusionAdministratorPassword(), 3);
                break;
            case "wlm screening administrator":
                loginPage.loginToNetReveal(Config.getUserDataWLMScreeningAdministratorUsername(),
                        Config.getUserDataWLMScreeningAdministratorPassword(), 3);
                break;
            case "wlm alert investigation administrator":
                loginPage.loginToNetReveal(Config.getUserWLMAlertInvestigationAdministratorUsername(),
                        Config.getUserWLMAlertInvestigationAdministratorPassword(), 3);
                break;
            default:
                throw new IllegalArgumentException("Enter the correct user type: [admin, amlinvestigator]");
        }
    }
}