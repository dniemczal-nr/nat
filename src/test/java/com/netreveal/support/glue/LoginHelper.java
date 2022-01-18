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
            case "tss sepa all level investigator":
                loginPage.loginToNetReveal("qa_sepa_all_level_investigator");
                break;
            case "aml investigator":
                loginPage.loginToNetReveal(Config.getUserDataAmlInvestigatorUsername());
                break;
            case "aml supervisor":
                loginPage.loginToNetReveal(Config.getUserDataAmlSupervisorUsername());
                break;
            case "aml read-only":
                loginPage.loginToNetReveal(Config.getUserDataAmlReadOnlyUsername());
                break;
            case "aml quality assurance":
                loginPage.loginToNetReveal(Config.getUserDataAmlQualityAssuranceUsername());
                break;
            case "system administration":
                loginPage.loginToNetReveal(Config.getUserDataSystemAdministrationRoleUsername());
                break;
            case "user administration":
                loginPage.loginToNetReveal(Config.getUserDataUserAdministrationRoleUsername());
                break;
            case "administration role":
                loginPage.loginToNetReveal(Config.getUserDataAmlAdministrationRoleUsername());
                break;
            case "enterprise investigation administrator":
                loginPage.loginToNetReveal(Config.getUserDataEnterpriseInvestigationAdministratorRoleUsername());
                break;
            case "aml scenario manager":
                loginPage.loginToNetReveal(Config.getUserDataAmlScenarioManagerRoleUsername());
                break;
            case "nordea local administrator":
                loginPage.loginToNetReveal(Config.getUserDataAmlNordeaLocalAdministratorUsername());
                break;
            case "group cro":
                loginPage.loginToNetReveal(Config.getUserDataAmlGroupCroRoleUsername());
                break;
            case "command and control report builder":
                loginPage.loginToNetReveal(Config.getUserDataCommandAndControlReportBuilderRoleUsername());
                break;
            case "command and control administrator":
                loginPage.loginToNetReveal(Config.getUserDataCommandAndControlAdministratorRoleUsername());
                break;
            case "scenario manager lists - denmark":
                loginPage.loginToNetReveal(Config.getUserDataScenarioManagerListsDenmarkRoleUsername());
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
                loginPage.loginToNetReveal("qa_l1_investigator");
                break;
            case "qa_l2_investigator":
                loginPage.loginToNetReveal("qa_l2_investigator");
                break;
            case "qa_l3_fraud_investigator":
                loginPage.loginToNetReveal("qa_l3_fraud_investigator");
                break;
            case "qa_l3_sanctions_investigator":
                loginPage.loginToNetReveal("qa_l3_sanctions_investigator");
                break;
            case "qa_l1_trainee":
                loginPage.loginToNetReveal("qa_l1_trainee");
                break;
            case "qa_l2_trainee":
                loginPage.loginToNetReveal("qa_l2_trainee");
                break;
            case "qa_l3_sanctions_trainee":
                loginPage.loginToNetReveal("qa_l3_sanctions_trainee");
                break;
            case "qa_l3_fraud_trainee":
                loginPage.loginToNetReveal("qa_l3_fraud_trainee");
                break;
            case "qa_l1_supervisor":
                loginPage.loginToNetReveal("qa_l1_supervisor");
                break;
            case "qa_l2_supervisor":
                loginPage.loginToNetReveal("qa_l2_supervisor");
                break;
            case "qa_l3_supervisor":
                loginPage.loginToNetReveal("qa_l3_supervisor");
                break;
            case "tss l1 investigator":
                loginPage.loginToNetReveal(Config.getUserDataL1InvestigatorRoleUsername());
                break;
            case "tss l1 supervisor":
                loginPage.loginToNetReveal(Config.getUserDataL1SupervisorRoleUsername());
                break;
            case "tss l1 trainee":
                loginPage.loginToNetReveal(Config.getUserDataL1TraineeRoleUsername());
                break;
            case "tss l2 investigator":
                loginPage.loginToNetReveal(Config.getUserDataL2InvestigatorRoleUsername());
                break;
            case "tss l2 supervisor":
                loginPage.loginToNetReveal(Config.getUserDataL2SupervisorRoleUsername());
                break;
            case "tss l2 trainee":
                loginPage.loginToNetReveal(Config.getUserDataL2TraineeRoleUsername());
                break;
            case "tss l3 sanction investigator":
                loginPage.loginToNetReveal(Config.getUserDataL3SanctionInvestigatorRoleUsername());
                break;
            case "tss l3 fraud investigator":
                loginPage.loginToNetReveal(Config.getUserDataL3FraudInvestigatorRoleUsername());
                break;
            case "tss l3 supervisor":
                loginPage.loginToNetReveal(Config.getUserDataL3SupervisorRoleUsername());
                break;
            case "tss l3 sanction trainee":
                loginPage.loginToNetReveal(Config.getUserDataL3SanctionTraineeRoleUsername());
                break;
            case "tss l3 fraud trainee":
                loginPage.loginToNetReveal(Config.getUserDataL3FraudTraineeRoleUsername());
                break;
            case "watchlist administrator":
                loginPage.loginToNetReveal(Config.getUserDataWatchlistAdministratorRoleUsername());
                break;
            case "match exclusion administrator":
                loginPage.loginToNetReveal(Config.getUserDataMatchExclusionAdministratorRoleUsername());
                break;
            case "wlm screening administrator":
                loginPage.loginToNetReveal(Config.getUserDataWlmScreeningAdministratorRoleUsername());
                break;
            case "wlm alert investigation administrator":
                loginPage.loginToNetReveal(Config.getUserWlmAlertInvestigationAdministratorRoleUsername());
                break;
            case "wlm manual screening":
                loginPage.loginToNetReveal(Config.getUserWlmManualScreeningRoleUsername());
                break;
            case "tss l1 investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataL1TssInvestigatorDkGroupUsername());
                break;
            case "tss l1 supervisor dk group":
                loginPage.loginToNetReveal(Config.getUserDataL1TssSupervisorDkGroupUsername());
                break;
            case "tss l1 trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL1TssTraineeDkGroupUsername());
                break;
            case "tss l2 investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataL2TssInvestigatorDkGroupUsername());
                break;
            case "tss l2 supervisor dk group":
                loginPage.loginToNetReveal(Config.getUserDataL2TssSupervisorDkGroupUsername());
                break;
            case "tss l2 trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL2TssTraineeDkGroupUsername());
                break;
            case "tss l3 sanction investigator dk group":
                loginPage.loginToNetReveal("qa_l3_sanction_investigator_dk");
                break;
            case "tss l3 fraud investigator dk group":
                loginPage.loginToNetReveal("qa_l3_fraud_investigator_dk");
                break;
            case "sanctions response unit investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSanctionInvestigatorDkGroupUsername());
                break;
            case "fraud response unit investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataSepaL3FraudInvestigatorDkUsername());
                break;
            case "tss l3 supervisor dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSupervisorDkGroupUsername());
                break;
            case "tss l3 sanction trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSanctionTraineeDkGroupUsername());
                break;
            case "tss l3 fraud trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssFraudTraineeDkGroupUsername());
                break;
            case "international units investigator gb group":
                loginPage.loginToNetReveal("qa_international_units_investigator_gb_group");
                break;
            case "international units investigator cn group":
                loginPage.loginToNetReveal("qa_international_units_investigator_cn_group");
                break;
            case "mlro":
                loginPage.loginToNetReveal(Config.getUserDataMlroUsername());
                break;
            case "l3 sanction investigator + cpl requestor":
                loginPage.loginToNetReveal("qa_l3_s_i_cpl_requestor");
                break;
            case "l3 fraud investigator + cpl requestor":
                loginPage.loginToNetReveal("qa_l3_f_i_cpl_requestor");
                break;
            case "cpl requestor":
                loginPage.loginToNetReveal("qa_cpl_requestor_2");
                break;
            case "cpl administrator":
                loginPage.loginToNetReveal("qa_cpl_administrator_2");
                break;
            case "tss l3 supervisor no group":
                loginPage.loginToNetReveal("qa_tasks_l3_supervisor_3_no");
                break;
            case "tss l1 investigator no group":
                loginPage.loginToNetReveal(Config.getUserDataTssL1InvestigatorNoGroupUsername());
                break;
            case "tss l1 investigator no group rr":
                loginPage.loginToNetReveal(Config.getUserDataTssL1InvestigatorNoGroupRrUsername());
                break;
            case "tss l1 trainee no group":
                loginPage.loginToNetReveal(Config.getUserDataTssL1TraineeNoGroupUsername());
                break;
            case "tss l1 trainee no group rr":
                loginPage.loginToNetReveal(Config.getUserDataTssL1TraineeNoGroupRrUsername());
                break;
            case "tss l2 investigator no group":
                loginPage.loginToNetReveal(Config.getUserDataTssL2InvestigatorNoGroupUsername());
                break;
            case "tss l2 investigator no group rr":
                loginPage.loginToNetReveal(Config.getUserDataTssL2InvestigatorNoGroupRrUsername());
                break;
            case "tss l2 trainee no group":
                loginPage.loginToNetReveal(Config.getUserDataTssL2TraineeNoGroupUsername());
                break;
            case "tss l2 trainee no group rr":
                loginPage.loginToNetReveal(Config.getUserDataTssL2TraineeNoGroupRrUsername());
                break;
            case "tss l3 sanction investigator no group":
                loginPage.loginToNetReveal(Config.getUserDataTssL3SanctionInvestigatorNoGroupUsername());
                break;
            case "tss l3 sanction investigator no group rr":
                loginPage.loginToNetReveal(Config.getUserDataTssL3SanctionInvestigatorNoGroupRrUsername());
                break;
            case "tss l3 sanction trainee no group":
                loginPage.loginToNetReveal(Config.getUserDataTssL3SanctionTraineeNoGroupUsername());
                break;
            case "tss l3 sanction trainee no group rr":
                loginPage.loginToNetReveal(Config.getUserDataTssL3SanctionTraineeNoGroupRrUsername());
                break;
            case "tss l3 fraud investigator no group":
                loginPage.loginToNetReveal(Config.getUserDataTssL3FraudInvestigatorNoGroupUsername());
                break;
            case "tss l3 fraud investigator no group rr":
                loginPage.loginToNetReveal(Config.getUserDataTssL3FraudInvestigatorNoGroupRrUsername());
                break;
            case "tss l3 fraud trainee no group":
                loginPage.loginToNetReveal(Config.getUserDataTssL3FraudTraineeNoGroupUsername());
                break;
            case "tss l3 fraud trainee no group rr":
                loginPage.loginToNetReveal(Config.getUserDataTssL3FraudTraineeNoGroupRrUsername());
                break;
            case "l3 investigator nordea bank london":
                loginPage.loginToNetReveal("qa_l3_investigator_gb");
                break;
            case "l3 trainee nordea bank london":
                loginPage.loginToNetReveal("qa_l3_trainee_gb");
                break;
            case "l3 investigator nordea bank shanghai":
                loginPage.loginToNetReveal("qa_l3_investigator_cn");
                break;
            case "l3 trainee nordea bank shanghai":
                loginPage.loginToNetReveal("qa_l3_trainee_cn");
                break;
            case "l3 sanction investigator nordea bank sweden":
                loginPage.loginToNetReveal("qa_l3_s_investigator_se");
                break;
            case "l3 fraud investigator nordea bank sweden":
                loginPage.loginToNetReveal("qa_l3_f_investigator_se");
                break;
            case "l3 trainee nordea bank sweden":
                loginPage.loginToNetReveal("qa_l3_trainee_se");
                break;
            case "l3 sanction investigator nordea bank denmark":
                loginPage.loginToNetReveal("qa_l3_s_investigator_dk");
                break;
            case "l3 fraud investigator nordea bank denmark":
                loginPage.loginToNetReveal("qa_l3_f_investigator_dk");
                break;
            case "l3 trainee nordea bank denmark":
                loginPage.loginToNetReveal("qa_l3_trainee_dk");
                break;
            case "l3 sanction investigator nordea bank finland":
                loginPage.loginToNetReveal("qa_l3_s_investigator_fi");
                break;
            case "l3 fraud investigator nordea bank finland":
                loginPage.loginToNetReveal("qa_l3_f_investigator_fi");
                break;
            case "l3 trainee nordea bank finland":
                loginPage.loginToNetReveal("qa_l3_trainee_fi");
                break;
            case "wlm reporting gb group":
                loginPage.loginToNetReveal(Config.getUserDataWlmReportingGbUsername());
                break;
            case "wlm reporting administration nordea group":
                loginPage.loginToNetReveal(Config.getUserDataWlmReportingAdministrationNordeaGroupUsername(), 3);
                break;
            case "wlm reporting administration nordic group":
                loginPage.loginToNetReveal(Config.getUserDataWlmReportingAdministrationNordicGroupUsername(), 3);
                break;
            case "wlm investigator report group":
                loginPage.loginToNetReveal("qa_wlm_investigator_report_group",
                        "Password123!", 3);
                break;
            case "wlm supervisor report group":
                loginPage.loginToNetReveal("qa_wlm_supervisor_report_group",
                        "Password123!", 3);
                break;
            case "aml investigator role":
                loginPage.loginToNetReveal(Config.getUserDataAmlInvestigatorRoleUsername());
                break;
            case "aml supervisor role":
                loginPage.loginToNetReveal(Config.getUserDataAmlSupervisorRoleUsername());
                break;
            case "aml read-only role":
                loginPage.loginToNetReveal(Config.getUserDataAmlReadOnlyRoleUsername());
                break;
            case "aml quality assurance role":
                loginPage.loginToNetReveal(Config.getUserDataAmlQualityAssuranceRoleUsername());
                break;
            case "group cro role":
                loginPage.loginToNetReveal(Config.getUserDataGroupCroRoleUsername());
                break;
            case "mlro nordea bank group":
                loginPage.loginToNetReveal(Config.getUserDataMlroNordeaBankGroupUsername());
                break;
            case "aml investigator nordea bank group":
                loginPage.loginToNetReveal(Config.getUserDataAmlInvestigatorNordeaBankGroupUsername());
                break;
            case "aml supervisors group":
                loginPage.loginToNetReveal(Config.getUserDataAmlSupervisorsGroupUsername());
                break;
            case "wlm user administrator group":
                loginPage.loginToNetReveal(Config.getUserDataWlmUserAdministratorGroupUsername());
                break;
            case "facp admin and support group":
                loginPage.loginToNetReveal(Config.getUserDataFacpAdminAndSupportGroupUsername());
                break;
            case "facp application support group":
                loginPage.loginToNetReveal(Config.getUserDataFacpApplicationSupportGroupUsername());
                break;
            case "aml supervisor nordea bank cn group":
                loginPage.loginToNetReveal(Config.getUserDataAmlSupervisorNordeaBankCnGroupUsername());
                break;
            case "aml supervisor nordea bank de group":
                loginPage.loginToNetReveal(Config.getUserDataAmlSupervisorNordeaBankDeGroupUsername());
                break;
            case "aml supervisor nordea bank dk group":
                loginPage.loginToNetReveal(Config.getUserDataAmlSupervisorNordeaBankDkGroupUsername());
                break;
            case "aml supervisor nordea bank fciia group":
                loginPage.loginToNetReveal(Config.getUserDataAmlSupervisorNordeaBankFciiaGroupUsername());
                break;
            case "aml supervisor nordea bank fi group":
                loginPage.loginToNetReveal(Config.getUserDataAmlSupervisorNordeaBankFiGroupUsername());
                break;
            case "aml supervisor nordea bank gb group":
                loginPage.loginToNetReveal(Config.getUserDataAmlSupervisorNordeaBankGbGroupUsername());
                break;
            case "aml supervisor nordea bank lu group":
                loginPage.loginToNetReveal(Config.getUserDataAmlSupervisorNordeaBankLuGroupUsername());
                break;
            case "aml supervisor nordea bank no group":
                loginPage.loginToNetReveal(Config.getUserDataAmlSupervisorNordeaBankNoGroupUsername());
                break;
            case "aml supervisor nordea bank pl group":
                loginPage.loginToNetReveal(Config.getUserDataAmlSupervisorNordeaBankPlGroupUsername());
                break;
            case "aml supervisor nordea bank se group":
                loginPage.loginToNetReveal(Config.getUserDataAmlSupervisorNordeaBankSeGroupUsername());
                break;
            case "aml supervisor nordea bank sg group":
                loginPage.loginToNetReveal(Config.getUserDataAmlSupervisorNordeaBankSgGroupUsername());
                break;
            case "aml read-only nordea bank group":
                loginPage.loginToNetReveal(Config.getUserDataAmlReadOnlyNordeaBankGroupUsername());
                break;
            case "aml employee group":
                loginPage.loginToNetReveal(Config.getUserDataAmlEmployeeGroupUsername());
                break;
            case "mlro group":
                loginPage.loginToNetReveal(Config.getUserDataMlroGroupUsername());
                break;
            case "system administration role":
                loginPage.loginToNetReveal(Config.getUserDataSystemAdministrationRoleUsername());
                break;
            case "user administration role":
                loginPage.loginToNetReveal(Config.getUserDataUserAdministrationRoleUsername());
                break;
            case "enterprise investigation administrator role":
                loginPage.loginToNetReveal(Config.getUserDataEnterpriseInvestigationAdministratorRoleUsername());
                break;
            case "nordea local administrator role":
                loginPage.loginToNetReveal(Config.getUserDataAmlNordeaLocalAdministratorUsername());
                break;
            case "command and control report builder role":
                loginPage.loginToNetReveal(Config.getUserDataCommandAndControlReportBuilderRoleUsername());
                break;
            case "command and control administrator role":
                loginPage.loginToNetReveal(Config.getUserDataCommandAndControlAdministratorRoleUsername());
                break;
            case "scenario manager lists - denmark role":
                loginPage.loginToNetReveal(Config.getUserDataScenarioManagerListsDenmarkRoleUsername());
                break;
            case "aml scenario manager role":
                loginPage.loginToNetReveal(Config.getUserDataAmlScenarioManagerRoleUsername());
                break;
            case "l1 investigator role":
                loginPage.loginToNetReveal(Config.getUserDataL1InvestigatorRoleUsername());
                break;
            case "l1 tss investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataL1TssInvestigatorDkGroupUsername());
                break;
            case "l1 trainee role":
                loginPage.loginToNetReveal(Config.getUserDataL1TraineeRoleUsername());
                break;
            case "l1 tss trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL1TssTraineeDkGroupUsername());
                break;
            case "l1 supervisor role":
                loginPage.loginToNetReveal(Config.getUserDataL1SupervisorRoleUsername());
                break;
            case "l1 tss supervisor dk group":
                loginPage.loginToNetReveal(Config.getUserDataL1TssSupervisorDkGroupUsername());
                break;
            case "l2 investigator role":
                loginPage.loginToNetReveal(Config.getUserDataL2InvestigatorRoleUsername());
                break;
            case "l2 tss investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataL2TssInvestigatorDkGroupUsername());
                break;
            case "l2 trainee role":
                loginPage.loginToNetReveal(Config.getUserDataL2TraineeRoleUsername());
                break;
            case "l2 tss trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL2TssTraineeDkGroupUsername());
                break;
            case "l2 supervisor role":
                loginPage.loginToNetReveal(Config.getUserDataL2SupervisorRoleUsername());
                break;
            case "l2 tss supervisor dk group":
                loginPage.loginToNetReveal(Config.getUserDataL2TssSupervisorDkGroupUsername());
                break;
            case "l3 sanction investigator role":
                loginPage.loginToNetReveal(Config.getUserDataL3SanctionInvestigatorRoleUsername());
                break;
            case "l3 tss sanction investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSanctionInvestigatorDkGroupUsername());
                break;
            case "l3 fraud investigator role":
                loginPage.loginToNetReveal(Config.getUserDataL3FraudInvestigatorRoleUsername());
                break;
            case "l3 tss fraud investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssFraudInvestigatorDkGroupUsername());
                break;
            case "l3 sanction trainee role":
                loginPage.loginToNetReveal(Config.getUserDataL3SanctionTraineeRoleUsername());
                break;
            case "l3 tss sanction trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSanctionTraineeDkGroupUsername());
                break;
            case "l3 fraud trainee role":
                loginPage.loginToNetReveal(Config.getUserDataL3FraudTraineeRoleUsername());
                break;
            case "l3 tss fraud trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssFraudTraineeDkGroupUsername());
                break;
            case "l3 supervisor role":
                loginPage.loginToNetReveal(Config.getUserDataL3SupervisorRoleUsername());
                break;
            case "l3 tss supervisor dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSupervisorDkGroupUsername());
                break;
            case "wlm manual screening role":
                loginPage.loginToNetReveal(Config.getUserWlmManualScreeningRoleUsername());
                break;
            case "watchlist administrator role":
                loginPage.loginToNetReveal(Config.getUserDataWatchlistAdministratorRoleUsername());
                break;
            case "match exclusion administrator role":
                loginPage.loginToNetReveal(Config.getUserDataMatchExclusionAdministratorRoleUsername());
                break;
            case "wlm screening administrator role":
                loginPage.loginToNetReveal(Config.getUserDataWlmScreeningAdministratorRoleUsername());
                break;
            case "wlm alert investigation administrator role":
                loginPage.loginToNetReveal(Config.getUserWlmAlertInvestigationAdministratorRoleUsername());
                break;
            case "l3 tss international units investigator cn group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssInternationalUnitsInvestigatorCnGroupUsername());
                break;
            case "cpl administrator role":
                loginPage.loginToNetReveal(Config.getUserDataCplAdministratorRoleUsername());
                break;
            case "aml supervisor nordea bank group":
                loginPage.loginToNetReveal(Config.getUserDataMlroNordeaBankGroupUsername());
                break;
            case "facp applications support group":
                loginPage.loginToNetReveal(Config.getUserDataFacpApplicationSupportGroupUsername());
                break;
            case "wlm user administration role":
                loginPage.loginToNetReveal(Config.getUserDataWlmUserAdministrationRoleUsername());
                break;
            case "cpl requestor role":
                loginPage.loginToNetReveal(Config.getUserDataCplRequestorRoleUsername());
                break;
            //GB
            case "l1 tss investigator gb group":
                loginPage.loginToNetReveal(Config.getUserDataL1TssInvestigatorGbGroupUsername());
                break;
            case "l2 tss investigator gb group":
                loginPage.loginToNetReveal(Config.getUserDataL2TssInvestigatorGbGroupUsername());
                break;
            case "l1 tss trainee gb group":
                loginPage.loginToNetReveal(Config.getUserDataL1TssTraineeGbGroupUsername());
                break;
            case "l2 tss trainee gb group":
                loginPage.loginToNetReveal(Config.getUserDataL2TssTraineeGbGroupUsername());
                break;
            case "l3 tss sanction investigator gb group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSanctionInvestigatorGbGroupUsername());
                break;
            case "l3 tss fraud investigator gb group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssFraudInvestigatorGbGroupUsername());
                break;
            case "l3 tss sanction trainee gb group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSanctionTraineeGbGroupUsername());
                break;
            case "l3 tss fraud trainee gb group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssFraudTraineeGbGroupUsername());
                break;
            //NO
            case "l1 tss investigator no group":
                loginPage.loginToNetReveal(Config.getUserDataL1TssInvestigatorNoGroupUsername());
                break;
            case "l2 tss investigator no group":
                loginPage.loginToNetReveal(Config.getUserDataL2TssInvestigatorNoGroupUsername());
                break;
            case "l1 tss trainee no group":
                loginPage.loginToNetReveal(Config.getUserDataL1TssTraineeNoGroupUsername());
                break;
            case "l2 tss trainee no group":
                loginPage.loginToNetReveal(Config.getUserDataL2TssTraineeNoGroupUsername());
                break;
            case "l3 tss fraud investigator no group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssFraudInvestigatorNoGroupUsername());
                break;
            case "l3 tss sanction investigator no group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSanctionInvestigatorNoGroupUsername());
                break;
            case "l3 tss fraud trainee no group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssFraudTraineeNoGroupUsername());
                break;
            case "l3 tss sanction trainee no group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSanctionTraineeNoGroupUsername());
                break;
            default:
                loginPage.loginToNetReveal(userName.toLowerCase());
                break;
        }
    }
}