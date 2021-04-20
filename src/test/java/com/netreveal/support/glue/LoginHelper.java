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
                loginPage.loginToNetRevealISP(Config.getUserDataGroupSupervisorUsername(),2);
                break;
            case "aml_officer":
                loginPage.loginToNetRevealISP(Config.getUserDataSuperuserUsername(),2);
                break;
            case "aml_governance":
                loginPage.loginToNetRevealISP(Config.getUserDataAmlGovernanceUsername(),2);
                break;
            case "reviewer":
                loginPage.loginToNetRevealISP(Config.getUserDataReviewerUsername(),2);
                break;
            case "relationship_manager":
                loginPage.loginToNetRevealISP(Config.getUserDataInvestigatorUsername(),2);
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
            case "groupsupervisor":
                loginPage.loginToNetReveal(Config.getUserDataGroupSupervisorUsername(),
                        Config.getUserDataGroupSupervisorPassword(),2);
                break;
            case "superuser":
                loginPage.loginToNetReveal(Config.getUserDataSuperuserUsername(),
                        Config.getUserDataSuperuserPassword(),2);
                break;
            case "ccinvestigator":
                loginPage.loginToNetReveal(Config.getUserDataCcInvestigatorUsername(),
                        Config.getUserDataCcInvestigatorPassword(),2);
                break;
            case "cddwlminvestigator":
                loginPage.loginToNetReveal(Config.getUserDataCddWlmInvestigatorUsername(),
                        Config.getUserDataCddWlmInvestigatorPassword(),2);
                break;
            case "investigator":
                loginPage.loginToNetReveal(Config.getUserDataInvestigatorUsername(),
                        Config.getUserDataInvestigatorPassword(),2);
                break;
            case "supervisor":
                loginPage.loginToNetReveal(Config.getUserDataSupervisorUsername(),
                        Config.getUserDataSupervisorPassword(),2);
                break;
            default:
                System.out.println("Enter the correct user type: [admin, AmlInquiry, [...]] " + userType);
                break;
        }
    }
}