package com.util;

import java.time.ZoneId;

public class Constants {

    public static final String propertyFileKey = "prop.file";
    public static final String appHostnameKey = "application.hostname";
    public static final String appPortKey = "application.port";

    public static final String pathToEnvConfigFile = "PathToPnCEnvConfig";

    //If you want to perform test for PnC that is on the other server please comment 1 and uncomment 2
    //with proper ip(ex. localhost/10.111.11.1) and port(ex. 8080/31180)
    // 1.
    public static final String sDefaultAppHostname =
            FileFactory.returnConstValueFromConfigFile("AppAddress", Config.getPathToEnvConf());
    public static final String sDefaultAppPort =
            FileFactory.returnConstValueFromConfigFile("AppPort", Config.getPathToEnvConf());
    // 1. end
    // 2.
    //public static final String sDefaultAppHostname = "10.222.55.4";
    //public static final String sDefaultAppPort = "39880";
    // 2. end
    public static final String appsLoginURL = "/netreveal/login.do";

    public static final String sDefaultPropertyFilePath = "config/environment";
    public static final String sDBConnectionString = "DBConnectionString";
    public static final String sDBUsername = "DBUsername";
    public static final String sDBPassword = "DBPassword";

    public static final String sSVNUsername = "svnUsername";
    public static final String sSVNPassword = "svnPassword";
    public static final String sSVNMessageDirectory = "svnMessageDirectory";

    //PNC
    public static final String sUserAdminUsername = "userAdminUsername";
    public static final String sUserAdminPassword = "userAdminPassword";
    public static final String sUserMotorInvestigatorUsername = "userMotorInvestigatorUsername";
    public static final String sUserMotorInvestigatorPassword = "userMotorInvestigatorPassword";
    public static final String sUserMotorSupervisorUsername = "userMotorSupervisorUsername";
    public static final String sUserMotorSupervisorPassword = "userMotorSupervisorPassword";

    //CANATICs
    public static final String sUserCanaticsUsername = "userCanaticsUsername";
    public static final String sUserCanaticsPassword = "userCanaticsPassword";
    public static final String sUserDgigUsername = "userDgigUsername";
    public static final String sUserDgigPassword = "userDgigPassword";
    public static final String sUserIntUsername = "userIntUsername";
    public static final String sUserIntPassword = "userIntPassword";

    public static final String sQueriesPath = "/com/netreveal/support/queries/";

    public static final ZoneId FROM_TIME_ZONE = ZoneId.of("Etc/GMT+0");
    public static final ZoneId TO_TIME_ZONE = ZoneId.of("Etc/GMT+1");

    public static final int TIME_DIFFERENCE = 5;

    public static final String PATH_TO_NOT_EMPTY_NEW_FILE = "/home/twachowicz/newText.txt";
    public static final String PATH_TO_EMPTY_NEW_FILE = "/home/twachowicz/newEmptyText.txt";
    public static final String BAD_PATH_FOR_NEW_FILE = "twachowicz/newEmptyText.txt";
}
