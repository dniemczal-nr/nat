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
                loginPage.loginToNetReveal(Config.getUserDataAdminUsername(), Config.getUserDataAdminPassword(), 3);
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
                        Config.getUserDataSepaL3SanctionTraineePassword(), 3);
                break;
            case "tss l3 fraud trainee":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3FraudTraineeUsername(),
                        Config.getUserDataSepaL3FraudTraineePassword(), 3);
                break;
            case "watchlist administrator":
                loginPage.loginToNetReveal(Config.getUserDataWatchlistAdministratorUsername(),
                        Config.getUserDataWatchlistAdministratorPassword(), 3);
                break;
            case "match exclusion administrator":
                loginPage.loginToNetReveal(Config.getUserDataMatchExclusionAdministratorUsername(),
                        Config.getUserDataMatchExclusionAdministratorPassword(), 3);
                break;
            case "wlm screening administrator":
                loginPage.loginToNetReveal(Config.getUserDataWlmScreeningAdministratorUsername(),
                        Config.getUserDataWlmScreeningAdministratorPassword(), 3);
                break;
            case "wlm alert investigation administrator":
                loginPage.loginToNetReveal(Config.getUserWlmAlertInvestigationAdministratorUsername(),
                        Config.getUserWlmAlertInvestigationAdministratorPassword(), 3);
                break;
            case "wlm manual screening":
                loginPage.loginToNetReveal(Config.getUserWlmManualScreeningUsername(),
                        Config.getUserWlmManualScreeningPassword(), 3);
                break;
            case "tss l1 investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataSepaL1InvestigatorDkUsername(),
                        Config.getUserDataSepaL1InvestigatorDkPassword(), 3);
                break;
            case "tss l1 supervisor dk group":
                loginPage.loginToNetReveal(Config.getUserDataSepaL1SupervisorDkUsername(),
                        Config.getUserDataSepaL1SupervisorDkPassword(), 3);
                break;
            case "tss l1 trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataSepaL1TraineeDkUsername(),
                        Config.getUserDataSepaL1TraineeDkPassword(), 3);
                break;
            case "tss l2 investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataSepaL2InvestigatorDkUsername(),
                        Config.getUserDataSepaL2InvestigatorDkPassword(), 3);
                break;
            case "tss l2 supervisor dk group":
                loginPage.loginToNetReveal(Config.getUserDataSepaL2SupervisorDkUsername(),
                        Config.getUserDataSepaL2SupervisorDkPassword(), 3);
                break;
            case "tss l2 trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataSepaL2TraineeDkUsername(),
                        Config.getUserDataSepaL2TraineeDkPassword(), 3);
                break;
            case "sanctions response unit investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3SanctionInvestigatorDkUsername(),
                        Config.getUserDataSepaL3SanctionInvestigatorDkPassword(), 3);
                break;
            case "fraud response unit investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3FraudInvestigatorDkUsername(),
                        Config.getUserDataSepaL3FraudInvestigatorDkPassword(), 3);
                break;
            case "tss l3 supervisor dk group":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3SupervisorDkUsername(),
                        Config.getUserDataSepaL3SupervisorDkPassword(), 3);
                break;
            case "tss l3 sanction trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3SanctionTraineeDkUsername(),
                        Config.getUserDataSepaL3SanctionTraineeDkPassword(), 3);
                break;
            case "tss l3 fraud trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3FraudTraineeDkUsername(),
                        Config.getUserDataSepaL3FraudTraineeDkPassword(), 3);
                break;
            case "international units investigator gb group":
                loginPage.loginToNetReveal(Config.getUserDataInternationUnitsInvestigatorGbUsername(),
                        Config.getUserDataInternationUnitsInvestigatorGbPassword(), 3);
                break;
            case "international units investigator cn group":
                loginPage.loginToNetReveal(Config.getUserDataInternationUnitsInvestigatorCnUsername(),
                        Config.getUserDataInternationUnitsInvestigatorCnPassword(), 3);
                break;
            case "mlro":
                loginPage.loginToNetReveal(Config.getUserDataMlroUsername(), Config.getUserDataMlroPassword(), 3);
                break;
            case "tss l1 investigator no group":
                loginPage.loginToNetReveal(Config.getUserDataTssL1InvestigatorNoGroupUsername(),
                        Config.getUserDataTssL1InvestigatorNoGroupPassword(), 3);
                break;
            case "tss l1 investigator no group rr":
                loginPage.loginToNetReveal(Config.getUserDataTssL1InvestigatorNoGroupRrUsername(),
                        Config.getUserDataTssL1InvestigatorNoGroupRrPassword(), 3);
                break;
            case "tss l1 trainee no group":
                loginPage.loginToNetReveal(Config.getUserDataTssL1TraineeNoGroupUsername(),
                        Config.getUserDataTssL1TraineeNoGroupPassword(), 3);
                break;
            case "tss l1 trainee no group rr":
                loginPage.loginToNetReveal(Config.getUserDataTssL1TraineeNoGroupRrUsername(),
                        Config.getUserDataTssL1TraineeNoGroupRrPassword(), 3);
                break;
            case "tss l2 investigator no group":
                loginPage.loginToNetReveal(Config.getUserDataTssL2InvestigatorNoGroupUsername(),
                        Config.getUserDataTssL2InvestigatorNoGroupPassword(), 3);
                break;
            case "sepa l2 investigator no group rr":
                loginPage.loginToNetReveal(Config.getUserDataTssL2InvestigatorNoGroupRrUsername(),
                        Config.getUserDataTssL2InvestigatorNoGroupRrPassword(), 3);
                break;
            case "tss l2 trainee no group":
                loginPage.loginToNetReveal(Config.getUserDataTssL2TraineeNoGroupUsername(),
                        Config.getUserDataTssL2TraineeNoGroupPassword(), 3);
                break;
            case "tss l2 trainee no group rr":
                loginPage.loginToNetReveal(Config.getUserDataTssL2TraineeNoGroupRrUsername(),
                        Config.getUserDataTssL2TraineeNoGroupRrPassword(), 3);
                break;
            case "tss l3 sanction investigator no group":
                loginPage.loginToNetReveal(Config.getUserDataTssL3SanctionInvestigatorNoGroupUsername(),
                        Config.getUserDataTssL3SanctionInvestigatorNoGroupPassword(), 3);
                break;
            case "tss l3 sanction investigator no group rr":
                loginPage.loginToNetReveal(Config.getUserDataTssL3SanctionInvestigatorNoGroupRrUsername(),
                        Config.getUserDataTssL3SanctionInvestigatorNoGroupRrPassword(), 3);
                break;
            case "tss l3 sanction trainee no group":
                loginPage.loginToNetReveal(Config.getUserDataTssL3SanctionTraineeNoGroupUsername(),
                        Config.getUserDataTssL3SanctionTraineeNoGroupPassword(), 3);
                break;
            case "tss l3 sanction trainee no group rr":
                loginPage.loginToNetReveal(Config.getUserDataTssL3SanctionTraineeNoGroupRrUsername(),
                        Config.getUserDataTssL3SanctionTraineeNoGroupRrPassword(), 3);
                break;
            case "tss l3 fraud investigator no group":
                loginPage.loginToNetReveal(Config.getUserDataTssL3FraudInvestigatorNoGroupUsername(),
                        Config.getUserDataTssL3FraudInvestigatorNoGroupPassword(), 3);
                break;
            case "sepa l3 fraud investigator no group rr":
                loginPage.loginToNetReveal(Config.getUserDataTssL3FraudInvestigatorNoGroupRrUsername(),
                        Config.getUserDataTssL3FraudInvestigatorNoGroupRrPassword(), 3);
                break;
            case "tss l3 fraud trainee no group":
                loginPage.loginToNetReveal(Config.getUserDataTssL3FraudTraineeNoGroupUsername(),
                        Config.getUserDataTssL3FraudTraineeNoGroupPassword(), 3);
                break;
            case "tss l3 fraud trainee no group rr":
                loginPage.loginToNetReveal(Config.getUserDataTssL3FraudTraineeNoGroupRrUsername(),
                        Config.getUserDataTssL3FraudTraineeNoGroupRrPassword(), 3);
                break;
            case "international units investigator cn":
                loginPage.loginToNetReveal("qa_international_units_investigator_cn",
                        "Password123!", 3);
                break;
            case "international units investigator gb":
                loginPage.loginToNetReveal("qa_international_units_investigator_gb",
                        "Password123!", 3);
                break;
            default:
                loginPage.loginToNetReveal(userName.toLowerCase(),
                        Config.getUserDataDefaultPassword(), 3);
                break;
        }
    }
}