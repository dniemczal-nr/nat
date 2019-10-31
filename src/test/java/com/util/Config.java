package com.util;

import java.io.File;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URLClassLoader;
import java.util.Locale;
import java.util.ResourceBundle;

import static com.util.Constants.*;

public class Config {

    private static final String properties = System.getProperty(propertyFileKey, sDefaultPropertyFilePath);
    private static final String appHostName = System.getProperty(appHostnameKey, sDefaultAppHostname);
    private static final String appPort = System.getProperty(appPortKey, sDefaultAppPort);
    private static ResourceBundle bundle;

    private static ResourceBundle getResourceBundle() {
        System.out.println("Loading Properties File: '" + properties + "'");
        if (properties.equals(sDefaultPropertyFilePath)) {
            return ResourceBundle.getBundle(properties);
        } else {
            String fileName = properties.substring(properties.lastIndexOf('/') + 1);
            fileName = fileName.split(".properties")[0];
            String path = properties.split(fileName)[0];
            ClassLoader loader = null;
            try {
                URL[] urls = {new File(path).toURI().toURL()};
                loader = new URLClassLoader(urls);
            } catch (MalformedURLException e) {
                e.printStackTrace();
            }
            return ResourceBundle.getBundle(fileName, Locale.getDefault(), loader);
        }
    }

    public static String getCurrentPropertyFile() {
        return properties;
    }

    private static String getProperty(String s, boolean withAppHostNamePrefix) {
        String value;
        if (bundle == null) {
            bundle = getResourceBundle();
        }
        if (withAppHostNamePrefix) {
            value = bundle.getString(appHostName + "." + s);
            System.out.println("Property Loaded: '" + appHostName + "." + s + "=" + value + "'");
            return value;
        } else {
            value = bundle.getString(s);
            System.out.println("Property Loaded: '" + s + "=" + value + "'");
            return value;
        }
    }

    public static String getServerIp() {
        return sDefaultAppHostname;
    }

    public static String getLoginURL() {
        String loginURL = "http://" + appHostName + ":" + getAppPort() + appsLoginURL;
        System.out.println("Login URL: " + loginURL);
        return loginURL;
    }

    public static String getDBConnectString() {
        return getProperty(sDBConnectionString, true);
    }

    public static String getDBUserName() {
        return getProperty(sDBUsername, true);
    }

    public static String getDBPassword() {
        return getProperty(sDBPassword, true);
    }

    public static String getAppHostName() {
        System.out.println("Application Host Name: '" + appHostName + "'");
        return appHostName;
    }

    public static String getAppPort() {
        String port;
        if (properties.equals(sDefaultPropertyFilePath)) {
            port = appPort;
        } else {
            port = getProperty(appPortKey, false);
        }
        return port;
    }

    public static String getUserDataL1AnalystRpbUsername() {
        return getProperty(sUserDataL1AnalystRpbUsername, false);
    }

    public static String getUserDataL1AnalystRpbPassword() {
        return getProperty(sUserDataL1AnalystRpbPassword, false);
    }

    public static String getSvnUsername() {
        return getProperty(sSVNUsername, false);
    }

    public static String getSvnPassword() {
        return getProperty(sSVNPassword, false);
    }

    public static String getSvnMessageDirectory() {
        return getProperty(sSVNMessageDirectory, false);
    }

    public static String getUserDataAdminUsername() {
        return getProperty(sUserDataAdminUsername, false);
    }

    public static String getUserDataAdminPassword() {
        return getProperty(sUserDataAdminPassword, false);
    }

    public static String getUserDataDemoUsersPassword() {
        return getProperty(sUserDataDemoBGLPassword, false);
    }

    public static String getUserDataTestUsersPassword() {
        return getProperty(sUserDataTestBGLPassword, false);
    }

    public static String getUserDataDemoEimAmlInvestigatorUsername() {
        return getProperty(sUserDataDemoEimAmlInvestigatorUsername, false);
    }

