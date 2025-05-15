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
                        Config.getUserDataAdminPassword(), 5);
                break;
                // WLM RT (archaic)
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
                // GENERAL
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
            case "group cro":
                loginPage.loginToNetReveal(Config.getUserDataAmlGroupCroRoleUsername());
                break;
            case "group cro role":
                loginPage.loginToNetReveal(Config.getUserDataGroupCroRoleUsername());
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
            case "l3 tss international units investigator cn group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssInternationalUnitsInvestigatorCnGroupUsername());
                break;
            case "l3 tss international units investigator gb group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssInternationalUnitsInvestigatorGbGroupUsername());
                break;
                // AML
            case "aml investigator":
                loginPage.loginToNetReveal(Config.getUserDataAmlInvestigatorUsername());
                break;
            case "aml scenario manager role":
                loginPage.loginToNetReveal(Config.getUserDataAmlScenarioManagerRoleUsername());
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
            case "aml supervisors group":
                loginPage.loginToNetReveal(Config.getUserDataAmlSupervisorsGroupUsername());
                break;
                // FACP
            case "facp admin and support group":
                loginPage.loginToNetReveal(Config.getUserDataFacpAdminAndSupportGroupUsername());
                break;
            case "facp applications support group":
                loginPage.loginToNetReveal(Config.getUserDataFacpApplicationSupportGroupUsername());
                break;
                // Nordea Bank
            case "aml investigator nordea bank group":
                loginPage.loginToNetReveal(Config.getUserDataAmlInvestigatorNordeaBankGroupUsername());
                break;
            case "aml read-only nordea bank group":
                loginPage.loginToNetReveal(Config.getUserDataAmlReadOnlyNordeaBankGroupUsername());
                break;
            case "aml supervisor nordea bank group":
                loginPage.loginToNetReveal(Config.getUserDataMlroNordeaBankGroupUsername());
                break;
                // NB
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
                // MLRO
            case "mlro group":
                loginPage.loginToNetReveal(Config.getUserDataMlroGroupUsername());
                break;
            case "mlro":
                loginPage.loginToNetReveal(Config.getUserDataMlroUsername());
                break;
                // SEPA TSS
            case "l1 investigator role":
                loginPage.loginToNetReveal(Config.getUserDataL1InvestigatorRoleUsername());
                break;
            case "l1 supervisor role":
                loginPage.loginToNetReveal(Config.getUserDataL1SupervisorRoleUsername());
                break;
            case "l1 trainee role":
                loginPage.loginToNetReveal(Config.getUserDataL1TraineeRoleUsername());
                break;
            case "l2 investigator role":
                loginPage.loginToNetReveal(Config.getUserDataL2InvestigatorRoleUsername());
                break;
            case "l2 supervisor role":
                loginPage.loginToNetReveal(Config.getUserDataL2SupervisorRoleUsername());
                break;
            case "l2 trainee role":
                loginPage.loginToNetReveal(Config.getUserDataL2TraineeRoleUsername());
                break;
            case "l3 sanction investigator role":
                loginPage.loginToNetReveal(Config.getUserDataL3SanctionInvestigatorRoleUsername());
                break;
            case "l3 fraud investigator role":
                loginPage.loginToNetReveal(Config.getUserDataL3FraudInvestigatorRoleUsername());
                break;
            case "l3 supervisor role":
                loginPage.loginToNetReveal(Config.getUserDataL3SupervisorRoleUsername());
                break;
            case "l3 sanction trainee role":
                loginPage.loginToNetReveal(Config.getUserDataL3SanctionTraineeRoleUsername());
                break;
            case "l3 fraud trainee role":
                loginPage.loginToNetReveal(Config.getUserDataL3FraudTraineeRoleUsername());
                break;
            case "l3 trade finance supervisor":
                loginPage.loginToNetReveal(Config.getUserDataL3TradeFinanceSupervisorUsername());
                break;
            case "l3 nim trainee":
                loginPage.loginToNetReveal(Config.getUserDataL3NimTraineeUsername());
                break;
            case "l3 trade finance trainee":
                loginPage.loginToNetReveal(Config.getUserDataL3TradeFinanceTraineeUsername());
                break;
            case "l3 nim investigator":
                loginPage.loginToNetReveal(Config.getUserDataL3NimInvestigatorUsername());
                break;
            case "l3 trade finance investigator":
                loginPage.loginToNetReveal(Config.getUerDataL3TradeFinanceInvestigatorUsername());
                break;

                // DK
            case "l1 tss investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataL1TssInvestigatorDkGroupUsername());
                break;
            case "l1 tss trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL1TssTraineeDkGroupUsername());
                break;
            case "l1 tss supervisor dk group":
                loginPage.loginToNetReveal(Config.getUserDataL1TssSupervisorDkGroupUsername());
                break;
            case "l2 tss investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataL2TssInvestigatorDkGroupUsername());
                break;
            case "l2 tss trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL2TssTraineeDkGroupUsername());
                break;
            case "l2 tss supervisor dk group":
                loginPage.loginToNetReveal(Config.getUserDataL2TssSupervisorDkGroupUsername());
                break;
            case "l3 tss sanction investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSanctionInvestigatorDkGroupUsername());
                break;
            case "l3 tss fraud investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssFraudInvestigatorDkGroupUsername());
                break;
            case "l3 tss sanction trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSanctionTraineeDkGroupUsername());
                break;
            case "l3 tss fraud trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssFraudTraineeDkGroupUsername());
                break;
            case "l3 tss supervisor dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSupervisorDkGroupUsername());
                break;
            case "l3 tss trade finance supervisor dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssTradeFinanceSupervisorDkGroupUsername());
                break;
            case "l3 tss nim trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssNimTraineeDkGroupUsername());
                break;
            case "l3 tss trade finance trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssTradeFinanceTraineeDkGroupUsername());
                break;
            case "l3 tss nim trainee dk grop":
                loginPage.loginToNetReveal(Config.getUserDataL3TssNimTraineeDkGroupUsername());
                break;
            case "l3 tss nim investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssNimInvestigatorDkGroupUsername());
                break;
            case "l3 tss trade finance investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssTradeFinanceInvestigatorDkGroupUsername());
                break;

                // SE
            case "l3 tss sanction investigator se group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSanctionInvestigatorSeGroupUsername());
                break;
            case "l3 tss fraud investigator se group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssFraudInvestigatorSeGroupUsername());
                break;
            case "l3 tss fraud trainee se group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssFraudTraineeSeGroupUsername());
                break;
            case "l1 tss investigator se group":
                loginPage.loginToNetReveal(Config.getUserDataTssL1InvestigatorSeGroupUsername());
                break;
            case "l2 tss investigator se group":
                loginPage.loginToNetReveal(Config.getUserDataTssL2InvestigatorSeGroupUsername());
                break;
            case "l1 tss trainee se group":
                loginPage.loginToNetReveal(Config.getUserDataTssL1TraineeSeGroupUsername());
                break;
            case "l2 tss trainee se group":
                loginPage.loginToNetReveal(Config.getUserDataTssL2TraineeSeGroupUsername());
                break;
            case "l3 tss trainee se role":
                loginPage.loginToNetReveal(Config.getUserDataL3TraineeNordeaBankSwedenRoleUsername());
                break;
            case "l3 tss trade finance supervisor se group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssTradeFinanceSupervisorSeGroupUsername());
                break;
            case "l3 tss trade finance trainee se group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssTradeFinanceTraineeSeGroupUsername());
                break;
            case "l3 tss trade finance investigator se group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssTradeFinanceInvestigatorSeGroupUsername());
                break;
                // NO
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
            case "l3 tss supervisor no group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSupervisorNoGroupUsername());
                break;
            case "l3 tss trade finance supervisor no group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssTradeFinanceSupervisorNoGroupUsername());
                break;
            case "l3 tss trade finance trainee no group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssTradeFinanceTraineeNoGroupUsername());
                break;
            case "l3 tss trade finance investigator no group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssTradeFinanceInvestigatorNoGroupUsername());
                break;
                // GB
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
            case "wlm reporting gb group":
                loginPage.loginToNetReveal(Config.getUserDataWlmReportingGbUsername());
                break;
            case "l3 investigator nordea bank london":
                loginPage.loginToNetReveal(Config.getUserDataL3InvestigatorNordeaBankLondonRoleUsername());
                break;
            case "l3 trainee nordea bank london":
                loginPage.loginToNetReveal(Config.getUserDataL3TraineeNordeaBankLondonRoleUsername());
                break;
            case "l3 tss trade finance supervisor gb group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssTradeFinanceSupervisorGbGroupUsername());
                break;
            case "l3 tss trade finance trainee gb group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssTradeFinanceTraineeGbGroupUsername());
                break;
            case "l3 tss trade finance investigator gb group":
                loginPage.loginToNetReveal(Config.geUserDataL3TssTradeFinanceInvestigatorGbGroupUsername());
                break;
                // FI
            case "l3 tss fraud investigator fi group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssFraudInvestigatorFiGroupUsername());
                break;
            case "l3 tss sanction investigator fi group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSanctionInvestigatorFiGroupUsername());
                break;
            case "l3 tss trainee fi role":
                loginPage.loginToNetReveal(Config.getUserDataL3TraineeNordeaBankFinlandRoleUsername());
                break;
            case "l3 tss trade finance supervisor fi group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssTradeFinanceSupervisorFiGroupUsername());
                break;
            case "l3 tss trade finance trainee fi group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssTradeFinanceTraineeFiGroupUsername());
                break;
            case "l3 tss trade finance investigator fi group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssTradeFinanceInvestigatorFiGroupUsername());
                break;
                // WLM Reporting
            case "wlm reporting administration nordea group":
                loginPage.loginToNetReveal(Config.getUserDataWlmReportingAdministrationNordeaGroupUsername(), 3);
                break;
            case "wlm reporting administration nordic group":
                loginPage.loginToNetReveal(Config.getUserDataWlmReportingAdministrationNordicGroupUsername(), 3);
                break;
                // WLM Administration Roles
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
            case "wlm user administrator group":
                loginPage.loginToNetReveal(Config.getUserDataWlmUserAdministratorGroupUsername());
                break;
                // WLM without a specific org unit
            case "l1 tss investigator group":
                loginPage.loginToNetReveal(Config.getUserDataL1TssInvestigatorGroupUsername());
                break;
            case "l1 tss supervisor group":
                loginPage.loginToNetReveal(Config.getUserDataL1TssSupervisorGroupUsername());
                break;
            case "l1 tss trainee group":
                loginPage.loginToNetReveal(Config.getUserDataL1TssTraineeGroupUsername());
                break;
            case "l2 tss investigator group":
                loginPage.loginToNetReveal(Config.getUserDataL2TssInvestigatorGroupUsername());
                break;
            case "l2 tss supervisor group":
                loginPage.loginToNetReveal(Config.getUserDataL2TssSupervisorGroupUsername());
                break;
            case "l2 tss trainee group":
                loginPage.loginToNetReveal(Config.getUserDataL2TssTraineeGroupUsername());
                break;
            case "l3 tss fraud investigator group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssFraudInvestigatorGroupUsername());
                break;
            case "l3 tss sanction investigator group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSanctionInvestigatorGroupUsername());
                break;
            case "l3 tss sanction trainee group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSanctionTraineeGroupUsername());
                break;
            case "l3 tss fraud trainee group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssFraudTraineeGroupUsername());
                break;
            case "l3 tss supervisor group":
                loginPage.loginToNetReveal(Config.getUserDataL3TssSupervisorGroupUsername());
                break;
                // CPL
            case "cpl requestor role":
                loginPage.loginToNetReveal(Config.getUserDataCplRequestorRoleUsername());
                break;
            case "cpl administrator role":
                loginPage.loginToNetReveal(Config.getUserDataCplAdministratorRoleUsername());
                break;
            case "l3 sanction investigator + cpl requestor":
                loginPage.loginToNetReveal(Config.getUserDataL3SanctionInvestigatorAndCplRequestorRoleUsername());
                break;
                // Lost email
            case "lost email manager role":
                loginPage.loginToNetReveal(Config.getUserDataLostEmailManagerRoleUsername());
                break;
                // User is missing in DB / OTHER
            case "tss sepa all level investigator":
                loginPage.loginToNetReveal(Config.getUserDataTssSepaAllLevelInvestigatorUsername());
                break;
                // User is missing in DB / OTHER
            case "l3 securities investigator":
                loginPage.loginToNetReveal(Config.getUserDataL3SecuritiesInvesigatorUsername());
                break;
                //   CSS user roles
            case "l1 css investigator":
                loginPage.loginToNetReveal(Config.getUserDataL1CssInvesigatorUsername());
                break;
            case "l1 css supervisor":
                loginPage.loginToNetReveal(Config.getUserDataL1CssSupervisorUsername());
                break;
            case "l1 css trainee":
                loginPage.loginToNetReveal(Config.getUserDataL1CssTraineeUsername());
                break;
            case "l2 css investigator":
                loginPage.loginToNetReveal(Config.getUserDataL2CssInvestigatorUsername());
                break;
            case "l2 css supervisor":
                loginPage.loginToNetReveal(Config.getUserDataL2CssSupervisorUsername());
                break;
            case "l2 css trainee":
                loginPage.loginToNetReveal(Config.getUserDataL2CssTraineeUsername());
                break;
            case "l3 css sanction investigator":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionInvestigatorUsername());
                break;
            case "l3 css supervisor":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSupervisorUsername());
                break;
            case "l3 css sanction trainee":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionTraineeUsername());
                break;
            case "l3 css kyc investigator":
                loginPage.loginToNetReveal(Config.getUserDataL3CssKycInvestigatorUsername());
                break;
            case "l3 css kyc trainee":
                loginPage.loginToNetReveal(Config.getUserDataL3CssKycTraineeUsername());
                break;
                //  International and CN CSS roles:
            case "css international units investigator":
                loginPage.loginToNetReveal(Config.getUserDataCssInernationalUnitsInvestigatorUsername());
                break;
            case "css international units investigator cn":
                loginPage.loginToNetReveal(Config.getUserDataCssInternationalUnitsInvestigatorCnUsername());
                break;
            case "css international units investigator emp cn":
                loginPage.loginToNetReveal(Config.getUserDataCssInernationalUnitsInvestigatorEmpCnUsername());
                break;
                //   CSS roles for DK group
            case "l1 css investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssInvestigatorDkGroupUsername());
                break;
            case "l1 css supervisor dk group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssSupervisorDkGroupUsername());
                break;
            case "l1 css trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssTraineeDkGroupUsername());
                break;
            case "l1 css investigator emp dk group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssInvestigatorEmpDkGroupUsername());
                break;
            case "l2 css investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssInvestigatorDkGroupUsername());
                break;
            case "l2 css supervisor dk group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssSupervisorDkGroupUsername());
                break;
            case "l2 css trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssTraineeDkGroupUsername());
                break;
            case "l2 css investigator emp dk group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssInvestigatorEmpDkGroupUsername());
                break;
            case "l3 css sanction investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionsInvestigatorDkGroupUsername());
                break;
            case "l3 css supervisor dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSupervisorDkGroupUsername());
                break;
            case "l3 css sanction trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionTraineeDkGroupUserName());
                break;
            case "l3 css sanction investigator emp dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionInvestigatorEmpDkGroupUsername());
                break;
            case "l3 css kyc investigator dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssKycInvestigatorDkGroupUsername());
                break;
            case "l3 css kyc sanction trainee dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssKycSanctionTraineeDkGroupUsername());
                break;
            case "l3 css kyc investigator emp dk group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssKycInvestigatorEmpDkGroupUsername());
                break;
                //   CSS roles for SE group
            case "l1 css investigator se group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssInvestigatorSeGroupUsername());
                break;
            case "l1 css supervisor se group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssSupervisorSeGroupUsername());
                break;
            case "l1 css trainee se group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssTraineeSeGroupUsername());
                break;
            case "l1 css investigator emp se group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssInvestigatorEmpSeGroupUsername());
                break;
            case "l2 css investigator se group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssInvestigatorSeGroupUsername());
                break;
            case "l2 css supervisor se group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssSupervisorSeGroupUsername());
                break;
            case "l2 css trainee se group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssTraineeSeGroupUsername());
                break;
            case "l2 css investigator emp se group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssInvestigatorEmpSeGroupUsername());
                break;
            case "l3 css sanction investigator se group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionsInvestigatorSeGroupUsername());
                break;
            case "l3 css supervisor se group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSupervisorSeGroupUsername());
                break;
            case "l3 css sanction trainee se group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionTraineeSeGroupUserName());
                break;
            case "l3 css sanction investigator emp se group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionInvestigatorEmpSeGroupUsername());
                break;
            case "l3 css kyc investigator se group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssKycInvestigatorSeGroupUsername());
                break;
            case "l3 css kyc sanction trainee se group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssKycSanctionTraineeSeGroupUsername());
                break;
            case "l3 css kyc investigator emp se group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssKycInvestigatorEmpSeGroupUsername());
                break;
            case "l1 css investigator gd group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssInvestigatorGbGroupUsername());
                break;
            case "l1 css supervisor gb group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssSupervisorGbGroupUsername());
                break;
            case "l1 css trainee gb group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssTraineeGbGroupUsername());
                break;
            case "l1 css investigator emp gb group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssInvestigatorEmpGbGroupUsername());
                break;
            case "l2 css investigator gb group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssInvestigatorGbGroupUsername());
                break;
            case "l2 css supervisor gb group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssSupervisorGbGroupUsername());
                break;
            case "l2 css trainee gb group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssTraineeGbGroupUsername());
                break;
            case "l2 css investigator emp gb group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssInvestigatorEmpGbGroupUsername());
                break;
            case "l3 cs sanction investigator gb group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionsInvestigatorGbGroupUsername());
                break;
            case "l3 css supervisor gb group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSupervisorGbGroupUsername());
                break;
            case "l3 css sanction trainee gb group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionTraineeGbGroupUserName());
                break;
            case "l3 css sanction investigator emp gb group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionInvestigatorEmpGbGroupUsername());
                break;
            case "l3 css kyc investigator gb group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssKycInvestigatorGbGroupUsername());
                break;
            case "l3 css kyc sanction trainee gb group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssKycSanctionsTraineeGbGroupUsername());
                break;
            case "l3 css kyc investigator emp gb group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssKycInvestigatorEmpGbGroupUsername());
                break;
            case "l1 css investigator fi group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssInvestigatorFiGroupUsername());
                break;
            case "l1 css supervisor fi group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssSupervisorFiGroupUsername());
                break;
            case "l1 css trainee fi group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssTraineeFiGroupUsername());
                break;
            case "l1 css investigator emp fi group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssInvestigatorEmpFiGroupUsername());
                break;
            case "l2 css investigator fi group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssInvestigatorFiGroupUsername());
                break;
            case "l2 css supervisor fi group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssSupervisorFiGroupUsername());
                break;
            case "l2 css trainee fi group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssTraineeFiGroupUsername());
                break;
            case "l2 css investigator emp fi group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssInvestigatorEmpFiGroupUsername());
                break;
            case "l3 css sanction investigator fi group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionsInvestigatorFiGroupUsername());
                break;
            case "l3 css supervisor fi group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSupervisorFiGroupUsername());
                break;
            case "l3 css sanction trainee fi group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionTraineeFiGroupUserName());
                break;
            case "l3 css sanction investigator emp fi group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionInvestigatorEmpFiGroupUsername());
                break;
            case "l3 css kyc investigator fi group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssKycInvestigatorFiGroupUsername());
                break;
            case "l3 css kyc sanction trainee fi group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssKycSanctionsTraineeFiGroupUsername());
                break;
            case "l3 css kyc investigator emp fi group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssKycInvestigatorEmpFiGroupUsername());
                break;
            case "l1 css investigator no group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssInvestigatorNoGroupUsername());
                break;
            case "l1 css supervisor no group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssSupervisorNoGroupUsername());
                break;
            case "l1 css trainee no group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssTraineeNoGroupUsername());
                break;
            case "l1 css investigator emp no group":
                loginPage.loginToNetReveal(Config.getUserDataL1CssInvestigatorEmpNoGroupUsername());
                break;
            case "l2 css investigator no group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssInvestigatorNoGroupUsername());
                break;
            case "l2 css supervisor no group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssSupervisorNoGroupUsername());
                break;
            case "l2 css trainee no group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssTraineeNoGroupUsername());
                break;
            case "l2 css investigator emp no group":
                loginPage.loginToNetReveal(Config.getUserDataL2CssInvestigatorEmpNoGroupUsername());
                break;
            case "l3 css sanction investigator no group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionInvestigatorNoGroupUsername());
                break;
            case "l3 css sanction supervisor no group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionSupervisorNoGroupUsername());
                break;
            case "l3 css sanction trainee no group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionTraineeNoGroupUserName());
                break;
            case "l3 css sanction investigator emp no group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssSanctionInvestigatorEmpNoGroupUsername());
                break;
            case "l3 css kyc investigator no group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssKycInvestigatorNoGroupUsername());
                break;
            case "l3 css kyc sanction trainee no group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssKycSanctionsTraineeNoGroupUsername());
                break;
            case "l3 css kyc investigator emp no group":
                loginPage.loginToNetReveal(Config.getUserDataL3CssKycInvestigatorEmpNoGroupUsername());
                break;
            case "css lost email manager":
                loginPage.loginToNetReveal(Config.getUserDataLostEmailManagerUsername());
                break;
            case "css lost email manager fi group":
                loginPage.loginToNetReveal(Config.getUserDataLostEmailManagerFiGroupUsername());
                break;
            default:
                loginPage.loginToNetReveal(userName.toLowerCase());
                break;
        }
    }
}