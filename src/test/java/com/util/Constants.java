package com.util;

public class Constants {

    public static final String propertyFileKey = "prop.file";
    public static final String appHostnameKey = "application.hostname";
    public static final int BATCHWATCH_TIMEOUT_SECONDS = 1200;
    public static final String appPortKey = "application.port";
    public static final String appTestEnvironmentKey = "application.environment";
    public static final String sAppHostname = "ui-lb.qa3.ispfb.fs.caws.local";
    public static final String sDefaultTestEnvironment = "qa3";
    public static final String sDefaultAppPort = "24200";
    public static final String appsLoginURL = "/netreveal/login.do";
    public static final String appsLogoutURL = "/netreveal/logout.do";

    public static final String sDefaultPropertyFilePath = "config/environment";
    public static final String sDBConnectionString = "DbConnectionString";
    public static final String sDBUsername = "DbUsername";
    public static final String sDBPassword = "DbPassword";
    public static final String sDBDriverName = "DbDriverName";

    public static final String sRestApiLoginName = "restApiLoginName";
    public static final String sRestApiPassword = "restApiPassword";
    public static final String sRestApiEnvironment = System.getProperty("application.environment", "qa3").toLowerCase();
    public static final String sRestApiUrlToGetToken = "http://rt." + sRestApiEnvironment
            + ".zurich.fs.caws.local:8080/netreveal/rest-external/oauth/token?grant_type=client_credentials";
    public static final String sRestApiUrlToGetIspToken =
            "https://ui-lb." + sRestApiEnvironment + ".ispwlm.fs.caws.local:24200/netreveal/rest-external/oauth/token?grant_type=client_credentials";
    public static final String sRestApiUrlToProcessRtMessage = "http://rt." + sRestApiEnvironment
            + ".zurich.fs.caws.local:8080/netreveal/rest-external/eim-services/v1.0.0/servicesmanager/processMessage";
    public static final String sRestApiUrlToProcessJsonRtMessage =
            "http://rt-lb." + sRestApiEnvironment + ".ispwlm.fs.caws.local:8080/netreveal/rest-external/eim-services/v1.0.0/servicesmanager/processMessage";


    public static final String sSVNUsername = "svnUsername";
    public static final String sSVNPassword = "svnPassword";
    public static final String sSVNMessageDirectory = "svnMessageDirectory";
    public static final String sSvnTestUsersDirectory = "http://svn.someProjectDirectory";
    public static final String sSvnRealTimeTestMessagesDirectory = "http://svn.someProjectDirectory";
    public static final String sSvnCustomersFileDirectory = "http://svn.someProjectDirectory";

    public static final String sUserDataAdminUsername = "userDataAdminUsername";
    public static final String sUserDataAdminPassword = "userDataAdminPassword";

    public static final String sUserDataPassword1 = "userDataPassword1";
    public static final String sProjectName = "ProjectName";
    public static final String sUserDataDefaultPassword = "userDataDefaultPassword";

    public static final String sBatchServerUserName = "batchServerUserName";
    public static final String sBatchServerHost = "batchServerHost";
    public static final String sSmbdServerHost = "smbdServerHost";
    public static final String sUi2ServerHost = "ui2ServerHost";
    public static final String sUiServerHost = "uiServerHost";
    public static final String sRtServerHost = "rtServerHost";
    public static final String sRt2ServerHost = "rt2ServerHost";
    public static final String sMqServerHost = "mqServerHost";
    public static final String sRtLbServerHost = "rtLbServerHost";
    public static final String sBatchServerPrivateKeyLocalPath = "batchServerPrivateKeyLocalPath";
    public static final String sSmbdServerPrivateKeyLocalPath = "smbdServerPrivateKeyLocalPath";