    public static String getUserDataDemoAMLInvestigatorBGLUsername() {
        return getProperty(sUserDataDemoAMLInvestigatorBGLUsername, false);
    }

    public static String getUserDataDemoAMLOptimizationUsername() {
        return getProperty(sUserDataDemoAMLOptimizationUsername, false);
    }

    public static String getUserDataDemoAMLOptimizationAnalystBasicUsername() {
        return getProperty(sUserDataDemoAMLOptimizationAnalystBasicUsername, false);
    }

    public static String getUserDataDemoAMLOptimizationDataAnalystUsername() {
        return getProperty(sUserDataDemoAMLOptimizationDataAnalystUsername, false);
    }

    public static String getUserDataDemoAMLOptimizationSupervisorUsername() {
        return getProperty(sUserDataDemoAMLOptimizationSupervisorUsername, false);
    }

    public static String getUserDataDemoAMLScenarioManagerUsername() {
        return getProperty(sUserDataDemoAMLScenarioManagerUsername, false);
    }

    public static String getUserDataDemoBGLAdministrationUsername() {
        return getProperty(sUserDataDemoBGLAdministrationUsername, false);
    }

    public static String getUserDataDemoBGLReportingUsername() {
        return getProperty(sUserDataDemoBGLReportingUsername, false);
    }

    public static String getUserDataDemoCommandAndControlAdministratorUsername() {
        return getProperty(sUserDataDemoCommandAndControlAdministratorUsername, false);
    }

    public static String getUserDataDemoCommandAndControlReportBuilderUsername() {
        return getProperty(sUserDataDemoCommandAndControlReportBuilderUsername, false);
    }

    public static String getUserDataDemoConfiguratorRoleUsername() {
        return getProperty(sUserDataDemoConfiguratorRoleUsername, false);
    }

    public static String getUserDataDemoEIMCaseInvestigatorBGLUsername() {
        return getProperty(sUserDataDemoEIMCaseInvestigatorBGLUsername, false);
    }

    public static String getUserDataDemoEncoderUAROtherDepartmentUsername() {
        return getProperty(sUserDataDemoEncoderUAROtherDepartmentUsername, false);
    }

    public static String getUserDataDemoEncoderUAROtherDepartmentCommercialUsername() {
        return getProperty(sUserDataDemoEncoderUAROtherDepartmentCommercialUsername, false);
    }

    public static String getUserDataDemoEncoderUAROtherDepartmentEmployeeUsername() {
        return getProperty(sUserDataDemoEncoderUAROtherDepartmentEmployeeUsername, false);
    }

    public static String getUserDataDemoEncoderUAROtherDepartmentMerchantUsername() {
        return getProperty(sUserDataDemoEncoderUAROtherDepartmentMerchantUsername, false);
    }

    public static String sUserDataDemoEncoderUAROtherDepartmentPrivateBankingUsername() {
        return getProperty(sUserDataDemoEncoderUAROtherDepartmentPrivateBankingUsername, false);
    }

    public static String getUserDataDemoEncoderUAROtherDepartmentRetailBankingUsername() {
        return getProperty(sUserDataDemoEncoderUAROtherDepartmentRetailBankingUsername, false);
    }

    public static String getUserDataDemoExternalComplianceUserCommercialUsername() {
        return getProperty(sUserDataDemoExternalComplianceUserCommercialUsername, false);
    }

    public static String getUserDataDemoExternalComplianceUserEmployeeUsername() {
        return getProperty(sUserDataDemoExternalComplianceUserEmployeeUsername, false);
    }

    public static String getUserDataDemoExternalComplianceUserMerchantUsername() {
        return getProperty(sUserDataDemoExternalComplianceUserMerchantUsername, false);
    }

    public static String getUserDataDemoExternalComplianceUserPrivateBankingUsername() {
        return getProperty(sUserDataDemoExternalComplianceUserPrivateBankingUsername, false);
    }

