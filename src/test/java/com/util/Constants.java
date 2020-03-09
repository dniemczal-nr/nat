package com.util;

public class Constants {

    public static final String propertyFileKey = "prop.file";
    public static final String appHostnameKey = "application.hostname";
    public static final String appPortKey = "application.port";

    public static final String sDefaultAppHostname = "10.227.16.63"; //stg1
    //public static final String sDefaultAppHostname = "10.227.16.64"; //stg2
    public static final String sBatchServerIp = "10.227.16.79"; //batch stg1
    //public static final String sBatchServerIp = "10.227.16.97"; //batch stg2
    //public static final String sDefaultAppHostname = "10.227.16.141"; //dev
    public static final String sDefaultAppPort = "9082";
    public static final String appsLoginURL = "/netreveal/login.do";

    public static final String sDefaultPropertyFilePath = "config/environment";
    public static final String sDBConnectionString = "DBConnectionString";
    public static final String sDBUsername = "DBUsername";
    public static final String sDBPassword = "DBPassword";

    public static final String sSVNUsername = "svnUsername";
    public static final String sSVNPassword = "svnPassword";
    public static final String sSVNMessageDirectory = "svnMessageDirectory";

    public static final String sUserDataAdminUsername = "userDataAdminUsername";
    public static final String sUserDataAdminPassword = "userDataAdminPassword";

    public static final String sUserDataDemoBGLPassword = "userDataDemoBGLPassword";
    public static final String sUserDataTestBGLPassword = "userDataTestBGLPassword";