    public static final String sBatchServerPort = "batchServerPort";
    public static final String sSmbdServerPort = "smbdServerPort";
    public static final String sSmbdServerUserName = "smbdServerUserName";
    public static final String sAcquisitionFolderOnBatchServerPath = "/opt/netreveal_batch/data/acquisition80026";
    public static final String sSmbdTransactionDirectory = "/opt/netreveal_smbd/amldet/data/SUSPICIOUS_ACTIVITY/transactions/transactions_80026";
    public static final String sAcquisitionWaitingFolderOnBatchServerPath = sAcquisitionFolderOnBatchServerPath
            + "/waiting";
    public static final String sAcquisitionDoneFolderOnBatchServerPath = sAcquisitionFolderOnBatchServerPath + "/done";
    public static final String sAcquisitionBadFolderOnBatchServerPath = sAcquisitionFolderOnBatchServerPath + "/bad";

    public static final String sTestDataAcquisitionFolderPath = "./testFiles/watchlist/testDataAcquisition";
    public static final String sTransactTestFilesPath = sTestDataAcquisitionFolderPath + "/TRANSACTIONS";
    public static final String sCustomerTestFilesPath = sTestDataAcquisitionFolderPath + "/CUSTOMERS";
    public static final String sGroupsTestFilesFolderPath = "./testFiles/groups";
    public static final String sUsersTestFilesFolderPath = "./testFiles/users";
    public static final String sAttachmentsTestFilesFolderPath = "./testFiles/attachments";
    public static final String sRealTimeMessagesFolderPath = "./testFiles/realTimeMessages";
    public static final String sMqChannel = "mqChannel";
    public static final String sQManager = "qManager";
    public static final String sCustomerInputQueueName = "customerInputQueueName";
    public static final String sWlmImiCibInputQueueName = "wlmImiCibInputQueueName";
    public static final String sWlmImiCibInputIsoQueueName = "wlmImiCibInputIsoQueueName";
    public static final String sWlmImiCibOutputOneIsoQueueName = "wlmImiCibOutputOneIsoQueueName";
    public static final String sWlmImiCibOutputTwoIsoQueueName = "wlmImiCibOutputTwoIsoQueueName";
    public static final String sWlmHOInputIsoQueueName = "wlmHOInputIsoQueueName";
    public static final String sWlmHOOutputOneIsoQueueName = "wlmHOOutputOneIsoQueueName";
    public static final String sWlmHOOutputTwoIsoQueueName = "wlmHOOutputTwoIsoQueueName";
    public static final String sWlmHoInputQueueName = "wlmHoInputQueueName";
    public static final String sWlmImiCibOutputOneQueueName = "wlmImiCibOutputOneQueueName";
    public static final String sWlmHoOutputOneQueueName = "wlmHoOutputOneQueueName";
    public static final String sWlmImiCibOutputTwoQueueName = "wlmImiCibOutputTwoQueueName";
    public static final String sCusSloOneQueueName = "cusSloOneQueueName";
    public static final String sCustomerTemplateBatch = "20220701000000|NAT_W_sanity_001|0306900000|NAT_W_sanity_001||||||JOINT STOCK COMPANY ALFA-BANK||||||||||||||||FR|FR|FR||||||||||||C|ACTIVE||||||||||||||||||||||||123456789||||||||||||||||||||||||||||||||||||||||||||||BdT||||||||||||||||||||||||Y|Y||||||||||||\n";
    public static final String sAccountTemplateBatch = "_ACC|_ACC|_ACC||ACTIVE|D|EUR|20200531||1666.65||||000003|EMPLOYEE_ID||||||||||||||||||||||||||||||||||||||||||||||||||||||||||20200830||\n";
    public static final String sCusRomOneQueueName = "cusRomOneQueueName";
    public static final String sMqUserId = "mqUserId";
    public static final String sMqUserPassword = "mqUserPassword";
    public static final String sMqPort = "mqPort";
    public static final String sAppTestEnvironment = "application.environment";
    public static final String sApplicationHostName = "application.hostname";
    public static final int DEFAULT_WAIT_INTERVAL_IN_SECONDS = 6;
    public static String sMxMessageEnvelope = """
            <Message> 
                <Id>idplaceholder</Id> 
                <Type>SWIFT-MX</Type> 
                <Sequence>WLMAGS_GenericTransaction_RT_JMS</Sequence> 
            <Data><![CDATA[ 
            QWERTY 
            ]]>   
            </Data> 
            </Message> 
            """;
}