    public static String getUserDataDemoExternalUserComplianceRetailBankingUsername() {
        return getProperty(sUserDataDemoExternalUserComplianceRetailBankingUsername, false);
    }

    public static String getUserDataDemoITAdministratorUsername() {
        return getProperty(sUserDataDemoITAdministratorUsername, false);
    }

    public static String getUserDataDemoL1AnalystCommercialUsername() {
        return getProperty(sUserDataDemoL1AnalystCommercialUsername, false);
    }

    public static String getUserDataDemoL1AnalystMerchantUsername() {
        return getProperty(sUserDataDemoL1AnalystMerchantUsername, false);
    }

    public static String getUserDataDemoL1AnalystPrivateBankingUsername() {
        return getProperty(sUserDataDemoL1AnalystPrivateBankingUsername, false);
    }

    public static String getUserDataDemoL1AnalystRetailBankingUsername() {
        return getProperty(sUserDataDemoL1AnalystRetailBankingUsername, false);
    }

    public static String getUserDataDemoL1QualityReviewerCommercialUsername() {
        return getProperty(sUserDataDemoL1QualityReviewerCommercialUsername, false);
    }

    public static String getUserDataDemoL1QualityReviewerMerchantUsername() {
        return getProperty(sUserDataDemoL1QualityReviewerMerchantUsername, false);
    }

    public static String getUserDataDemoL1QualityReviewerPrivateBankingUsername() {
        return getProperty(sUserDataDemoL1QualityReviewerPrivateBankingUsername, false);
    }

    public static String getUserDataDemoL1QualityReviewerRetailBankingUsername() {
        return getProperty(sUserDataDemoL1QualityReviewerRetailBankingUsername, false);
    }

    public static String getUserDataDemoL1SupervisorCommercialUsername() {
        return getProperty(sUserDataDemoL1SupervisorCommercialUsername, false);
    }

    public static String getUserDataDemoL1SupervisorMerchantUsername() {
        return getProperty(sUserDataDemoL1SupervisorMerchantUsername, false);
    }

    public static String getUserDataDemoL1SupervisorPrivateBankingUsername() {
        return getProperty(sUserDataDemoL1SupervisorPrivateBankingUsername, false);
    }

    public static String getUserDataDemoL1SupervisorRetailBankingUsername() {
        return getProperty(sUserDataDemoL1SupervisorRetailBankingUsername, false);
    }

    public static String getUserDataDemoL1SupportCommercialUsername() {
        return getProperty(sUserDataDemoL1SupportCommercialUsername, false);
    }

    public static String getUserDataDemoL1SupportMerchantUsername() {
        return getProperty(sUserDataDemoL1SupportMerchantUsername, false);
    }

    public static String getUserDataDemoL1SupportPrivateBankingUsername() {
        return getProperty(sUserDataDemoL1SupportPrivateBankingUsername, false);
    }

    public static String getUserDataDemoL1SupportRetailBankingUsername() {
        return getProperty(sUserDataDemoL1SupportRetailBankingUsername, false);
    }

    public static String getUserDataDemoL2InvestigatorCommercialUsername() {
        return getProperty(sUserDataDemoL2InvestigatorCommercialUsername, false);
    }

    public static String getUserDataDemoL2InvestigatorEmployeeUsername() {
        return getProperty(sUserDataDemoL2InvestigatorEmployeeUsername, false);
    }

    public static String getUserDataDemoL2InvestigatorMerchantUsername() {
        return getProperty(sUserDataDemoL2InvestigatorMerchantUsername, false);
    }

    public static String getUserDataDemoL2InvestigatorPrivateBankingUsername() {
        return getProperty(sUserDataDemoL2InvestigatorPrivateBankingUsername, false);
    }

