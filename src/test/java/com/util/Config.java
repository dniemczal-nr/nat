package com.util;

import java.io.File;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URLClassLoader;
import java.util.Locale;
import java.util.ResourceBundle;

import static com.util.Constants.*;

public class Config {

    private static final String appHostName = System.getProperty(appHostnameKey);
    private static final String appPort = System.getProperty(appPortKey);
    private static final String appTestEnvironment = System.getProperty(appTestEnvironmentKey, sDefaultTestEnvironment);
    private static String properties = sDefaultPropertyFilePath;
    private static ResourceBundle bundle;

    public static void setCustomPropertiesFileName() {
        String customPropertiesFilePath = "src/test/resources/config/";
        if (!appTestEnvironment.equals(sDefaultTestEnvironment)) {
            properties = customPropertiesFilePath + "environment_" + appTestEnvironment;
        }
    }

    private static ResourceBundle getResourceBundle() {
        System.out.println(appTestEnvironment);
        setCustomPropertiesFileName();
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
            value = bundle.getString(getAppHostName() + "." + s);
            System.out.println("Property Loaded: '" + getAppHostName() + "." + s + "=" + value + "'");
        } else {
            value = bundle.getString(s);
            System.out.println("Property Loaded: '" + s + "=" + value + "'");
        }
        return value;
    }

    public static String getLoginURL() {
        String loginURL = "https://" + getAppHostName() + ":" + getAppPort() + appsLoginURL;
        System.out.println("Login URL: " + loginURL);
        return loginURL;
    }

    public static String getLogoutURL() {
        String logoutURL = "https://" + getAppHostName() + ":" + getAppPort() + appsLogoutURL;
        System.out.println("Logout URL: " + logoutURL);
        return logoutURL;
    }

    public static String getAcquisitionFolderOnBatchServerPath() {
        return sAcquisitionFolderOnBatchServerPath;
    }

    public static String getBatchwatchFolderOnBatchServerPath() {
        return sBatchwatchFolderOnBatchServerPath;
    }

    public static String getAcquisitionWaitingFolderOnBatchServerPath() {
        return sAcquisitionWaitingFolderOnBatchServerPath;
    }

    public static String getWlmConfigFolderOnAppServerPath() {
        return sWlmConfigFolderOnAppServerPath;
    }

    public static String getAcquisitionDoneFolderOnBatchServerPath() {
        return sAcquisitionDoneFolderOnBatchServerPath;
    }

    public static String getAcquisitionBadFolderOnBatchServerPath() {
        return sAcquisitionBadFolderOnBatchServerPath;
    }

    public static String getTransactionTestFilesPath() {
        return sTransactTestFilesPath + File.separator + appTestEnvironment;
    }

    public static String getCustomerTestFilesPath() {
        return sCustomerTestFilesPath + File.separator + appTestEnvironment;
    }

    public static String getAccountTestFilesPath() {
        return sAccountTestFilesPath + File.separator + appTestEnvironment;
    }

    public static String getCustomerAccountLinkTestFilesPath() {
        return sCustomerAccountLinkTestFilesPath + File.separator + appTestEnvironment;
    }

    public static String getBatchwatchCustomerTestFilesPath() {
        return sBatchwatchCustomerTestFilesPath;
    }

    public static String getTestDataAcquisitionFolderPath() {
        return sTestDataAcquisitionFolderPath;
    }

    public static String getSqlQueriesFolderPath() {
        return sSqlQueriesFolderPath;
    }

    public static String getTestDataFolderPath() {
        return sTestDataFolderPath;
    }

    public static String getStandardListsFolderPath() {
        return sStandardListsFolderPath;
    }

    public static String getGroupsTestFilesFolderPath() {
        return sGroupsTestFilesFolderPath;
    }

    public static String getUsersTestFilesFolderPath() {
        return sUsersTestFilesFolderPath;
    }

    public static String getAttachmentsTestFilesFolderPath() {
        return sAttachmentsTestFilesFolderPath;
    }

    public static String getRealTimeMessagesFolderPath() {
        return sRealTimeMessagesFolderPath;
    }

    public static String getWlmConfigFolderPath() {
        return sWlmConfigFolderPath;
    }

    public static String getProjectName() {
        return getProperty(sProjectName, false);
    }

    public static String getDBConnectString() {
        return getProperty(sDefaultDBConnectionString, false);
    }

    public static String getDBUserName() {
        return getProperty(sDBUsername, false);
    }

    public static String getDBPassword() {
        return getProperty(sDBPassword, false);
    }

    public static String getAutoTestDBConnectString() {
        return getProperty(sAutoTestDBConnectionString, false);
    }

    public static String getAutoTestDBUserName() {
        return getProperty(sAutoTestDBUsername, false);
    }

    public static String getAutoTestDBPassword() {
        return getProperty(sAutoTestDBPassword, false);
    }

    public static String getProcServerHost() {
        return getProperty(sProcServerHost, false);
    }

    public static String getRtServerHost() {
        return getProperty(sRtServerHost, false);
    }

    public static String getDBDriverName() {
        return getProperty(Constants.sDBDriverName, false);
    }

    public static String getRestApiLoginName() {
        return getProperty(sRestApiLoginName, false);
    }

    public static String getRestApiPassword() {
        return getProperty(sRestApiPassword, false);
    }

    public static String getRestApiEnvironment() {
        return getProperty(sRestApiPassword, false);
    }

    public static String getRestApiUrlToGetToken() {
        return getProperty(sRestApiUrlToGetToken, false);

    }

    public static String getRestApiUrlToProcessRtMessage() {
        return getProperty(sRestApiUrlToProcessRtMessage, false);
    }

    public static String getAppHostName() {
        return appHostName != null ? appHostName : getProperty(sAppHostName, false);
    }

    public static String getAppPort() {
        return appPort != null ? appPort : getProperty(sAppPort, false);
    }


    public static String getSvnUsername() {
        return getProperty(sSVNUsername, false);
    }

    public static String getSvnPassword() {
        return getProperty(sSVNPassword, false);
    }

    public static String getSvnBatchwatchCustomersFileDirectory() {
        return sSvnBatchwatchCustomersFileDirectory;
    }

    public static String getSvnAutomationTestsWorkspaceDirectory() {
        return sSvnAutomationTestsWorkspaceDirectory + File.separator + appTestEnvironment;
    }

    public static String getSvnSqlFilesDirectory() {
        return sSvnSqlFilesDirectory;
    }

    public static String getSvnTestUsersDirectory() {
        return sSvnTestUsersDirectory;
    }

    public static String getSvnCustomersFileDirectory() {
        return sSvnCustomersFileDirectory;
    }

    public static String getSvnRealTimeTestMessagesDirectory() {
        return sSvnRealTimeTestMessagesDirectory;
    }

    public static String getUserDataAdminUsername() {
        return getProperty(sUserDataAdminUsername, false);
    }

    public static String getUserDataAdminPassword() {
        return getProperty(sUserDataAdminPassword, false);
    }

    public static String getUserDataDefaultPassword() {
        return getProperty(sUserDataDefaultPassword, false);
    }

    public static String getAppServerUserName() {
        return getProperty(sAppServerUserName, false);
    }

    public static String getAppServerHost() {
        return getProperty(sAppHostName, false);
    }

    public static String getAppServerPort() {
        return getProperty(sAppServerPort, false);
    }

    public static String getBatchServerUserName(int batchServerNo) {
        switch (batchServerNo) {
            case 2:
                return getProperty(sBatchServerUserName2, false);
            case 1:
            default:
                return getProperty(sBatchServerUserName, false);
        }
    }

    public static String getBatchServerHost(int batchServerNo) {
        switch (batchServerNo) {
            case 2:
                return getProperty(sBatchServerHost2, false);
            case 1:
            default:
                return getProperty(sBatchServerHost, false);
        }
    }

    public static String getBatchServerPrivateKeyLocalPath(int batchServerNo) {
        switch (batchServerNo) {
            case 2:
                return getProperty(sBatchServerPrivateKeyLocalPath2, false);
            case 1:
            default:
                return getProperty(sBatchServerPrivateKeyLocalPath, false);
        }
    }

    public static String getBatchServerPort(int batchServerNo) {
        switch (batchServerNo) {
            case 2:
                return getProperty(sBatchServerPort2, false);
            case 1:
            default:
                return getProperty(sBatchServerPort, false);
        }
    }

    public static String getFullHostname(String host) {
        switch (host) {
            case "BATCH":
                return getBatchServerHost(0);
            case "MQ":
                return getMqServerHost();
            default:
                return null;
        }
    }

    private static String getMqServerHost() {
        return getProperty(sMqServerHost, false);
    }

    public static String getMqPort() {
        return getProperty(sMqPort, false);
    }

    public static String getWlmImiCibOutputOneQueueName() {
        return getProperty(sWlmImiCibOutputOneQueueName, false);
    }

    public static String getWlmHoOutputOneQueueName() {
        return getProperty(sWlmHoOutputOneQueueName, false);
    }

    public static String getMqChannel() {
        return getProperty(sMqChannel, false);
    }

    public static String getQManager() {
        return getProperty(sQManager, false);
    }

    public static String getMqUserId() {
        return getProperty(sMqUserId, false);
    }

    public static String getMqUserPassword() {
        return getProperty(sMqUserPassword, false);
    }

    public static String getWlmImiCibInputQueueName() {
        return getProperty(sWlmImiCibInputQueueName, false);
    }

    public static String getSoapUsername() {
        return getProperty(sSoapUsername, false);
    }

    public static String getSoapPassword() {
        return getProperty(sSoapPassword, false);
    }

    public static String getSoapServerHost() {
        return getProperty(sSoapServerHost, false);
    }

    public static String getPulsarServerHost() {
        return getProperty(sPulsarServerHost, false);
    }

}