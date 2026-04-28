package com.util;

public class Constants {

    public static final String propertyFileKey = "prop.file";
    public static final String appHostnameKey = "application.hostname";
    public static final int BATCHWATCH_TIMEOUT_SECONDS = 1200;
    public static final String appPortKey = "application.port";
    public static final String appTestEnvironmentKey = "application.environment";
    public static final String jenkinsBuildInfoKey = "jenkins.buildInfo";
    public static final String sQueriesPath = "/com/netreveal/support/queries/";
    public static final String sDefaultTestEnvironment = "qa";
    public static final String appsLoginURL = "/netreveal/login.do";
    public static final String appsLogoutURL = "/netreveal/logout.do";

    public static final String sAppHostName = "appHostName";
    public static final String sAppPort = "appPort";

    public static final String sDefaultPropertyFilePath = "config/environment";
    public static final String sDefaultDBConnectionString = "dbConnectionString";
    public static final String sDBUsername = "dbUsername";
    public static final String sDBPassword = "dbPassword";
    public static final String sDBDriverName = "dbDriverName";
    public static final String sAutoTestDBConnectionString = "AutoTestDbConnectionString";
    public static final String sAutoTestDBUsername = "AutoTestDbUsername";
    public static final String sAutoTestDBPassword = "AutoTestDbPassword";

    public static final String sRestApiLoginName = "restApiLoginName";
    public static final String sRestApiPassword = "restApiPassword";
    public static final String sRestApiUrlToGetToken = "restApiUrlToGetToken";
    public static final String sRestApiUrlToProcessRtMessage = "restApiUrlToProcessRtMessage";

    public static final String sRestCaasApiLoginName = "restCaasApiLoginName";
    public static final String sRestCaasApiPassword = "restCaasApiPassword";
    public static final String sRestCaasApiUrlToGetToken = "restCaasApiUrlToGetToken";
    public static final String sRestCaasApiUrlToProcessRtMessage = "restCaasApiUrlToProcessRtMessage";

    public static final String sSvnTestDataDirectory = "svnRepositoryTestData";
    public static final String sSVNUsername = "svnUsername";
    public static final String sSVNPassword = "svnPassword";
    public static final String sSvnTestUsersDirectory = sSvnTestDataDirectory + "/QA/TestUsers";
    public static final String sSvnRealTimeTestMessagesDirectory = "svnRepositoryTestData";
    public static final String sSvnCustomersFileDirectory = sSvnTestDataDirectory + "/QA/WLM/ZIC-329";
    public static final String sSvnBatchwatchCustomersFileDirectory = sSvnTestDataDirectory
            + "/QA/WLM/ZIC-329/BATCHWATCH_DETECTION";
    public static final String sSvnWatchlistFileDirectory = sSvnTestDataDirectory + "/Worldcheck/Packages/Week/";
    public static final String sSvnSqlFilesDirectory = sSvnTestDataDirectory + "/QA/WLM/DetectionUnitTest";
    public static final String sSvnAutomationTestsWorkspaceDirectory = sSvnTestDataDirectory
            + "/automationTestsWorkspace";
    public static final String sSvnBatchAlertsHistoryFilesFolder = "batchAlertsHistory";
    public static final String sSvnBatchwatchAlertsHistoryFilesFolder = "batchwatchAlertsHistory";
    public static final String sSvnRtAlertsHistoryFilesFolder = "rtAlertsHistory";
    public static final String sSvnScreenshotsFolder = "errorsScreenshots";
    public static final String sSvnRunAmlScriptDirectory = sSvnTestDataDirectory + "/QA/AML_C4I/run_smbd_script/";

    public static final String sUserDataAdminUsername = "userDataAdminUsername";
    public static final String sUserDataAdminPassword = "userDataAdminPassword";

    public static final String sProjectName = "projectName";
    public static final String sUserDataDefaultPassword = "userDataDefaultPassword";

    public static final String sBatchServerUserName = "batchServerUserName";
    public static final String sBatchServerHost = "batchServerHost";
    public static final String sBatchServerPrivateKeyLocalPath = "batchServerPrivateKeyLocalPath";
    public static final String sBatchServerPort = "batchServerPort";

    public static final String sBatchServerUserName1 = "batchServerUserName1";
    public static final String sBatchServerHost1 = "batchServerHost1";
    public static final String sBatchServerPrivateKeyLocalPath1 = "batchServerPrivateKeyLocalPath1";
    public static final String sBatchServerPort1 = "batchServerPort1";

