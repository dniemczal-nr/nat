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
    private static ResourceBundle bundle = ResourceBundle.getBundle(properties);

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
        String loginURL = "http://" + getAppHostName() + ":" + getAppPort() + appsLoginURL;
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

    private static String getAppPort() {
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

    public static String getUserDataSmAdminUsername() {
        return getProperty(sUserDataSmAdminUsername, false);
    }

    public static String getUserDataSmAdminPassword() {
        return getProperty(sUserDataSmAdminPassword, false);
    }

    public static String getUserDataQaTestUserUsername() {
        return getProperty(sUserDataQaTestUserUsername, false);
    }

    public static String getUserDataQaTestUserPassword() {
        return getProperty(sUserDataQaTestUserPassword, false);
    }

    public static String getUserDataTestAsiaAmlInvUsername() {
        return getProperty(sUserDataTestAsiaAmlInvUsername, false);
    }

    public static String getUserDataTestAsiaAmlInvPassword() {
        return getProperty(sUserDataTestAsiaAmlInvPassword, false);
    }

    public static String getUserDataTestAsiaAmlSupUsername() {
        return getProperty(sUserDataTestAsiaAmlSupUsername, false);
    }

    public static String getUserDataTestAsiaAmlSupPassword() {
        return getProperty(sUserDataTestAsiaAmlSupPassword, false);
    }

    public static String getUserDataTestAsiaCddInvUsername() {
        return getProperty(sUserDataTestAsiaCddInvUsername, false);
    }

    public static String getUserDataTestAsiaCddInvPassword() {
        return getProperty(sUserDataTestAsiaCddInvPassword, false);
    }

    public static String getUserDataTestAsiaCddSupUsername() {
        return getProperty(sUserDataTestAsiaCddSupUsername, false);
    }

    public static String getUserDataTestAsiaCddSupPassword() {
        return getProperty(sUserDataTestAsiaCddSupPassword, false);
    }

    public static String getUserDataTestGlobalAdminUsername() {
        return getProperty(sUserDataTestGlobalAdminUsername, false);
    }

    public static String getUserDataTestGlobalAdminPassword() {
        return getProperty(sUserDataTestGlobalAdminPassword, false);
    }

    public static String getUserDataTestAsiaUserAdminUsername() {
        return getProperty(sUserDataTestAsiaUserAdminUsername, false);
    }

    public static String getUserDataTestAsiaUserAdminPassword() {
        return getProperty(sUserDataTestAsiaUserAdminPassword, false);
    }

    public static String getUserDataTestAsiaInvestigatorWlmUsername() {
        return getProperty(sUserDataTestAsiaInvestigatorWlmUsername, false);
    }

    public static String getUserDataTestAsiaInvestigatorWlmPassword() {
        return getProperty(sUserDataTestAsiaInvestigatorWlmPassword, false);
    }

    public static String getUserDataTestAsiaWlmSupUsername() {
        return getProperty(sUserDataTestAsiaWlmSupUsername, false);
    }

    public static String getUserDataTestAsiaWlmSupPassword() {
        return getProperty(sUserDataTestAsiaWlmSupPassword, false);
    }

    public static String getUserDataTestEuropeUserAdminUsername() {
        return getProperty(sUserDataTestEuropeUserAdminUsername, false);
    }

    public static String getUserDataTestEuropeUserAdminPassword() {
        return getProperty(sUserDataTestEuropeUserAdminPassword, false);
    }

    public static String getUserDataTestEuropeConfigAdminUsername() {
        return getProperty(sUserDataTestEuropeConfigAdminUsername, false);
    }

    public static String getUserDataTestEuropeConfigAdminPassword() {
        return getProperty(sUserDataTestEuropeConfigAdminPassword, false);
    }

    public static String getUserDataTestIndonesiaAmlInvUsername() {
        return getProperty(sUserDataTestIndonesiaAmlInvUsername, false);
    }

    public static String getUserDataTestIndonesiaAmlInvPassword() {
        return getProperty(sUserDataTestIndonesiaAmlInvPassword, false);
    }

    public static String getUserDataTestIndonesiaWlmInvUsername() {
        return getProperty(sUserDataTestIndonesiaWlmInvUsername, false);
    }

    public static String getUserDataTestEuropeAmlInvUsername() {
        return getProperty(sUserDataTestEuropeAmlInvUsername, false);
    }

    public static String getUserDataTestEuropeCddInvUsername() {
        return getProperty(sUserDataTestEuropeCddInvUsername, false);
    }

    public static String getUserDataTestEuropeWlmInvUsername() {
        return getProperty(sUserDataTestEuropeWlmInvUsername, false);
    }

    public static String getUserDataTestCoeAnalystUserName() {
        return getProperty(sUserDataTestCoeAnalystUsername, false);
    }

    public static String getUserDataTestCoeAnalyst2UserName() {
        return getProperty(sUserDataTestCoeAnalyst2Username, false);
    }

    public static String getUserDataTestCoeAnalyst3UserName() {
        return getProperty(sUserDataTestCoeAnalyst3Username, false);
    }

    public static String getUserDataTestCoeAnalyst4UserName() {
        return getProperty(sUserDataTestCoeAnalyst4Username, false);
    }

    public static String getUserDataTestCoeAnalystUserPassword() {
        return getProperty(sUserDataTestCoeAnalystPassword, false);
    }

    public static String getUserDataTestCoeInvestigatorUserName() {
        return getProperty(sUserDataTestCoeInvestigatorUsername, false);
    }

    public static String getUserDataTestCoeInvestigatorUserPassword() {
        return getProperty(sUserDataTestCoeInvestigatorPassword, false);
    }

    public static String getUserDataTestCoeSupervisorL1UserName() {
        return getProperty(sUserDataTestCoeSupervisorL1Username, false);
    }

    public static String getUserDataTestCoeSupervisorL1UserPassword() {
        return getProperty(sUserDataTestCoeSupervisorL1Password, false);
    }

    public static String getUserDataTestCoeSupervisorL2UserName() {
        return getProperty(sUserDataTestCoeSupervisorL2Username, false);
    }

    public static String getUserDataTestCoeSupervisorL2UserPassword() {
        return getProperty(sUserDataTestCoeSupervisorL2Password, false);
    }

    public static String getUserDataTestEntityAlertSupervisorUserName() {
        return getProperty(sUserDataTestEntityAlertSupervisorUsername, false);
    }

    public static String getUserDataTestEntityAlertSupervisorPassword() {
        return getProperty(sUserDataTestEntityAlertSupervisorPassword, false);
    }

    public static String getUserTFInvestigatorUserName() {
        return getProperty(sUserTFInvestigatorUserName, false);
    }

    public static String getUserTFInvestigatorPassword() {
        return getProperty(sUserTFInvestigatorPassword, false);
    }

    public static String getUserTFSeniorInvestigatorUserName() {
        return getProperty(sUserTFSeniorInvestigatorUserName, false);
    }

    public static String getUserTFSeniorInvestigatorPassword() {
        return getProperty(sUserTFSeniorInvestigatorPassword, false);
    }

    public static String getUserTFSupervisorUserName() {
        return getProperty(sUserTFSupervisorUserName, false);
    }

    public static String getSanPepInvestigatorUserName() {
        return getProperty(sSanPepInvestigatorUserName, false);
    }

    public static String getSanPepInvestigatorPassword() {
        return getProperty(sSanPepInvestigatorPassword, false);
    }

    public static String getSanPepSeniorInvestigatorUserName() {
        return getProperty(sSanPepSeniorInvestigatorUserName, false);
    }

    public static String getSanPepSeniorInvestigatorPassword() {
        return getProperty(sSanPepSeniorInvestigatorPassword, false);
    }

    public static String getSanPepSupervisorUserName() {
        return getProperty(sSanPepSupervisorUserName, false);
    }

    public static String getSanPepSupervisorPassword() {
        return getProperty(sSanPepSupervisorPassword, false);
    }

    public static String getWlmSupervisorUserName() {
        return getProperty(sWlmSupervisorUserName, false);
    }

    public static String getWlmSupervisorPassword() {
        return getProperty(sWlmSupervisorPassword, false);
    }


    public static String getUserTFSupervisorPassword() {
        return getProperty(sUserTFSupervisorPassword, false);
    }

    public static String getUserDataTestPassword() {
        return getProperty(sUserDataTestPassword, false);
    }

    public static String getServerUserName() {
        return getProperty(serverUserName, true);
    }

    public static String getServerSSHPassword() {
        return getProperty(serverSSHPassword, true);
    }

    public static String getServerHostName() {
        return getProperty(serverHostName, true);
    }

    public static String getWlmInvestigatorUserName() {
        return getProperty(sWlmInvestigatorUserName, false);
    }

    public static String getWlmInvestigatorPassword() {
        return getProperty(sWlmInvestigatorPassword, false);
    }

    public static String getWlmFincenInvestigatorUserName() {
        return getProperty(sWlmFincenInvestigatorUserName, false);
    }

    public static String getFincenInvestigatorPassword() {
        return getProperty(sWlmFincenInvestigatorPassword, false);
    }

    public static String getWlmNonMdmOnboardInvestigatorUserName() {
        return getProperty(sWlmNonMdmOnboardInvestigatorUserName, false);
    }

    public static String getWlmNonMdmAbsInvestigatorUserName() {
        return getProperty(sWlmNonMdmAbsInvestigatorUserName, false);
    }

    public static String getWlmNonMdmOnboardInvestigatorPassword() {
        return getProperty(sWlmNonMdmOnboardInvestigatorPassword, false);
    }

    public static String getWlmNonMdmAbsInvestigatorPassword() {
        return getProperty(sWlmNonMdmAbsInvestigatorPassword, false);
    }

    public static String getWlmRealtimeInvestigatorUserName() {
        return getProperty(sWlmRealtimeInvestigatorUserName, false);
    }

    public static String getWlmRealtimeInvestigatorPassword() {
        return getProperty(sWlmRealtimeInvestigatorPassword, false);
    }

    public static String getWlmFincenSupervisorUserName() {
        return getProperty(sWlmFincenSupervisorUserName, false);
    }

    public static String getFincenSupervisorPassword() {
        return getProperty(sWlmFincenSupervisorPassword, false);
    }

    public static String getWlmNonMdmOnboardSupervisorUserName() {
        return getProperty(sWlmNonMdmOnboardSupervisorUserName, false);
    }

    public static String getWlmNonMdmOnboardSupervisorPassword() {
        return getProperty(sWlmNonMdmOnboardSupervisorPassword, false);
    }

    public static String getWlmNonMdmAbsSupervisorUserName() {
        return getProperty(sWlmNonMdmAbsSupervisorUserName, false);
    }

    public static String getWlmNonMdmAbsSupervisorPassword() {
        return getProperty(sWlmNonMdmAbsSupervisorPassword, false);
    }

    public static String getWlmRealtimeSupervisorUserName() {
        return getProperty(sWlmRealtimeSupervisorUserName, false);
    }

    public static String getWlmRealtimeSupervisorPassword() {
        return getProperty(sWlmRealtimeSupervisorPassword, false);
    }


    public static String getWlmNonMdmAbsServiceCenterUserName() {
        return getProperty(sWlmNonMdmAbsServiceCenterUserName, false);
    }

    public static String getWlmNonMdmAbsServiceCenterPassword() {
        return getProperty(sWlmNonMdmAbsServiceCenterPassword, false);
    }

    public static String getWlmNonMdmOnboardServiceCenterUserName() {
        return getProperty(sWlmNonMdmOnboardServiceCenterUserName, false);
    }

    public static String getWlmNonMdmOnboardServiceCenterPassword() {
        return getProperty(sWlmNonMdmOnboardServiceCenterPassword, false);
    }

    public static String getWlmFincenServiceCenterUserName() {
        return getProperty(sWlmFincenServiceCenterUserName, false);
    }

    public static String getWlmFincenServiceCenterPassword() {
        return getProperty(sWlmFincenServiceCenterPassword, false);
    }

    public static String getWlmRealtimeServiceCenterUserName() {
        return getProperty(sWlmRealtimeServiceCenterUserName, false);
    }

    public static String getWlmRealtimeServiceCenterPassword() {
        return getProperty(sWlmRealtimeServiceCenterPassword, false);
    }

}

