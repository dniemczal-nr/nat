package com.util;

public class Constants {

    public static final String propertyFileKey = "prop.file";
    public static final String appHostnameKey = "application.hostname";
    public static final String appPortKey = "application.port";
    public static final String appTestEnvironmentKey = "application.environment";
    public static final String sQueriesPath = "/com/netreveal/support/queries/";

    public static final String sAppHostName = "appHostName";
    public static final String sAppPort = "appPort";
    public static final String sDefaultTestEnvironment = "qa1";
    public static final String appsLoginURL = "/netreveal/login.do";
    public static final String appsLogoutURL = "/netreveal/logout.do";

    public static final String sDefaultPropertyFilePath = "config/environment";
    public static final String sDefaultDBConnectionString = "DbConnectionString";
    public static final String sDBUsername = "DbUsername";
    public static final String sDBPassword = "DbPassword";
    public static final String sDBDriverName = "DbDriverName";

    public static final String sAutoTestDBConnectionString = "AutoTestDbConnectionString";
    public static final String sAutoTestDBUsername = "AutoTestDbUsername";
    public static final String sAutoTestDBPassword = "AutoTestDbPassword";
    public static final String sProcServerHost = "procServerHost";
    public static final String sRtServerHost = "rtServerHost";
    public static final String sRestApiLoginName = "restApiLoginName";
    public static final String sRestApiPassword = "restApiPassword";
    public static final String sRestApiUrlToGetToken = "restApiUrlToGetToken";
    public static final String sRestApiUrlToProcessRtMessage = "restApiUrlToProcessRtMessage";
    public static final String sSVNUsername = "svnUsername";
    public static final String sSVNPassword = "svnPassword";
    public static final String sSVNMessageDirectory = "svnMessageDirectory";
    public static final String sSvnTestUsersDirectory = "http://svn.fs.caws.local/svn/norkom/NEST/Projects/"
            + "zurich_ic__zurich_90/testData/QA/TestUsers";
    public static final String sSvnRealTimeTestMessagesDirectory = "http://svn.fs.caws.local/svn/norkom/NEST/Projects/"
            + "zurich_ic__zurich_90/testData/QA/WLM/ZIC-329";
    public static final String sSvnCustomersFileDirectory = "http://svn.fs.caws.local/svn/norkom/NEST/Projects/"
            + "zurich_ic__zurich_90/testData/QA/WLM/ZIC-329";
    public static final String sSvnBatchwatchCustomersFileDirectory = "http://svn.fs.caws.local/svn/norkom/NEST/Projects/"
            + "zurich_ic__zurich_90/testData/QA/WLM/ZIC-1296";
    public static final String sSvnSqlFilesDirectory = "http://svn.fs.caws.local/svn/norkom/NEST/Projects/"
            + "zurich_ic__zurich_90/testData/QA/WLM/DetectionUnitTest";
    public static final String sSvnAutomationTestsWorkspaceDirectory = "http://svn.fs.caws.local/svn/norkom/NEST/Projects/"
            + "zurich_ic__zurich_90/testData/automationTestsWorkspace";
    public static final String sUserDataAdminUsername = "userDataAdminUsername";
    public static final String sUserDataAdminPassword = "userDataAdminPassword";

    public static final String sProjectName = "ProjectName";
    public static final String sUserDataDefaultPassword = "userDataDefaultPassword";
    public static final String sBatchServerUserName = "batchServerUserName";
    public static final String sBatchServerHost = "batchServerHost";
    public static final String sBatchServerPrivateKeyLocalPath = "batchServerPrivateKeyLocalPath";
    public static final String sBatchServerPort = "batchServerPort";
    public static final String sAppServerUserName = "appServerUserName";
    public static final String sAppServerPort = "appServerPort";
    public static final String sBatchServerUserName2 = "batchServerUserName2";
    public static final String sBatchServerHost2 = "batchServerHost2";
    public static final String sBatchServerPrivateKeyLocalPath2 = "batchServerPrivateKeyLocalPath2";
    public static final String sBatchServerPort2 = "batchServerPort2";
    public static final String sBatchwatchFolderOnBatchServerPath = "/opt/netreveal/ZURICH_BATCH/conf/wlm/batchwatch/"
            + "Subject@GSV";
    public static final String sAcquisitionFolderOnBatchServerPath = "/opt/NetReveal_BATCH_1/data/acquisition";
    public static final String sAcquisitionWaitingFolderOnBatchServerPath = sAcquisitionFolderOnBatchServerPath
            + "/waiting";
    public static final String sWlmConfigFolderOnAppServerPath = "/opt/NetReveal_UI_1/conf/importexport";

    public static final String sAcquisitionDoneFolderOnBatchServerPath = sAcquisitionFolderOnBatchServerPath + "/done";
    public static final String sAcquisitionBadFolderOnBatchServerPath = sAcquisitionFolderOnBatchServerPath + "/bad";
    public static final String sTestDataFolderPath = "./testFiles";
    public static final String sTestDataAcquisitionFolderPath = "./testFiles/watchlist/testDataAcquisition";
    public static final String sStandardListsFolderPath = "./testFiles/watchlist/standardLists";
    public static final String sTransactTestFilesPath = sTestDataAcquisitionFolderPath + "/TRANSACTIONS";
    public static final String sCustomerTestFilesPath = sTestDataAcquisitionFolderPath + "/CUSTOMERS";
    public static final String sAccountTestFilesPath = sTestDataAcquisitionFolderPath + "/ACCOUNTS";
    public static final String sCustomerAccountLinkTestFilesPath = sTestDataAcquisitionFolderPath
            + "/CUSTOMER_ACCOUNT_LINKS";
    public static final String sBatchwatchCustomerTestFilesPath = sTestDataAcquisitionFolderPath
            + "/batchwatch/CUSTOMERS";
    public static final String sGroupsTestFilesFolderPath = "./testFiles/groups";
    public static final String sUsersTestFilesFolderPath = "./testFiles/users";
    public static final String sAttachmentsTestFilesFolderPath = "./testFiles/attachments";
    public static final String sRealTimeMessagesFolderPath = "./testFiles/realTimeMessages";
    public static final String sWlmConfigFolderPath = "./testFiles/preConfig";
    public static final String sSqlQueriesFolderPath = "./testFiles/sqlQueries";
    public static final String sMqPort = "mqPort";
    public static final String sWlmImiCibOutputOneQueueName = "wlmImiCibOutputOneQueueName";
    public static final String sWlmHoOutputOneQueueName = "wlmHoOutputOneQueueName";
    public static final String sMqChannel = "mqChannel";
    public static final String sQManager = "qManager";
    public static final String sMqUserId = "mqUserId";
    public static final String sMqUserPassword = "mqUserPassword";
    public static final String sWlmImiCibInputQueueName = "wlmImiCibInputQueueName";
    public static final String sMqServerHost = "mqServerHost";
    public static final String sSoapUsername = "soapUsername";
    public static final String sSoapPassword = "soapPassword";
    public static final String sSoapServerHost = "soapServerHost";
    public static final String sPulsarServerHost = "pulsarServerHost";
}