package com.util;

import java.io.*;
import java.net.*;
import java.util.*;

import static com.util.Constants.*;

public class Config {

    private static final String appHostName = System.getProperty(appHostnameKey);
    private static final String appPort = System.getProperty(appPortKey);
    private static final String appTestEnvironment = System.getProperty(appTestEnvironmentKey, sDefaultTestEnvironment);
    private static final String jenkinsBuildInfo = System.getProperty(jenkinsBuildInfoKey,
            "jenkins_build_info_not_provided" + System.currentTimeMillis());
    private static String properties = sDefaultPropertyFilePath;
    private static ResourceBundle bundle;

    public static void setCustomPropertiesFileName() {
        String customPropertiesFilePath = "src/test/resources/config/";
        if (!appTestEnvironment.equals(sDefaultTestEnvironment)) {
            properties = customPropertiesFilePath + "environment_" + appTestEnvironment;
        }
    }

    private static ResourceBundle getResourceBundle() {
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

    public static String getAppTestEnvironment() {
        return appTestEnvironment;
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
        String loginURL = "http://" + getAppHostName() + ":" + getAppPort() + appsLoginURL;
        System.out.println("Login URL: " + loginURL);
        return loginURL;
    }

    public static String getLogoutURL() {
        String logoutURL = "http://" + getAppHostName() + ":" + getAppPort() + appsLogoutURL;
        System.out.println("Logout URL: " + logoutURL);
        return logoutURL;
    }

    public static String getVersionURL() {
        String versionUrl = "http://" + getAppHostName() + ":" + getAppPort() + appsVersionURL;
        System.out.println("Version URL: " + versionUrl);
        return versionUrl;
    }

    public static String getAcquisitionFolderOnBatchServerPath() {
        return sAcquisitionFolderOnBatchServerPath;
    }

    public static String getBatchwatchFolderOnBatchServerPath() {
        return sBatchwatchFolderOnBatchServerPath;
    }

    public static String getSmbdConfigFolderOnSmbdServerPath() {
        return sSmbdConfigOnSmbdServerPath;
    }

    public static String getSmbdBinOnSmbdServerPath() {
        return sSmbdBinOnSmbdServerPath;
    }

    public static String getAcquisitionWaitingFolderOnBatchServerPath() {
        return sAcquisitionWaitingFolderOnBatchServerPath;
    }

    public static String getDetectionTestFilesPath() {
        return sDetectionTestFilesFolderPath;
    }

    public static String getBatchTestFilesPath() {
        return sBatchTestFilesFolderPath;
    }

    public static String getAcquisitionDoneFolderOnBatchServerPath() {
        return sAcquisitionDoneFolderOnBatchServerPath;
    }

    public static String getAcquisitionBadFolderOnBatchServerPath() {
        return sAcquisitionBadFolderOnBatchServerPath;
    }

    public static String getTransactionTestFilesPath() {
        return getEnvironmentFolderPath() + sTransactTestFilesPath;
    }

    public static String getCustomerTestFilesPath() {
        return getEnvironmentFolderPath() + sCustomerTestFilesPath;
    }

    public static String getAccountTestFilesPath() {
        return getEnvironmentFolderPath() + sAccountTestFilesPath;
    }

    public static String getCustomerAccountLinkTestFilesPath() {
        return getEnvironmentFolderPath() + sCustomerAccountLinkTestFilesPath;
    }

    public static String getCustomerCustomerLinkTestFilesPath() {
        return getEnvironmentFolderPath() + sCustomerCustomerLinkTestFilesPath;
    }

    public static String getTestDataAcquisitionFolderPath() {
        return getEnvironmentFolderPath() + sTestDataAcquisitionFolderPath;
    }

    public static String getBatchAlertsHistoryFilesPath() {
        return getEnvironmentFolderPath() + sBatchAlertsHistoryFilesPath;
    }

    public static String getBatchwatchAlertsHistoryFilesPath() {
        return getEnvironmentFolderPath() + sBatchAlertsHistoryFilesPath;
    }

    public static String getRtAlertsHistoryFilesPath() {
        return getEnvironmentFolderPath() + sRtAlertsHistoryFilesPath;
    }

    public static String getRealTimeMessagesFolderPath() {
        return getEnvironmentFolderPath() + sRealTimeMessagesFolderPath;
    }

    public static String getStandardListsFolderPath() {
        return getEnvironmentFolderPath() + sStandardListsFolderPath;
    }

    public static String getScreenshotsFilesPath() {
        return getEnvironmentFolderPath() + sScreenshotsFolderPath;
    }

    public static String getTemporaryDataFolderPath() {
        return getEnvironmentFolderPath() + sTemporaryDataFolderPath;
    }

    public static String getBatchwatchCustomerTestFilesPath() {
        return getEnvironmentFolderPath() + sBatchwatchCustomerTestFilesPath;
    }

    public static String getWatchlistTestFilesPath() {
        return getEnvironmentFolderPath() + sWatchlistTestFilesPath;
    }

    public static String getInsuranceAmlDetectionFilesPath() {
        return getEnvironmentFolderPath() + sInsuranceAmlDetectionFolderPath;
    }

    public static String getHomePath() {
        return sHomeDir + File.separator + Config.getAppHostUserName();
    }


    public static String getSqlQueriesFolderPath() {
        return sSqlQueriesFolderPath;
    }

    public static String getTestDataFolderPath() {
        return sTestDataFolderPath;
    }

    public static String getEnvironmentFolderPath() {
        return sEnvironmentDependentDataFolderPath + File.separator + appTestEnvironment;
    }

    public static String getInsuranceAmlDetectionFolderPath() {
        return sEnvironmentDependentDataFolderPath + File.separator + appTestEnvironment;
    }

    public static String getEnvironmentDependentDataFolderPath() {
        return sEnvironmentDependentDataFolderPath;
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

    public static String getAppHostUserName() {
        return getProperty(sAppServerUserName, false);
    }

    public static String getAppHostUserPassword() {
        return getProperty(sAppServerPassword, false);
    }

    public static String getAppHostName() {
        return appHostName != null ? appHostName : getProperty(sAppHostName, false);
    }

    public static String getAppPort() {
        return appPort != null ? appPort : getProperty(sAppPort, false);
    }

    public static String getAppServerPort() {
        return getProperty(sAppServerPort, false);
    }

    public static String getRtServerHost() {
        return getProperty(sRtServerHost, false);
    }

    public static String getRtServerUserName() {
        return getProperty(sRtServerUserName, false);
    }

    public static String getRtServerPassword() {
        return getProperty(sRtServerPassword, false);
    }

    public static String getSmbdServerPassword() {
        return getProperty(sSmbdServerPassword, false);
    }


    public static String getSvnTestDataUrl() {
        return getProperty(sSvnTestDataDirectory, false);
    }

    public static String getSvnUsername() {
        return getProperty(sSVNUsername, false);
    }

    public static String getSvnPassword() {
        return getProperty(sSVNPassword, false);
    }

    public static String getNdsInstallerPackagePath() {
        return getProperty(sNdsInstallerPackagePath, false);
    }

    public static String getSvnBatchwatchCustomersFileDirectory() {
        return sSvnBatchwatchCustomersFileDirectory;
    }

    public static String getSvnAutomationTestsWorkspaceDirectory() {
        return sSvnAutomationTestsWorkspaceDirectory;
    }

    public static String getSvnAutomationTestsEnvironmentWorkspaceDirectory() {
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
        return getProperty(sSvnRealTimeTestMessagesDirectory, false);
    }

    public static String getSvnWatchlistFileDirectory() {
        return sSvnWatchlistFileDirectory;
    }

    public static String getSvnBatchAlertsHistoryFileDirectory() {
        return getSvnAutomationTestsEnvironmentWorkspaceDirectory() + File.separator
                + sSvnBatchAlertsHistoryFilesFolder;
    }

    public static String getSvnBatchAcquisitionFileDirectory() {
        return getSvnAutomationTestsEnvironmentWorkspaceDirectory() + File.separator
                + sSvnBatchAcquisitionFilesFolder;
    }

    public static String getSvnBatchwatchAlertsHistoryFileDirectory() {
        return getSvnAutomationTestsEnvironmentWorkspaceDirectory() + File.separator
                + sSvnBatchwatchAlertsHistoryFilesFolder;
    }

    public static String getSvnRtAlertsHistoryFileDirectory() {
        return getSvnAutomationTestsEnvironmentWorkspaceDirectory() + File.separator + sSvnRtAlertsHistoryFilesFolder;
    }

    public static String getSvnScreenshotsDirectory() {
        return getSvnAutomationTestsEnvironmentWorkspaceDirectory() + File.separator + sSvnScreenshotsFolder;
    }

    public static String getSvnTestDataDirectory() {
        return sSvnTestDataDirectory;
    }

    public static String getSvnRunAmlScriptDirectory() {
        return sSvnRunAmlScriptDirectory;
    }

    public static String getSvnVersionPropertiesDirectory() {
        return sSvnVersionPropertiesDirectory;
    }


    public static String getUserDataAdminUsername(boolean ssoEnabled) {
        if (!ssoEnabled) {
            return getProperty(sUserDataAdminUsername, false);
        } else {
            return getProperty(sSsoUserDataAdminUsername, false);
        }
    }

    public static String getUserDataAdminPassword(boolean ssoEnabled) {
        if (!ssoEnabled) {
            return getProperty(sUserDataAdminPassword, false);
        } else {
            return getProperty(sSsoUserDataAdminPassword, false);
        }
    }

    public static String getUserDataDefaultPassword() {
        return getProperty(sUserDataDefaultPassword, false);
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

    public static String getSmbdServerUserName() {
        return getProperty(sSmbdServerUserName, false);
    }

    public static String getServerConnectingMethod() {
        return getProperty(sServerConnectingMethod, false);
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

    public static String getSmbdServerHost() {
        return getProperty(sSmbdServerHost, false);
    }

    public static String getServerPrivateKeyLocalPath(int serverNo) {
        switch (serverNo) {
            case 2:
                return getProperty(sBatchServerPrivateKeyLocalPath2, false);
            case 1:
            default:
                return getProperty(sServerPrivateKeyLocalPath, false);
        }
    }

    public static String getBatchServerPassword(int batchServerNo) {
        switch (batchServerNo) {
            case 2:
                return getProperty(sBatchServerPassword2, false);
            case 1:
            default:
                return getProperty(sBatchServerPassword, false);
        }
    }

    public static String getSmbdServerPrivateKeyLocalPath() {
        return getProperty(sSmbdServerPrivateKeyLocalPath, false);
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

    public static String getRtServerPort() {
        return getProperty(sRtServerPort, false);
    }

    public static String getSmbdServerPort() {
        return getProperty(sSmbdServerPort, false);
    }

    public static String getJenkinsBuildInfo() {
        return jenkinsBuildInfo;
    }

    public static String getCustomersTemplateBatch() {
        return sCustomerTemplateBatch;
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
}