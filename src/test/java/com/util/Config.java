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

    public static String getLogoutURL() {
        String logoutURL = "http://" + appHostName + ":" + getAppPort() + appsLogoutURL;
        System.out.println("Logout URL: " + logoutURL);
        return logoutURL;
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

    public static String getUserDataGroupSupervisorUsername() {
        return getProperty(sUserDataGroupSupervisorUsername, false);
    }

    public static String getUserDataGroupSupervisorPassword() {
        return getProperty(sUserDataGroupSupervisorPassword, false);
    }

    public static String getUserDataSuperuserUsername() {
        return getProperty(sUserDataSuperuserUsername, false);
    }

    public static String getUserDataSuperuserPassword() {
        return getProperty(sUserDataSuperuserPassword, false);
    }

    public static String getUserDataInvestigatorUsername() {
        return getProperty(sUserDataInvestigatorUsername, false);
    }

    public static String getUserDataInvestigatorPassword() {
        return getProperty(sUserDataInvestigatorPassword, false);
    }
    public static String getUserDataCcInvestigatorUsername() {
        return getProperty(sUserDataCcInvestigatorUsername, false);
    }

    public static String getUserDataCcInvestigatorPassword() {
        return getProperty(sUserDataCcInvestigatorPassword, false);
    }

    public static String getUserDataCddWlmInvestigatorUsername() {
        return getProperty(sUserDataCddWlmInvestigatorUsername, false);
    }

    public static String getUserDataCddWlmInvestigatorPassword() {
        return getProperty(sUserDataCddWlmInvestigatorPassword, false);
    }

    public static String getUserDataSupervisorUsername() {
        return getProperty(sUserDataSupervisorUsername, false);
    }

    public static String getUserDataSupervisorPassword() {
        return getProperty(sUserDataSupervisorPassword, false);
    }

}