    public static final String
            sUserDataDemoEimAmlInvestigatorUsername = "demo.alertinvestigator";
    public static final String
            sUserDataDemoAMLInvestigatorBGLUsername = "userDataDemoAMLInvestigatorBGLUsername";
    public static final String
            sUserDataDemoAMLOptimizationUsername = "userDataDemoAMLOptimizationUsername";
    public static final String
            sUserDataDemoAMLOptimizationAnalystBasicUsername = "userDataDemoAMLOptimizationAnalystBasicUsername";
    public static final String
            sUserDataDemoAMLOptimizationDataAnalystUsername = "userDataDemoAMLOptimizationDataAnalystUsername";
    public static final String
            sUserDataDemoAMLOptimizationSupervisorUsername = "userDataDemoAMLOptimizationSupervisorUsername";
    public static final String
            sUserDataDemoAMLScenarioManagerUsername = "userDataDemoAMLScenarioManagerUsername";
    public static final String
            sUserDataDemoBGLAdministrationUsername = "userDataDemoBGLAdministrationUsername";
    public static final String
            sUserDataDemoBGLReportingUsername = "userDataDemoBGLReportingUsername";
    public static final String
            sUserDataDemoCommandAndControlAdministratorUsername = "userDataDemoCommandAndControlAdministratorUsername";
    public static final String
            sUserDataDemoCommandAndControlReportBuilderUsername = "userDataDemoCommandAndControlReportBuilderUsername";
    public static final String
            sUserDataDemoConfiguratorRoleUsername = "userDataDemoConfiguratorRoleUsername";
    public static final String
            sUserDataDemoEIMCaseInvestigatorBGLUsername = "userDataDemoEIMCaseInvestigatorBGLUsername";
    public static final String
            sUserDataDemoEncoderUAROtherDepartmentUsername = "userDataDemoEncoderUAROtherDepartmentUsername";
    public static final String sUserDataDemoEncoderUAROtherDepartmentCommercialUsername =
            "userDataDemoEncoderUAROtherDepartmentCommercialUsername";
    public static final String sUserDataDemoEncoderUAROtherDepartmentEmployeeUsername =
            "userDataDemoEncoderUAROtherDepartmentEmployeeUsername";
    public static final String sUserDataDemoEncoderUAROtherDepartmentMerchantUsername =
            "userDataDemoEncoderUAROtherDepartmentMerchantUsername";
    public static final String sUserDataDemoEncoderUAROtherDepartmentPrivateBankingUsername =
            "userDataDemoEncoderUAROtherDepartmentPrivateBankingUsername";
    public static final String sUserDataDemoEncoderUAROtherDepartmentRetailBankingUsername =
            "userDataDemoEncoderUAROtherDepartmentRetailBankingUsername";
    public static final String sUserDataDemoExternalComplianceUserCommercialUsername =
            "userDataDemoExternalComplianceUserCommercialUsername";
    public static final String sUserDataDemoExternalComplianceUserEmployeeUsername =
            "userDataDemoExternalComplianceUserEmployeeUsername";
    public static final String sUserDataDemoExternalComplianceUserMerchantUsername =
            "userDataDemoExternalComplianceUserMerchantUsername";
    public static final String sUserDataDemoExternalComplianceUserPrivateBankingUsername =
            "userDataDemoExternalComplianceUserPrivateBankingUsername";
    public static final String sUserDataDemoExternalUserComplianceRetailBankingUsername =
            "userDataDemoExternalUserComplianceRetailBankingUsername";
    public static final String sUserDataDemoITAdministratorUsername = "userDataDemoITAdministratorUsername";
    public static final String sUserDataDemoL1AnalystCommercialUsername = "userDataDemoL1AnalystCommercialUsername";
    public static final String sUserDataDemoL1AnalystMerchantUsername = "userDataDemoL1AnalystMerchantUsername";
    public static final String sUserDataDemoL1AnalystPrivateBankingUsername =
            "userDataDemoL1AnalystPrivateBankingUsername";
    public static final String sUserDataDemoL1AnalystRetailBankingUsername =
            "userDataDemoL1AnalystRetailBankingUsername";
    public static final String sUserDataDemoL1QualityReviewerCommercialUsername =
            "userDataDemoL1QualityReviewerCommercialUsername";
    public static final String sUserDataDemoL1QualityReviewerMerchantUsername =
            "userDataDemoL1QualityReviewerMerchantUsername";
    public static final String sUserDataDemoL1QualityReviewerPrivateBankingUsername =
            "userDataDemoL1QualityReviewerPrivateBankingUsername";
    public static final String sUserDataDemoL1QualityReviewerRetailBankingUsername =
            "userDataDemoL1QualityReviewerRetailBankingUsername";
    public static final String sUserDataDemoL1SupervisorCommercialUsername =
            "userDataDemoL1SupervisorCommercialUsername";
    public static final String sUserDataDemoL1SupervisorMerchantUsername =
            "userDataDemoL1SupervisorMerchantUsername";
    public static final String sUserDataDemoL1SupervisorPrivateBankingUsername =
            "userDataDemoL1SupervisorPrivateBankingUsername";
    public static final String sUserDataDemoL1SupervisorRetailBankingUsername =
            "userDataDemoL1SupervisorRetailBankingUsername";
    public static final String sUserDataDemoL1SupportCommercialUsername =
            "userDataDemoL1SupportCommercialUsername";
    public static final String sUserDataDemoL1SupportMerchantUsername =
            "userDataDemoL1SupportMerchantUsername";
    public static final String sUserDataDemoL1SupportPrivateBankingUsername =
            "userDataDemoL1SupportPrivateBankingUsername";
    public static final String sUserDataDemoL1SupportRetailBankingUsername =
            "userDataDemoL1SupportRetailBankingUsername";
    public static final String sUserDataDemoL2InvestigatorCommercialUsername =
            "userDataDemoL2InvestigatorCommercialUsername";
    public static final String sUserDataDemoL2InvestigatorEmployeeUsername =
            "userDataDemoL2InvestigatorEmployeeUsername";
    public static final String sUserDataDemoL2InvestigatorMerchantUsername =
            "userDataDemoL2InvestigatorMerchantUsername";
    public static final String sUserDataDemoL2InvestigatorPrivateBankingUsername =
            "userDataDemoL2InvestigatorPrivateBankingUsername";
    public static final String sUserDataDemoL2InvestigatorRetailBankingUsername =
            "userDataDemoL2InvestigatorRetailBankingUsername";
    public static final String sUserDataDemoL2SeniorInvestigatorCommercialUsername =
            "userDataDemoL2SeniorInvestigatorCommercialUsername";
    public static final String sUserDataDemoL2SeniorInvestigatorEmployeeUsername =
            "userDataDemoL2SeniorInvestigatorEmployeeUsername";
    public static final String sUserDataDemoL2SeniorInvestigatorMerchantUsername =
            "userDataDemoL2SeniorInvestigatorMerchantUsername";
    public static final String sUserDataDemoL2SeniorInvestigatorPrivateBankingUsername =
            "userDataDemoL2SeniorInvestigatorPrivateBankingUsername";
    public static final String sUserDataDemoL2SeniorInvestigatorRetailBankingUsername =
            "userDataDemoL2SeniorInvestigatorRetailBankingUsername";
    public static final String sUserDataDemoL2SupportCommercialUsername = "userDataDemoL2SupportCommercialUsername";
    public static final String sUserDataDemoL2SupportEmployeeUsername = "userDataDemoL2SupportEmployeeUsername";
    public static final String sUserDataDemoL2SupportMerchantUsername = "userDataDemoL2SupportMerchantUsername";
    public static final String sUserDataDemoL2SupportPrivateBankingUsername =
            "userDataDemoL2SupportPrivateBankingUsername";
    public static final String sUserDataDemoL2SupportRetailBankingUsername =
            "userDataDemoL2SupportRetailBankingUsername";
    public static final String sUserDataDemoL3InvestigatorCommercialUsername =
            "userDataDemoL3InvestigatorCommercialUsername";
    public static final String sUserDataDemoL3InvestigatorEmployeeUsername =
            "userDataDemoL3InvestigatorEmployeeUsername";
    public static final String sUserDataDemoL3InvestigatorMerchantUsername =
            "userDataDemoL3InvestigatorMerchantUsername";
    public static final String sUserDataDemoL3InvestigatorPrivateBankingUsername =
            "userDataDemoL3InvestigatorPrivateBankingUsername";
    public static final String sUserDataDemoL3InvestigatorRetailBankingUsername =
            "userDataDemoL3InvestigatorRetailBankingUsername";
    public static final String sUserDataDemoL3SeniorInvestigatorCommercialUsername =
            "userDataDemoL3SeniorInvestigatorCommercialUsername";
    public static final String sUserDataDemoL3SeniorInvestigatorEmployeeUsername =
            "userDataDemoL3SeniorInvestigatorEmployeeUsername";
    public static final String sUserDataDemoL3SeniorInvestigatorMerchantUsername =
            "userDataDemoL3SeniorInvestigatorMerchantUsername";
    public static final String sUserDataDemoL3SeniorInvestigatorPrivateBankingUsername =
            "userDataDemoL3SeniorInvestigatorPrivateBankingUsername";
    public static final String sUserDataDemoL3SeniorInvestigatorRetailBankingUsername =
            "userDataDemoL3SeniorInvestigatorRetailBankingUsername";
    public static final String sUserDataDemoQueueSupervisorUsername = "userDataDemoQueueSupervisorUsername";
    public static final String sUserDataDemoSMAdminComplianceUsername = "userDataDemoSMAdminComplianceUsername";
    public static final String sUserDataDemoUserAdministratorUsername = "userDataDemoUserAdministratorUsername";

