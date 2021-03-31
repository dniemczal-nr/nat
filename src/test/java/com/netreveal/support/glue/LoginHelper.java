package com.netreveal.support.glue;

import com.netreveal.pages.LoginPage;
import com.util.Config;

public class LoginHelper {

    public void iLogIntoNetRevealAsISP(String userType, LoginPage loginPage) {
        switch (userType.toLowerCase()) {
            case "admin":
                loginPage.loginToNetRevealISP(Config.getUserDataAdminUsername(),2);
                break;
            case "isp aml analyst":
                loginPage.loginToNetRevealISP(Config.getUserDataAmlAnalystUsername(),2);
                break;
            case "isp aml officer":
                loginPage.loginToNetRevealISP(Config.getUserDataAmlOfficerUsername(),2);
                break;
            case "isp governance audit":
                loginPage.loginToNetRevealISP(Config.getUserDataAmlGovernanceUsername(),2);
                break;
            case "isp governance2":
                loginPage.loginToNetRevealISP(Config.getUserDataAmlGovernance2Username(),2);
                break;
            case "isp reviewer":
                loginPage.loginToNetRevealISP(Config.getUserDataReviewerUsername(),2);
                break;
            case "isp relationship manager":
                loginPage.loginToNetRevealISP(Config.getUserDataRelationshipManagerUsername(),2);
                break;
            case "assistant relationship manager":
                loginPage.loginToNetRevealISP(Config.getUserDataAssistantRelationshipManagerUsername(),2);
                break;
            case "isp general manager":
                loginPage.loginToNetRevealISP(Config.getUserDataGeneralManagerUsername(),2);
                break;
            case "isp delegate":
                loginPage.loginToNetRevealISP(Config.getUserDataGroupDelegateUsername(),2);
                break;
            case "isp quality assurance local":
                loginPage.loginToNetRevealISP(Config.getUserDataQualityAssuranceLocalUsername(),2);
                break;
            case "isp quality assurance":
                loginPage.loginToNetRevealISP(Config.getUserDataQualityAssuranceUsername(),2);
                break;
            case "it administrator monitoring":
                loginPage.loginToNetRevealISP(Config.getUserDataItAdministratorMonitoringUsername(),2);
                break;
            case "it administrator dispositive":
                loginPage.loginToNetRevealISP(Config.getUserDataItAdministratorDispositiveUsername(),2);
                break;
            case "isp l1 analyst":
                loginPage.loginToNetRevealISP(Config.getUserDataL1AnalystUsername(),2);
                break;
            case "l1 analyst - external cc":
                loginPage.loginToNetRevealISP(Config.getUserDataL1AnalystExternalCcUsername(),2);
                break;
            case "isp l1 supervisor":
                loginPage.loginToNetRevealISP(Config.getUserDataL1SupervisorUsername(),2);
                break;
            case "l1 supervisor - external cc":
                loginPage.loginToNetRevealISP(Config.getUserDataL1SupervisorExternalCcUsername(),2);
                break;
            case "isp l2 supervisor":
                loginPage.loginToNetRevealISP(Config.getUserDataL2SupervisorUsername(),2);
                break;
            case "isp l2 analyst":
                loginPage.loginToNetRevealISP(Config.getUserDataL2AnalystUsername(),2);
                break;
            case "isp competence center manager":
                loginPage.loginToNetRevealISP(Config.getUserDataCompetenceCenterManagerUsername(),2);
                break;
            case "isp aml officer head office":
                loginPage.loginToNetRevealISP(Config.getUserDataAmlOfficerHeadOfficeUsername(),2);
                break;
            case "isp qa team":
                loginPage.loginToNetRevealISP(Config.getUserDataQaTeamUsername(),2);
                break;
            case "isp first level controls":
                loginPage.loginToNetRevealISP(Config.getUserDataFirstLevelControlsUsername(),2);
                break;
            case "compliance audit":
                loginPage.loginToNetRevealISP(Config.getUserDataComplianceAuditUsername(),2);
                break;
            case "isp sars head office function":
                loginPage.loginToNetRevealISP(Config.getUserDataSarsHeadOfficeFunctionUsername(),2);
                break;
            case "kyc fi l1 analyst":
                loginPage.loginToNetRevealISP(Config.getUserDataKycFiL1AnalystUsername(),2);
                break;
            case "kyc fi competence center manager":
                loginPage.loginToNetRevealISP(Config.getUserDataKycFiCompetenceCenterManagerUsername(),2);
                break;
            case "organizzazione":
                loginPage.loginToNetRevealISP(Config.getUserDataOrganizzazioneUsername(),2);
                break;
            case "kyc fi qa team":
                loginPage.loginToNetRevealISP(Config.getUserDataKycFiQaTeamUsername(),2);
                break;
            case "isp dco":
                loginPage.loginToNetRevealISP(Config.getUserDataKycFiQaTeamUsername(),2);
                break;
            default:
                System.out.println("Enter the correct user type: [admin, AmlInquiry, [...]] " + userType);
                break;
        }
    }

