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

    public static String getAppTestEnvironment() {
        return appTestEnvironment;
    }

    public static String getAcquisitionFolderOnBatchServerPath() {
        return sAcquisitionFolderOnBatchServerPath;
    }

    public static String getFileSpecsOnBatchServerPath1() {
        return sFileSpecsOnBatchServerPath1;
    }

    public static String getFileSpecsOnBatchServerPath2() {
        return sFileSpecsOnBatchServerPath2;
    }

    public static String getBatchwatchFolderOnBatchServerPath() {
        return sBatchwatchFolderOnBatchServerPath;
    }

    public static String getWatchlistFolderOnBatchServerPath() {
        return sWatchlistFolderOnBatchServerPath;
    }

    public static String getModelIdFolderOnRemoteServerPath(String modelId) {
        return sModelIdFolderOnRemoteServerPath + File.separator + modelId;
    }

    public static String getAcquisitionScheduleFolderOnRemoteServerPath() {
        return sAcquisitionScheduleFolderOnRemoteServerPath;
    }

    public static String getCronScheduleFolderOnRemoteServerPath() {
        return sCronScheduleFolderOnRemoteServerPath;
    }

    public static String getAcquisitionWaitingFolderOnBatchServerPath() {
        return sAcquisitionWaitingFolderOnBatchServerPath;
    }

    public static String getAcquisitionDoneFolderOnBatchServerPath() {
        return sAcquisitionDoneFolderOnBatchServerPath;
    }

    public static String getAcquisitionBadFolderOnBatchServerPath() {
        return sAcquisitionBadFolderOnBatchServerPath;
    }

    public static String getTestDataAcquisitionFolderPath() {
        return getEnvironmentFolderPath() + sTestDataAcquisitionFolderPath;
    }

    public static String getTransactionTestFilesPath() {
        return getEnvironmentFolderPath() + sTransactTestFilesPath;
    }

    public static String getCustomerTestFilesPath() {
        return getEnvironmentFolderPath() + sCustomerTestFilesPath;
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

    public static String getScreenshotsFilesPath() {
        return getEnvironmentFolderPath() + sScreenshotsFolderPath;
    }

    public static String getBatchwatchCustomerTestFilesPath() {
        return getEnvironmentFolderPath() + sBatchwatchCustomerTestFilesPath;
    }

    public static String getWatchlistTestFilesPath() {
        return getEnvironmentFolderPath() + sWatchlistTestFilesPath;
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

    public static String getEnvironmentDependentDataFolderPath() {
        return sEnvironmentDependentDataFolderPath;
    }

    public static String getGroupsTestFilesFolderPath() {
        return sGroupsTestFilesFolderPath;
    }

    public static String getUsersTestFilesFolderPath() {
        return sUsersTestFilesFolderPath;
    }

    public static String getRealTimeMessagesFolderPath() {
        return sRealTimeMessagesFolderPath;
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

    public static String getSvnTestUsersDirectory() {
        return sSvnTestUsersDirectory;
    }

    public static String getSvnCustomersFileDirectory() {
        return sSvnCustomersFileDirectory;
    }

    public static String getSvnBatchwatchCustomersFileDirectory() {
        return sSvnBatchwatchCustomersFileDirectory;
    }

    public static String getSvnWatchlistFileDirectory() {
        return sSvnWatchlistFileDirectory;
    }

    public static String getSvnBatchAlertsHistoryFileDirectory() {
        return getSvnAutomationTestsEnvironmentWorkspaceDirectory() + File.separator
                + sSvnBatchAlertsHistoryFilesFolder;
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

    public static String getSvnAutomationTestsWorkspaceDirectory() {
        return sSvnAutomationTestsWorkspaceDirectory;
    }

    public static String getSvnAutomationTestsEnvironmentWorkspaceDirectory() {
        return sSvnAutomationTestsWorkspaceDirectory + File.separator + appTestEnvironment;
    }

    public static String getSvnRealTimeTestMessagesDirectory() {
        return sSvnRealTimeTestMessagesDirectory;
    }

    public static String getSvnSqlFilesDirectory() {
        return sSvnSqlFilesDirectory;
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

    public static String getBatchServerUserName(int batchServerNo) {
        switch (batchServerNo) {
            case 3:
                return getProperty(sBatchServerUserName3, false);
            case 2:
                return getProperty(sBatchServerUserName2, false);
            case 1:
                return getProperty(sBatchServerUserName1, false);
            default:
                return getProperty(sBatchServerUserName, false);
        }
    }

    public static String getBatchServerHost(int batchServerNo) {
        switch (batchServerNo) {
            case 3:
                return getProperty(sBatchServerHost3, false);
            case 2:
                return getProperty(sBatchServerHost2, false);
            case 1:
                return getProperty(sBatchServerHost1, false);
            default:
                return getProperty(sBatchServerHost, false);
        }
    }

    public static String getBatchServerPrivateKeyLocalPath(int batchServerNo) {
        switch (batchServerNo) {
            case 3:
                return getProperty(sBatchServerPrivateKeyLocalPath3, false);
            case 2:
                return getProperty(sBatchServerPrivateKeyLocalPath2, false);
            case 1:
                return getProperty(sBatchServerPrivateKeyLocalPath1, false);
            default:
                return getProperty(sBatchServerPrivateKeyLocalPath, false);
        }
    }

    public static String getBatchServerPort(int batchServerNo) {
        switch (batchServerNo) {
            case 3:
                return getProperty(sBatchServerPort3, false);
            case 2:
                return getProperty(sBatchServerPort2, false);
            case 1:
                return getProperty(sBatchServerPort1, false);
            default:
                return getProperty(sBatchServerPort, false);
        }
    }

    public static String getIgsServerUserName() {
        return getProperty(sIgsServerUserName, false);
    }

    public static String getIgsServerHost() {
        return getProperty(sIgsServerHost, false);
    }

    public static String getIgsServerPrivateKeyLocalPath() {
        return getProperty(sIgsServerPrivateKeyLocalPath, false);
    }

    public static String getIgsServerPort() {
        return getProperty(sIgsServerPort, false);
    }

    public static String getJenkinsBuildInfo() {
        return jenkinsBuildInfo;
    }
}