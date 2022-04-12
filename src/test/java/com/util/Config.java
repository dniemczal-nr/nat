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
    private static final Boolean isCurrentIterationDelta = Boolean.parseBoolean(System.getProperty(
            isCurrentIterationDeltaKey, sIsCurrentIterationDelta));
    private static final String currentIterationNumber = System.getProperty(currentIterationNumberKey,
            sCurrentIterationNumber);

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

    public static String getLoginRtURL() {
        String loginURL = "http://" + getProperty(sRTHostname, true)
                + ":" + getAppPort() + appsLoginURL;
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

    public static boolean getIsCurrentIterationDelta() {
        return isCurrentIterationDelta;
    }

    public static String getCurrentIterationNumber() {
        return currentIterationNumber;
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

    public static String getSvnAtMessageDirectory() {
        String currentIterationNumber = getCurrentIterationNumber();
        if (currentIterationNumber.contains("_")) {
            currentIterationNumber = currentIterationNumber.replace('_','.');
        }
        return getProperty(sSVNAtMessageDirectory, false)
                .replace("XX", currentIterationNumber);
    }

    public static String getSvnMessageDirectory() {
        String currentIterationNumber = getCurrentIterationNumber();
        if (currentIterationNumber.contains("_")) {
            currentIterationNumber = currentIterationNumber.replace('_','.');
        }
        return getProperty(sSVNMessageDirectory, false)
                .replace("XX", currentIterationNumber);
    }

    public static String getSvnMessageDirectory(String directory) {
        String currentIterationNumber = getCurrentIterationNumber();
        if (currentIterationNumber.contains("_")) {
            currentIterationNumber = currentIterationNumber.replace("_", ".");
        }
        return directory.replace("XX", currentIterationNumber);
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

    public static String getRtHostname() {
        return getProperty(sRTHostname, true);
    }

    public static String getNordeaQaRtNorkomLogDirectory() {
        return getProperty(sNordeaQaRtNorkomLogDirectory, true);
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

    public static String getCommonQaUserPassword() {
        return getProperty(sCommonQaUserPassword, false);
    }

    public static String getUserDataAmlInvestigatorUsername() {
        return getProperty(sUserDataAmlInvestigatorUsername, false);
    }

    public static String getUserDataMlroUsername() {
        return getProperty(sUserDataMlroUsername, false);
    }

    public static String getUserDataAmlSupervisorUsername() {
        return getProperty(sUserDataAmlSupervisorUsername, false);
    }

    public static String getUserDataAmlReadOnlyUsername() {
        return getProperty(sUserDataAmlReadOnlyUsername, false);
    }

    public static String getUserDataAmlQualityAssuranceUsername() {
        return getProperty(sUserDataAmlQualityAssuranceUsername, false);
    }

    public static String getUserDataSystemAdministrationRoleUsername() {
        return getProperty(sUserDataSystemAdministrationRoleUsername, false);
    }

    public static String getUserDataUserAdministrationRoleUsername() {
        return getProperty(sUserDataUserAdministrationRoleUsername, false);
    }

    public static String getUserDataAmlAdministrationRoleUsername() {
        return getProperty(sUserDataAmlAdministrationRoleUsername, false);
    }

    public static String getUserDataEnterpriseInvestigationAdministratorRoleUsername() {
        return getProperty(sUserDataEnterpriseInvestigationAdministratorRoleUsername, false);
    }

    public static String getUserDataAmlScenarioManagerRoleUsername() {
        return getProperty(sUserDataAmlScenarioManagerRoleUsername, false);
    }

    public static String getUserDataAmlNordeaLocalAdministratorUsername() {
        return getProperty(sUserDataAmlNordeaLocalAdministratorUsername, false);
    }

    public static String getUserDataAmlGroupCroRoleUsername() {
        return getProperty(sUserDataAmlGroupCroRoleUsername, false);
    }

    public static String getUserDataCommandAndControlReportBuilderRoleUsername() {
        return getProperty(sUserDataCommandAndControlReportBuilderRoleUsername, false);
    }

    public static String getUserDataCommandAndControlAdministratorRoleUsername() {
        return getProperty(sUserDataCommandAndControlAdministratorRoleUsername, false);
    }

    public static String getUserDataScenarioManagerListsDenmarkRoleUsername() {
        return getProperty(sUserDataScenarioManagerListsDenmarkRoleUsername, false);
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

    public static String getUserDataL1InvestigatorRoleUsername() {
        return getProperty(sUserDataL1InvestigatorRoleUsername, false);
    }

    public static String getUserDataL1TssInvestigatorDkGroupUsername() {
        return getProperty(sUserDataL1TssInvestigatorDKGroupUsername, false);
    }

    public static String getUserDataL1SupervisorRoleUsername() {
        return getProperty(sUserDataL1SupervisorRoleUsername, false);
    }

    public static String getUserDataL1TssSupervisorDkGroupUsername() {
        return getProperty(sUserDataL1TssSupervisorDKGroupUsername, false);
    }

    public static String getUserDataL1TraineeRoleUsername() {
        return getProperty(sUserDataL1TraineeRoleUsername, false);
    }

    public static String getUserDataL1TssTraineeDkGroupUsername() {
        return getProperty(sUserDataL1TssTraineeDKGroupUsername, false);
    }

    public static String getUserDataL2InvestigatorRoleUsername() {
        return getProperty(sUserDataL2InvestigatorRoleUsername, false);
    }

    public static String getUserDataL2SupervisorRoleUsername() {
        return getProperty(sUserDataL2SupervisorRoleUsername, false);
    }

    public static String getUserDataL2TraineeRoleUsername() {
        return getProperty(sUserDataL2TraineeRoleUsername, false);
    }

    public static String getUserDataL2TssInvestigatorDkGroupUsername() {
        return getProperty(sUserDataL2TssInvestigatorDKGroupUsername, false);
    }

    public static String getUserDataL2TssSupervisorDkGroupUsername() {
        return getProperty(sUserDataL2TssSupervisorDKGroupUsername, false);
    }

    public static String getUserDataL2TssTraineeDkGroupUsername() {
        return getProperty(sUserDataL2TssTraineeDKGroupUsername, false);
    }

    public static String getUserDataL3SanctionInvestigatorRoleUsername() {
        return getProperty(sUserDataL3SanctionInvestigatorRoleUsername, false);
    }

    public static String getUserDataL3FraudInvestigatorRoleUsername() {
        return getProperty(sUserDataL3FraudInvestigatorRoleUsername, false);
    }

    public static String getUserDataL3TssFraudInvestigatorDkGroupUsername() {
        return getProperty(sUserDataL3TssFraudInvestigatorDkGroupUsername, false);
    }

    public static String getUserDataL3SupervisorRoleUsername() {
        return getProperty(sUserDataL3SupervisorRoleUsername, false);
    }

    public static String getUserDataL3SanctionTraineeRoleUsername() {
        return getProperty(sUserDataL3SanctionTraineeRoleUsername, false);
    }

    public static String getUserDataL3FraudTraineeRoleUsername() {
        return getProperty(sUserDataL3FraudTraineeRoleUsername, false);
    }

    public static String getUserDataL3TssSanctionInvestigatorDkGroupUsername() {
        return getProperty(sUserDataL3TssSanctionInvestigatorDkGroupUsername, false);
    }

    public static String getUserDataSepaL3FraudInvestigatorDkUsername() {
        return getProperty(sUserDataSepaL3FraudInvestigatorDkUsername, false);
    }

    public static String getUserDataL3TssSupervisorDkGroupUsername() {
        return getProperty(sUserDataL3TssSupervisorDkGroupUsername, false);
    }

    public static String getUserDataL3TssSanctionTraineeDkGroupUsername() {
        return getProperty(sUserDataL3TssSanctionTraineeDkGroupUsername, false);
    }

    public static String getUserDataL3TssFraudTraineeDkGroupUsername() {
        return getProperty(sUserDataL3TssFraudTraineeDkGroupUsername, false);
    }

    public static String getUserDataWatchlistAdministratorRoleUsername() {
        return getProperty(sUserDataWatchlistAdministratorRoleUsername, false);
    }

    public static String getUserDataMatchExclusionAdministratorRoleUsername() {
        return getProperty(sUserDataMatchExclusionAdministratorRoleUsername, false);
    }

    public static String getUserDataWlmScreeningAdministratorRoleUsername() {
        return getProperty(sUserDataWlmScreeningAdministratorRoleUsername, false);
    }

    public static String getUserWlmAlertInvestigationAdministratorRoleUsername() {
        return getProperty(sUserWlmAlertInvestigationAdministratorRoleUsername, false);
    }

    public static String getUserWlmManualScreeningRoleUsername() {
        return getProperty(sUserDataWlmManualScreeningRoleUsername, false);
    }

    public static String getUserDataTssL1InvestigatorNoGroupUsername() {
        return getProperty(sUserDataTssL1InvestigatorNoGroupUsername, false);
    }

    public static String getUserDataTssL1InvestigatorNoGroupRrUsername() {
        return getProperty(sUserDataTssL1InvestigatorNoGroupRrUsername, false);
    }

    public static String getUserDataTssL1TraineeNoGroupUsername() {
        return getProperty(sUserDataTssL1TraineeNoGroupUsername, false);
    }

    public static String getUserDataTssL1TraineeNoGroupRrUsername() {
        return getProperty(sUserDataTssL1TraineeNoGroupRrUsername, false);
    }

    public static String getUserDataTssL2InvestigatorNoGroupUsername() {
        return getProperty(sUserDataTssL2InvestigatorNoGroupUsername, false);
    }

    public static String getUserDataTssL2InvestigatorNoGroupRrUsername() {
        return getProperty(sUserDataTssL2InvestigatorNoGroupRrUsername, false);
    }

    public static String getUserDataTssL2TraineeNoGroupUsername() {
        return getProperty(sUserDataTssL2TraineeNoGroupUsername, false);
    }

    public static String getUserDataTssL2TraineeNoGroupRrUsername() {
        return getProperty(sUserDataTssL2TraineeNoGroupRrUsername, false);
    }

    public static String getUserDataTssL3SanctionInvestigatorNoGroupUsername() {
        return getProperty(sUserDataTssL3SanctionInvestigatorNoGroupUsername, false);
    }

    public static String getUserDataTssL3SanctionInvestigatorNoGroupRrUsername() {
        return getProperty(sUserDataTssL3SanctionInvestigatorNoGroupRrUsername, false);
    }

    public static String getUserDataTssL3SanctionTraineeNoGroupUsername() {
        return getProperty(sUserDataTssL3SanctionTraineeNoGroupUsername, false);
    }

    public static String getUserDataTssL3SanctionTraineeNoGroupRrUsername() {
        return getProperty(sUserDataTssL3SanctionTraineeNoGroupRrUsername, false);
    }

    public static String getUserDataTssL3FraudInvestigatorNoGroupUsername() {
        return getProperty(sUserDataTssL3FraudInvestigatorNoGroupUsername, false);
    }

    public static String getUserDataTssL3FraudInvestigatorNoGroupRrUsername() {
        return getProperty(sUserDataTssL3FraudInvestigatorNoGroupRrUsername, false);
    }

    public static String getUserDataTssL3FraudTraineeNoGroupUsername() {
        return getProperty(sUserDataTssL3FraudTraineeNoGroupUsername, false);
    }

    public static String getUserDataTssL3FraudTraineeNoGroupRrUsername() {
        return getProperty(sUserDataTssL3FraudTraineeNoGroupRrUsername, false);
    }

    public static String getUserDataWlmReportingGbUsername() {
        return getProperty(sUserDataWlmReportingGbUsername, false);
    }

    public static String getUserDataWlmReportingGbPassword() {
        return getProperty(sUserDataWlmReportingGbPassword, false);
    }

    public static String getUserDataWlmReportingAdministrationNordeaGroupUsername() {
        return getProperty(sUserDataWlmReportingAdministrationNordeaGroupUsername, false);
    }

    public static String getUserDataWlmReportingAdministrationNordeaGroupPassword() {
        return getProperty(sUserDataWlmReportingAdministrationNordeaGroupPassword, false);
    }

    public static String getUserDataWlmReportingAdministrationNordicGroupUsername() {
        return getProperty(sUserDataWlmReportingAdministrationNordicGroupUsername, false);
    }

    public static String getUserDataWlmReportingAdministrationNordicGroupPassword() {
        return getProperty(sUserDataWlmReportingAdministrationNordicGroupPassword, false);
    }

    public static String getUserDataAmlInvestigatorRoleUsername() {
        return getProperty(sUserDataAmlInvestigatorRoleUsername, false);
    }

    public static String getUserDataAmlSupervisorRoleUsername() {
        return getProperty(sUserDataAmlSupervisorRoleUsername, false);
    }

    public static String getUserDataAmlReadOnlyRoleUsername() {
        return getProperty(sUserDataAmlReadOnlyRoleUsername, false);
    }

    public static String getUserDataAmlQualityAssuranceRoleUsername() {
        return getProperty(sUserDataAmlQualityAssuranceRoleUsername, false);
    }

    public static String getUserDataGroupCroRoleUsername() {
        return getProperty(sUserDataGroupCroRoleUsername, false);
    }

    public static String getUserDataMlroNordeaBankGroupUsername() {
        return getProperty(sUserDataMlroNordeaBankGroupUsername, false);
    }

    public static String getUserDataL3TssInternationalUnitsInvestigatorCnGroupUsername() {
        return getProperty(sUserDataL3TssInternationalUnitsInvestigatorCnGroupUsername, false);
    }

    public static String getUserDataCplAdministratorRoleUsername() {
        return getProperty(sUserDataCplAdministratorRoleUsername, false);
    }

    public static String getUserDataAmlInvestigatorNordeaBankGroupUsername() {
        return getProperty(sUserDataAmlInvestigatorNordeaBankGroupUsername, false);
    }

    public static String getUserDataAmlSupervisorsGroupUsername() {
        return getProperty(sUserDataAmlSupervisorsGroupUsername, false);
    }

    public static String getUserDataWlmUserAdministratorGroupUsername() {
        return getProperty(sUserDataWlmUserAdministratorGroupUsername, false);
    }

    public static String getUserDataFacpAdminAndSupportGroupUsername() {
        return getProperty(sUserDataFacpAdminAndSupportGroupUsername, false);
    }

    public static String getUserDataFacpApplicationSupportGroupUsername() {
        return getProperty(sUserDataFacpApplicationSupportGroupUsername, false);
    }

    public static String getUserDataAmlSupervisorNordeaBankCnGroupUsername() {
        return getProperty(sUserDataAmlSupervisorNordeaBankCnGroupUsername, false);
    }

    public static String getUserDataAmlSupervisorNordeaBankDeGroupUsername() {
        return getProperty(sUserDataAmlSupervisorNordeaBankDeGroupUsername, false);
    }

    public static String getUserDataAmlSupervisorNordeaBankDkGroupUsername() {
        return getProperty(sUserDataAmlSupervisorNordeaBankDkGroupUsername, false);
    }

    public static String getUserDataAmlSupervisorNordeaBankFciiaGroupUsername() {
        return getProperty(sUserDataAmlSupervisorNordeaBankFciiaGroupUsername, false);
    }

    public static String getUserDataAmlSupervisorNordeaBankFiGroupUsername() {
        return getProperty(sUserDataAmlSupervisorNordeaBankFiGroupUsername, false);
    }

    public static String getUserDataAmlSupervisorNordeaBankGbGroupUsername() {
        return getProperty(sUserDataAmlSupervisorNordeaBankGbGroupUsername, false);
    }

    public static String getUserDataAmlSupervisorNordeaBankLuGroupUsername() {
        return getProperty(sUserDataAmlSupervisorNordeaBankLuGroupUsername, false);
    }

    public static String getUserDataAmlSupervisorNordeaBankNoGroupUsername() {
        return getProperty(sUserDataAmlSupervisorNordeaBankNoGroupUsername, false);
    }

    public static String getUserDataAmlSupervisorNordeaBankPlGroupUsername() {
        return getProperty(sUserDataAmlSupervisorNordeaBankPlGroupUsername, false);
    }

    public static String getUserDataAmlSupervisorNordeaBankSeGroupUsername() {
        return getProperty(sUserDataAmlSupervisorNordeaBankSeGroupUsername, false);
    }

    public static String getUserDataAmlSupervisorNordeaBankSgGroupUsername() {
        return getProperty(sUserDataAmlSupervisorNordeaBankSgGroupUsername, false);
    }

    public static String getUserDataAmlSupervisorNordeaBankGroupUsername() {
        return getProperty(sUserDataAmlSupervisorNordeaBankGroupUsername, false);
    }

    public static String getUserDataAmlReadOnlyNordeaBankGroupUsername() {
        return getProperty(sUserDataAmlReadOnlyNordeaBankGroupUsername, false);
    }

    public static String getUserDataAmlEmployeeGroupUsername() {
        return getProperty(sUserDataAmlEmployeeGroupUsername, false);
    }

    public static String getUserDataMlroGroupUsername() {
        return getProperty(sUserDataMlroGroupUsername, false);
    }

    public static String getUserDataWlmUserAdministrationRoleUsername() {
        return getProperty(sUserDataWlmUserAdministrationRoleUsername, false);
    }

    public static String getUserDataL1TssInvestigatorGbGroupUsername() {
        return getProperty(sUserDataL1TssInvestigatorGbGroupUsername, false);
    }

    public static String getUserDataL2TssInvestigatorGbGroupUsername() {
        return getProperty(sUserDataL2TssInvestigatorGbGroupUsername, false);
    }

    public static String getUserDataL1TssTraineeGbGroupUsername() {
        return getProperty(sUserDataL1TssTraineeGbGroupUsername, false);
    }

    public static String getUserDataL2TssTraineeGbGroupUsername() {
        return getProperty(sUserDataL2TssTraineeGbGroupUsername, false);
    }

    public static String getUserDataL3TssSanctionInvestigatorGbGroupUsername() {
        return getProperty(sUserDataL3TssSanctionInvestigatorGbGroupUsername, false);
    }

    public static String getUserDataL3TssFraudInvestigatorGbGroupUsername() {
        return getProperty(sUserDataL3TssFraudInvestigatorGbGroupUsername, false);
    }

    public static String getUserDataL3TssSanctionTraineeGbGroupUsername() {
        return getProperty(sUserDataL3TssSanctionTraineeGbGroupUsername, false);
    }

    public static String getUserDataL3TssFraudTraineeGbGroupUsername() {
        return getProperty(sUserDataL3TssFraudTraineeGbGroupUsername, false);
    }

    public static String getUserDataCplRequestorRoleUsername() {
        return getProperty(sUserDataCplRequestorRoleUsername, false);
    }

    //NO
    public static String getUserDataL1TssInvestigatorNoGroupUsername() {
        return getProperty(sUserDataL1TssInvestigatorNoGroupUsername, false);
    }

    public static String getUserDataL2TssInvestigatorNoGroupUsername() {
        return getProperty(sUserDataL2TssInvestigatorNoGroupUsername, false);
    }

    public static String getUserDataL1TssTraineeNoGroupUsername() {
        return getProperty(sUserDataL1TssTraineeNoGroupUsername, false);
    }

    public static String getUserDataL2TssTraineeNoGroupUsername() {
        return getProperty(sUserDataL2TssTraineeNoGroupUsername, false);
    }

    public static String getUserDataL3TssFraudInvestigatorNoGroupUsername() {
        return getProperty(sUserDataL3TssFraudInvestigatorNoGroupUsername, false);
    }

    public static String getUserDataL3TssSanctionInvestigatorNoGroupUsername() {
        return getProperty(sUserDataL3TssSanctionInvestigatorNoGroupUsername, false);
    }

    public static String getUserDataL3TssFraudTraineeNoGroupUsername() {
        return getProperty(sUserDataL3TssFraudTraineeNoGroupUsername, false);
    }

    public static String getUserDataL3TssSanctionTraineeNoGroupUsername() {
        return getProperty(sUserDataL3TssSanctionTraineeNoGroupUsername, false);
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

    public static String getMqRtQueueName() {
        return getProperty(sMqRtQueueName, false);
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