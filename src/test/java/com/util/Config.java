package com.util;

import java.io.File;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URLClassLoader;
import java.util.Locale;
import java.util.ResourceBundle;

import static com.util.Constants.*;
import static com.util.Constants.sDBDriverName;

public class Config {

    private static final String properties = System.getProperty(propertyFileKey, sDefaultPropertyFilePath);
    private static final String appHostName = System.getProperty(appHostnameKey, sDefaultAppHostname);
    private static final String appPort = System.getProperty(appPortKey, sDefaultAppPort);
    private static ResourceBundle bundle;

    private static ResourceBundle getResourceBundle() {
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
            value = bundle.getString(appHostName + "." + s);
            System.out.println("Property Loaded: '" + appHostName + "." + s + "=" + value + "'");
            return value;
        } else {
            value = bundle.getString(s);
            System.out.println("Property Loaded: '" + s + "=" + value + "'");
            return value;
        }
    }

    public static String getLoginURL() {
        String loginURL = "http://" + appHostName + ":" + getAppPort() + appsLoginURL;
        System.out.println("Login URL: " + loginURL);
        return loginURL;
    }

    public static String getLogoutURL() {
        String logoutURL = "http://" + appHostName + ":" + getAppPort() + appsLogoutURL;
        System.out.println("Logout URL: " + logoutURL);
        return logoutURL;
    }

    public static String getProjectsharePath() {
        return getProperty(sProjectsharePath, false);
    }

    public static String getProjectsharePassword() {
        return getProperty(sProjectsharePassword, false);
    }

    public static String getProjectshareUsername() {
        return getProperty(sProjectshareUsername, false);
    }

    public static String getProjectshareURL() {
        String loginURL = "http://" + getProjectshareUsername() + ":" + getProjectsharePassword() + "@" + getProjectsharePath();
        System.out.println("Login URL: " + loginURL);
        return loginURL;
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
        return getProperty(sDBDriverName, false);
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

    public static String getSvnMessageDirectory() {
        return getProperty(sSVNMessageDirectory, false);
    }

    public static String getUserDataAdminUsername() {
        return getProperty(sUserDataAdminUsername, false);
    }

    public static String getUserDataAdminPassword() {
        return getProperty(sUserDataAdminPassword, false);
    }

    public static String getUserDataAmlAnalystUsername() {
        return getProperty(sUserDataAmlAnalystUsername, false);
    }

    public static String getUserDataAmlOfficerUsername() {
        return getProperty(sUserDataAmlOfficerUsername, false);
    }

    public static String getUserDataAmlGovernanceUsername() {
        return getProperty(sUserDataAmlGovernanceUsername, false);
    }

    public static String getUserDataReviewerUsername() {
        return getProperty(sUserDataReviewerUsername, false);
    }

    public static String getUserDataRelationshipManagerUsername() {
        return getProperty(sUserDataRelationshipManagerUsername, false);
    }

    public static String getUserDataAssistantRelationshipManagerUsername() {
        return getProperty(sUserDataAssistantRelationshipManagerUsername, false);
    }

    public static String getUserDataGeneralManagerUsername() {
        return getProperty(sUserDataGeneralManagerUsername, false);
    }

    public static String getUserDataAmlGovernance2Username() {
        return getProperty(sUserDataAmlGovernance2Username, false);
    }

    public static String getUserDataGroupDelegateUsername() {
        return getProperty(sUserDataGroupDelegateUsername, false);
    }

    public static String getUserDataQualityAssuranceLocalUsername() {
        return getProperty(sUserDataQualityAssuranceLocalUsername, false);
    }

    public static String getUserDataQualityAssuranceUsername() {
        return getProperty(sUserDataQualityAssuranceUsername, false);
    }

    public static String getUserDataItAdministratorMonitoringUsername() {
        return getProperty(sUserDataItAdministratorMonitoringUsername, false);
    }

    public static String getUserDataItAdministratorDispositiveUsername() {
        return getProperty(sUserDataItAdministratorDispositiveUsername, false);
    }

    public static String getUserDataL1AnalystUsername() {
        return getProperty(sUserDataL1AnalystUsername, false);
    }

    public static String getUserDataL1AnalystExternalCcUsername() {
        return getProperty(sUserDataL1AnalystExternalCcUsername, false);
    }

    public static String getUserDataL1SupervisorUsername() {
        return getProperty(sUserDataL1SupervisorUsername, false);
    }

    public static String getUserDataL1SupervisorExternalCcUsername() {
        return getProperty(sUserDataL1SupervisorExternalCcUsername, false);
    }

    public static String getUserDataL2SupervisorUsername() {
        return getProperty(sUserDataL2SupervisorUsername, false);
    }

    public static String getUserDataL2AnalystUsername() {
        return getProperty(sUserDataL2AnalystUsername, false);
    }

    public static String getUserDataCompetenceCenterManagerUsername() {
        return getProperty(sUserDataCompetenceCenterManagerUsername, false);
    }

    public static String getUserDataAmlOfficerHeadOfficeUsername() {
        return getProperty(sUserDataAmlOfficerHeadOfficeUsername, false);
    }

    public static String getUserDataQaTeamUsername() {
        return getProperty(sUserDataQaTeamUsername, false);
    }

    public static String getUserDataFirstLevelControlsUsername() {
        return getProperty(sUserDataFirstLevelControlsUsername, false);
    }

    public static String getUserDataComplianceAuditUsername() {
        return getProperty(sUserDataComplianceAuditUsername, false);
    }

    public static String getUserDataSarsHeadOfficeFunctionUsername() {
        return getProperty(sUserDataSarsHeadOfficeFunctionUsername, false);
    }

    public static String getUserDataFiAnalystUsername() {
        return getProperty(sUserDataFiAnalystUsername, false);
    }

    public static String getUserDataKycFiL1AnalystUsername() {
        return getProperty(sUserDataKycFiL1AnalystUsername, false);
    }

    public static String getUserDataKycFiCompetenceCenterManagerUsername() {
        return getProperty(sUserDataKycFiCompetenceCenterManagerUsername, false);
    }

    public static String getUserDataOrganizzazioneUsername() {
        return getProperty(sUserDataOrganizzazioneUsername, false);
    }

    public static String getUserDataKycFiQaTeamUsername() {
        return getProperty(sUserDataKycFiQaTeamUsername, false);
    }

    public static String getUserDataDcoUsername() {
        return getProperty(sUserDataDcoUsername, false);
    }

    public static String getUserDataAmlAnalystPassword() {
        return getProperty(sUserDataAmlAnalystPassword, false);
    }

    public static String getUserDataAmlOfficerPassword() {
        return getProperty(sUserDataAmlOfficerPassword, false);
    }

    public static String getUserDataAmlGovernancePassword() {
        return getProperty(sUserDataAmlGovernancePassword, false);
    }

    public static String getUserDataReviewerPassword() {
        return getProperty(sUserDataReviewerPassword, false);
    }

    public static String getUserDataRelationshipManagerPassword() {
        return getProperty(sUserDataRelationshipManagerPassword, false);
    }

    public static String getUserDataAssistantRelationshipManagerPassword() {
        return getProperty(sUserDataAssistantRelationshipManagerPassword, false);
    }

    public static String getUserDataGeneralManagerPassword() {
        return getProperty(sUserDataGeneralManagerPassword, false);
    }

    public static String getUserDataAmlGovernance2Password() {
        return getProperty(sUserDataAmlGovernance2Password, false);
    }

    public static String getUserDataGroupDelegatePassword() {
        return getProperty(sUserDataGroupDelegatePassword, false);
    }

    public static String getUserDataQualityAssuranceLocalPassword() {
        return getProperty(sUserDataQualityAssuranceLocalPassword, false);
    }

    public static String getUserDataQualityAssurancePassword() {
        return getProperty(sUserDataQualityAssurancePassword, false);
    }

    public static String getUserDataItAdministratorMonitoringPassword() {
        return getProperty(sUserDataItAdministratorMonitoringPassword, false);
    }

    public static String getUserDataItAdministratorDispositivePassword() {
        return getProperty(sUserDataItAdministratorDispositivePassword, false);
    }

    public static String getUserDataL1AnalystPassword() {
        return getProperty(sUserDataL1AnalystPassword, false);
    }

    public static String getUserDataL1AnalystExternalCcPassword() {
        return getProperty(sUserDataL1AnalystExternalCcPassword, false);
    }

    public static String getUserDataL1SupervisorPassword() {
        return getProperty(sUserDataL1SupervisorPassword, false);
    }

    public static String getUserDataL1SupervisorExternalCcPassword() {
        return getProperty(sUserDataL1SupervisorExternalCcPassword, false);
    }

    public static String getUserDataL2SupervisorPassword() {
        return getProperty(sUserDataL2SupervisorPassword, false);
    }

    public static String getUserDataL2AnalystPassword() {
        return getProperty(sUserDataL2AnalystPassword, false);
    }

    public static String getUserDataCompetenceCenterManagerPassword() {
        return getProperty(sUserDataCompetenceCenterManagerPassword, false);
    }

    public static String getUserDataAmlOfficerHeadOfficePassword() {
        return getProperty(sUserDataAmlOfficerHeadOfficePassword, false);
    }

    public static String getUserDataQaTeamPassword() {
        return getProperty(sUserDataQaTeamPassword, false);
    }

    public static String getUserDataFirstLevelControlsPassword() {
        return getProperty(sUserDataFirstLevelControlsPassword, false);
    }

    public static String getUserDataComplianceAuditPassword() {
        return getProperty(sUserDataComplianceAuditPassword, false);
    }

    public static String getUserDataSarsHeadOfficeFunctionPassword() {
        return getProperty(sUserDataSarsHeadOfficeFunctionPassword, false);
    }

    public static String getUserDataKycFiL1AnalystPassword() {
        return getProperty(sUserDataKycFiL1AnalystPassword, false);
    }

    public static String getUserDataKycFiCompetenceCenterManagerPassword() {
        return getProperty(sUserDataKycFiCompetenceCenterManagerPassword, false);
    }

    public static String getUserDataOrganizzazionePassword() {
        return getProperty(sUserDataOrganizzazionePassword, false);
    }

    public static String getUserDataKycFiQaTeamPassword() {
        return getProperty(sUserDataKycFiQaTeamPassword, false);
    }

    public static String getUserDataDcoPassword() {
        return getProperty(sUserDataDcoPassword, false);
    }

    public static String getIspSmbdBinDirectory() {
        return getProperty(sIspSmbdBinDirectory, false);
    }

    public static String getIspSmbdAcquisitionFolder() {
        return getProperty(sIspSmbdAcquisitionFolder, false);
    }

    public static String getIspQaBatchSwiftMessagesDirectory() {
        return getProperty(sIspQaBatchSwiftMessagesDirectory, false);
    }

    public static String getIspSmbdHostname() {
        return getProperty(sIspSmbdHostname, false);
    }

    public static String getIspSmbdUsername() {
        return getProperty(sIspSmbdUsername, false);
    }

    public static String getIspHortonworksHostname() {
        return getProperty(sIspHortonworksHostname, false);
    }

    public static String getIspHortonworksCbTransactions() {
        return getProperty(sIspHortonworksCbTransactions, false);
    }

    public static String getIspHortonworksDsTransactions() {
        return getProperty(sIspHortonworksDsTransactions, false);
    }

    public static String getIspHortonworksScripts() {
        return getProperty(sIspHortonworksScripts, false);
    }

    public static String getIspHortonworksDsScripts() {
        return getProperty(sIspHortonworksDsScripts, false);
    }

    public static String getIspSmbdPassword() {
        return getProperty(sIspSmbdPassword, false);
    }

    public static String getIspSmbdPublicKey() {
        return getProperty(sIspSmbdPublicKey, false);
    }

    public static String getLocalDataGenerationPath() {
        return getProperty(sLocalDataGenerationPath, false);
    }

    public static String getDoneFolderPath() {
        return getProperty(sDoneFolderPath, false);
    }

    public static String getIspWaitingFolder() {
        return getProperty(sIspWaitingFolder, false);
    }

    public static String getIspBadFolderPath() {
        return getProperty(sIspBadFolderPath, false);
    }
}