    public static String getUserDataDemoL2InvestigatorRetailBankingUsername() {
        return getProperty(sUserDataDemoL2InvestigatorRetailBankingUsername, false);
    }

    public static String getUserDataDemoL2SeniorInvestigatorCommercialUsername() {
        return getProperty(sUserDataDemoL2SeniorInvestigatorCommercialUsername, false);
    }

    public static String getUserDataDemoL2SeniorInvestigatorEmployeeUsername() {
        return getProperty(sUserDataDemoL2SeniorInvestigatorEmployeeUsername, false);
    }

    public static String getUserDataDemoL2SeniorInvestigatorMerchantUsername() {
        return getProperty(sUserDataDemoL2SeniorInvestigatorMerchantUsername, false);
    }

    public static String getUserDataDemoL2SeniorInvestigatorPrivateBankingUsername() {
        return getProperty(sUserDataDemoL2SeniorInvestigatorPrivateBankingUsername, false);
    }

    public static String getUserDataDemoL2SeniorInvestigatorRetailBankingUsername() {
        return getProperty(sUserDataDemoL2SeniorInvestigatorRetailBankingUsername, false);
    }

    public static String getUserDataDemoL2SupportCommercialUsername() {
        return getProperty(sUserDataDemoL2SupportCommercialUsername, false);
    }

    public static String getUserDataDemoL2SupportEmployeeUsername() {
        return getProperty(sUserDataDemoL2SupportEmployeeUsername, false);
    }

    public static String getUserDataDemoL2SupportMerchantUsername() {
        return getProperty(sUserDataDemoL2SupportMerchantUsername, false);
    }

    public static String getUserDataDemoL2SupportPrivateBankingUsername() {
        return getProperty(sUserDataDemoL2SupportPrivateBankingUsername, false);
    }

    public static String getUserDataDemoL2SupportRetailBankingUsername() {
        return getProperty(sUserDataDemoL2SupportRetailBankingUsername, false);
    }

    public static String getUserDataDemoL3InvestigatorCommercialUsername() {
        return getProperty(sUserDataDemoL3InvestigatorCommercialUsername, false);
    }

    public static String getUserDataDemoL3InvestigatorEmployeeUsername() {
        return getProperty(sUserDataDemoL3InvestigatorEmployeeUsername, false);
    }

    public static String getUserDataDemoL3InvestigatorMerchantUsername() {
        return getProperty(sUserDataDemoL3InvestigatorMerchantUsername, false);
    }

    public static String getUserDataDemoL3InvestigatorPrivateBankingUsername() {
        return getProperty(sUserDataDemoL3InvestigatorPrivateBankingUsername, false);
    }

    public static String getSerDataDemoL3InvestigatorRetailBankingUsername() {
        return getProperty(sUserDataDemoL3InvestigatorRetailBankingUsername, false);
    }

    public static String getUserDataDemoL3SeniorInvestigatorCommercialUsername() {
        return getProperty(sUserDataDemoL3SeniorInvestigatorCommercialUsername, false);
    }

    public static String getUserDataDemoL3SeniorInvestigatorEmployeeUsername() {
        return getProperty(sUserDataDemoL3SeniorInvestigatorEmployeeUsername, false);
    }

    public static String sUserDataDemoL3SeniorInvestigatorMerchantUsername() {
        return getProperty(sUserDataDemoL3SeniorInvestigatorMerchantUsername, false);
    }

    public static String getUserDataDemoL3SeniorInvestigatorPrivateBankingUsername() {
        return getProperty(sUserDataDemoL3SeniorInvestigatorPrivateBankingUsername, false);
    }

    public static String getUserDataDemoL3SeniorInvestigatorRetailBankingUsername() {
        return getProperty(sUserDataDemoL3SeniorInvestigatorRetailBankingUsername, false);
    }

    public static String getUserDataDemoQueueSupervisorUsername() {
        return getProperty(sUserDataDemoQueueSupervisorUsername, false);
    }

