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

    public static String getUserDataInvestigatorN1EnUsername() {
        return getProperty(sUserDataInvestigatorN1EnUsername, false);
    }

    public static String getUserDataInvestigatorN1EnPassword() {
        return getProperty(sUserDataInvestigatorN1EnPassword, false);
    }

    public static String getUserDataInvestigatorN2EnUsername() {
        return getProperty(sUserDataInvestigatorN2EnUsername, false);
    }

    public static String getUserDataInvestigatorN2EnPassword() {
        return getProperty(sUserDataInvestigatorN2EnPassword, false);
    }

    public static String getUserDataAdministrateurUtilisateurUsername() {
        return getProperty(sUserDataAdministrateurUtilisateurUsername, false);
    }

    public static String getUserDataAdministrateurUtilisateurPassword() {
        return getProperty(sUserDataAdministrateurUtilisateurPassword, false);
    }

    public static String getUserDataAuditeurUsername() {
        return getProperty(sUserDataAuditeurUsername, false);
    }

    public static String getUserDataAuditeurPassword() {
        return getProperty(sUserDataAuditeurPassword, false);
    }

    public static String getUserDataAdministrateurItUsername() {
        return getProperty(sUserDataAdministrateurItUsername, false);
    }

    public static String getUserDataAdministrateurItPassword() {
        return getProperty(sUserDataAdministrateurItPassword, false);
    }

    public static String getUserDataAdministrateurSfUsername() {
        return getProperty(sUserDataAdministrateurSfUsername, false);
    }

    public static String getUserDataAdministrateurSfPassword() {
        return getProperty(sUserDataAdministrateurSfPassword, false);
    }

    public static String getUserDataAdministrateurSiUsername() {
        return getProperty(sUserDataAdministrateurSiUsername, false);
    }

    public static String getUserDataAdministrateurSiPassword() {
        return getProperty(sUserDataAdministrateurSiPassword, false);
    }
}