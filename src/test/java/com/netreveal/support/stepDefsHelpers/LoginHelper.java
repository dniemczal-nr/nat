package com.netreveal.support.stepDefsHelpers;

import com.netreveal.pages.LoginPage;
import com.util.Config;

public class LoginHelper {

    public void loginAsUser(String userName, LoginPage loginPage) {
        switch (userName.toLowerCase()) {
            case "admin":
                loginPage.loginToNetReveal(Config.getUserDataAdminUsername(),
                        Config.getUserDataAdminPassword(), 3);
                break;
            case "tfinvestigator":
                loginPage.loginToNetReveal(Config.getUserTFInvestigatorUserName(),
                        Config.getUserTFInvestigatorPassword(), 3);
                break;
            case "tfseniorinvestigator":
                loginPage.loginToNetReveal(Config.getUserTFSeniorInvestigatorUserName(),
                        Config.getUserTFSeniorInvestigatorPassword(), 3);
                break;
            case "tfsupervisor":
                loginPage.loginToNetReveal(Config.getUserTFSupervisorUserName(),
                        Config.getUserTFSupervisorPassword(), 3);
                break;
            case "sanpepinvestigator":
                loginPage.loginToNetReveal(Config.getSanPepInvestigatorUserName(),
                        Config.getSanPepInvestigatorPassword(), 3);
                break;
            case "sanpepseniorinvestigator":
                loginPage.loginToNetReveal(Config.getSanPepSeniorInvestigatorUserName(),
                        Config.getSanPepSeniorInvestigatorPassword(), 3);
                break;
            case "sanpepsupervisor":
                loginPage.loginToNetReveal(Config.getSanPepSupervisorUserName(),
                        Config.getSanPepSupervisorPassword(), 3);
                break;
            case "sm_admin":
                loginPage.loginToNetReveal(Config.getUserDataSmAdminUsername(),
                        Config.getUserDataSmAdminPassword(), 3);
                break;
            case "qatestuser":
                loginPage.loginToNetReveal(Config.getUserDataQaTestUserUsername(),
                        Config.getUserDataQaTestUserPassword(), 3);
                break;
            case "test_asia_aml_inv":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaAmlInvUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "test_asia_aml_sup":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaAmlSupUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "test_asia_cdd_inv":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaCddInvUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "test_asia_cdd_sup":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaCddSupUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "test_global_admin":
                loginPage.loginToNetReveal(Config.getUserDataTestGlobalAdminUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "test_asia_user_admin":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaUserAdminUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "test_asia_investigator_wlm":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaInvestigatorWlmUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "test_asia_wlm_sup":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaWlmSupUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "axagcinvasia":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaAmlInvUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "axagcgfcc":
                loginPage.loginToNetReveal(Config.getUserDataTestGlobalAdminUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "testasianuseradmin":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaUserAdminUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "axagcuseradmeu":
                loginPage.loginToNetReveal(Config.getUserDataTestEuropeUserAdminUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "europeconfigadmin":
                loginPage.loginToNetReveal(Config.getUserDataTestEuropeConfigAdminUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "indonesiainvestigator":
                loginPage.loginToNetReveal(Config.getUserDataTestIndonesiaAmlInvUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "testinvestigatorwlm":
                loginPage.loginToNetReveal(Config.getUserDataTestIndonesiaWlmInvUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "amleuropeinv":
                loginPage.loginToNetReveal(Config.getUserDataTestEuropeAmlInvUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "inveurope":
                loginPage.loginToNetReveal(Config.getUserDataTestEuropeCddInvUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "test_coe_analyst":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeAnalystUserName(),
                        Config.getUserDataTestCoeAnalystUserPassword(), 3);
                break;
            case "test_coe_analyst2":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeAnalyst2UserName(),
                        Config.getUserDataTestCoeAnalystUserPassword(), 3);
                break;
            case "test_coe_analyst3":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeAnalyst3UserName(),
                        Config.getUserDataTestCoeAnalystUserPassword(), 3);
                break;
            case "test_coe_analyst4":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeAnalyst4UserName(),
                        Config.getUserDataTestCoeAnalystUserPassword(), 3);
                break;
            case "test_coe_investigator":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeInvestigatorUserName(),
                        Config.getUserDataTestCoeInvestigatorUserPassword(), 3);
                break;
            case "test_coe_supervisor_l1":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeSupervisorL1UserName(),
                        Config.getUserDataTestCoeSupervisorL1UserPassword(), 3);
                break;
            case "test_coe_supervisor_l2":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeSupervisorL2UserName(),
                        Config.getUserDataTestCoeSupervisorL2UserPassword(), 3);
                break;
            case "test_entity_alert_supervisor":
                loginPage.loginToNetReveal(Config.getUserDataTestEntityAlertSupervisorUserName(),
                        Config.getUserDataTestEntityAlertSupervisorPassword(), 3);
                break;
            case "wlmsupervisor":
                loginPage.loginToNetReveal(Config.getWlmSupervisorUserName(),
                        Config.getWlmSupervisorPassword(), 3);
                break;
            case "wlminvestigator":
                loginPage.loginToNetReveal(Config.getWlmInvestigatorUserName(),
                        Config.getWlmInvestigatorPassword(), 3);
                break;
            case "eqh_fincen_investigator":
                loginPage.loginToNetReveal(Config.getWlmFincenInvestigatorUserName(),
                        Config.getFincenSupervisorPassword(), 3);
                break;
            case "eqh_nonmdm_onboard_inv":
                loginPage.loginToNetReveal(Config.getWlmNonMdmOnboardInvestigatorUserName(),
                        Config.getWlmNonMdmOnboardInvestigatorPassword(), 3);
                break;
            case "eqh_nonmdm_abs_inv":
                loginPage.loginToNetReveal(Config.getWlmNonMdmAbsInvestigatorUserName(),
                        Config.getWlmNonMdmAbsInvestigatorPassword(), 3);
                break;
            case "eqh_realtime_investigator":
                loginPage.loginToNetReveal(Config.getWlmRealtimeInvestigatorUserName(),
                        Config.getWlmRealtimeInvestigatorPassword(), 3);
                break;
            case "eqh_fincen_supervisor":
                loginPage.loginToNetReveal(Config.getWlmFincenSupervisorUserName(),
                        Config.getFincenSupervisorPassword(), 3);
                break;
            case "eqh_nonmdm__onboard_sup":
                loginPage.loginToNetReveal(Config.getWlmNonMdmOnboardSupervisorUserName(),
                        Config.getWlmNonMdmOnboardSupervisorPassword(), 3);
                break;
            case "eqh_nonmdm_abs_sup":
                loginPage.loginToNetReveal(Config.getWlmNonMdmAbsSupervisorUserName(),
                        Config.getWlmNonMdmAbsSupervisorPassword(), 3);
                break;
            case "eqh_realtime_supervisor":
                loginPage.loginToNetReveal(Config.getWlmRealtimeSupervisorUserName(),
                        Config.getWlmRealtimeSupervisorPassword(), 3);
                break;
            case "eqh_fincen_service":
                loginPage.loginToNetReveal(Config.getWlmFincenServiceCenterUserName(),
                        Config.getWlmFincenServiceCenterPassword(), 3);
                break;
            case "eqh_nonmdm_onboard_service":
                loginPage.loginToNetReveal(Config.getWlmNonMdmOnboardServiceCenterUserName(),
                        Config.getWlmNonMdmOnboardServiceCenterPassword(), 3);
                break;
            case "eqh_nonmdm_abs_service":
                loginPage.loginToNetReveal(Config.getWlmNonMdmAbsServiceCenterUserName(),
                        Config.getWlmNonMdmAbsServiceCenterPassword(), 3);
                break;
            case "eqh_realtime_service":
                loginPage.loginToNetReveal(Config.getWlmRealtimeServiceCenterUserName(),
                        Config.getWlmRealtimeServiceCenterPassword(), 3);
                break;
            default:
                System.out.println("Enter the correct user type: [admin, investigator] " + userName);
                break;
        }
    }

}
