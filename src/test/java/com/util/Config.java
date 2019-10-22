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

    public static String getUserDataSMAdminComplianceUsername() {
        return getProperty(sUserDataSMAdminComplianceUsername, false);
    }

    public static String getUserDataSMAdminCompliancePassword() {
        return getProperty(sUserDataSMAdminCompliancePassword, false);
    }

    public static String getUserDataUserAdministratorUsername() {
        return getProperty(sUserDataUserAdministratorUsername, false);
    }

    public static String getUserDataUserAdministratorPassword() {
        return getProperty(sUserDataUserAdministratorPassword, false);
    }

    public static String getUserDataITAdministratorUsername() {
        return getProperty(sUserDataITAdministratorUsername, false);
    }

    public static String getUserDataITAdministratorPassword() {
        return getProperty(sUserDataITAdministratorPassword, false);
    }

    public static String getUserDataEncoderUarOtherDepartmentCommercialUsername() {
        return getProperty(sUserDataEncoderUarOtherDepartmentCommercialUsername, false);
    }

    public static String getUserDataEncoderUarOtherDepartmentCommercialPassword() {
        return getProperty(sUserDataEncoderUarOtherDepartmentCommercialPassword, false);
    }

    public static String getUserDataExternalComplianceUserCommercialUsername() {
        return getProperty(sUserDataExternalComplianceUserCommercialUsername, false);
    }

    public static String getUserDataExternalComplianceUserCommercialPassword() {
        return getProperty(sUserDataExternalComplianceUserCommercialPassword, false);
    }

    public static String getUserDataL1AnalystCommercialUsername() {
        return getProperty(sUserDataL1AnalystCommercialUsername, false);
    }

    public static String getUserDataL1AnalystCommercialPassword() {
        return getProperty(sUserDataL1AnalystCommercialPassword, false);
    }

    public static String getUserDataL1QualityReviewerCommercialUsername() {
        return getProperty(sUserDataL1QualityReviewerCommercialUsername, false);
    }

    public static String getUserDataL1QualityReviewerCommercialPassword() {
        return getProperty(sUserDataL1QualityReviewerCommercialPassword, false);
    }

    public static String getUserDataL1SupervisorCommercialUsername() {
        return getProperty(sUserDataL1SupervisorCommercialUsername, false);
    }

    public static String getUserDataL1SupervisorCommercialPassword() {
        return getProperty(sUserDataL1SupervisorCommercialPassword, false);
    }

    public static String getUserDataL1SupportCommercialUsername() {
        return getProperty(sUserDataL1SupportCommercialUsername, false);
    }

    public static String getUserDataL1SupportCommercialPassword() {
        return getProperty(sUserDataL1SupportCommercialPassword, false);
    }

    public static String getUserDataL2InvestigatorCommercialUsername() {
        return getProperty(sUserDataL2InvestigatorCommercialUsername, false);
    }

    public static String getUserDataL2InvestigatorCommercialPassword() {
        return getProperty(sUserDataL2InvestigatorCommercialPassword, false);
    }

    public static String getUserDataL2SeniorInvestigatorCommercialUsername() {
        return getProperty(sUserDataL2SeniorInvestigatorCommercialUsername, false);
    }

    public static String getUserDataL2SeniorInvestigatorCommercialPassword() {
        return getProperty(sUserDataL2SeniorInvestigatorCommercialPassword, false);
    }

    public static String getUserDataL2SupportCommercialUsername() {
        return getProperty(sUserDataL2SupportCommercialUsername, false);
    }

    public static String getUserDataL2SupportCommercialPassword() {
        return getProperty(sUserDataL2SupportCommercialPassword, false);
    }

    public static String getUserDataL3InvestigatorCommercialUsername() {
        return getProperty(sUserDataL3InvestigatorCommercialUsername, false);
    }

    public static String getUserDataL3InvestigatorCommercialPassword() {
        return getProperty(sUserDataL3InvestigatorCommercialPassword, false);
    }

    public static String getUserDataL3SeniorInvestigatorCommercialUsername() {
        return getProperty(sUserDataL3SeniorInvestigatorCommercialUsername, false);
    }

    public static String getUserDataL3SeniorInvestigatorCommercialPassword() {
        return getProperty(sUserDataL3SeniorInvestigatorCommercialPassword, false);
    }

    public static String getUserDataEncoderUarOtherDepartmentEmployeeUsername() {
        return getProperty(sUserDataEncoderUarOtherDepartmentEmployeeUsername, false);
    }

    public static String getUserDataEncoderUarOtherDepartmentEmployeePassword() {
        return getProperty(sUserDataEncoderUarOtherDepartmentEmployeePassword, false);
    }

    public static String getUserDataExternalComplianceUserEmployeeUsername() {
        return getProperty(sUserDataExternalComplianceUserEmployeeUsername, false);
    }

    public static String getUserDataExternalComplianceUserEmployeePassword() {
        return getProperty(sUserDataExternalComplianceUserEmployeePassword, false);
    }

    public static String getUserDataL1AnalystEmployeeUsername() {
        return getProperty(sUserDataL1AnalystEmployeeUsername, false);
    }

    public static String getUserDataL1AnalystEmployeePassword() {
        return getProperty(sUserDataL1AnalystEmployeePassword, false);
    }

    public static String getUserDataL1QualityReviewerEmployeeUsername() {
        return getProperty(sUserDataL1QualityReviewerEmployeeUsername, false);
    }

    public static String getUserDataL1QualityReviewerEmployeePassword() {
        return getProperty(sUserDataL1QualityReviewerEmployeePassword, false);
    }

    public static String getUserDataL1SupervisorEmployeeUsername() {
        return getProperty(sUserDataL1SupervisorEmployeeUsername, false);
    }

    public static String getUserDataL1SupervisorEmployeePassword() {
        return getProperty(sUserDataL1SupervisorEmployeePassword, false);
    }

    public static String getUserDataL1SupportEmployeeUsername() {
        return getProperty(sUserDataL1SupportEmployeeUsername, false);
    }

    public static String getUserDataL1SupportEmployeePassword() {
        return getProperty(sUserDataL1SupportEmployeePassword, false);
    }

    public static String getUserDataL2InvestigatorEmployeeUsername() {
        return getProperty(sUserDataL2InvestigatorEmployeeUsername, false);
    }

    public static String getUserDataL2InvestigatorEmployeePassword() {
        return getProperty(sUserDataL2InvestigatorEmployeePassword, false);
    }

    public static String getUserDataL2SeniorInvestigatorEmployeeUsername() {
        return getProperty(sUserDataL2SeniorInvestigatorEmployeeUsername, false);
    }

    public static String getUserDataL2SeniorInvestigatorEmployeePassword() {
        return getProperty(sUserDataL2SeniorInvestigatorEmployeePassword, false);
    }

    public static String getUserDataL2SupportEmployeeUsername() {
        return getProperty(sUserDataL2SupportEmployeeUsername, false);
    }

    public static String getUserDataL2SupportEmployeePassword() {
        return getProperty(sUserDataL2SupportEmployeePassword, false);
    }

    public static String getUserDataL3InvestigatorEmployeeUsername() {
        return getProperty(sUserDataL3InvestigatorEmployeeUsername, false);
    }

    public static String getUserDataL3InvestigatorEmployeePassword() {
        return getProperty(sUserDataL3InvestigatorEmployeePassword, false);
    }

    public static String getUserDataL3SeniorInvestigatorEmployeeUsername() {
        return getProperty(sUserDataL3SeniorInvestigatorEmployeeUsername, false);
    }

    public static String getUserDataL3SeniorInvestigatorEmployeePassword() {
        return getProperty(sUserDataL3SeniorInvestigatorEmployeePassword, false);
    }

    public static String getUserDataEncoderUarOtherDepartmentMerchantUsername() {
        return getProperty(sUserDataEncoderUarOtherDepartmentMerchantUsername, false);
    }

    public static String getUserDataEncoderUarOtherDepartmentMerchantPassword() {
        return getProperty(sUserDataEncoderUarOtherDepartmentMerchantPassword, false);
    }

    public static String getUserDataExternalComplianceUserMerchantUsername() {
        return getProperty(sUserDataExternalComplianceUserMerchantUsername, false);
    }

    public static String getUserDataExternalComplianceUserMerchantPassword() {
        return getProperty(sUserDataExternalComplianceUserMerchantPassword, false);
    }

    public static String getUserDataL1AnalystMerchantUsername() {
        return getProperty(sUserDataL1AnalystMerchantUsername, false);
    }

    public static String getUserDataL1AnalystMerchantPassword() {
        return getProperty(sUserDataL1AnalystMerchantPassword, false);
    }

    public static String getUserDataL1QualityReviewerMerchantUsername() {
        return getProperty(sUserDataL1QualityReviewerMerchantUsername, false);
    }

    public static String getUserDataL1QualityReviewerMerchantPassword() {
        return getProperty(sUserDataL1QualityReviewerMerchantPassword, false);
    }

    public static String getUserDataL1SupervisorMerchantUsername() {
        return getProperty(sUserDataL1SupervisorMerchantUsername, false);
    }

    public static String getUserDataL1SupervisorMerchantPassword() {
        return getProperty(sUserDataL1SupervisorMerchantPassword, false);
    }

    public static String getUserDataL1SupportMerchantUsername() {
        return getProperty(sUserDataL1SupportMerchantUsername, false);
    }

    public static String getUserDataL1SupportMerchantPassword() {
        return getProperty(sUserDataL1SupportMerchantPassword, false);
    }

    public static String getUserDataL2InvestigatorMerchantUsername() {
        return getProperty(sUserDataL2InvestigatorMerchantUsername, false);
    }

    public static String getUserDataL2InvestigatorMerchantPassword() {
        return getProperty(sUserDataL2InvestigatorMerchantPassword, false);
    }

    public static String getUserDataL2SeniorInvestigatorMerchantUsername() {
        return getProperty(sUserDataL2SeniorInvestigatorMerchantUsername, false);
    }

    public static String getUserDataL2SeniorInvestigatorMerchantPassword() {
        return getProperty(sUserDataL2SeniorInvestigatorMerchantPassword, false);
    }

    public static String getUserDataL2SupportMerchantUsername() {
        return getProperty(sUserDataL2SupportMerchantUsername, false);
    }

    public static String getUserDataL2SupportMerchantPassword() {
        return getProperty(sUserDataL2SupportMerchantPassword, false);
    }

    public static String getUserDataL3InvestigatorMerchantUsername() {
        return getProperty(sUserDataL3InvestigatorMerchantUsername, false);
    }

    public static String getUserDataL3InvestigatorMerchantPassword() {
        return getProperty(sUserDataL3InvestigatorMerchantPassword, false);
    }

    public static String getUserDataL3SeniorInvestigatorMerchantUsername() {
        return getProperty(sUserDataL3SeniorInvestigatorMerchantUsername, false);
    }

    public static String getUserDataL3SeniorInvestigatorMerchantPassword() {
        return getProperty(sUserDataL3SeniorInvestigatorMerchantPassword, false);
    }

    public static String getUserDataEncoderUarOtherDepartmentPrivateBankingUsername() {
        return getProperty(sUserDataEncoderUarOtherDepartmentPrivateBankingUsername, false);
    }

    public static String getUserDataEncoderUarOtherDepartmentPrivateBankingPassword() {
        return getProperty(sUserDataEncoderUarOtherDepartmentPrivateBankingPassword, false);
    }

    public static String getUserDataExternalComplianceUserPrivateBankingUsername() {
        return getProperty(sUserDataExternalComplianceUserPrivateBankingUsername, false);
    }

    public static String getUserDataExternalComplianceUserPrivateBankingPassword() {
        return getProperty(sUserDataExternalComplianceUserPrivateBankingPassword, false);
    }

    public static String getUserDataL1AnalystPrivateBankingUsername() {
        return getProperty(sUserDataL1AnalystPrivateBankingUsername, false);
    }

    public static String getUserDataL1AnalystPrivateBankingPassword() {
        return getProperty(sUserDataL1AnalystPrivateBankingPassword, false);
    }

    public static String getUserDataL1QualityReviewerPrivateBankingUsername() {
        return getProperty(sUserDataL1QualityReviewerPrivateBankingUsername, false);
    }

    public static String getUserDataL1QualityReviewerPrivateBankingPassword() {
        return getProperty(sUserDataL1QualityReviewerPrivateBankingPassword, false);
    }

    public static String getUserDataL1SupervisorPrivateBankingUsername() {
        return getProperty(sUserDataL1SupervisorPrivateBankingUsername, false);
    }

    public static String getUserDataL1SupervisorPrivateBankingPassword() {
        return getProperty(sUserDataL1SupervisorPrivateBankingPassword, false);
    }

    public static String getUserDataL1SupportPrivateBankingUsername() {
        return getProperty(sUserDataL1SupportPrivateBankingUsername, false);
    }

    public static String getUserDataL1SupportPrivateBankingPassword() {
        return getProperty(sUserDataL1SupportPrivateBankingPassword, false);
    }

    public static String getUserDataL2InvestigatorPrivateBankingUsername() {
        return getProperty(sUserDataL2InvestigatorPrivateBankingUsername, false);
    }

    public static String getUserDataL2InvestigatorPrivateBankingPassword() {
        return getProperty(sUserDataL2InvestigatorPrivateBankingPassword, false);
    }

    public static String getUserDataL2SeniorInvestigatorPrivateBankingUsername() {
        return getProperty(sUserDataL2SeniorInvestigatorPrivateBankingUsername, false);
    }

    public static String getUserDataL2SeniorInvestigatorPrivateBankingPassword() {
        return getProperty(sUserDataL2SeniorInvestigatorPrivateBankingPassword, false);
    }

    public static String getUserDataL2SupportPrivateBankingUsername() {
        return getProperty(sUserDataL2SupportPrivateBankingUsername, false);
    }

    public static String getUserDataL2SupportPrivateBankingPassword() {
        return getProperty(sUserDataL2SupportPrivateBankingPassword, false);
    }

    public static String getUserDataL3InvestigatorPrivateBankingUsername() {
        return getProperty(sUserDataL3InvestigatorPrivateBankingUsername, false);
    }

    public static String getUserDataL3InvestigatorPrivateBankingPassword() {
        return getProperty(sUserDataL3InvestigatorPrivateBankingPassword, false);
    }

    public static String getUserDataL3SeniorInvestigatorPrivateBankingUsername() {
        return getProperty(sUserDataL3SeniorInvestigatorPrivateBankingUsername, false);
    }

    public static String getUserDataL3SeniorInvestigatorPrivateBankingPassword() {
        return getProperty(sUserDataL3SeniorInvestigatorPrivateBankingPassword, false);
    }

    public static String getUserDataEncoderUarOtherDepartmentRetailBankingUsername() {
        return getProperty(sUserDataEncoderUarOtherDepartmentRetailBankingUsername, false);
    }

    public static String getUserDataEncoderUarOtherDepartmentRetailBankingPassword() {
        return getProperty(sUserDataEncoderUarOtherDepartmentRetailBankingPassword, false);
    }

    public static String getUserDataExternalComplianceUserRetailBankingUsername() {
        return getProperty(sUserDataExternalComplianceUserRetailBankingUsername, false);
    }

    public static String getUserDataExternalComplianceUserRetailBankingPassword() {
        return getProperty(sUserDataExternalComplianceUserRetailBankingPassword, false);
    }

    public static String getUserDataL1AnalystRetailBankingUsername() {
        return getProperty(sUserDataL1AnalystRetailBankingUsername, false);
    }

    public static String getUserDataL1AnalystRetailBankingPassword() {
        return getProperty(sUserDataL1AnalystRetailBankingPassword, false);
    }

    public static String getUserDataL1QualityReviewerRetailBankingUsername() {
        return getProperty(sUserDataL1QualityReviewerRetailBankingUsername, false);
    }

    public static String getUserDataL1QualityReviewerRetailBankingPassword() {
        return getProperty(sUserDataL1QualityReviewerRetailBankingPassword, false);
    }

    public static String getUserDataL1SupervisorRetailBankingUsername() {
        return getProperty(sUserDataL1SupervisorRetailBankingUsername, false);
    }

    public static String getUserDataL1SupervisorRetailBankingPassword() {
        return getProperty(sUserDataL1SupervisorRetailBankingPassword, false);
    }

    public static String getUserDataL1SupportRetailBankingUsername() {
        return getProperty(sUserDataL1SupportRetailBankingUsername, false);
    }

    public static String getUserDataL1SupportRetailBankingPassword() {
        return getProperty(sUserDataL1SupportRetailBankingPassword, false);
    }

    public static String getUserDataL2InvestigatorRetailBankingUsername() {
        return getProperty(sUserDataL2InvestigatorRetailBankingUsername, false);
    }

    public static String getUserDataL2InvestigatorRetailBankingPassword() {
        return getProperty(sUserDataL2InvestigatorRetailBankingPassword, false);
    }

    public static String getUserDataL2SeniorInvestigatorRetailBankingUsername() {
        return getProperty(sUserDataL2SeniorInvestigatorRetailBankingUsername, false);
    }

    public static String getUserDataL2SeniorInvestigatorRetailBankingPassword() {
        return getProperty(sUserDataL2SeniorInvestigatorRetailBankingPassword, false);
    }

    public static String getUserDataL2SupportRetailBankingUsername() {
        return getProperty(sUserDataL2SupportRetailBankingUsername, false);
    }

    public static String getUserDataL2SupportRetailBankingPassword() {
        return getProperty(sUserDataL2SupportRetailBankingPassword, false);
    }

    public static String getUserDataL3InvestigatorRetailBankingUsername() {
        return getProperty(sUserDataL3InvestigatorRetailBankingUsername, false);
    }

    public static String getUserDataL3InvestigatorRetailBankingPassword() {
        return getProperty(sUserDataL3InvestigatorRetailBankingPassword, false);
    }

    public static String getUserDataL3SeniorInvestigatorRetailBankingUsername() {
        return getProperty(sUserDataL3SeniorInvestigatorRetailBankingUsername, false);
    }

    public static String getUserDataL3SeniorInvestigatorRetailBankingPassword() {
        return getProperty(sUserDataL3SeniorInvestigatorRetailBankingPassword, false);
    }

    public static String getUserDataAMLOptimalisationUsername() {
        return getProperty(sUserDataAMLOptimalisationUsername, false);
    }

    public static String getUserDataAMLOptimalisationPassword() {
        return getProperty(sUserDataAMLOptimalisationPassword, false);
    }

    public static String getUserDataAMLOptimalisationAnalystBasicUsername() {
        return getProperty(sUserDataAMLOptimalisationAnalystBasicUsername, false);
    }

    public static String getUserDataAMLOptimalisationAnalystBasicPassword() {
        return getProperty(sUserDataAMLOptimalisationAnalystBasicPassword, false);
    }

    public static String getUserDataAMLOptimalisationAnalystUsername() {
        return getProperty(sUserDataAMLOptimalisationAnalystUsername, false);
    }

    public static String getUserDataAMLOptimalisationAnalystPassword() {
        return getProperty(sUserDataAMLOptimalisationAnalystPassword, false);
    }

    public static String getUserDataAMLOptimalisationSupervisorUsername() {
        return getProperty(sUserDataAMLOptimalisationSupervisorUsername, false);
    }

    public static String getUserDataAMLOptimalisationSupervisorPassword() {
        return getProperty(sUserDataAMLOptimalisationSupervisorPassword, false);
    }

    public static String getUserDataBGLReportingUsername() {
        return getProperty(sUserDataBGLReportingUsername, false);
    }

    public static String getUserDataBGLReportingPassword() {
        return getProperty(sUserDataBGLReportingPassword, false);
    }
}
