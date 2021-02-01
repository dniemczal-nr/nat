package com.netreveal.support.glue;

import com.netreveal.pages.LoginPage;
import com.util.Config;

public class LoginHelper {

    public void loginAsUser(String userName, LoginPage loginPage) {
        switch (userName.toLowerCase()) {
            case "admin":
                loginPage.loginToNetReveal(Config.getUserDataAdminUsername(),
                        Config.getUserDataAdminPassword(), 3);
                break;
            case "admin_core":
                loginPage.loginToNetReveal(Config.getUserDataAdminCoreUsername(),
                        Config.getUserDataAdminCorePassword(), 3);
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
            case "test_coe_investigator":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeInvestigatorUserName(),
                        Config.getUserDataTestCoeInvestigatorUserPassword(), 3);
                break;
            case "test_coe_investigator2":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeInvestigator2UserName(),
                        Config.getUserDataTestCoeInvestigator2UserPassword(), 3);
                break;
            case "test_coe_supervisor_l1":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeSupervisorL1UserName(),
                        Config.getUserDataTestCoeSupervisorL1UserPassword(), 3);
                break;
            case "test_coe_supervisor_l2":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeSupervisorL2UserName(),
                        Config.getUserDataTestCoeSupervisorL2UserPassword(), 3);
                break;
            case "test_coe_qa_analyst":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeQaAnalystUserName(),
                        Config.getUserDataTestCoeQaAnalystPassword(), 3);
                break;
            case "test_entity_qa_analyst":
                loginPage.loginToNetReveal(Config.getUserDataTestEntityQaAnalystUserName(),
                        Config.getUserDataTestEntityQaAnalystPassword(), 3);
                break;
            case "test_cdd_investigator":
                loginPage.loginToNetReveal(Config.getUserDataTestCddInvestigatorUserName(),
                        Config.getUserDataTestCddInvestigatorUserPassword(), 3);
                break;
            case "test_cdd_amlo":
                loginPage.loginToNetReveal(Config.getUserDataTestCddAmloUserName(),
                        Config.getUserDataTestCddAmloUserPassword(), 3);
                break;
            case "test_cdd_investigator_cdd_queues":
                loginPage.loginToNetReveal(Config.getUserDataTestCddInvestigatorCddQueuesUserName(),
                        Config.getUserDataTestCddInvestigatorCddQueuesUserPassword(), 3);
                break;
            case "test_cdd_investigator_odd_queues":
                loginPage.loginToNetReveal(Config.getUserDataTestCddInvestigatorOddQueuesUserName(),
                        Config.getUserDataTestCddInvestigatorOddQueuesUserPassword(), 3);
                break;
            case "test_aml_alert_analyst":
                loginPage.loginToNetReveal(Config.getUserDataTestAmlAlertAnalystUserName(),
                        Config.getUserDataTestAmlAlertAnalystUserPassword(), 3);
                break;
            case "test_aml_entity_investigator":
                loginPage.loginToNetReveal(Config.getUserDataTestAmlEntityInvestigatorUserName(),
                        Config.getUserDataTestAmlEntityInvestigatorUserPassword(), 3);
                break;
            case "test_aml_entity_alert_supervisor":
                loginPage.loginToNetReveal(Config.getUserDataTestAmlEntityAlertSupervisorUserName(),
                        Config.getUserDataTestAmlEntityAlertSupervisorUserPassword(), 3);
                break;
            case "test_it_admin":
                loginPage.loginToNetReveal(Config.getUserDataTestItAdminUserName(),
                        Config.getUserDataTestItAdminUserPassword(), 3);
                break;
            case "test_aml_alert_supervisor":
                loginPage.loginToNetReveal(Config.getUserDataTestAmlAlertSupervisorUserName(),
                        Config.getUserDataTestAmlAlertSupervisorUserPassword(), 3);
                break;
            case "test_entity_alert_supervisor":
                loginPage.loginToNetReveal(Config.getUserDataTestEntityAlertSupervisorUserName(),
                        Config.getUserDataTestEntityAlertSupervisorUserPassword(), 3);
                break;
            case "test_group_compliance":
                loginPage.loginToNetReveal(Config.getUserDataTestGroupComplianceUserName(),
                        Config.getUserDataTestGroupComplianceUserPassword(), 3);
                break;
            case "test_aml_entity_qa_analyst":
                loginPage.loginToNetReveal(Config.getUserDataTestAmlEntityQaAnalystUserName(),
                        Config.getUserDataTestAmlEntityQaAnalystUserPassword(), 3);
                break;
            case "test_cdd_entity_qa_analyst":
                loginPage.loginToNetReveal(Config.getUserDataTestCddEntityQaAnalystUserName(),
                        Config.getUserDataTestCddEntityQaAnalystUserPassword(), 3);
                break;
            case "test_aml_coe_qa_analyst":
                loginPage.loginToNetReveal(Config.getUserDataTestAmlCoeQaAnalystUserName(),
                        Config.getUserDataTestAmlCoeQaAnalystUserPassword(), 3);
                break;
            case "test_cdd_entity_alert_supervisor":
                loginPage.loginToNetReveal(Config.getUserDataTestCddEntityAlertSupervisorUserName(),
                        Config.getUserDataTestCddEntityAlertSupervisorPassword(), 3);
                break;
            default:
                System.out.println("Enter the correct user type: [admin, investigator] " + userName);
                break;
        }
    }
}
