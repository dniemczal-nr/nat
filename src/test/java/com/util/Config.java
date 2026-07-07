package com.util;

import java.util.ResourceBundle;

import static com.util.Constants.*;

public class Config {

    private static final String appTestEnvironment = System.getProperty(appTestEnvironmentKey, sDefaultTestEnvironment);
    private static ResourceBundle bundle;

    private static ResourceBundle getResourceBundle() {
        return ResourceBundle.getBundle("config/environment");
    }

    public static String getSmbdTransactionDirectory() {
        return sSmbdTransactionDirectory;
    }

    private static String getProperty(String s) {
        String value;
        if (bundle == null) {
            bundle = getResourceBundle();
        }
        value = bundle.getString(s);
        value = value.replace("${application.environment}", appTestEnvironment);
        System.out.println("Property Loaded: '" + s + "=" + value + "'");
        return value;
    }

    public static String getLoginURL() {
        String loginURL = "https://" + getProperty(sApplicationHostName) + ":" + getAppPort() + appsLoginURL;
        System.out.println("Login URL: " + loginURL);
        return loginURL;
    }

    public static String getLogoutURL() {
        String logoutURL = "https://" + getProperty(sApplicationHostName) + ":" + getAppPort() + appsLogoutURL;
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

    public static String getCustomerTestFilesPath() {
        return sCustomerTestFilesPath;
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
        return getProperty(sProjectName);
    }

    public static String getDBConnectString() {
        return getProperty(sDBConnectionString);
    }

    public static String getDBUserName() {
        return getProperty(sDBUsername);
    }

    public static String getDBPassword() {
        return getProperty(sDBPassword);
    }

    public static String getDBDriverName() {
        return getProperty(Constants.sDBDriverName);
    }

    public static String getRestApiLoginName() {
        return getProperty(sRestApiLoginName);
    }

    public static String getRestApiPassword() {
        return getProperty(sRestApiPassword);
    }

    public static String getRestApiUrlToGetToken() {
        return sRestApiUrlToGetToken;
    }

    public static String getRestApiUrlToGetJsonToken() {
        String host = getProperty(sApplicationHostName);
        String url = "https://" + host + ":" + getAppPort()
                + JsonTokenPath;
        System.out.println("JSON Token URL: " + url);
        return url;
    }

    public static String getRestApiUrlToProcessRtMessage() {
        return sRestApiUrlToProcessRtMessage;
    }

    public static String getRestApiUrlToProcessJsonRtMessage() {
        String host = getProperty(sRtLbServerHost);
        String url = "http://" + host + ":" + sDefaultRtPort
                + ProcessJsonMessagePath;
        System.out.println("Process JSON RT Message URL: " + url);
        return url;
    }

    public static String getAppPort() {
        return getProperty(appPortKey);
    }

    public static String getSvnUsername() {
        return getProperty(sSVNUsername);
    }

    public static String getSvnPassword() {
        return getProperty(sSVNPassword);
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

    public static String getUserDataAdminPassword() {
        return getProperty(sUserDataAdminPassword);
    }

    public static String getUserDataDefaultPassword() {
        return getProperty(sUserDataDefaultPassword);
    }

    public static String getBatchServerUserName() {
        return getProperty(sBatchServerUserName);
    }

    public static String getBatchServerHost() {
        return getProperty(sBatchServerHost);
    }

    public static String getSmbdServerHost() {
        return getProperty(sSmbdServerHost);
    }

    public static String getBatchServerPrivateKeyLocalPath() {
        return getProperty(sBatchServerPrivateKeyLocalPath);
    }

    public static String getBatchServerPort() {
        return getProperty(sBatchServerPort);
    }

    public static String getSmbdServerPort() {
        return getProperty(sSmbdServerPort);
    }

    public static String getUserDataPassword1() {
        return getProperty(sUserDataPassword1);
    }

    public static String getSmbdServerUserName() {
        return getProperty(sSmbdServerUserName);
    }

    public static String getSmbdServerPrivateKeyLocalPath() {
        return getProperty(sSmbdServerPrivateKeyLocalPath);
    }

    public static String getRtdeServerHost() {
        return getProperty(sSmbdServerHost);
    }

    public static String getRtServerHost() {
        return getProperty(sRtServerHost);
    }

    public static String getRt2ServerHost() {
        return getProperty(sRt2ServerHost);
    }

    public static String getUiServerHost() {
        return getProperty(sUiServerHost);
    }

    public static String getUi2ServerHost() {
        return getProperty(sUi2ServerHost);
    }

    public static String getMqServerHost() {
        return getProperty(sMqServerHost);
    }

    public static String getRtLbServerHost() {
        return getProperty(sRtLbServerHost);
    }

    public static String getFullHostname(String host) {
        return switch (host) {
            case "BATCH" -> getBatchServerHost();
            case "RTDE" -> getRtdeServerHost();
            case "RT" -> getRtServerHost();
            case "RT2" -> getRt2ServerHost();
            case "RT-LB" -> getRtLbServerHost();
            case "UI" -> getUiServerHost();
            case "UI2" -> getUi2ServerHost();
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

    public static String getWlmImiCibInputIsoQueueName() {
        return getProperty(sWlmImiCibInputIsoQueueName);
    }

    public static String getWlmImiCibOutputOneIsoQueueName() {
        return getProperty(sWlmImiCibOutputOneIsoQueueName);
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

    public static String getCusRomOneQueueName() {
        return getProperty(sCusRomOneQueueName);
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
        return null;
    }

    public static String getSvnBatchwatchCustomersFileDirectory() {
        return null;
    }

    public static String getMessageEnvelope() {
        return sMxMessageEnvelope;
    }

    public static String getWlmHoInputIsoQueueName() {
        return getProperty(sWlmHOInputIsoQueueName);
    }

    public static String getWlmHoOutputOneIsoQueueName() {
        return getProperty(sWlmHOOutputOneIsoQueueName);
    }

    public static void setProperty(String s, String arg0) {
        System.setProperty(s, arg0);
    }
}