    public static String getUserDataDemoSMAdminComplianceUsername() {
        return getProperty(sUserDataDemoSMAdminComplianceUsername, false);
    }

    public static String getUserDataDemoUserAdministratorUsername() {
        return getProperty(sUserDataDemoUserAdministratorUsername, false);
    }

    public static String getUserDataTestL1Analyst() {
        return getProperty(sUserDataTestL1Analyst, false);
    }

    public static String getUserDataTestL1Analyst2() {
        return getProperty(sUserDataTestL1Analyst2, false);
    }

    public static String getUserDataTestL1Supervisor() {
        return getProperty(sUserDataTestL1Supervisor, false);
    }

    public static String getUserDataTestL1Supervisor2() {
        return getProperty(sUserDataTestL1Supervisor2, false);
    }

    public static String getUserDataTestL1QAReviewer() {
        return getProperty(sUserDataTestL1QAReviewer, false);
    }

    public static String getUserDataTestL1QAReviewer2() {
        return getProperty(sUserDataTestL1QAReviewer2, false);
    }

    public static String getUserDataTestL1Support() {
        return getProperty(sUserDataTestL1Support, false);
    }

    public static String getUserDataTestL1Support2() {
        return getProperty(sUserDataTestL1Support2, false);
    }

    public static String getUserDataTestL2Investigator() {
        return getProperty(sUserDataTestL2Investigator, false);
    }

    public static String getUserDataTestL2Investigator2() {
        return getProperty(sUserDataTestL2Investigator2, false);
    }

    public static String getUserDataTestEncoderUAROtherDepartment() {
        return getProperty(sUserDataTestEncoderUAROtherDepartment, false);
    }

    public static String getUserDataTestEncoderUAROtherDepartment2() {
        return getProperty(sUserDataTestEncoderUAROtherDepartment2, false);
    }

    public static String getUserDataTestL2SeniorInvestigator() {
        return getProperty(sUserDataTestL2SeniorInvestigator, false);
    }

    public static String getUserDataTestL2SeniorInvestigator2() {
        return getProperty(sUserDataTestL2SeniorInvestigator2, false);
    }

    public static String getUserDataTestL2Support() {
        return getProperty(sUserDataTestL2Support, false);
    }

    public static String getUserDataTestL2Support2() {
        return getProperty(sUserDataTestL2Support2, false);
    }

    public static String getUserDataTestL3Investigator() {
        return getProperty(sUserDataTestL3Investigator, false);
    }

    public static String getUserDataTestL3Investigator2() {
        return getProperty(sUserDataTestL3Investigator2, false);
    }

    public static String getUserDataTestL3SeniorInvestigator() {
        return getProperty(sUserDataTestL3SeniorInvestigator, false);
    }

    public static String getUserDataTestL3SeniorInvestigator2() {
        return getProperty(sUserDataTestL3SeniorInvestigator2, false);
    }

    public static String getUserDataTestSMAdminCompliance() {
        return getProperty(sUserDataTestSMAdminCompliance, false);
    }

    public static String getUserDataTestSMAdminCompliance2() {
        return getProperty(sUserDataTestSMAdminCompliance2, false);
    }

    public static String getUserDataTestUserAdministrator() {
        return getProperty(sUserDataTestUserAdministrator, false);
    }

    public static String getUserDataTestUserAdministrator2() {
        return getProperty(sUserDataTestUserAdministrator2, false);
    }

    public static String getUserDataTestITAdministrator() {
        return getProperty(sUserDataTestITAdministrator, false);
    }

    public static String getUserDataTestITAdministrator2() {
        return getProperty(sUserDataTestITAdministrator2, false);
    }

    public static String getUserDataTestExternalUser() {
        return getProperty(sUserDataTestExternalUser, false);
    }

    public static String getUserDataTestExternalUser2() {
        return getProperty(sUserDataTestExternalUser2, false);
    }
}