    public static final String sUserDataTestL1Analyst = "userDataTestL1Analyst";
    public static final String sUserDataTestL1Analyst2 = "userDataTestL1Analyst2";
    public static final String sUserDataTestL1Supervisor = "userDataTestL1Supervisor";
    public static final String sUserDataTestL1Supervisor2 = "userDataTestL1Supervisor2";
    public static final String sUserDataTestL1QAReviewer = "userDataTestL1QAReviewer";
    public static final String sUserDataTestL1QAReviewer2 = "userDataTestL1QAReviewer2";
    public static final String sUserDataTestL1Support = "userDataTestL1Support";
    public static final String sUserDataTestL1Support2 = "userDataTestL1Support2";
    public static final String sUserDataTestL2Investigator = "userDataTestL2Investigator";
    public static final String sUserDataTestL2Investigator2 = "userDataTestL2Investigator2";
    public static final String sUserDataTestEncoderUAROtherDepartment = "userDataTestEncoderUAROtherDepartment";
    public static final String sUserDataTestEncoderUAROtherDepartment2 = "userDataTestEncoderUAROtherDepartment2";
    public static final String sUserDataTestL2SeniorInvestigator = "userDataTestL2SeniorInvestigator";
    public static final String sUserDataTestL2SeniorInvestigator2 = "userDataTestL2SeniorInvestigator2";
    public static final String sUserDataTestL2Support = "userDataTestL2Support";
    public static final String sUserDataTestL2Support2 = "userDataTestL2Support2";
    public static final String sUserDataTestL3Investigator = "userDataTestL3Investigator";
    public static final String sUserDataTestL3Investigator2 = "userDataTestL3Investigator2";
    public static final String sUserDataTestL3SeniorInvestigator = "userDataTestL3SeniorInvestigator";
    public static final String sUserDataTestL3SeniorInvestigator2 = "userDataTestL3SeniorInvestigator2";
    public static final String sUserDataTestSMAdminCompliance = "userDataTestSMAdminCompliance";
    public static final String sUserDataTestSMAdminCompliance2 = "userDataTestSMAdminCompliance2";
    public static final String sUserDataTestUserAdministrator = "userDataTestUserAdministrator";
    public static final String sUserDataTestUserAdministrator2 = "userDataTestUserAdministrator2";
    public static final String sUserDataTestITAdministrator = "userDataTestITAdministrator";
    public static final String sUserDataTestITAdministrator2 = "userDataTestITAdministrator2";
    public static final String sUserDataTestExternalUser = "userDataTestExternalUser";
    public static final String sUserDataTestExternalUser2 = "userDataTestExternalUser2";

    public static final String sQueriesPath = "/com/netreveal/support/queries/";
}
