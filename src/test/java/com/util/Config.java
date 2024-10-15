package com.util;

import java.io.File;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URLClassLoader;
import java.util.Locale;
import java.util.ResourceBundle;

import static com.util.Constants.*;
import static com.util.Constants.sScreenshotsFolderPath;

public class Config {

    private static final String appHostName = System.getProperty(appHostnameKey, sAppHostname);
    private static final String appPort = System.getProperty(appPortKey, sDefaultAppPort);
    private static final String appTestEnvironment = System.getProperty(appTestEnvironmentKey, sDefaultTestEnvironment);
    private static String properties = System.getProperty(propertyFileKey, sDefaultPropertyFilePath);

    private static final String jenkinsBuildInfo = System.getProperty(jenkinsBuildInfoKey,
            "jenkins_build_info_not_provided" + System.currentTimeMillis());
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

    public static String getJenkinsBuildInfo() {
        return jenkinsBuildInfo;
    }

    public static String getSmbdTransactionDirectory() {
        return sSmbdTransactionDirectory;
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
        } else {
            value = bundle.getString(s);
            System.out.println("Property Loaded: '" + s + "=" + value + "'");
        }
        return value;
    }

    public static String getLoginURL() {
        String loginURL = "https://" + appHostName + ":" + getAppPort() + appsLoginURL;
        System.out.println("Login URL: " + loginURL);
        return loginURL;
    }

    public static String getLogoutURL() {
        String logoutURL = "https://" + appHostName + ":" + getAppPort() + appsLogoutURL;
        System.out.println("Logout URL: " + logoutURL);
        return logoutURL;
    }

    public static String getAcquisitionFolderOnBatchServerPath() {
        return sAcquisitionFolderOnBatchServerPath;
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
        return sTestDataAcquisitionFolderPath;
    }

    public static String getTransactionTestFilesPath() {
        return sTransactTestFilesPath;
    }

    public static String getCustomerTestFilesPath() {
        return sCustomerTestFilesPath;
    }

    public static String getDeltaDetectionFolderPath() {
        return sDeltaDetectionFolderPath;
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
        return getProperty(Constants.sDBDriverName, false);
    }

    public static String getRestApiLoginName() {
        return getProperty(sRestApiLoginName, false);
    }

    public static String getRestApiPassword() {
        return getProperty(sRestApiPassword, false);
    }

    public static String getRestApiUrlToGetToken() {
        return sRestApiUrlToGetToken;
    }

    public static String getRestApiUrlToProcessRtMessage() {
        return sRestApiUrlToProcessRtMessage;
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

    public static String getSvnTestUsersDirectory() {
        return sSvnTestUsersDirectory;
    }

    public static String getSvnCustomersFileDirectory() {
        return sSvnCustomersFileDirectory;
    }

    public static String getSvnWatchlistFileDirectory() {
        return sSvnWatchlistFileDirectory;
    }

    public static String getSvnBatchAlertsHistoryFileDirectory() {
        return getSvnAutomationTestsEnvironmentWorkspaceDirectory() + File.separator
                + sSvnBatchAlertsHistoryFilesFolder;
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

    public static String getBatchServerUserName() {
        return getProperty(sBatchServerUserName, false);
    }

    public static String getBatchServerHost() {
        return getProperty(sBatchServerHost, false);
    }

    public static String getSmbdServerHost() {
        return getProperty(sSmbdServerHost, false);
    }

    public static String getBatchServerPrivateKeyLocalPath() {
        return getProperty(sBatchServerPrivateKeyLocalPath, false);
    }

    public static String getBatchServerPort() {
        return getProperty(sBatchServerPort, false);
    }

    public static String getSmbdServerPort() {
        return getProperty(sSmbdServerPort, false);
    }

    public static String getUserDataPassword1() {
        return getProperty(sUserDataPassword1, false);
    }

    public static String getUserDataPassword2() {
        return getProperty(sUserDataPassword2, false);
    }

    public static String getSmbdServerUserName() {
        return getProperty(sSmbdServerUserName, false);
    }

    public static String getSmbdServerPrivateKeyLocalPath() {
        return getProperty(sSmbdServerPrivateKeyLocalPath, false);
    }

    public static String getRtdeServerHost() {
        return getProperty(sSmbdServerHost, false);
    }

    public static String getRtServerHost() {
        return getProperty(sRtServerHost, false);
    }

    public static String getRt2ServerHost() {
        return getProperty(sRt2ServerHost, false);
    }

    public static String getUiServerHost() {
        return getProperty(sUiServerHost, false);
    }

    public static String getUi2ServerHost() {
        return getProperty(sUi2ServerHost, false);
    }

    public static String getMqServerHost() {
        return getProperty(sMqServerHost, false);
    }

    public static String getFullHostname(String host) {
        switch (host) {
            case "BATCH":
                return getBatchServerHost();
            case "RTDE":
                return getRtdeServerHost();
            case "RT":
                return getRtServerHost();
            case "RT2":
                return getRt2ServerHost();
            case "UI":
                return getUiServerHost();
            case "UI2":
                return getUi2ServerHost();
            case "MQ":
                return getMqServerHost();
            default:
                return null;
        }
    }

    public static String getMqChannel() {
        return getProperty(sMqChannel, false);
    }

    public static String getQManager() {
        return getProperty(sQManager, false);
    }

    public static String getCustomerInputQueueName() {
        return getProperty(sCustomerInputQueueName, false);
    }

    public static String getWlmImiCibInputQueueName() {
        return getProperty(sWlmImiCibInputQueueName, false);
    }

    public static String getCusSloOneQueueName() {
        return getProperty(sCusSloOneQueueName, false);
    }

    public static String getWlmImiCibOutputOneQueueName() {
        return getProperty(sWlmImiCibOutputOneQueueName, false);
    }

    public static String getWlmImiCibOutputTwoQueueName() {
        return getProperty(sWlmImiCibOutputTwoQueueName, false);
    }

    public static String getCusRomOneQueueName() {
        return getProperty(sCusRomOneQueueName, false);
    }

    public static String getMqUserId() {
        return getProperty(sMqUserId, false);
    }

    public static String getMqUserPassword() {
        return getProperty(sMqUserPassword, false);
    }

    public static String getMqPort() {
        return getProperty(sMqPort, false);
    }

    public static String getAppTestEnvironment() {
        return getProperty(sAppTestEnvironment, false);
    }

    public static String getApplicationHostName() {
        return getProperty(sApplicationHostName, false);
    }

    public static String getScreenshotsFilesPath() {
        return sScreenshotsFolderPath;
    }

    public static String getCustomersTemplateBatch() {
        return sCustomerTemplateBatch;
    }

    public static String getAccountsTemplateBatch() {
        return sAccountTemplateBatch;
    }

    public static String getSqlQueriesFolderPath() {
        return null; // TODO
    }

    public static String getBatchwatchCustomerTestFilesPath() {
        return null;
    }

    public static String getAccountTestFilesPath() {
        return null; //TODO
    }

    public static String getCustomerAccountLinkTestFilesPath() {
        return null; // TODO
    }

    public static String getBatchwatchFolderOnBatchServerPath() {
        return null; // TODO
    }

    public static String getSvnBatchwatchCustomersFileDirectory() {
        return null; // TODO
    }
}