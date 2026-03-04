package com.util;

import java.io.File;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URLClassLoader;
import java.util.Locale;
import java.util.ResourceBundle;

import static com.util.Constants.*;

public class Config {

    private static final String appPort = System.getProperty(appPortKey, sDefaultAppPort);
    private static final String appTestEnvironment = System.getProperty(appTestEnvironmentKey, sDefaultTestEnvironment);
    private static String properties = System.getProperty(propertyFileKey, sDefaultPropertyFilePath);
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
            assert loader != null;
            return ResourceBundle.getBundle(fileName, Locale.getDefault(), loader);
        }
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

    public static String getRestApiUrlToProcessRtMessage() {
        return sRestApiUrlToProcessRtMessage;
    }

    public static String getAppPort() {
        String port;
        if (properties.equals(sDefaultPropertyFilePath)) {
            port = appPort;
        } else {
            port = getProperty(appPortKey);
        }
        return port;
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

    public static String getUserDataAdminUsername() {
        return getProperty(sUserDataAdminUsername);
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

    public static String getWlmImiCibOutputTwoIsoQueueName() {
        return getProperty(sWlmImiCibOutputTwoIsoQueueName);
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

    public static String getWlmHoOutputTwoIsoQueueName() {
        return getProperty(sWlmHOOutputTwoIsoQueueName);
    }
}