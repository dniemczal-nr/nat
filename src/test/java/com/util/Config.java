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
    private static final String appHostName = System.getProperty(appHostnameKey, sDefaultAppHostname).toUpperCase();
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

    public static String getNordeaBatchWatchlistDirectory() {
        return getProperty(sNordeaBatchWatchlistDirectory, true);
    }

    public static String getNordeaQaUiHostname() {
        return getProperty(sNordeaQaUiHostname, false);
    }

    public static String getNordeaQaUiNorkomLogDirectory() {
        return getProperty(sNordeaQaUiNorkomLogDirectory, false);
    }

    public static String getNordeaBatchHostname() {
        return getProperty(sNordeaBatchHostname, true);
    }

    public static String getNordeaHostname() {
        return getProperty(sNordeaHostname, true);
    }

    public static String getNordeaBatchSwiftMessagesDirectory() {
        return getProperty(sNordeaBatchSwiftMessagesDirectory, true);
    }

    public static String getNordeaBatchSepaMessagesDirectory() {
        return getProperty(sNordeaBatchSepaMessagesDirectory, true);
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

    public static String getUserDataDefaultPassword() {
        return getProperty(sUserDataDefaultPassword, false);
    }

    public static String getUserDataSepaL1InvestigatorUsername() {
        return getProperty(sUserDataSepaL1InvestigatorUsername, false);
    }

    public static String getUserDataSepaL1InvestigatorPassword() {
        return getProperty(sUserDataSepaL1InvestigatorPassword, false);
    }

    public static String getUserDataSepaL1InvestigatorDkUsername() {
        return getProperty(sUserDataSepaL1InvestigatorDKUsername, false);
    }

    public static String getUserDataSepaL1InvestigatorDkPassword() {
        return getProperty(sUserDataSepaL1InvestigatorDKPassword, false);
    }

    public static String getUserDataSepaL1SupervisorUsername() {
        return getProperty(sUserDataSepaL1SupervisorUsername, false);
    }

    public static String getUserDataSepaL1SupervisorPassword() {
        return getProperty(sUserDataSepaL1SupervisorPassword, false);
    }

    public static String getUserDataSepaL1SupervisorDkUsername() {
        return getProperty(sUserDataSepaL1SupervisorDKUsername, false);
    }

    public static String getUserDataSepaL1SupervisorDkPassword() {
        return getProperty(sUserDataSepaL1SupervisorDKPassword, false);
    }

    public static String getUserDataSepaL1TraineeUsername() {
        return getProperty(sUserDataSepaL1TraineeUsername, false);
    }

    public static String getUserDataSepaL1TraineePassword() {
        return getProperty(sUserDataSepaL1TraineePassword, false);
    }

    public static String getUserDataSepaL1TraineeDkUsername() {
        return getProperty(sUserDataSepaL1TraineeDKUsername, false);
    }

    public static String getUserDataSepaL1TraineeDkPassword() {
        return getProperty(sUserDataSepaL1TraineeDKPassword, false);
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

    public static String getUserDataSepaL2InvestigatorDkUsername() {
        return getProperty(sUserDataSepaL2InvestigatorDKUsername, false);
    }

    public static String getUserDataSepaL2InvestigatorDkPassword() {
        return getProperty(sUserDataSepaL2InvestigatorDKPassword, false);
    }

    public static String getUserDataSepaL2SupervisorDkUsername() {
        return getProperty(sUserDataSepaL2SupervisorDKUsername, false);
    }

    public static String getUserDataSepaL2SupervisorDkPassword() {
        return getProperty(sUserDataSepaL2SupervisorDKPassword, false);
    }

    public static String getUserDataSepaL2TraineeDkUsername() {
        return getProperty(sUserDataSepaL2TraineeDKUsername, false);
    }

    public static String getUserDataSepaL2TraineeDkPassword() {
        return getProperty(sUserDataSepaL2TraineeDKPassword, false);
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

    public static String getUserDataSepaL3SanctionInvestigatorDkUsername() {
        return getProperty(sUserDataSepaL3SanctionInvestigatorDkUsername, false);
    }

    public static String getUserDataSepaL3SanctionInvestigatorDkPassword() {
        return getProperty(sUserDataSepaL3SanctionInvestigatorDkPassword, false);
    }

    public static String getUserDataSepaL3FraudInvestigatorDkUsername() {
        return getProperty(sUserDataSepaL3FraudInvestigatorDkUsername, false);
    }

    public static String getUserDataSepaL3FraudInvestigatorDkPassword() {
        return getProperty(sUserDataSepaL3FraudInvestigatorDkPassword, false);
    }

    public static String getUserDataSepaL3SupervisorDkUsername() {
        return getProperty(sUserDataSepaL3SupervisorDkUsername, false);
    }

    public static String getUserDataSepaL3SupervisorDkPassword() {
        return getProperty(sUserDataSepaL3SupervisorDkPassword, false);
    }

    public static String getUserDataSepaL3SanctionTraineeDkUsername() {
        return getProperty(sUserDataSepaL3SanctionTraineeDkUsername, false);
    }

    public static String getUserDataSepaL3SanctionTraineeDkPassword() {
        return getProperty(sUserDataSepaL3SanctionTraineeDkPassword, false);
    }

    public static String getUserDataSepaL3FraudTraineeDkUsername() {
        return getProperty(sUserDataSepaL3FraudTraineeDkUsername, false);
    }

    public static String getUserDataSepaL3FraudTraineeDkPassword() {
        return getProperty(sUserDataSepaL3FraudTraineeDkPassword, false);
    }

    public static String getUserDataInternationUnitsInvestigatorGbUsername() {
        return getProperty(sUserDataInternationUnitsInvestigatorGbUsername, false);
    }

    public static String getUserDataInternationUnitsInvestigatorGbPassword() {
        return getProperty(sUserDataInternationUnitsInvestigatorGbPassword, false);
    }

    public static String getUserDataInternationUnitsInvestigatorCnUsername() {
        return getProperty(sUserDataInternationUnitsInvestigatorCnUsername, false);
    }

    public static String getUserDataInternationUnitsInvestigatorCnPassword() {
        return getProperty(sUserDataInternationUnitsInvestigatorCnPassword, false);
    }

    public static String getUserDataWatchlistAdministratorUsername() {
        return getProperty(sUserDataWatchlistAdministratorUsername, false);
    }

    public static String getUserDataWatchlistAdministratorPassword() {
        return getProperty(sUserDataWatchlistAdministratorPassword, false);
    }

    public static String getUserDataMatchExclusionAdministratorUsername() {
        return getProperty(sUserDataMatchExclusionAdministratorUsername, false);
    }

    public static String getUserDataMatchExclusionAdministratorPassword() {
        return getProperty(sUserDataMatchExclusionAdministratorPassword, false);
    }

    public static String getUserDataWlmScreeningAdministratorUsername() {
        return getProperty(sUserDataWlmScreeningAdministratorUsername, false);
    }

    public static String getUserDataWlmScreeningAdministratorPassword() {
        return getProperty(sUserDataWlmScreeningAdministratorPassword, false);
    }

    public static String getUserWlmAlertInvestigationAdministratorUsername() {
        return getProperty(sUserWlmAlertInvestigationAdministratorUsername, false);
    }

    public static String getUserWlmAlertInvestigationAdministratorPassword() {
        return getProperty(sUserWlmAlertInvestigationAdministratorPassword, false);
    }

    public static String getUserWlmManualScreeningUsername() {
        return getProperty(sUserDataWlmManualScreeningUsername, false);
    }

    public static String getUserWlmManualScreeningPassword() {
        return getProperty(sUserDataWlmManualScreeningPassword, false);
    }

    public static String getUserDataTssL1InvestigatorEeGroupUsername() {
        return getProperty(sUserDataTssL1InvestigatorEeGroupUsername, false);
    }

    public static String getUserDataTssL1InvestigatorEeGroupPassword() {
        return getProperty(sUserDataTssL1InvestigatorEeGroupPassword, false);
    }

    public static String getUserDataTssL1InvestigatorEeGroupRrUsername() {
        return getProperty(sUserDataTssL1InvestigatorEeGroupRrUsername, false);
    }

    public static String getUserDataTssL1InvestigatorEeGroupRrPassword() {
        return getProperty(sUserDataTssL1InvestigatorEeGroupRrPassword, false);
    }

    public static String getUserDataTssL1TraineeEeGroupUsername() {
        return getProperty(sUserDataTssL1TraineeEeGroupUsername, false);
    }

    public static String getUserDataTssL1TraineeEeGroupPassword() {
        return getProperty(sUserDataTssL1TraineeEeGroupPassword, false);
    }

    public static String getUserDataTssL1TraineeEeGroupRrUsername() {
        return getProperty(sUserDataTssL1TraineeEeGroupRrUsername, false);
    }

    public static String getUserDataTssL1TraineeEeGroupRrPassword() {
        return getProperty(sUserDataTssL1TraineeEeGroupRrPassword, false);
    }

    public static String getUserDataTssL2InvestigatorEeGroupUsername() {
        return getProperty(sUserDataTssL2InvestigatorEeGroupUsername, false);
    }

    public static String getUserDataTssL2InvestigatorEeGroupPassword() {
        return getProperty(sUserDataTssL2InvestigatorEeGroupPassword, false);
    }

    public static String getUserDataTssL2InvestigatorEeGroupRrUsername() {
        return getProperty(sUserDataTssL2InvestigatorEeGroupRrUsername, false);
    }

    public static String getUserDataTssL2InvestigatorEeGroupRrPassword() {
        return getProperty(sUserDataTssL2InvestigatorEeGroupRrPassword, false);
    }

    public static String getUserDataTssL2TraineeEeGroupUsername() {
        return getProperty(sUserDataTssL2TraineeEeGroupUsername, false);
    }

    public static String getUserDataTssL2TraineeEeGroupPassword() {
        return getProperty(sUserDataTssL2TraineeEeGroupPassword, false);
    }

    public static String getUserDataTssL2TraineeEeGroupRrUsername() {
        return getProperty(sUserDataTssL2TraineeEeGroupRrUsername, false);
    }

    public static String getUserDataTssL2TraineeEeGroupRrPassword() {
        return getProperty(sUserDataTssL2TraineeEeGroupRrPassword, false);
    }

    public static String getUserDataTssL3SanctionInvestigatorEeGroupUsername() {
        return getProperty(sUserDataTssL3SanctionInvestigatorEeGroupUsername, false);
    }

    public static String getUserDataTssL3SanctionInvestigatorEeGroupPassword() {
        return getProperty(sUserDataTssL3SanctionInvestigatorEeGroupPassword, false);
    }

    public static String getUserDataTssL3SanctionInvestigatorEeGroupRrUsername() {
        return getProperty(sUserDataTssL3SanctionInvestigatorEeGroupRrUsername, false);
    }

    public static String getUserDataTssL3SanctionInvestigatorEeGroupRrPassword() {
        return getProperty(sUserDataTssL3SanctionInvestigatorEeGroupRrPassword, false);
    }

    public static String getUserDataTssL3SanctionTraineeEeGroupUsername() {
        return getProperty(sUserDataTssL3SanctionTraineeEeGroupUsername, false);
    }

    public static String getUserDataTssL3SanctionTraineeEeGroupPassword() {
        return getProperty(sUserDataTssL3SanctionTraineeEeGroupPassword, false);
    }

    public static String getUserDataTssL3SanctionTraineeEeGroupRrUsername() {
        return getProperty(sUserDataTssL3SanctionTraineeEeGroupRrUsername, false);
    }

    public static String getUserDataTssL3SanctionTraineeEeGroupRrPassword() {
        return getProperty(sUserDataTssL3SanctionTraineeEeGroupRrPassword, false);
    }

    public static String getUserDataTssL3FraudInvestigatorEeGroupUsername() {
        return getProperty(sUserDataTssL3FraudInvestigatorEeGroupUsername, false);
    }

    public static String getUserDataTssL3FraudInvestigatorEeGroupPassword() {
        return getProperty(sUserDataTssL3FraudInvestigatorEeGroupPassword, false);
    }

    public static String getUserDataTssL3FraudInvestigatorEeGroupRrUsername() {
        return getProperty(sUserDataTssL3FraudInvestigatorEeGroupRrUsername, false);
    }

    public static String getUserDataTssL3FraudInvestigatorEeGroupRrPassword() {
        return getProperty(sUserDataTssL3FraudInvestigatorEeGroupRrPassword, false);
    }

    public static String getUserDataTssL3FraudTraineeEeGroupUsername() {
        return getProperty(sUserDataTssL3FraudTraineeEeGroupUsername, false);
    }

    public static String getUserDataTssL3FraudTraineeEeGroupPassword() {
        return getProperty(sUserDataTssL3FraudTraineeEeGroupPassword, false);
    }

    public static String getUserDataTssL3FraudTraineeEeGroupRrUsername() {
        return getProperty(sUserDataTssL3FraudTraineeEeGroupRrUsername, false);
    }

    public static String getUserDataTssL3FraudTraineeEeGroupRrPassword() {
        return getProperty(sUserDataTssL3FraudTraineeEeGroupRrPassword, false);
    }

    public static String getNordeaDevHostname() {
        return getProperty(sNordeaDevHostname, true);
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

    public static String getMqUsername() {
        return getProperty(sMqUsername, true);
    }

    public static String getMqPassword() {
        return getProperty(sMqPassword, true);
    }

    public static String getMqHostname() {
        return getProperty(sMqHostname, true);
    }

    public static String getMqChannel() {
        return getProperty(sMqChannel, true);
    }

    public static int getMqPort() {
        return Integer.parseInt(getProperty(sQueuePort, true));
    }

    public static String getMqManager() {
        return getProperty(sQueueManager, true);
    }

    public static String getSshAuthType() {
        return getProperty(sSshAuthType, true);
    }

    public static String getPpkPath() {
        return getProperty(sPpkPath, true);
    }
}