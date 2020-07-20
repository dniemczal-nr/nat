package com.util;

import java.io.File;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URLClassLoader;
import java.util.Locale;
import java.util.ResourceBundle;

import static com.util.Constants.*;

public class Config {

    private static final String properties = System.getProperty(propertyFileKey, sDefaultPropertyFilePath);
    private static final String appHostName = System.getProperty(appHostnameKey, sDefaultAppHostname);
    private static final String appPort = System.getProperty(appPortKey, sDefaultAppPort);
    private static final String gridUrl = System.getProperty(gridUrlKey);
    private static final String headlessMode = System.getProperty(headlessKey);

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

    public static String getDBConnectString() {
        return getProperty(sDBConnectionString, true);
    }

    public static String getDBUserName() {
        return getProperty(sDBUsername, true);
    }

    public static String getDBPassword() {
        return getProperty(sDBPassword, true);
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

    public static String getSvnSmbdTestdataDirectory() {
        return getProperty(sSvnSmbdTestdataDirectory, false);
    }

    public static String getNordeaQaUsername() {
        return getProperty(sNordeaQaUsername, false);
    }

    public static String getNordeaQaPassword() {
        return getProperty(sNordeaQaPassword, false);
    }

    public static String getNordeaQaBatchWatchlistDirectory() {
        return getProperty(sNordeaQaBatchWatchlistDirectory, true);
    }

    public static String getNordeaQaUiHostname() {
        return getProperty(sNordeaQaUiHostname, false);
    }

    public static String getNordeaQaUiNorkomLogDirectory() {
        return getProperty(sNordeaQaUiNorkomLogDirectory, false);
    }

    public static String getNordeaQaBatchHostname() {
        return getProperty(sNordeaQaBatchHostname, true);
    }

    public static String getNordeaHostname() {
        return getProperty(sNordeaHostname, true);
    }

    public static String getNordeaQaBatchSwiftMessagesDirectory() {
        return getProperty(sNordeaQaBatchSwiftMessagesDirectory, true);
    }

    public static String getNordeaQaBatchSepaMessagesDirectory() {
        return getProperty(sNordeaQaBatchSepaMessagesDirectory, true);
    }

    public static String getUserDataAdminUsername() {
        return getProperty(sUserDataAdminUsername, false);
    }

    public static String getUserDataAdminPassword() {
        return getProperty(sUserDataAdminPassword, false);
    }

    public static String getUserDataAmlInvestigatorUsername() {
        return getProperty(sUserDataAmlInvestigatorUsername, false);
    }

    public static String getUserDataAmlInvestigatorPassword() {
        return getProperty(sUserDataAmlInvestigatorPassword, false);
    }

    public static String getUserDataMlroUsername() {
        return getProperty(sUserDataMlroUsername, false);
    }

    public static String getUserDataMlroPassword() {
        return getProperty(sUserDataMlroPassword, false);
    }

    public static String getUserDataAmlSupervisorUsername() {
        return getProperty(sUserDataAmlSupervisorUsername, false);
    }

    public static String getUserDataAmlSupervisorPassword() {
        return getProperty(sUserDataAmlSupervisorPassword, false);
    }

    public static String getUserDataAmlReadOnlyUsername() {
        return getProperty(sUserDataAmlReadOnlyUsername, false);
    }

    public static String getUserDataAmlReadOnlyPassword() {
        return getProperty(sUserDataAmlReadOnlyPassword, false);
    }

    public static String getUserDataAmlQualityAssuranceUsername() {
        return getProperty(sUserDataAmlQualityAssuranceUsername, false);
    }

    public static String getUserDataAmlQualityAssurancePassword() {
        return getProperty(sUserDataAmlQualityAssurancePassword, false);
    }

    public static String getUserDataAmlSystemAdministrationUsername() {
        return getProperty(sUserDataAmlSystemAdministrationUsername, false);
    }

    public static String getUserDataAmlSystemAdministrationPassword() {
        return getProperty(sUserDataAmlSystemAdministrationPassword, false);
    }

    public static String getUserDataAmlUserAdministrationUsername() {
        return getProperty(sUserDataAmlUserAdministrationUsername, false);
    }

    public static String getUserDataAmlUserAdministrationPassword() {
        return getProperty(sUserDataAmlUserAdministrationPassword, false);
    }

    public static String getUserDataAmlAdministrationRoleUsername() {
        return getProperty(sUserDataAmlAdministrationRoleUsername, false);
    }

    public static String getUserDataAmlAdministrationRolePassword() {
        return getProperty(sUserDataAmlAdministrationRolePassword, false);
    }

    public static String getUserDataAmlEnterpriseInvestigationAdministratorUsername() {
        return getProperty(sUserDataAmlEnterpriseInvestigationAdministratorUsername, false);
    }

    public static String getUserDataAmlEnterpriseInvestigationAdministratorPassword() {
        return getProperty(sUserDataAmlEnterpriseInvestigationAdministratorPassword, false);
    }

    public static String getUserDataAmlScenarioManagerUsername() {
        return getProperty(sUserDataAmlScenarioManagerUsername, false);
    }

    public static String getUserDataAmlScenarioManagerPassword() {
        return getProperty(sUserDataAmlScenarioManagerPassword, false);
    }

    public static String getUserDataAmlNordeaLocalAdministratorUsername() {
        return getProperty(sUserDataAmlNordeaLocalAdministratorUsername, false);
    }

    public static String getUserDataAmlNordeaLocalAdministratorPassword() {
        return getProperty(sUserDataAmlNordeaLocalAdministratorPassword, false);
    }

    public static String getUserDataAmlGroupCroRoleUsername() {
        return getProperty(sUserDataAmlGroupCroRoleUsername, false);
    }

    public static String getUserDataAmlGroupCroRolePassword() {
        return getProperty(sUserDataAmlGroupCroRolePassword, false);
    }

    public static String getUserDataAmlCommandAndControlReportBuilderUsername() {
        return getProperty(sUserDataAmlCommandAndControlReportBuilderUsername, false);
    }

    public static String getUserDataAmlCommandAndControlReportBuilderPassword() {
        return getProperty(sUserDataAmlCommandAndControlReportBuilderPassword, false);
    }

    public static String getUserDataAmlCommandAndControlAdministratorUsername() {
        return getProperty(sUserDataAmlCommandAndControlAdministratorUsername, false);
    }

    public static String getUserDataAmlCommandAndControlAdministratorPassword() {
        return getProperty(sUserDataAmlCommandAndControlAdministratorPassword, false);
    }

    public static String getUserDataAmlScenarioManagerListsDenmarkUsername() {
        return getProperty(sUserDataAmlScenarioManagerListsDenmarkUsername, false);
    }

    public static String getUserDataAmlScenarioManagerListsDenmarkPassword() {
        return getProperty(sUserDataAmlScenarioManagerListsDenmarkPassword, false);
    }

    public static String getUserDataWlmRtL1Investigator4EyesOnUsername() {
        return getProperty(sUserDataWlmRtL1Investigator4EyesOnUsername, false);
    }

    public static String getUserDataWlmRtL1Investigator4EyesOnPassword() {
        return getProperty(sUserDataWlmRtL1Investigator4EyesOnPassword, false);
    }

    public static String getUserDataWlmRtL1Investigator4EyesOffUsername() {
        return getProperty(sUserDataWlmRtL1Investigator4EyesOffUsername, false);
    }

    public static String getUserDataWlmRtL1Investigator4EyesOffPassword() {
        return getProperty(sUserDataWlmRtL1Investigator4EyesOffPassword, false);
    }

    public static String getUserDataWlmRtL1Investigator4EyesRequiredUsername() {
        return getProperty(sUserDataWlmRtL1Investigator4EyesRequiredUsername, false);
    }

    public static String getUserDataWlmRtL1Investigator4EyesRequiredPassword() {
        return getProperty(sUserDataWlmRtL1Investigator4EyesRequiredPassword, false);
    }

    public static String getUserDataWlmRtL1SupervisorUsername() {
        return getProperty(sUserDataWlmRtL1SupervisorUsername, false);
    }

    public static String getUserDataWlmRtL1SupervisorPassword() {
        return getProperty(sUserDataWlmRtL1SupervisorPassword, false);
    }

    public static String getUserDataSepaL1InvestigatorUsername() {
        return getProperty(sUserDataSepaL1InvestigatorUsername, false);
    }

    public static String getUserDataSepaL1InvestigatorPassword() {
        return getProperty(sUserDataSepaL1InvestigatorPassword, false);
    }

    public static String getUserDataSepaL1DKInvestigatorDkUsername() {
        return getProperty(sUserDataSepaL1InvestigatorDKUsername, false);
    }

    public static String sUserDataSepaL1InvestigatorDkPassword() {
        return getProperty(sUserDataSepaL1InvestigatorDKPassword, false);
    }

    public static String getUserDataSepaL1SupervisorUsername() {
        return getProperty(sUserDataSepaL1SupervisorUsername, false);
    }

    public static String getUserDataSepaL1SupervisorPassword() {
        return getProperty(sUserDataSepaL1SupervisorPassword, false);
    }

    public static String getUserDataSepaL1TraineeUsername() {
        return getProperty(sUserDataSepaL1TraineeUsername, false);
    }

    public static String getUserDataSepaL1TraineePassword() {
        return getProperty(sUserDataSepaL1TraineePassword, false);
    }

    public static String getUserDataSepaL2InvestigatorUsername() {
        return getProperty(sUserDataSepaL2InvestigatorUsername, false);
    }

    public static String getUserDataSepaL2InvestigatorPassword() {
        return getProperty(sUserDataSepaL2InvestigatorPassword, false);
    }

    public static String getUserDataSepaL2SupervisorUsername() {
        return getProperty(sUserDataSepaL2SupervisorUsername, false);
    }

    public static String getUserDataSepaL2SupervisorPassword() {
        return getProperty(sUserDataSepaL2SupervisorPassword, false);
    }

    public static String getUserDataSepaL2TraineeUsername() {
        return getProperty(sUserDataSepaL2TraineeUsername, false);
    }

    public static String getUserDataSepaL2TraineePassword() {
        return getProperty(sUserDataSepaL2TraineePassword, false);
    }

    public static String getUserDataSepaL3SanctionInvestigatorUsername() {
        return getProperty(sUserDataSepaL3SanctionInvestigatorUsrn, false);
    }

    public static String getUserDataSepaL3SanctionInvestigatorPassword() {
        return getProperty(sUserDataSepaL3SanctionInvestigatorPwd, false);
    }

    public static String getUserDataSepaL3FraudInvestigatorUsername() {
        return getProperty(sUserDataSepaL3FraudInvestigatorUsername, false);
    }

    public static String getUserDataSepaL3FraudInvestigatorPassword() {
        return getProperty(sUserDataSepaL3FraudInvestigatorPassword, false);
    }

    public static String getUserDataSepaL3SupervisorUsername() {
        return getProperty(sUserDataSepaL3SupervisorUsername, false);
    }

    public static String getUserDataSepaL3SupervisorPassword() {
        return getProperty(sUserDataSepaL3SupervisorPassword, false);
    }

    public static String getUserDataSepaL3SanctionTraineeUsername() {
        return getProperty(sUserDataSepaL3SanctionTraineeUsername, false);
    }

    public static String getUserDataSepaL3SanctionTraineePassword() {
        return getProperty(sUserDataSepaL3SanctionTraineePassword, false);
    }

    public static String getUserDataSepaL3FraudTraineeUsername() {
        return getProperty(sUserDataSepaL3FraudTraineeUsername, false);
    }

    public static String getUserDataSepaL3FraudTraineePassword() {
        return getProperty(sUserDataSepaL3FraudTraineePassword, false);
    }

    public static String getUserDataWachlistAdministratorUsername() {
        return getProperty(sUserDataWachlistAdministratorUsername, false);
    }

    public static String getUserDataWachlistAdministratorPassword() {
        return getProperty(sUserDataWachlistAdministratorPassword, false);
    }

    public static String getUserDataMatchExclusionAdministratorUsername() {
        return getProperty(sUserDataMatchExclusionAdministratorUsername, false);
    }

    public static String getUserDataMatchExclusionAdministratorPassword() {
        return getProperty(sUserDataMatchExclusionAdministratorPassword, false);
    }

    public static String getUserDataWLMScreeningAdministratorUsername() {
        return getProperty(sUserDataWLMScreeningAdministratorUsername, false);
    }

    public static String getUserDataWLMScreeningAdministratorPassword() {
        return getProperty(sUserDataWLMScreeningAdministratorPassword, false);
    }

    public static String getUserWLMAlertInvestigationAdministratorUsername() {
        return getProperty(sUserWLMAlertInvestigationAdministratorUsername, false);
    }

    public static String getUserWLMAlertInvestigationAdministratorPassword() {
        return getProperty(sUserWLMAlertInvestigationAdministratorPassword, false);
    }

    public static String getNordeaDevHostname() {
        return getProperty(sNordeaDevHostname, true);
    }

    public static String getNordeaDevBatchSwiftMessagesDirectory() {
        return getProperty(sNordeaDevBatchSwiftMessagesDirectory, true);
    }

    public static String getNordeaDevBatchSepaMessagesDirectory() {
        return getProperty(sNordeaDevBatchSepaMessagesDirectory, true);
    }

    public static String getNordeaSmbdAcquisitionFolder() {
        return getProperty(sNordeaSmbdAcquisitionFolder, false);
    }

    public static String getNordeaSmbdBinDirectory() {
        return getProperty(sNordeaSmbdBinDirectory, false);
    }

    public static String getNordeaSmbdHostname() {
        return getProperty(sNordeaSmbdHostname, false);
    }

    public static String getNordeaSmbdUsername() {
        return getProperty(sNordeaSmbdUsername, false);
    }

    public static String getNordeaSmbdPassword() {
        return getProperty(sNordeaSmbdPassword, false);
    }

    public static String getGridUrl() {
        return gridUrl;
    }

    public static String getHeadlessMode() {
        return headlessMode;
    }
}