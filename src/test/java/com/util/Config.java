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

    public static String getProjectsharePath() {
        return getProperty(sProjectsharePath, false);
    }

    public static String getProjectsharePassword() {
        return getProperty(sProjectsharePassword, false);
    }

    public static String getProjectshareUsername() {
        return getProperty(sProjectshareUsername, false);
    }

    public static String getProjectshareURL() {
        String loginURL = "http://" + getProjectshareUsername() + ":" + getProjectsharePassword() + "@" + getProjectsharePath();
        System.out.println("Login URL: " + loginURL);
        return loginURL;
    }

    public static String getProjectName() {
        return getProperty(sProjectName, false);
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

    public static String getUserDataQualityAssuranceLocalUsername() {
        return getProperty(sUserDataQualityAssuranceLocalUsername, false);
    }

    public static String getUserDataAmlOfficerHeadOfficeUsername() {
        return getProperty(sUserDataAmlOfficerHeadOfficeUsername, false);
    }

    public static String getUserDataAmlAnalystPassword() {
        return getProperty(sUserDataAmlAnalystPassword, false);
    }

    public static String getUserDataAmlOfficerPassword() {
        return getProperty(sUserDataAmlOfficerPassword, false);
    }

    public static String getUserDataAmlGovernancePassword() {
        return getProperty(sUserDataAmlGovernancePassword, false);
    }

    public static String getUserDataReviewerPassword() {
        return getProperty(sUserDataReviewerPassword, false);
    }

    public static String getUserDataGeneralManagerPassword() {
        return getProperty(sUserDataGeneralManagerPassword, false);
    }

    public static String getUserDataAmlGovernance2Password() {
        return getProperty(sUserDataAmlGovernance2Password, false);
    }

    public static String getUserDataGroupDelegatePassword() {
        return getProperty(sUserDataGroupDelegatePassword, false);
    }

    public static String getUserDataQualityAssurancePassword() {
        return getProperty(sUserDataQualityAssurancePassword, false);
    }

    public static String getSmbdBinDirectory() {
        return getProperty(sSmbdBinDirectory, false);
    }

    public static String getSmbdAcquisitionFolder() {
        return getProperty(sSmbdAcquisitionFolder, false);
    }

    public static String getQaBatchSwiftMessagesDirectory() {
        return getProperty(sQaBatchSwiftMessagesDirectory, false);
    }

    public static String getSmbdHostname() {
        return getProperty(sSmbdHostname, false);
    }

    public static String getSmbdUsername() {
        return getProperty(sSmbdUsername, false);
    }

    public static String getHortonworksHostname() {
        return getProperty(sHortonworksHostname, false);
    }

    public static String getHortonworksCbTransactions() {
        return getProperty(sHortonworksCbTransactions, false);
    }

    public static String getHortonworksDsTransactions() {
        return getProperty(sHortonworksDsTransactions, false);
    }

    public static String getHortonworksScripts() {
        return getProperty(sHortonworksScripts, false);
    }

    public static String getHortonworksDsScripts() {
        return getProperty(sHortonworksDsScripts, false);
    }

    public static String getSmbdPassword() {
        return getProperty(sSmbdPassword, false);
    }

    public static String getSmbdPublicKey() {
        return getProperty(sSmbdPublicKey, false);
    }

    public static String getLocalDataGenerationPath() {
        return getProperty(sLocalDataGenerationPath, false);
    }

    public static String getDoneFolderPath() {
        return getProperty(sDoneFolderPath, false);
    }

    public static String getWaitingFolder() {
        return getProperty(sWaitingFolder, false);
    }

    public static String getBadFolderPath() {
        return getProperty(sBadFolderPath, false);
    }
}