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
    //private static String properties = System.getProperty(propertyFileKey, sDefaultPropertyFilePath);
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

    public static String getProperty(String s) {
        return getProperty(s, false);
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

    private static String getProperty(String key, String defaultValue) {
        try {
            return getProperty(key);
        } catch (Exception e) {
            System.out.println("Property '" + key + "' not found, using default: " + defaultValue);
            return defaultValue;
        }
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

    public static String getAcquisitionFolderOnBatchServerPath() {
        return sAcquisitionFolderOnBatchServerPath;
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

    public static String getWatchlistTestFilesPath() {
        return getEnvironmentFolderPath() + sWatchlistTestFilesPath;
    }

    public static String getInsuranceAmlDetectionFilesPath() {
        return getEnvironmentFolderPath() + sInsuranceAmlDetectionFolderPath;
    }

    public static String getTestDataFolderPath() {
        return getEnvironmentFolderPath();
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
        return getProperty(sProjectName);
    }

    public static final String sDBConnectionString = "dbConnectionString";

    public static String getDBConnectString() {
        return getProperty(sDBConnectionString);
    }

    public static String getDBUserName() {
        return getProperty(sDBUsername);
    }

    public static String getDBPassword() {
        return getProperty(sDBPassword);
    }

    public static String getAutoTestDBConnectString() {
        return getProperty(sAutoTestDBConnectionString);
    }

    public static String getAutoTestDBUserName() {
        return getProperty(sAutoTestDBUsername);
    }

    public static String getAutoTestDBPassword() {
        return getProperty(sAutoTestDBPassword);
    }

    public static String getDBDriverName() {
        return getProperty(sDBDriverName);
    }

    public static String getRestApiLoginName() {
        return getProperty(sRestApiLoginName);
    }

    public static String getRestApiPassword() {
        return getProperty(sRestApiPassword);
    }

    public static String getRestApiEnvironment() {
        return getProperty(sRestApiPassword);
    }

    public static String getRestApiUrlToGetToken() {
        return getProperty(sRestApiUrlToGetToken);

    }

    public static String getRestApiUrlToProcessRtMessage() {
        return getProperty(sRestApiUrlToProcessRtMessage);
    }

    public static String getAppHostName() {
        return appHostName != null ? appHostName : getProperty(sAppHostName);
    }

    public static String getAppPort() {
        return appPort != null ? appPort : getProperty(sAppPort);
    }

    public static String getSvnTestDataUrl() {
        return getProperty(sSvnTestDataDirectory);
    }

    public static String getSvnUsername() {
        return getProperty(sSVNUsername);
    }

    public static String getSvnPassword() {
        return getProperty(sSVNPassword);
    }

    public static String getSvnAutomationTestsEnvironmentWorkspaceDirectory() {
        return sSvnAutomationTestsWorkspaceDirectory + File.separator + appTestEnvironment;
    }

    public static String getSvnTestUsersDirectory() {
        return sSvnTestUsersDirectory;
    }

    public static String getSvnCustomersFileDirectory() {
        return sSvnCustomersFileDirectory;
    }

    public static String getSvnRealTimeTestMessagesDirectory() {
        return getProperty(sSvnRealTimeTestMessagesDirectory);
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
        return getProperty(sSvnTestDataDirectory);
    }

    public static String getSvnRunAmlScriptDirectory() {
        return sSvnRunAmlScriptDirectory;
    }

    public static String getUserDataAdminUsername() {
        return getProperty(sUserDataAdminUsername);
    }

    public static String getUserDataAdminPassword() {
        return getProperty(sUserDataAdminPassword);
    }

    public static String getUserDataDefaultPassword() {
        return getProperty(sUserDataDefaultPassword);
    }

    public static String getBatchServerUserName(int batchServerNo) {
        switch (batchServerNo) {
            case 2:
                return getProperty(sBatchServerUserName2);
            case 1:
            default:
                return getProperty(sBatchServerUserName);
        }
    }

    public static String getBatchServerHost(int batchServerNo) {
        switch (batchServerNo) {
            case 2:
                return getProperty(sBatchServerHost2);
            case 1:
            default:
                return getProperty(sBatchServerHost);
        }
    }

    public static String getSmbdServerPrivateKeyLocalPath() {
        return getProperty(sSmbdServerPrivateKeyLocalPath);
    }

    public static String getSmbdServerPort() {
        return getProperty(sSmbdServerPort);
    }

    public static String getSmbdServerUserName() {
        return getProperty(sSmbdServerUserName);
    }

    public static String getSmbdServerHost() {
        return getProperty(sSmbdServerHost);
    }

    public static String getBatchServerPrivateKeyLocalPath(int batchServerNo) {
        switch (batchServerNo) {
            case 2:
                return getProperty(sBatchServerPrivateKeyLocalPath2);
            case 1:
            default:
                return getProperty(sBatchServerPrivateKeyLocalPath);
        }
    }

    public static String getBatchServerPort(int batchServerNo) {
        switch (batchServerNo) {
            case 2:
                return getProperty(sBatchServerPort2);
            case 1:
            default:
                return getProperty(sBatchServerPort);
        }
    }

    public static String getJenkinsBuildInfo() {
        return jenkinsBuildInfo;
    }

    public static String getMqServerHost() {
        return getProperty(sMqServerHost);
    }

    public static String getFullHostname(String host) {
        return switch (host) {
            case "MQ" -> getMqServerHost();
            default -> null;
        };
    }

    public static String getMqChannel() {
        return getProperty(sMqChannel);
    }

    public static String getQManager() {
        return getProperty(sQManager);
    }

    public static String getCustomerInputQueueName() {
        return getProperty(sCustomerInputQueueName);
    }

    public static String getWlmImiCibInputQueueName() {
        return getProperty(sWlmImiCibInputQueueName);
    }

    public static String getWlmHoInputQueueName() {
        return getProperty(sWlmHoInputQueueName);
    }

    public static String getCusSloOneQueueName() {
        return getProperty(sCusSloOneQueueName);
    }

    public static String getWlmImiCibOutputOneQueueName() {
        return getProperty(sWlmImiCibOutputOneQueueName);
    }

    public static String getWlmHoOutputOneQueueName() {
        return getProperty(sWlmHoOutputOneQueueName);
    }

    public static String getWlmImiCibOutputTwoQueueName() {
        return getProperty(sWlmImiCibOutputTwoQueueName);
    }

    public static String getCusRomOneQueueName() {
        return getProperty(sCusRomOneQueueName);
    }

    public static String getDeadLetterQueueName() {
        return getProperty(sDeadLetterQueueName, "DEAD.LETTER.QUEUE");
    }

    public static String getQpmgInputQueueName() {
        return getProperty(sQpmgInputQueueName);
    }

    public static String getQpmgOutputQueueName() {
        return getProperty(sQpmgOutputQueueName);
    }

    public static String getBessInputQueueName() {
        return getProperty(sBessInputQueueName);
    }

    public static String getBessOutputQueueName() {
        return getProperty(sBessOutputQueueName);
    }

    public static String getBtsInputQueueName() {
        return getProperty(sBtsInputQueueName);
    }

    public static String getBtsOutputInitialQueueName() {
        return getProperty(sBtsOutputInitialQueueName);
    }

    public static String getBtsOutputFinalQueueName() {
        return getProperty(sBtsOutputFinalQueueName);
    }

    public static String getSnbDeadLetterQueueName() {
        return getProperty(sSnbDeadLetterQueueName, "SNB.DEAD.LETTER.QUEUE");
    }

    public static String getQpmpgOutputQueueName() {
        return getProperty(sQpmpgOutputQueueName);
    }

    public static String getBessOutputTwoQueueName() {
        return getProperty(sBessOutputTwoQueueName);
    }

    public static String getPsOutputQueueName() {
        return getProperty(sPsOutputQueueName);
    }

    public static String getNusukOutputQueueName() {
        return getProperty(sNusukOutputQueueName);
    }

    public static String getSaaInputQueueName() {
        return getProperty(sSaaInputQueueName);
    }

    public static String getSaaOutputOneQueueName() {
        return getProperty(sSaaOutputOneQueueName);
    }

    public static String getSaaOutputTwoQueueName() {
        return getProperty(sSaaOutputTwoQueueName);
    }

    public static String getSnbFromNetrevealTwoQueueName() {
        return getProperty(sSnbFromNetrevealTwoQueueName);
    }

    public static String getTcsPeInputQueueName() {
        return getProperty(sTcsPeInputQueueName);
    }

    public static String getTcsPeOutputOneQueueName() {
        return getProperty(sTcsPeOutputOneQueueName);
    }

    public static String getTcsPeOutputTwoQueueName() {
        return getProperty(sTcsPeOutputTwoQueueName);
    }

    public static String getMqUserId() {
        return getProperty(sMqUserId);
    }

    public static String getMqUserPassword() {
        return getProperty(sMqUserPassword);
    }

    public static String getMqPort() {
        return getProperty(sMqPort);
    }

    public static String getCustomersTemplateBatch() {
        return sCustomerTemplateBatch;
    }

    public static String getAccountsTemplateBatch() {
        return sAccountTemplateBatch;
    }

    public static String getSqlQueriesFolderPath() {
        return null;
    }

    public static String getBatchwatchCustomerTestFilesPath() {
        return null;
    }

    public static String getCustomerAccountLinkTestFilesPath() {
        return null;
    }

    public static String getBatchwatchFolderOnBatchServerPath() {
        return null;
    }

    public static String getSvnAutomationTestsWorkspaceDirectory() {
        return null;
    }

    public static String getSvnSqlFilesDirectory() {
        return getSvnTestDataUrl();
    }

    public static String getSvnBatchwatchCustomersFileDirectory() {
        return sSvnBatchwatchCustomersFileDirectory;
    }

    public static String getMessageEnvelope() {
        return sMxMessageEnvelope;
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

    public static String getSoapServerHostRt2() {
        return getProperty(sSoapServerHostRt2, false);
    }

    public static String getSoapServerHostRt3() {
        return getProperty(sSoapServerHostRt3, false);
    }

}