    public void iLogIntoNetRevealAs(String userType, LoginPage loginPage) {
        switch (userType.toLowerCase()) {
            case "admin":
                loginPage.loginToNetReveal(Config.getUserDataAdminUsername(),
                        Config.getUserDataAdminPassword(),2);
                break;
            case "isp aml analyst":
                loginPage.loginToNetReveal(Config.getUserDataAmlAnalystUsername(),
                        Config.getUserDataAmlAnalystPassword(),2);
                break;
            case "isp aml officer":
                loginPage.loginToNetReveal(Config.getUserDataAmlOfficerUsername(),
                        Config.getUserDataAmlOfficerPassword(),2);
                break;
            case "isp governance audit":
                loginPage.loginToNetReveal(Config.getUserDataAmlGovernanceUsername(),
                        Config.getUserDataAmlGovernancePassword(),2);
                break;
            case "isp reviewer":
                loginPage.loginToNetReveal(Config.getUserDataReviewerUsername(),
                        Config.getUserDataReviewerPassword(),2);
                break;
            case "isp relationship manager":
                loginPage.loginToNetReveal(Config.getUserDataRelationshipManagerUsername(),
                        Config.getUserDataRelationshipManagerPassword(),2);
                break;
            case "assistant relationship manager":
                loginPage.loginToNetReveal(Config.getUserDataAssistantRelationshipManagerUsername(),
                        Config.getUserDataAssistantRelationshipManagerPassword(),2);
                break;
            case "isp general manager":
                loginPage.loginToNetReveal(Config.getUserDataGeneralManagerUsername(),
                        Config.getUserDataGeneralManagerPassword(),2);
                break;
            case "isp governance2":
                loginPage.loginToNetReveal(Config.getUserDataAmlGovernance2Username(),
                        Config.getUserDataAmlGovernance2Password(),2);
                break;
            case "isp delegate":
                loginPage.loginToNetReveal(Config.getUserDataGroupDelegateUsername(),
                        Config.getUserDataGroupDelegatePassword(),2);
                break;
            case "isp quality assurance local":
                loginPage.loginToNetReveal(Config.getUserDataQualityAssuranceLocalUsername(),
                        Config.getUserDataQualityAssuranceLocalPassword(),2);
                break;
            case "isp quality assurance":
                loginPage.loginToNetReveal(Config.getUserDataQualityAssuranceUsername(),
                        Config.getUserDataQualityAssurancePassword(),2);
                break;
            case "it administrator monitoring":
                loginPage.loginToNetReveal(Config.getUserDataItAdministratorMonitoringUsername(),
                        Config.getUserDataItAdministratorMonitoringPassword(),2);
                break;
            case "it administrator dispositive":
                loginPage.loginToNetReveal(Config.getUserDataItAdministratorDispositiveUsername(),
                        Config.getUserDataItAdministratorDispositivePassword(),2);
                break;
            case "isp l1 analyst":
                loginPage.loginToNetReveal(Config.getUserDataL1AnalystUsername(),
                        Config.getUserDataL1AnalystPassword(),2);
                break;
            case "l1 analyst - external cc":
                loginPage.loginToNetReveal(Config.getUserDataL1AnalystExternalCcUsername(),
                        Config.getUserDataL1AnalystExternalCcPassword(),2);
                break;
            case "isp l1 supervisor":
                loginPage.loginToNetReveal(Config.getUserDataL1SupervisorUsername(),
                        Config.getUserDataL1SupervisorPassword(),2);
                break;
            case "l1 supervisor - external cc":
                loginPage.loginToNetReveal(Config.getUserDataL1SupervisorExternalCcUsername(),
                        Config.getUserDataL1SupervisorExternalCcPassword(),2);
                break;
            case "isp l2 supervisor":
                loginPage.loginToNetReveal(Config.getUserDataL2SupervisorUsername(),
                        Config.getUserDataL2SupervisorPassword(),2);
                break;
            case "isp l2 analyst":
                loginPage.loginToNetReveal(Config.getUserDataL2AnalystUsername(),
                        Config.getUserDataL2AnalystPassword(),2);
                break;
            case "isp competence center manager":
                loginPage.loginToNetReveal(Config.getUserDataCompetenceCenterManagerUsername(),
                        Config.getUserDataCompetenceCenterManagerPassword(),2);
                break;
            case "isp aml officer head office":
                loginPage.loginToNetReveal(Config.getUserDataAmlOfficerHeadOfficeUsername(),
                        Config.getUserDataAmlOfficerHeadOfficePassword(),2);
                break;
            case "isp qa team":
                loginPage.loginToNetReveal(Config.getUserDataQaTeamUsername(),
                        Config.getUserDataQaTeamPassword(),2);
                break;
            case "isp first level controls":
                loginPage.loginToNetReveal(Config.getUserDataFirstLevelControlsUsername(),
                        Config.getUserDataFirstLevelControlsPassword(),2);
                break;
            case "compliance audit":
                loginPage.loginToNetReveal(Config.getUserDataComplianceAuditUsername(),
                        Config.getUserDataComplianceAuditPassword(),2);
                break;
            case "isp sars head office function":
                loginPage.loginToNetReveal(Config.getUserDataSarsHeadOfficeFunctionUsername(),
                        Config.getUserDataSarsHeadOfficeFunctionPassword(),2);
                break;
            case "kyc fi l1 analyst":
                loginPage.loginToNetReveal(Config.getUserDataKycFiL1AnalystUsername(),
                        Config.getUserDataKycFiL1AnalystPassword(),2);
                break;
            case "kyc fi competence center manager":
                loginPage.loginToNetReveal(Config.getUserDataKycFiCompetenceCenterManagerUsername(),
                        Config.getUserDataKycFiCompetenceCenterManagerPassword(),2);
                break;
            case "organizzazione":
                loginPage.loginToNetReveal(Config.getUserDataOrganizzazioneUsername(),
                        Config.getUserDataOrganizzazionePassword(),2);
                break;
            case "kyc fi qa team":
                loginPage.loginToNetReveal(Config.getUserDataKycFiQaTeamUsername(),
                        Config.getUserDataKycFiQaTeamPassword(),2);
                break;
            default:
                System.out.println("Enter the correct user type: [admin, AmlInquiry, [...]] " + userType);
                break;
        }
    }
}