    public static final String sBatchServerUserName2 = "batchServerUserName2";
    public static final String sBatchServerHost2 = "batchServerHost2";
    public static final String sBatchServerPrivateKeyLocalPath2 = "batchServerPrivateKeyLocalPath2";
    public static final String sBatchServerPort2 = "batchServerPort2";

    public static final String sBatchServerUserName3 = "batchServerUserName3";
    public static final String sBatchServerHost3 = "batchServerHost3";
    public static final String sBatchServerPrivateKeyLocalPath3 = "batchServerPrivateKeyLocalPath3";
    public static final String sBatchServerPort3 = "batchServerPort3";

    public static final String sSmbdServerUserName = "smbdServerUserName";
    public static final String sSmbdServerHost = "smbdServerHost";
    public static final String sSmbdServerPrivateKeyLocalPath = "smbdServerPrivateKeyLocalPath";
    public static final String sSmbdServerPort = "smbdServerPort";

    public static final String sIgsServerUserName = "igsServerUserName";
    public static final String sIgsServerHost = "igsServerHost";
    public static final String sIgsServerPrivateKeyLocalPath = "igsServerPrivateKeyLocalPath";
    public static final String sIgsServerPort = "igsServerPort";

    public static final String sAcquisitionFolderOnBatchServerPath = "/opt/NetReveal_BATCH_1/data/acquisition/";
    public static final String sFileSpecsOnBatchServerPath1 = "/opt/netreveal/ZURICH_BATCH/conf/acquisition/"
            + "BatchBridge-CAT";

    public static final String sFileSpecsOnBatchServerPath2 = "/opt/netreveal/ZURICH_BATCH/conf/acquisition/"
            + "BatchBridge";
    public static final String sBatchwatchFolderOnBatchServerPath = "/opt/netreveal/ZURICH_BATCH/conf/wlm/batchwatch/"
            + "Subject@GSV";
    public static final String sSmbdConfigOnSmbdServerPath = "/opt/NetReveal_SMBD_1/conf/";
    public static final String sSmbdBinOnSmbdServerPath = "/opt/NetReveal_SMBD_1/bin/";
    public static final String sWatchlistFolderOnBatchServerPath = "/opt/netreveal/ZURICH_BATCH/conf/wlm/worldcheck";
    public static final String sModelIdFolderOnRemoteServerPath = "/opt/wlm24_7_shared";
    public static final String sAcquisitionScheduleFolderOnRemoteServerPath = "/opt/netreveal/ZURICH_BATCH/conf/"
            + "acquisition/Compliance-ACQ/";
    public static final String sCronScheduleFolderOnRemoteServerPath = "/opt/netreveal/ZURICH_BATCH/conf/"
            + "acquisition/WLM/";
    public static final String sAcquisitionWaitingFolderOnBatchServerPath = sAcquisitionFolderOnBatchServerPath
            + "/waiting";
    public static final String sTestDataFolderPath = "./testFiles";
    public static final String sDetectionTestFilesFolderPath = sTestDataFolderPath + "/detection";
    public static final String sAcquisitionDoneFolderOnBatchServerPath = sAcquisitionFolderOnBatchServerPath + "/done";
    public static final String sAcquisitionBadFolderOnBatchServerPath = sAcquisitionFolderOnBatchServerPath + "/bad";
    public static final String sBatchTestFilesFolderPath = sTestDataFolderPath + "/batch";
    public static final String sAquisitionFeedbackFolderOnBatchServerPath = sAcquisitionFolderOnBatchServerPath
            + "feedback";
    public static final String sBatchServerPassword = "batchServerPassword";
    public static final String sEnvironmentDependentDataFolderPath = sTestDataFolderPath + "/environmentDependentData";
    public static final String sInsuranceAmlDetectionFolderPath = "/amlDetection/insuranceAmlDetection";

    //CROSS ENVIRONMENT DATA
    public static final String sGroupsTestFilesFolderPath = sTestDataFolderPath + "/userGroups";
    public static final String sUsersTestFilesFolderPath = sTestDataFolderPath + "/users";
    public static final String sAttachmentsTestFilesFolderPath = sTestDataFolderPath + "/attachments";
    public static final String sRealTimeMessagesFolderPath = sTestDataFolderPath + "/realTimeMessages";
    public static final String sCaasMessagesFolderPath = sTestDataFolderPath + "/caasMessages";
    public static final String sSqlQueriesFolderPath = sTestDataFolderPath + "/sqlQueries";
    public static final String sBatchwatchTestFilesFolderPath = sTestDataFolderPath + "/batchwatch";

