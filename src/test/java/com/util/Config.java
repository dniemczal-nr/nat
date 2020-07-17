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
    private static final String gridUrl = System.getProperty(gridUrlKey);
    private static final String headlessMode = System.getProperty(headlessKey);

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

    public static String getSvnUsername() {
        return getProperty(sSVNUsername, false);
    }

    public static String getSvnPassword() {
        return getProperty(sSVNPassword, false);
    }

    public static String getSvnMessageDirectory() {
        return getProperty(sSVNMessageDirectory, false);
    }

    public static String getSvnSmbdTestdataDirectory() {
        return getProperty(sSvnSmbdTestdataDirectory, false);
    }

    public static String getNordeaQaUsername() {
        return getProperty(sNordeaQaUsername, false);
    }

    public static String getNordeaQaPassword() {
        return getProperty(sNordeaQaPassword, false);
    }

    public static String getNordeaQaBatchWatchlistDirectory() {
        return getProperty(sNordeaQaBatchWatchlistDirectory, true);
    }

    public static String getNordeaQaUiHostname() {
        return getProperty(sNordeaQaUiHostname, false);
    }

    public static String getNordeaQaUiNorkomLogDirectory() {
        return getProperty(sNordeaQaUiNorkomLogDirectory, false);
    }

    public static String getNordeaQaBatchHostname() {
        return getProperty(sNordeaQaBatchHostname, true);
    }

    public static String getNordeaHostname() {
        return getProperty(sNordeaHostname, true);
    }

    public static String getNordeaQaBatchSwiftMessagesDirectory() {
        return getProperty(sNordeaQaBatchSwiftMessagesDirectory, true);
    }

    public static String getNordeaQaBatchSepaMessagesDirectory() {
        return getProperty(sNordeaQaBatchSepaMessagesDirectory, true);
    }

    public static String getUserDataAdminUsername() {
        return getProperty(sUserDataAdminUsername, false);
    }

    public static String getUserDataAdminPassword() {
        return getProperty(sUserDataAdminPassword, false);
    }

    public static String getUserDataQaAmlInvestigatorUsername() {
        return getProperty(sUserDataQaAmlInvestigatorUsername, false);
    }

    public static String getUserDataQaAmlInvestigatorPassword() {
        return getProperty(sUserDataQaAmlInvestigatorPassword, false);
    }

    public static String getUserDataMlroUsername() {
        return getProperty(sUserDataMlroUsername, false);
    }

    public static String getUserDataMlroPassword() {
        return getProperty(sUserDataMlroPassword, false);
    }

    public static String getUserDataQaAmlSupervisorUsername() {
        return getProperty(sUserDataQaAmlSupervisorUsername, false);
    }

    public static String getUserDataQaAmlSupervisorPassword() {
        return getProperty(sUserDataQaAmlSupervisorPassword, false);
    }

    public static String getUserDataQaAmlReadOnlyUsername() {
        return getProperty(sUserDataQaAmlReadOnlyUsername, false);
    }

    public static String getUserDataQaAmlReadOnlyPassword() {
        return getProperty(sUserDataQaAmlReadOnlyPassword, false);
    }

    public static String getUserDataQaAmlQualityAssuranceUsername() {
        return getProperty(sUserDataQaAmlQualityAssuranceUsername, false);
    }

    public static String getUserDataQaAmlQualityAssurancePassword() {
        return getProperty(sUserDataQaAmlQualityAssurancePassword, false);
    }

    public static String getUserDataQaAmlSystemAdministrationUsername() {
        return getProperty(sUserDataQaAmlSystemAdministrationUsername, false);
    }

    public static String getUserDataQaAmlSystemAdministrationPassword() {
        return getProperty(sUserDataQaAmlSystemAdministrationPassword, false);
    }

    public static String getUserDataQaAmlUserAdministrationUsername() {
        return getProperty(sUserDataQaAmlUserAdministrationUsername, false);
    }

    public static String getUserDataQaAmlUserAdministrationPassword() {
        return getProperty(sUserDataQaAmlUserAdministrationPassword, false);
    }

    public static String getUserDataQaAmlAdministrationRoleUsername() {
        return getProperty(sUserDataQaAmlAdministrationRoleUsername, false);
    }

    public static String getUserDataQaAmlAdministrationRolePassword() {
        return getProperty(sUserDataQaAmlAdministrationRolePassword, false);
    }

    public static String getUserDataQaAmlEnterpriseInvestigationAdministratorUsername() {
        return getProperty(sUserDataQaAmlEnterpriseInvestigationAdministratorUsername, false);
    }

    public static String getUserDataQaAmlEnterpriseInvestigationAdministratorPassword() {
        return getProperty(sUserDataQaAmlEnterpriseInvestigationAdministratorPassword, false);
    }

    public static String getUserDataQaAmlScenarioManagerUsername() {
        return getProperty(sUserDataQaAmlScenarioManagerUsername, false);
    }

    public static String getUserDataQaAmlScenarioManagerPassword() {
        return getProperty(sUserDataQaAmlScenarioManagerPassword, false);
    }

    public static String getUserDataQaAmlNordeaLocalAdministratorUsername() {
        return getProperty(sUserDataQaAmlNordeaLocalAdministratorUsername, false);
    }

    public static String getUserDataQaAmlNordeaLocalAdministratorPassword() {
        return getProperty(sUserDataQaAmlNordeaLocalAdministratorPassword, false);
    }

    public static String getUserDataQaAmlGroupCroRoleUsername() {
        return getProperty(sUserDataQaAmlGroupCroRoleUsername, false);
    }

    public static String getUserDataQaAmlGroupCroRolePassword() {
        return getProperty(sUserDataQaAmlGroupCroRolePassword, false);
    }

    public static String getUserDataQaAmlCommandAndControlReportBuilderUsername() {
        return getProperty(sUserDataQaAmlCommandAndControlReportBuilderUsername, false);
    }

    public static String getUserDataQaAmlCommandAndControlReportBuilderPassword() {
        return getProperty(sUserDataQaAmlCommandAndControlReportBuilderPassword, false);
    }

    public static String getUserDataQaAmlCommandAndControlAdministratorUsername() {
        return getProperty(sUserDataQaAmlCommandAndControlAdministratorUsername, false);
    }

    public static String getUserDataQaAmlCommandAndControlAdministratorPassword() {
        return getProperty(sUserDataQaAmlCommandAndControlAdministratorPassword, false);
    }

    public static String getUserDataQaAmlScenarioManagerListsDenmarkUsername() {
        return getProperty(sUserDataQaAmlScenarioManagerListsDenmarkUsername, false);
    }

    public static String getUserDataQaAmlScenarioManagerListsDenmarkPassword() {
        return getProperty(sUserDataQaAmlScenarioManagerListsDenmarkPassword, false);
    }

    public static String getUserDataWlmRtL1Investigator4EyesOnUsername() {
        return getProperty(sUserDataWlmRtL1Investigator4EyesOnUsername, false);
    }

    public static String getUserDataWlmRtL1Investigator4EyesOnPassword() {
        return getProperty(sUserDataWlmRtL1Investigator4EyesOnPassword, false);
    }

    public static String getUserDataWlmRtL1Investigator4EyesOffUsername() {
        return getProperty(sUserDataWlmRtL1Investigator4EyesOffUsername, false);
    }

    public static String getUserDataWlmRtL1Investigator4EyesOffPassword() {
        return getProperty(sUserDataWlmRtL1Investigator4EyesOffPassword, false);
    }

    public static String getUserDataWlmRtL1Investigator4EyesRequiredUsername() {
        return getProperty(sUserDataWlmRtL1Investigator4EyesRequiredUsername, false);
    }

    public static String getUserDataWlmRtL1Investigator4EyesRequiredPassword() {
        return getProperty(sUserDataWlmRtL1Investigator4EyesRequiredPassword, false);
    }

    public static String getUserDataWlmRtL1SupervisorUsername() {
        return getProperty(sUserDataWlmRtL1SupervisorUsername, false);
    }

    public static String getUserDataWlmRtL1SupervisorPassword() {
        return getProperty(sUserDataWlmRtL1SupervisorPassword, false);
    }

    public static String getNordeaDevHostname() {
        return getProperty(sNordeaDevHostname, true);
    }

    public static String getNordeaDevBatchSwiftMessagesDirectory() {
        return getProperty(sNordeaDevBatchSwiftMessagesDirectory, true);
    }

    public static String getNordeaDevBatchSepaMessagesDirectory() {
        return getProperty(sNordeaDevBatchSepaMessagesDirectory, true);
    }

    public static String getNordeaSmbdAcquisitionFolder() {
        return getProperty(sNordeaSmbdAcquisitionFolder, false);
    }

    public static String getNordeaSmbdBinDirectory() {
        return getProperty(sNordeaSmbdBinDirectory, false);
    }

    public static String getNordeaSmbdHostname() {
        return getProperty(sNordeaSmbdHostname, false);
    }

    public static String getNordeaSmbdUsername() {
        return getProperty(sNordeaSmbdUsername, false);
    }

    public static String getNordeaSmbdPassword() {
        return getProperty(sNordeaSmbdPassword, false);
    }

    public static String getGridUrl() {
        return gridUrl;
    }

    public static String getHeadlessMode() {
        return headlessMode;
    }
}