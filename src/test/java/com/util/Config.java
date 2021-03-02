package com.util;

import java.io.File;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URLClassLoader;
import java.util.Locale;
import java.util.ResourceBundle;

import static com.util.Constants.*;
import static com.util.Constants.sDBDriverName;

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

    public static String getLogoutURL() {
        String logoutURL = "http://" + appHostName + ":" + getAppPort() + appsLogoutURL;
        System.out.println("Logout URL: " + logoutURL);
        return logoutURL;
    }

    public static String getDBConnectString() {
        return getProperty(sDBConnectionString, false);
    }

    public static String getDBUserName() {
        return getProperty(sDBUsername, false);
    }

    public static String getDBPassword() {
        return getProperty(sDBPassword, false);
    }

    public static String getDBDriverName() {
        return getProperty(sDBDriverName, false);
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

    public static String getUserDataAdminCoreUsername() {
        return getProperty(sUserDataAdminCoreUsername, false);
    }

    public static String getUserDataAdminCorePassword() {
        return getProperty(sUserDataAdminCorePassword, false);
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

    public static String getUserDataTestCoeAnalystUserPassword() {
        return getProperty(sUserDataTestCoeAnalystPassword, false);
    }

    public static String getUserDataTestCoeInvestigatorUserName() {
        return getProperty(sUserDataTestCoeInvestigatorUsername, false);
    }

    public static String getUserDataTestCoeInvestigatorUserPassword() {
        return getProperty(sUserDataTestCoeInvestigatorPassword, false);
    }

    public static String getUserDataTestCoeInvestigator2UserName() {
        return getProperty(sUserDataTestCoeInvestigator2Username, false);
    }

    public static String getUserDataTestCoeInvestigator2UserPassword() {
        return getProperty(sUserDataTestCoeInvestigator2Password, false);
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

    public static String getUserDataTestEntityQaAnalystUserName() {
        return getProperty(sUserDataTestEntityQaAnalystUsername, false);
    }

    public static String getUserDataTestEntityQaAnalystPassword() {
        return getProperty(sUserDataTestEntityQaAnalystPassword, false);
    }

    public static String getUserDataTestCoeQaAnalystUserName() {
        return getProperty(sUserDataTestCoeQaAnalystUsername, false);
    }

    public static String getUserDataTestCoeQaAnalystPassword() {
        return getProperty(sUserDataTestCoeQaAnalystPassword, false);
    }

    public static String getUserDataTestCddInvestigatorUserName() {
        return getProperty(sUserDataTestCddInvestigatorUsername, false);
    }

    public static String getUserDataTestCddInvestigatorUserPassword() {
        return getProperty(sUserDataTestCddInvestigatorPassword, false);
    }

    public static String getUserDataTestCddAmloUserName() {
        return getProperty(sUserDataTestCddAmloUsername, false);
    }

    public static String getUserDataTestCddAmloUserPassword() {
        return getProperty(sUserDataTestCddAmloPassword, false);
    }

    public static String getUserDataTestCddInvestigatorCddQueuesUserName() {
        return getProperty(sUserDataTestCddInvestigatorCddQueuesUsername, false);
    }

    public static String getUserDataTestCddInvestigatorCddQueuesUserPassword() {
        return getProperty(sUserDataTestCddInvestigatorCddQueuesPassword, false);
    }

    public static String getUserDataTestCddInvestigatorOddQueuesUserName() {
        return getProperty(sUserDataTestCddInvestigatorOddQueuesUsername, false);
    }

    public static String getUserDataTestCddInvestigatorOddQueuesUserPassword() {
        return getProperty(sUserDataTestCddInvestigatorOddQueuesPassword, false);
    }

    public static String getUserDataTestAmlAlertAnalystUserName() {
        return getProperty(sUserDataTestAmlAlertAnalystUsername, false);
    }

    public static String getUserDataTestAmlAlertAnalystUserPassword() {
        return getProperty(sUserDataTestAmlAlertAnalystUserPassword, false);
    }

    public static String getUserDataTestAmlEntityInvestigatorUserName() {
        return getProperty(sUserDataTestAmlEntityInvestigatorUsername, false);
    }

    public static String getUserDataTestAmlEntityInvestigatorUserPassword() {
        return getProperty(sUserDataTestAmlEntityInvestigatorPassword, false);
    }

    public static String getUserDataTestAmlEntityAlertSupervisorUserName() {
        return getProperty(sUserDataTestAmlEntityAlertSupervisorUsername, false);
    }

    public static String getUserDataTestAmlEntityAlertSupervisorUserPassword() {
        return getProperty(sUserDataTestAmlEntityAlertSupervisorUserPassword, false);
    }

    public static String getUserDataTestItAdminUserName() {
        return getProperty(sUserDataTestItAdminUsername, false);
    }

    public static String getUserDataTestItAdminUserPassword() {
        return getProperty(sUserDataTestItAdminUserPassword, false);
    }

    public static String getUserDataTestAmlAlertSupervisorUserName() {
        return getProperty(sUserDataTestAmlAlertSupervisorUsername, false);
    }

    public static String getUserDataTestAmlAlertSupervisorUserPassword() {
        return getProperty(sUserDataTestAmlAlertSupervisorUserPassword, false);
    }

    public static String getUserDataTestEntityAlertSupervisorUserName() {
        return getProperty(sUserDataTestEntityAlertSupervisorUsername, false);
    }

    public static String getUserDataTestEntityAlertSupervisorUserPassword() {
        return getProperty(sUserDataTestEntityAlertSupervisorUserPassword, false);
    }

    public static String getUserDataTestGroupComplianceUserName() {
        return getProperty(sUserDataTestGroupComplianceUsername, false);
    }

    public static String getUserDataTestGroupComplianceUserPassword() {
        return getProperty(sUserDataTestGroupComplianceUserPassword, false);
    }

    public static String getUserDataTestAmlEntityQaAnalystUserName() {
        return getProperty(sUserDataTestAmlEntityQaAnalystUserName, false);
    }

    public static String getUserDataTestAmlEntityQaAnalystUserPassword() {
        return getProperty(sUserDataTestAmlEntityQaAnalystUserPassword, false);
    }

    public static String getUserDataTestCddEntityQaAnalystUserName() {
        return getProperty(sUserDataTestCddEntityQaAnalystUserName, false);
    }

    public static String getUserDataTestCddEntityQaAnalystUserPassword() {
        return getProperty(sUserDataTestCddEntityQaAnalystUserPassword, false);
    }

    public static String getUserDataTestAmlCoeQaAnalystUserName() {
        return getProperty(sUserDataTestAmlCoeQaAnalystUsername, false);
    }

    public static String getUserDataTestAmlCoeQaAnalystUserPassword() {
        return getProperty(sUserDataTestAmlCoeQaAnalystUserPassword, false);
    }

    public static String getUserDataTestCddEntityAlertSupervisorUserName() {
        return getProperty(sUserDataTestCddEntityAlertSupervisorUsername, false);
    }

    public static String getUserDataTestCddEntityAlertSupervisorPassword() {
        return getProperty(sUserDataTestCddEntityAlertSupervisorUserPassword, false);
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
}