    //ENVIRONMENT DEPENDENT DATA
    public static final String sTestDataAcquisitionFolderPath = "/testDataAcquisition";
    public static final String sStandardListsFolderPath = "/watchlist/standardLists";

    public static final String sTransactTestFilesPath = sTestDataAcquisitionFolderPath + "/TRANSACTIONS";
    public static final String sCustomerTestFilesPath = sTestDataAcquisitionFolderPath + "/CUSTOMERS";
    public static final String sAccountTestFilesPath = sTestDataAcquisitionFolderPath + "/ACCOUNTS";
    public static final String sCustomerAccountLinkTestFilesPath = sTestDataAcquisitionFolderPath
            + "/CUSTOMER_ACCOUNT_LINKS";
    public static final String sBatchwatchCustomerTestFilesPath = sTestDataAcquisitionFolderPath
            + "/batchwatch/CUSTOMERS";
    public static final String sBatchAlertsHistoryFilesPath = "/batchAlertsHistory";
    public static final String sBatchwatchAlertsHistoryFilesPath = "/batchwatchAlertsHistory";
    public static final String sRtAlertsHistoryFilesPath = "/rtAlertsHistory";
    public static final String sScreenshotsFolderPath = "/errorsScreenshots";
    public static final String sWatchlistTestFilesPath = "/watchlist/worldcheck";
    public static final String sTemporaryDataFolderPath = "/temporaryData";
    public static final String sCustomerTemplateBatch = "20220701000000|0306900871-NAT_W_QA3_001|0306900791|NAT_W_QA3_001||||||JOINT STOCK COMPANY ALFA-BANK||||||||||||||||FR|FR|FR||||||||||||C|ACTIVE||||||||||||||||||||||||123456789||||||||||||||||||||||||||||||||||||||||||||||BdT|||||||||||||||||||||||||||||||\n";
    public static final String sMqPort = "mqPort";
    public static final String sWlmImiCibOutputOneQueueName = "wlmImiCibOutputOneQueueName";
    public static final String sWlmHoOutputOneQueueName = "wlmHoOutputOneQueueName";
    public static final String sMqChannel = "mqChannel";
    public static final String sQManager = "qManager";
    public static final String sCustomerInputQueueName = "customerInputQueueName";
    public static final String sWlmImiCibInputQueueName = "wlmImiCibInputQueueName";
    public static final String sWlmImiCibInputIsoQueueName = "wlmImiCibInputIsoQueueName";
    public static final String sWlmImiCibOutputOneIsoQueueName = "wlmImiCibOutputOneIsoQueueName";
    public static final String sWlmImiCibOutputTwoIsoQueueName = "wlmImiCibOutputTwoIsoQueueName";
    public static final String sWlmHoInputQueueName = "wlmHoInputQueueName";
    public static final String sWlmImiCibOutputTwoQueueName = "wlmImiCibOutputTwoQueueName";
    public static final String sCusSloOneQueueName = "cusSloOneQueueName";
    public static final String sAccountTemplateBatch = "_ACC|_ACC|_ACC||ACTIVE|D|EUR|20200531||1666.65||||000003|EMPLOYEE_ID||||||||||||||||||||||||||||||||||||||||||||||||||||||||||20200830||\n";
    public static final String sCusRomOneQueueName = "cusRomOneQueueName";
    public static final String sMqUserId = "mqUserId";
    public static final String sMqUserPassword = "mqUserPassword";
    public static final String sMqServerHost = "mqServerHost";
    public static final String sAppTestEnvironment = "application.environment";
    public static final String sApplicationHostName = "application.hostname";
    public static final int DEFAULT_WAIT_INTERVAL_IN_SECONDS = 6;
    public static String sMxMessageEnvelope =
            "<Message>\n"
                    + "    <Id>idplaceholder</Id>\n"
                    + "    <Type>SWIFT-MX</Type>\n"
                    + "    <Sequence>WLMAGS_GenericTransaction_RT_JMS</Sequence>\n"
                    + "    <Data><![CDATA[\n"
                    + "    QWERTY\n"
                    + "    ]]>\n"
                    + "    </Data>\n"
                    + "</Message>\n";
}