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
            case "AML Investigator":
                loginPage.loginToNetReveal(Config.getUserDataAmlInvestigatorUsername(),
                        Config.getUserDataAmlInvestigatorPassword(), 3);
                break;
            case "AML Supervisor":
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
            case "SEPA L1 Investigator":
                loginPage.loginToNetReveal(Config.getUserDataSepaL1InvestigatorUsername(),
                        Config.getUserDataSepaL1InvestigatorPassword(), 3);
                break;
            case "SEPA L1 Investigator RR":
                loginPage.loginToNetReveal("qa_wf_l1_investigator_rr", "Password123!", 3);
                break;
            case "SEPA L1 Supervisor":
                loginPage.loginToNetReveal(Config.getUserDataSepaL1SupervisorUsername(),
                        Config.getUserDataSepaL1SupervisorPassword(), 3);
                break;
            case "SEPA L1 Trainee":
                loginPage.loginToNetReveal("qa_wf_l1_trainee", "Password123!", 3);
                break;
            case "SEPA L1 Trainee RR":
                loginPage.loginToNetReveal("qa_wf_l1_trainee_rr", "Password123!", 3);
                break;
            case "SEPA L2 Investigator":
                loginPage.loginToNetReveal("qa_wf_l2_investigator", "Password123!", 3);
                break;
            case "SEPA L2 Investigator RR":
                loginPage.loginToNetReveal("qa_wf_l2_investigator_rr", "Password123!", 3);
                break;
            case "SEPA L2 Supervisor":
                loginPage.loginToNetReveal(Config.getUserDataSepaL2SupervisorUsername(),
                        Config.getUserDataSepaL2SupervisorPassword(), 3);
                break;
            case "SEPA L2 Trainee":
                loginPage.loginToNetReveal("qa_wf_l2_trainee", "Password123!", 3);
                break;
            case "SEPA L2 Trainee RR":
                loginPage.loginToNetReveal("qa_wf_l2_trainee_rr", "Password123!", 3);
                break;
            case "SEPA L3 Sanction Investigator":
                loginPage.loginToNetReveal("qa_wf_l3_sanction_investigator", "Password123!",
                        3);
                break;
            case "SEPA L3 Sanction Investigator RR":
                loginPage.loginToNetReveal("qa_wf_l3_sanction_investigator_rr", "Password123!",
                        3);
                break;
            case "SEPA L3 Fraud Investigator":
                loginPage.loginToNetReveal("qa_wf_l3_fraud_investigator", "Password123!", 3);
                break;
            case "SEPA L3 Fraud Investigator RR":
                loginPage.loginToNetReveal("qa_wf_l3_fraud_investigator_rr", "Password123!",
                        3);
                break;
            case "SEPA L3 Supervisor":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3SupervisorUsername(),
                        Config.getUserDataSepaL3SupervisorPassword(), 3);
                break;
            case "SEPA L3 Sanction Trainee":
                loginPage.loginToNetReveal("qa_wf_l3_sanction_trainee", "Password123!", 3);
                break;
            case "SEPA L3 Sanction Trainee RR":
                loginPage.loginToNetReveal("qa_wf_l3_sanction_trainee_rr", "Password123!", 3);
                break;
            case "SEPA L3 Fraud Trainee":
                loginPage.loginToNetReveal("qa_wf_l3_fraud_trainee", "Password123!", 3);
                break;
            case "SEPA L3 Fraud Trainee RR":
                loginPage.loginToNetReveal("qa_wf_l3_fraud_trainee_rr", "Password123!", 3);
                break;
            default:
                throw new IllegalArgumentException("Enter the correct user type: [admin, amlinvestigator]");
        }
    }
}