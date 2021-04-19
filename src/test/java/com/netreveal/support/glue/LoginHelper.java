package com.netreveal.support.glue;

import com.netreveal.pages.LoginPage;
import com.util.Config;

public class LoginHelper {

    public void iLogIntoNetRevealAsISP(String userType, LoginPage loginPage) {
        switch (userType.toLowerCase()) {
            case "admin":
                loginPage.loginToNetRevealISP(Config.getUserDataAdminUsername(),2);
                break;
            case "aml_analyst":
                loginPage.loginToNetRevealISP(Config.getUserDataAmlAnalystUsername(),2);
                break;
            case "aml_officer":
                loginPage.loginToNetRevealISP(Config.getUserDataAmlOfficerUsername(),2);
                break;
            case "aml_governance":
                loginPage.loginToNetRevealISP(Config.getUserDataAmlGovernanceUsername(),2);
                break;
            case "reviewer":
                loginPage.loginToNetRevealISP(Config.getUserDataReviewerUsername(),2);
                break;
            case "relationship_manager":
                loginPage.loginToNetRevealISP(Config.getUserDataRelationshipManagerUsername(),2);
                break;
            case "assistant_relationship_manager":
                loginPage.loginToNetRevealISP(Config.getUserDataAssistantRelationshipManagerUsername(),2);
                break;
            case "general_manager":
                loginPage.loginToNetRevealISP(Config.getUserDataGeneralManagerUsername(),2);
                break;
            case "aml_governance2":
                loginPage.loginToNetRevealISP(Config.getUserDataAmlGovernance2Username(),2);
                break;
            case "group_delegate":
                loginPage.loginToNetRevealISP(Config.getUserDataGroupDelegateUsername(),2);
                break;
            case "quality_assurance_local":
                loginPage.loginToNetRevealISP(Config.getUserDataQualityAssuranceLocalUsername(),2);
                break;
            case "quality_assurance":
                loginPage.loginToNetRevealISP(Config.getUserDataQualityAssuranceUsername(),2);
                break;
            case "it_administrator_monitoring":
                loginPage.loginToNetRevealISP(Config.getUserDataItAdministratorMonitoringUsername(),2);
                break;
            case "it_administrator_dispositive":
                loginPage.loginToNetRevealISP(Config.getUserDataItAdministratorDispositiveUsername(),2);
                break;
            case "l1_analyst":
                loginPage.loginToNetRevealISP(Config.getUserDataL1AnalystUsername(),2);
                break;
            case "l1_analyst_external_cc":
                loginPage.loginToNetRevealISP(Config.getUserDataL1AnalystExternalCcUsername(),2);
                break;
            case "l1_supervisor":
                loginPage.loginToNetRevealISP(Config.getUserDataL1SupervisorUsername(),2);
                break;
            case "l1_supervisor_external_cc":
                loginPage.loginToNetRevealISP(Config.getUserDataL1SupervisorExternalCcUsername(),2);
                break;
            case "l2_supervisor":
                loginPage.loginToNetRevealISP(Config.getUserDataL2SupervisorUsername(),2);
                break;
            case "l2_analyst":
                loginPage.loginToNetRevealISP(Config.getUserDataL2AnalystUsername(),2);
                break;
            case "competence_center_manager":
                loginPage.loginToNetRevealISP(Config.getUserDataCompetenceCenterManagerUsername(),2);
                break;
            case "aml_officer_head_office":
                loginPage.loginToNetRevealISP(Config.getUserDataAmlOfficerHeadOfficeUsername(),2);
                break;
            case "qa_team":
                loginPage.loginToNetRevealISP(Config.getUserDataQaTeamUsername(),2);
                break;
            case "first_level_controls":
                loginPage.loginToNetRevealISP(Config.getUserDataFirstLevelControlsUsername(),2);
                break;
            case "compliance_audit":
                loginPage.loginToNetRevealISP(Config.getUserDataComplianceAuditUsername(),2);
                break;
            case "sars_head_office_function":
                loginPage.loginToNetRevealISP(Config.getUserDataSarsHeadOfficeFunctionUsername(),2);
                break;
            case "fi_analyst":
                loginPage.loginToNetRevealISP(Config.getUserDataFiAnalystUsername(),2);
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
            case "aml_analyst":
                loginPage.loginToNetReveal(Config.getUserDataAmlAnalystUsername(),
                        Config.getUserDataAmlAnalystPassword(),2);
                break;
            case "aml_officer":
                loginPage.loginToNetReveal(Config.getUserDataAmlOfficerUsername(),
                        Config.getUserDataAmlOfficerPassword(),2);
                break;
            case "aml_governance":
                loginPage.loginToNetReveal(Config.getUserDataAmlGovernanceUsername(),
                        Config.getUserDataAmlGovernancePassword(),2);
                break;
            case "reviewer":
                loginPage.loginToNetReveal(Config.getUserDataReviewerUsername(),
                        Config.getUserDataReviewerPassword(),2);
                break;
            case "relationship_manager":
                loginPage.loginToNetReveal(Config.getUserDataRelationshipManagerUsername(),
                        Config.getUserDataRelationshipManagerPassword(),2);
                break;
            case "assistant_relationship_manager":
                loginPage.loginToNetReveal(Config.getUserDataAssistantRelationshipManagerUsername(),
                        Config.getUserDataAssistantRelationshipManagerPassword(),2);
                break;
            case "general_manager":
                loginPage.loginToNetReveal(Config.getUserDataGeneralManagerUsername(),
                        Config.getUserDataGeneralManagerPassword(),2);
                break;
            case "aml_governance2":
                loginPage.loginToNetReveal(Config.getUserDataAmlGovernance2Username(),
                        Config.getUserDataAmlGovernance2Password(),2);
                break;
            case "group_delegate":
                loginPage.loginToNetReveal(Config.getUserDataGroupDelegateUsername(),
                        Config.getUserDataGroupDelegatePassword(),2);
                break;
            case "quality_assurance_local":
                loginPage.loginToNetReveal(Config.getUserDataQualityAssuranceLocalUsername(),
                        Config.getUserDataQualityAssuranceLocalPassword(),2);
                break;
            case "quality_assurance":
                loginPage.loginToNetReveal(Config.getUserDataQualityAssuranceUsername(),
                        Config.getUserDataQualityAssurancePassword(),2);
                break;
            case "it_administrator_monitoring":
                loginPage.loginToNetReveal(Config.getUserDataItAdministratorMonitoringUsername(),
                        Config.getUserDataItAdministratorMonitoringPassword(),2);
                break;
            case "it_administrator_dispositive":
                loginPage.loginToNetReveal(Config.getUserDataItAdministratorDispositiveUsername(),
                        Config.getUserDataItAdministratorDispositivePassword(),2);
                break;
            case "exttfqueues":
                loginPage.loginToNetReveal(Config.getUserDataExtTfQueuesUsername(),
                        Config.getUserDataExtTfQueuesPassword(),2);
                break;
            case "l1investigator":
                loginPage.loginToNetReveal(Config.getUserDataL1InvestigatorUsername(),
                        Config.getUserDataL1InvestigatorPassword(),2);
                break;
            case "l2investigator":
                loginPage.loginToNetReveal(Config.getUserDataL2InvestigatorUsername(),
                        Config.getUserDataL2InvestigatorPassword(),2);
                break;
            default:
                System.out.println("Enter the correct user type: [admin, AmlInquiry, [...]] " + userType);
                break;
        }
    }
}