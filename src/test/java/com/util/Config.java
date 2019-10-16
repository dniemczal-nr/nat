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

    public static String getUserDataAmlInquiryUsername() {
        return getProperty(sUserDataAmlInquiryUsername, false);
    }

    public static String getUserDataAmlInquiryPassword() {
        return getProperty(sUserDataAmlInquiryPassword, false);
    }

    public static String getUserDataInvestigatorChUsername() {
        return getProperty(sUserDataInvestigatorChUsername, false);
    }

    public static String getUserDataInvestigatorChPassword() {
        return getProperty(sUserDataInvestigatorChPassword, false);
    }

    public static String getUserDataSupervisorChUsername() {
        return getProperty(sUserDataSupervisorChUsername, false);
    }

    public static String getUserDataSupervisorChPassword() {
        return getProperty(sUserDataSupervisorChPassword, false);
    }

    public static String getUserDataSmAdminUsername() {
        return getProperty(sUserDataSmAdminUsername, false);
    }

    public static String getUserDataSmAdminPassword() {
        return getProperty(sUserDataSmAdminPassword, false);
    }

    public static String getUserDataAdminFrUsername() {
        return getProperty(sUserDataAdminFrUsername, false);
    }

    public static String getUserDataAdminFrPassword() {
        return getProperty(sUserDataAdminFrPassword, false);
    }

    public static String getUserDataL1AnalystRPBUsername() {
        return getProperty(sUserDataL1AnalystRPBUsername, false);
    }

    public static String getUserDataL1AnalystRPBPassword() {
        return getProperty(sUserDataL1AnalystRPBPassword, false);
    }

    public static String getUserDataL1AnalystCBUsername() {
        return getProperty(sUserDataL1AnalystCBUsername, false);
    }

    public static String getUserDataL1AnalystCBPassword() {
        return getProperty(sUserDataL1AnalystCBPassword, false);
    }

    public static String getUserDataL1SupervisorRPBUsername() {
        return getProperty(sUserDataL1SupervisorRPBUsername, false);
    }

    public static String getUserDataL1SupervisorRPBPassword() {
        return getProperty(sUserDataL1SupervisorRPBPassword, false);
    }

    public static String getUserDataL1SupervisorCBUsername() {
        return getProperty(sUserDataL1SupervisorCBUsername, false);
    }

    public static String getUserDataL1SupervisorCBPassword() {
        return getProperty(sUserDataL1SupervisorCBPassword, false);
    }

    public static String getUserDataL1SupportRPBUsername() {
        return getProperty(sUserDataL1SupportRPBUsername, false);
    }

    public static String getUserDataL1SupportRPBPassword() {
        return getProperty(sUserDataL1SupportRPBPassword, false);
    }

    public static String getUserDataL1SupportCBUsername() {
        return getProperty(sUserDataL1SupportCBUsername, false);
    }

    public static String getUserDataL1SupportCBPassword() {
        return getProperty(sUserDataL1SupportCBPassword, false);
    }

    public static String getUserDataL1QualityReviewerRPBUsername() {
        return getProperty(sUserDataL1QualityReviewerRPBUsername, false);
    }

    public static String getUserDataL1QualityReviewerRPBPassword() {
        return getProperty(sUserDataL1QualityReviewerRPBPassword, false);
    }

    public static String getUserDataL1QualityReviewerCBUsername() {
        return getProperty(sUserDataL1QualityReviewerCBUsername, false);
    }

    public static String getUserDataL1QualityReviewerCBPassword() {
        return getProperty(sUserDataL1QualityReviewerCBPassword, false);
    }

    public static String getUserDataL2InvestigatorUsername() {
        return getProperty(sUserDataL2InvestigatorUsername, false);
    }

    public static String getUserDataL2InvestigatorPassword() {
        return getProperty(sUserDataL2InvestigatorPassword, false);
    }

    public static String getUserDataL2SeniorInvestigatorUsername() {
        return getProperty(sUserDataL2SeniorInvestigatorUsername, false);
    }

    public static String getUserDataL2SeniorInvestigatorPassword() {
        return getProperty(sUserDataL2SeniorInvestigatorPassword, false);
    }

    public static String getUserDataL2SupportUsername() {
        return getProperty(sUserDataL2SupportUsername, false);
    }

    public static String getUserDataL2SupportPassword() {
        return getProperty(sUserDataL2SupportPassword, false);
    }

    public static String getUserDataL3InvestigatoUsername() {
        return getProperty(sUserDataL3InvestigatoUsername, false);
    }

    public static String getUserDataL3InvestigatoPassword() {
        return getProperty(sUserDataL3InvestigatoPassword, false);
    }

    public static String getUserDataL3SeniorInvestigatorUsername() {
        return getProperty(sUserDataL3SeniorInvestigatorUsername, false);
    }

    public static String getUserDataL3SeniorInvestigatorPassword() {
        return getProperty(sUserDataL3SeniorInvestigatorPassword, false);
    }

    public static String getUserDataSMAdminComplianceUsername() {
        return getProperty(sUserDataSMAdminComplianceUsername, false);
    }

    public static String getUserDataSMAdminCompliancePassword() {
        return getProperty(sUserDataSMAdminCompliancePassword, false);
    }

    public static String getUserDataFOAnalystRPBUsername() {
        return getProperty(sUserDataFOAnalystRPBUsername, false);
    }

    public static String getUserDataFOAnalystRPBPassword() {
        return getProperty(sUserDataFOAnalystRPBPassword, false);
    }

    public static String getUserDataFOAnalystCBUsername() {
        return getProperty(sUserDataFOAnalystCBUsername, false);
    }

    public static String getUserDataFOAnalystCBPassword() {
        return getProperty(sUserDataFOAnalystCBPassword, false);
    }

    public static String getUserDataFOSupportRPBUsername() {
        return getProperty(sUserDataFOSupportRPBUsername, false);
    }

    public static String getUserDataFOSupportRPBPassword() {
        return getProperty(sUserDataFOSupportRPBPassword, false);
    }

    public static String getUserDataFOSupportCBUsername() {
        return getProperty(sUserDataFOSupportCBUsername, false);
    }

    public static String getUserDataFOSupportCBPassword() {
        return getProperty(sUserDataFOSupportCBPassword, false);
    }

    public static String getUserDataSMAdminBusinessUsername() {
        return getProperty(sUserDataSMAdminBusinessUsername, false);
    }

    public static String getUserDataSMAdminBusinessPassword() {
        return getProperty(sUserDataSMAdminBusinessPassword, false);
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
}