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
    private static final String zeppelinHostName = getZeppelinHostName().toUpperCase();
    private static final String appPort = System.getProperty(appPortKey, sDefaultAppPort);
    private static final String zeppelinPort = System.getProperty(sZeppelinPortKey, sDefaultZeppelinPort);
    private static final String gridUrl = System.getProperty(gridUrlKey);
    private static final String headlessMode = System.getProperty(headlessKey);
    private static final Boolean isCurrentIterationDelta = Boolean.parseBoolean(System.getProperty(
            isCurrentIterationDeltaKey, sIsCurrentIterationDelta));
    private static final String currentIterationNumber = System.getProperty(currentIterationNumberKey,
            sCurrentIterationNumber);
    private static final String ticketNumber = System.getProperty(ticketNumberKey,
            sTicketNumber);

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

    public static String getLoginZeppelinURL() {
        String loginURL = "http://" + zeppelinHostName + ":" + getZeppelinPort() + zeppelinLoginURL;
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

    public static String getZeppelinHostName() {
        return getProperty(sZeppelinHostnameKey, true);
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

    public static String getTicketNumber() {
        return ticketNumber;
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

    public static String getZeppelinPort() {
        String port;
        if (properties.equals(sDefaultPropertyFilePath)) {
            port = zeppelinPort;
        } else {
            port = getProperty(sZeppelinPortKey, false);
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
            currentIterationNumber = currentIterationNumber.replace('_', '.');
        }
        String ticketNumber = getTicketNumber();
        if (!ticketNumber.equals("0")) {
            currentIterationNumber = currentIterationNumber + "." + ticketNumber;
        }
        return getProperty(sSVNAtMessageDirectory, false)
                .replace("XX", currentIterationNumber);
    }

    public static String getSvnMessageDirectory() {
        String currentIterationNumber = getCurrentIterationNumber();
        if (currentIterationNumber.contains("_")) {
            currentIterationNumber = currentIterationNumber.replace('_', '.');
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

    // WLM RT (archaic)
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

    // GENERAL
    public static String getUserDataSystemAdministrationRoleUsername() {
        return getProperty(sUserDataSystemAdministrationRoleUsername, false);
    }

    public static String getUserDataUserAdministrationRoleUsername() {
        return getProperty(sUserDataUserAdministrationRoleUsername, false);
    }

    public static String getUserDataEnterpriseInvestigationAdministratorRoleUsername() {
        return getProperty(sUserDataEnterpriseInvestigationAdministratorRoleUsername, false);
    }

    public static String getUserDataAmlNordeaLocalAdministratorUsername() {
        return getProperty(sUserDataAmlNordeaLocalAdministratorUsername, false);
    }

    public static String getUserDataAmlGroupCroRoleUsername() {
        return getProperty(sUserDataAmlGroupCroRoleUsername, false);
    }

    public static String getUserDataGroupCroRoleUsername() {
        return getProperty(sUserDataGroupCroRoleUsername, false);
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

    public static String getUserDataL3TssInternationalUnitsInvestigatorCnGroupUsername() {
        return getProperty(sUserDataL3TssInternationalUnitsInvestigatorCnGroupUsername, false);
    }

    public static String getUserDataL3TssInternationalUnitsInvestigatorGbGroupUsername() {
        return getProperty(sUserDataL3TssInternationalUnitsInvestigatorGbGroupUsername, false);
    }

    // AML
    public static String getUserDataAmlInvestigatorUsername() {
        return getProperty(sUserDataAmlInvestigatorUsername, false);
    }

    public static String getUserDataAmlScenarioManagerRoleUsername() {
        return getProperty(sUserDataAmlScenarioManagerRoleUsername, false);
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

    public static String getUserDataAmlSupervisorsGroupUsername() {
        return getProperty(sUserDataAmlSupervisorsGroupUsername, false);
    }

    // FACP
    public static String getUserDataFacpAdminAndSupportGroupUsername() {
        return getProperty(sUserDataFacpAdminAndSupportGroupUsername, false);
    }

    public static String getUserDataFacpApplicationSupportGroupUsername() {
        return getProperty(sUserDataFacpApplicationSupportGroupUsername, false);
    }

    // Nordea Bank
    public static String getUserDataAmlInvestigatorNordeaBankGroupUsername() {
        return getProperty(sUserDataAmlInvestigatorNordeaBankGroupUsername, false);
    }

    public static String getUserDataAmlReadOnlyNordeaBankGroupUsername() {
        return getProperty(sUserDataAmlReadOnlyNordeaBankGroupUsername, false);
    }

    public static String getUserDataMlroNordeaBankGroupUsername() {
        return getProperty(sUserDataMlroNordeaBankGroupUsername, false);
    }

    // NB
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

    // MLRO
    public static String getUserDataMlroGroupUsername() {
        return getProperty(sUserDataMlroGroupUsername, false);
    }

    public static String getUserDataMlroUsername() {
        return getProperty(sUserDataMlroUsername, false);
    }

    // SEPA TSS
    public static String getUserDataL1InvestigatorRoleUsername() {
        return getProperty(sUserDataL1InvestigatorRoleUsername, false);
    }

    public static String getUserDataL1SupervisorRoleUsername() {
        return getProperty(sUserDataL1SupervisorRoleUsername, false);
    }

    public static String getUserDataL1TraineeRoleUsername() {
        return getProperty(sUserDataL1TraineeRoleUsername, false);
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

    public static String getUserDataL3SanctionInvestigatorRoleUsername() {
        return getProperty(sUserDataL3SanctionInvestigatorRoleUsername, false);
    }

    public static String getUserDataL3FraudInvestigatorRoleUsername() {
        return getProperty(sUserDataL3FraudInvestigatorRoleUsername, false);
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

    public static String getUserDataL3TradeFinanceSupervisorUsername() {
        return getProperty(sUserDataL3TradeFinanceSupervisorUsername, false);
    }

    public static String getUserDataL3NimTraineeUsername() {
        return getProperty(sUserDataL3NimTraineeUsername, false);
    }

    public static String getUserDataL3TradeFinanceTraineeUsername() {
        return getProperty(sUserDataL3TradeFinanceTraineeUsername, false);
    }

    public static String getUserDataL3NimInvestigatorUsername() {
        return getProperty(sUserDataL3NimInvestigatorUsername, false);
    }

    public static String getUerDataL3TradeFinanceInvestigatorUsername() {
        return getProperty(sUerDataL3TradeFinanceInvestigatorUsername, false);
    }

    // DK
    public static String getUserDataL1TssInvestigatorDkGroupUsername() {
        return getProperty(sUserDataL1TssInvestigatorDkGroupUsername, false);
    }

    public static String getUserDataL1TssSupervisorDkGroupUsername() {
        return getProperty(sUserDataL1TssSupervisorDkGroupUsername, false);
    }

    public static String getUserDataL1TssTraineeDkGroupUsername() {
        return getProperty(sUserDataL1TssTraineeDkGroupUsername, false);
    }

    public static String getUserDataL2TssInvestigatorDkGroupUsername() {
        return getProperty(sUserDataL2TssInvestigatorDkGroupUsername, false);
    }

    public static String getUserDataL2TssSupervisorDkGroupUsername() {
        return getProperty(sUserDataL2TssSupervisorDkGroupUsername, false);
    }

    public static String getUserDataL2TssTraineeDkGroupUsername() {
        return getProperty(sUserDataL2TssTraineeDkGroupUsername, false);
    }

    public static String getUserDataL3TssSanctionInvestigatorDkGroupUsername() {
        return getProperty(sUserDataL3TssSanctionInvestigatorDkGroupUsername, false);
    }

    public static String getUserDataL3TssFraudInvestigatorDkGroupUsername() {
        return getProperty(sUserDataL3TssFraudInvestigatorDkGroupUsername, false);
    }

    public static String getUserDataL3TssSanctionTraineeDkGroupUsername() {
        return getProperty(sUserDataL3TssSanctionTraineeDkGroupUsername, false);
    }

    public static String getUserDataL3TssFraudTraineeDkGroupUsername() {
        return getProperty(sUserDataL3TssFraudTraineeDkGroupUsername, false);
    }

    public static String getUserDataL3TssSupervisorDkGroupUsername() {
        return getProperty(sUserDataL3TssSupervisorDkGroupUsername, false);
    }

    public static String getUserDataL3TssTradeFinanceSupervisorDkGroupUsername() {
        return getProperty(sUserDataL3TssTradeFinanceSupervisorDkGroupUsername, false);
    }

    public static String getUserDataL3TssNimTraineeDkGroupUsername() {
        return getProperty(sUserDataL3TssNimTraineeDkGroupUsername, false);
    }

    public static String getUserDataL3TssTradeFinanceTraineeDkGroupUsername() {
        return getProperty(sUserDataL3TssTradeFinanceTraineeDkGroupUsername, false);
    }

    public static String getUserDataL3TssNimInvestigatorDkGroupUsername() {
        return getProperty(sUserDataL3TssNimInvestigatorDkGroupUsername, false);
    }

    public static String getUserDataL3TssTradeFinanceInvestigatorDkGroupUsername() {
        return getProperty(sUserDataL3TssTradeFinanceInvestigatorDkGroupUsername, false);
    }

    //SE
    public static String getUserDataL3TssSanctionInvestigatorSeGroupUsername() {
        return getProperty(sUserDataL3TssSanctionInvestigatorSeGroupUsername, false);
    }

    public static String getUserDataL3TssFraudInvestigatorSeGroupUsername() {
        return getProperty(sUserDataL3TssFraudInvestigatorSeGroupUsername, false);
    }

    public static String getUserDataL3TssFraudTraineeSeGroupUsername() {
        return getProperty(sUserDataL3TssFraudTraineeSeGroupUsername, false);
    }

    public static String getUserDataTssL1InvestigatorSeGroupUsername() {
        return getProperty(sUserDataTssL1InvestigatorSeGroupUsername, false);
    }

    public static String getUserDataTssL2InvestigatorSeGroupUsername() {
        return getProperty(sUserDataTssL2InvestigatorSeGroupUsername, false);
    }

    public static String getUserDataTssL1TraineeSeGroupUsername() {
        return getProperty(sUserDataTssL1TraineeSeGroupUsername, false);
    }

    public static String getUserDataTssL2TraineeSeGroupUsername() {
        return getProperty(sUserDataTssL2TraineeSeGroupUsername, false);
    }

    public static String getUserDataL3TraineeNordeaBankSwedenRoleUsername() {
        return getProperty(sUserDataL3TraineeNordeaBankSwedenRoleUsername, false);
    }

    public static String getUserDataL3TssTradeFinanceSupervisorSeGroupUsername() {
        return getProperty(sUserDataL3TssTradeFinanceSupervisorSeGroupUsername, false);
    }

    public static String getUserDataL3TssTradeFinanceTraineeSeGroupUsername() {
        return getProperty(sUserDataL3TssTradeFinanceTraineeSeGroupUsername, false);
    }

    public static String getUserDataL3TssTradeFinanceInvestigatorSeGroupUsername() {
        return getProperty(sUserDataL3TssTradeFinanceInvestigatorSeGroupUsername, false);
    }

    // NO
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

    public static String getUserDataL3TssSupervisorNoGroupUsername() {
        return getProperty(sUserDataL3TssSupervisorNoGroupUsername, false);
    }

    public static String getUserDataL3TssTradeFinanceSupervisorNoGroupUsername() {
        return getProperty(sUserDataL3TssTradeFinanceSupervisorNoGroupUsername, false);
    }

    public static String getUserDataL3TssTradeFinanceTraineeNoGroupUsername() {
        return getProperty(sUserDataL3TssTradeFinanceTraineeNoGroupUsername, false);
    }

    public static String getUserDataL3TssTradeFinanceInvestigatorNoGroupUsername() {
        return getProperty(sUserDataL3TssTradeFinanceInvestigatorNoGroupUsername, false);
    }

    // GB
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

    public static String getUserDataWlmReportingGbUsername() {
        return getProperty(sUserDataWlmReportingGbUsername, false);
    }

    public static String getUserDataL3InvestigatorNordeaBankLondonRoleUsername() {
        return getProperty(sUserDataL3InvestigatorNordeaBankLondonRoleUsername, false);
    }

    public static String getUserDataL3TraineeNordeaBankLondonRoleUsername() {
        return getProperty(sUserDataL3TraineeNordeaBankLondonRoleUsername, false);
    }

    public static String getUserDataL3TssTradeFinanceSupervisorGbGroupUsername() {
        return getProperty(sUserDataL3TssTradeFinanceSupervisorGbGroupUsername, false);
    }

    public static String getUserDataL3TssTradeFinanceTraineeGbGroupUsername() {
        return getProperty(sUserDataL3TssTradeFinanceTraineeGbGroupUsername, false);
    }

    public static String geUserDataL3TssTradeFinanceInvestigatorGbGroupUsername() {
        return getProperty(sUserDataL3TssTradeFinanceInvestigatorGbGroupUsername, false);
    }

    // FI
    public static String getUserDataL3TssFraudInvestigatorFiGroupUsername() {
        return getProperty(sUserDataL3TssFraudInvestigatorFiGroupUsername, false);
    }

    public static String getUserDataL3TssSanctionInvestigatorFiGroupUsername() {
        return getProperty(sUserDataL3TssSanctionInvestigatorFiGroupUsername, false);
    }

    public static String getUserDataL3TraineeNordeaBankFinlandRoleUsername() {
        return getProperty(sUserDataL3TraineeNordeaBankFinlandRoleUsername, false);
    }

    public static String getUserDataL3TssTradeFinanceSupervisorFiGroupUsername() {
        return getProperty(sUserDataL3TssTradeFinanceSupervisorFiGroupUsername, false);
    }

    public static String getUserDataL3TssTradeFinanceTraineeFiGroupUsername() {
        return getProperty(sUserDataL3TssTradeFinanceTraineeFiGroupUsername, false);
    }

    public static String getUserDataL3TssTradeFinanceInvestigatorFiGroupUsername() {
        return getProperty(sUserDataL3TssTradeFinanceInvestigatorFiGroupUsername, false);
    }

    // WLM Reporting
    public static String getUserDataWlmReportingAdministrationNordeaGroupUsername() {
        return getProperty(sUserDataWlmReportingAdministrationNordeaGroupUsername, false);
    }

    public static String getUserDataWlmReportingAdministrationNordicGroupUsername() {
        return getProperty(sUserDataWlmReportingAdministrationNordicGroupUsername, false);
    }

    // WLM Administration Roles
    public static String getUserWlmManualScreeningRoleUsername() {
        return getProperty(sUserDataWlmManualScreeningRoleUsername, false);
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

    public static String getUserDataWlmUserAdministratorGroupUsername() {
        return getProperty(sUserDataWlmUserAdministratorGroupUsername, false);
    }

    // WLM without a specific org unit
    public static String getUserDataL1TssInvestigatorGroupUsername() {
        return getProperty(sUserDataL1TssInvestigatorGroupUsername, false);
    }

    public static String getUserDataL1TssSupervisorGroupUsername() {
        return getProperty(sUserDataL1TssSupervisorGroupUsername, false);
    }

    public static String getUserDataL1TssTraineeGroupUsername() {
        return getProperty(sUserDataL1TssTraineeGroupUsername, false);
    }

    public static String getUserDataL2TssInvestigatorGroupUsername() {
        return getProperty(sUserDataL2TssInvestigatorGroupUsername, false);
    }

    public static String getUserDataL2TssSupervisorGroupUsername() {
        return getProperty(sUserDataL2TssSupervisorGroupUsername, false);
    }

    public static String getUserDataL2TssTraineeGroupUsername() {
        return getProperty(sUserDataL2TssTraineeGroupUsername, false);
    }

    public static String getUserDataL3TssFraudInvestigatorGroupUsername() {
        return getProperty(sUserDataL3TssFraudInvestigatorGroupUsername, false);
    }

    public static String getUserDataL3TssSanctionInvestigatorGroupUsername() {
        return getProperty(sUserDataL3TssSanctionInvestigatorGroupUsername, false);
    }

    public static String getUserDataL3TssFraudTraineeGroupUsername() {
        return getProperty(sUserDataL3TssFraudTraineeGroupUsername, false);
    }

    public static String getUserDataL3TssSanctionTraineeGroupUsername() {
        return getProperty(sUserDataL3TssSanctionTraineeGroupUsername, false);
    }

    public static String getUserDataL3TssSupervisorGroupUsername() {
        return getProperty(sUserDataL3TssSupervisorGroupUsername, false);
    }

    // CPL
    public static String getUserDataCplRequestorRoleUsername() {
        return getProperty(sUserDataCplRequestorRoleUsername, false);
    }

    public static String getUserDataCplAdministratorRoleUsername() {
        return getProperty(sUserDataCplAdministratorRoleUsername, false);
    }

    public static String getUserDataL3SanctionInvestigatorAndCplRequestorRoleUsername() {
        return getProperty(sUserDataL3SanctionInvestigatorAndCplRequestorRoleUsername, false);
    }

    // Lost Email Manager
    public static String getUserDataLostEmailManagerRoleUsername() {
        return getProperty(sUserDataLostEmailManagerRoleUsername, false);
    }

    // User is missing in DB / OTHER
    public static String getUserDataTssSepaAllLevelInvestigatorUsername() {
        return getProperty(sUserDataTssSepaAllLevelInvestigatorUsername, false);
    }

    public static String getUserDataL3TssSanctionInvestigatorSeRoleUsername() {
        return getProperty(sUserDataL3TssSanctionInvestigatorSeRoleUsername, false);
    }

    public static String getUserDataL3TssFraudInvestigatorSeRoleUsername() {
        return getProperty(sUserDataL3TssFraudInvestigatorSeRoleUsername, false);
    }

    public static String getUserDataL3TssSanctionInvestigatorFiRoleUsername() {
        return getProperty(sUserDataL3TssSanctionInvestigatorFiRoleUsername, false);
    }

    public static String getUserDataL3TssFraudInvestigatorFiRoleUsername() {
        return getProperty(sUserDataL3TssFraudInvestigatorFiRoleUsername, false);
    }

    //Securities user roles
    public static String getUserDataL3SecuritiesInvesigatorUsername() {
        return getProperty(sUserDataL3SecuritiesInvestigatorUsername, false);
    }

    //CSS user roles
    public static String getUserDataL1CssInvesigatorUsername() {
        return getProperty(sUserDataL1CssInvestigatorUsername, false);
    }

    public static String getUserDataL1CssSupervisorUsername() {
        return getProperty(sUserDataL1CssSupervisorUsername, false);
    }

    public static String getUserDataL1CssTraineeUsername() {
        return getProperty(sUserDataL1CssTraineeUsername, false);
    }

    public static String getUserDataL2CssInvestigatorUsername() {
        return getProperty(sUserDataL2CssInvestigatorUsername, false);
    }

    public static String getUserDataL2CssSupervisorUsername() {
        return getProperty(sUserDataL2CssSupervisorUsername, false);
    }

    public static String getUserDataL2CssTraineeUsername() {
        return getProperty(sUserDataL2CssTraineeUsername, false);
    }

    public static String getUserDataL3CssSanctionInvestigatorUsername() {
        return getProperty(sUserDataL3CssSanctionsInvestigatorUsername, false);
    }

    public static String getUserDataL3CssSupervisorUsername() {
        return getProperty(sUserDataL3CssSupervisorUsername, false);
    }

    public static String getUserDataL3CssSanctionTraineeUsername() {
        return getProperty(sUserDataL3CssSanctionsTraineeUserName, false);
    }

    public static String getUserDataL3CssKycInvestigatorUsername() {
        return getProperty(sUserDataL3CssKycInvestigatorUsername, false);
    }

    public static String getUserDataL3CssKycTraineeUsername() {
        return getProperty(sUserDataL3CssKycSanctionsTraineeUsername, false);
    }

    //CSS international roles
    public static String getUserDataCssInernationalUnitsInvestigatorUsername() {
        return  getProperty(sUserDataCssInternationalUnitInvestigatorUsername, false);
    }

    public static String getUserDataCssInternationalUnitsInvestigatorCnUsername() {
        return getProperty(sUserDataCssInternationalUnitInvestigatorCnUsername, false);
    }

    public static String getUserDataCssInernationalUnitsInvestigatorEmpCnUsername() {
        return getProperty(sUserDataCssInternationalUnitInvestigatorEmpCnUsername, false);
    }

    //CSS user roles DK group
    public static String getUserDataL1CssInvestigatorDkGroupUsername() {
        return getProperty(sUserDataL1CssInvestigatorDkGroupUsername, false);
    }

    public static String getUserDataL1CssSupervisorDkGroupUsername() {
        return getProperty(sUserDataL1CssSupervisorDkGroupUsername, false);
    }

    public static String getUserDataL1CssTraineeDkGroupUsername() {
        return getProperty(sUserDataL1CssTraineeDkGroupUsername, false);
    }

    public static String getUserDataL1CssInvestigatorEmpDkGroupUsername() {
        return getProperty(sUserDataL1CssInvestigatorEmpDkGroupUsername, false);
    }

    public static String getUserDataL2CssInvestigatorDkGroupUsername() {
        return getProperty(sUserDataL2CssInvestigatorDkGroupUsername, false);
    }

    public static String getUserDataL2CssSupervisorDkGroupUsername() {
        return getProperty(sUserDataL2CssSupervisorDkGroupUsername, false);
    }

    public static String getUserDataL2CssTraineeDkGroupUsername() {
        return getProperty(sUserDataL2CssTraineeDkGroupUsername, false);
    }

    public static String getUserDataL2CssInvestigatorEmpDkGroupUsername() {
        return getProperty(sUserDataL2CssInvestigatorEmpDkGroupUsername, false);
    }

    public static String getUserDataL3CssSanctionsInvestigatorDkGroupUsername() {
        return getProperty(sUserDataL3CssSanctionsInvestigatorDkGroupUsername, false);
    }

    public static String getUserDataL3CssSupervisorDkGroupUsername() {
        return getProperty(sUserDataL3CssSupervisorDkGroupUsername, false);
    }

    public static String getUserDataL3CssSanctionTraineeDkGroupUserName() {
        return getProperty(sUserDataL3CssSanctionTraineeDkGroupUserName, false);
    }

    public static String getUserDataL3CssSanctionInvestigatorEmpDkGroupUsername() {
        return getProperty(sUserDataL3CssSanctionInvestigatorEmpDkGroupUsername, false);
    }

    public static String getUserDataL3CssKycInvestigatorDkGroupUsername() {
        return getProperty(sUserDataL3CssKycInvestigatorDkGroupUsername, false);
    }

    public static String getUserDataL3CssKycSanctionTraineeDkGroupUsername() {
        return getProperty(sUserDataL3CssKycSanctionTraineeDkGroupUsername, false);
    }

    public static String getUserDataL3CssKycInvestigatorEmpDkGroupUsername() {
        return getProperty(sUserDataL3CssKycInvestigatorEmpDkGroupUsername, false);
    }

    //CSS user roles SE group
    public static String getUserDataL1CssInvestigatorSeGroupUsername() {
        return getProperty(sUserDataL1CssInvestigatorSeGroupUsername, false);
    }

    public static String getUserDataL1CssSupervisorSeGroupUsername() {
        return getProperty(sUserDataL1CssSupervisorSeGroupUsername, false);
    }

    public static String getUserDataL1CssTraineeSeGroupUsername() {
        return getProperty(sUserDataL1CssTraineeSeGroupUsername, false);
    }

    public static String getUserDataL1CssInvestigatorEmpSeGroupUsername() {
        return getProperty(sUserDataL1CssInvestigatorEmpSeGroupUsername, false);
    }

    public static String getUserDataL2CssInvestigatorSeGroupUsername() {
        return getProperty(sUserDataL2CssInvestigatorSeGroupUsername, false);
    }

    public static String getUserDataL2CssSupervisorSeGroupUsername() {
        return getProperty(sUserDataL2CssSupervisorSeGroupUsername, false);
    }

    public static String getUserDataL2CssTraineeSeGroupUsername() {
        return getProperty(sUserDataL2CssTraineeSeGroupUsername, false);
    }

    public static String getUserDataL2CssInvestigatorEmpSeGroupUsername() {
        return getProperty(sUserDataL2CssInvestigatorEmpSeGroupUsername, false);
    }

    public static String getUserDataL3CssSanctionsInvestigatorSeGroupUsername() {
        return getProperty(sUserDataL3CssSanctionsInvestigatorSeGroupUsername, false);
    }

    public static String getUserDataL3CssSupervisorSeGroupUsername() {
        return getProperty(sUserDataL3CssSupervisorSeGroupUsername, false);
    }

    public static String getUserDataL3CssSanctionTraineeSeGroupUserName() {
        return getProperty(sUserDataL3CssSanctionTraineeSeGroupUserName, false);
    }

    public static String getUserDataL3CssSanctionInvestigatorEmpSeGroupUsername() {
        return getProperty(sUserDataL3CssSanctionInvestigatorEmpSeGroupUsername, false);
    }

    public static String getUserDataL3CssKycInvestigatorSeGroupUsername() {
        return getProperty(sUserDataL3CssKycInvestigatorSeGroupUsername, false);
    }

    public static String getUserDataL3CssKycSanctionTraineeSeGroupUsername() {
        return getProperty(sUserDataL3CssKycSanctionTraineeSeGroupUsername, false);
    }

    public static String getUserDataL3CssKycInvestigatorEmpSeGroupUsername() {
        return getProperty(sUserDataL3CssKycInvestigatorEmpSeGroupUsername, false);
    }

    //CSS user roles GB group
    public static String getUserDataL1CssInvestigatorGbGroupUsername() {
        return getProperty(sUserDataL1CssInvestigatorGbGroupUsername, false);
    }

    public static String getUserDataL1CssSupervisorGbGroupUsername() {
        return getProperty(sUserDataL1CssSupervisorGbGroupUsername, false);
    }

    public static String getUserDataL1CssTraineeGbGroupUsername() {
        return getProperty(sUserDataL1CssTraineeGbGroupUsername, false);
    }

    public static String getUserDataL1CssInvestigatorEmpGbGroupUsername() {
        return getProperty(sUserDataL1CssInvestigatorEmpGbGroupUsername, false);
    }

    public static String getUserDataL2CssInvestigatorGbGroupUsername() {
        return getProperty(sUserDataL2CssInvestigatorGbGroupUsername, false);
    }

    public static String getUserDataL2CssSupervisorGbGroupUsername() {
        return getProperty(sUserDataL2CssSupervisorGbGroupUsername, false);
    }

    public static String getUserDataL2CssTraineeGbGroupUsername() {
        return getProperty(sUserDataL2CssTraineeGbGroupUsername, false);
    }

    public static String getUserDataL2CssInvestigatorEmpGbGroupUsername() {
        return getProperty(sUserDataL2CssInvestigatorEmpGbGroupUsername, false);
    }

    public static String getUserDataL3CssSanctionsInvestigatorGbGroupUsername() {
        return getProperty(sUserDataL3CssSanctionsInvestigatorGbGroupUsername, false);
    }

    public static String getUserDataL3CssSupervisorGbGroupUsername() {
        return getProperty(sUserDataL3CssSupervisorGbGroupUsername, false);
    }

    public static String getUserDataL3CssSanctionTraineeGbGroupUserName() {
        return getProperty(sUserDataL3CssSanctionTraineeGbGroupUserName, false);
    }

    public static String getUserDataL3CssSanctionInvestigatorEmpGbGroupUsername() {
        return getProperty(sUserDataL3CssSanctionInvestigatorEmpGbGroupUsername, false);
    }

    public static String getUserDataL3CssKycInvestigatorGbGroupUsername() {
        return getProperty(sUserDataL3CssKycInvestigatorGbGroupUsername, false);
    }

    public static String getUserDataL3CssKycSanctionsTraineeGbGroupUsername() {
        return getProperty(sUserDataL3CssKycSanctionsTraineeGbGroupUsername, false);
    }

    public static String getUserDataL3CssKycInvestigatorEmpGbGroupUsername() {
        return getProperty(sUserDataL3CssKycInvestigatorEmpGbGroupUsername, false);
    }

    //CSS roles for Fi group
    public static String getUserDataL1CssInvestigatorFiGroupUsername() {
        return getProperty(sUserDataL1CssInvestigatorFiGroupUsername, false);
    }

    public static String getUserDataL1CssSupervisorFiGroupUsername() {
        return getProperty(sUserDataL1CssSupervisorFiGroupUsername, false);
    }

    public static String getUserDataL1CssTraineeFiGroupUsername() {
        return getProperty(sUserDataL1CssTraineeFiGroupUsername, false);
    }

    public static String getUserDataL1CssInvestigatorEmpFiGroupUsername() {
        return getProperty(sUserDataL1CssInvestigatorEmpFiGroupUsername, false);
    }

    public static String getUserDataL2CssInvestigatorFiGroupUsername() {
        return getProperty(sUserDataL2CssInvestigatorFiGroupUsername, false);
    }

    public static String getUserDataL2CssSupervisorFiGroupUsername() {
        return getProperty(sUserDataL2CssSupervisorFiGroupUsername, false);
    }

    public static String getUserDataL2CssTraineeFiGroupUsername() {
        return getProperty(sUserDataL2CssTraineeFiGroupUsername, false);
    }

    public static String getUserDataL2CssInvestigatorEmpFiGroupUsername() {
        return getProperty(sUserDataL2CssInvestigatorEmpFiGroupUsername, false);
    }

    public static String getUserDataL3CssSanctionsInvestigatorFiGroupUsername() {
        return getProperty(sUserDataL3CssSanctionsInvestigatorFiGroupUsername, false);
    }

    public static String getUserDataL3CssSupervisorFiGroupUsername() {
        return getProperty(sUserDataL3CssSupervisorFiGroupUsername, false);
    }

    public static String getUserDataL3CssSanctionTraineeFiGroupUserName() {
        return getProperty(sUserDataL3CssSanctionTraineeFiGroupUserName, false);
    }

    public static String getUserDataL3CssSanctionInvestigatorEmpFiGroupUsername() {
        return getProperty(sUserDataL3CssSanctionInvestigatorEmpFiGroupUsername, false);
    }

    public static String getUserDataL3CssKycInvestigatorFiGroupUsername() {
        return getProperty(sUserDataL3CssKycInvestigatorFiGroupUsername, false);
    }

    public static String getUserDataL3CssKycSanctionsTraineeFiGroupUsername() {
        return getProperty(sUserDataL3CssKycSanctionsTraineeFiGroupUsername, false);
    }

    public static String getUserDataL3CssKycInvestigatorEmpFiGroupUsername() {
        return getProperty(sUserDataL3CssKycInvestigatorEmpFiGroupUsername, false);
    }

    //CSS role No group
    public static String getUserDataL1CssInvestigatorNoGroupUsername() {
        return getProperty(sUserDataL1CssInvestigatorNoGroupUsername, false);
    }

    public static String getUserDataL1CssSupervisorNoGroupUsername() {
        return getProperty(sUserDataL1CssSupervisorNoGroupUsername, false);
    }

    public static String getUserDataL1CssTraineeNoGroupUsername() {
        return getProperty(sUserDataL1CssTraineeNoGroupUsername, false);
    }

    public static String getUserDataL1CssInvestigatorEmpNoGroupUsername() {
        return getProperty(sUserDataL1CssInvestigatorEmpNoGroupUsername, false);
    }

    public static String getUserDataL2CssInvestigatorNoGroupUsername() {
        return getProperty(sUserDataL2CssInvestigatorNoGroupUsername, false);
    }

    public static String getUserDataL2CssSupervisorNoGroupUsername() {
        return getProperty(sUserDataL2CssSupervisorNoGroupUsername, false);
    }

    public static String getUserDataL2CssTraineeNoGroupUsername() {
        return getProperty(sUserDataL2CssTraineeNoGroupUsername, false);
    }

    public static String getUserDataL2CssInvestigatorEmpNoGroupUsername() {
        return getProperty(sUserDataL2CssInvestigatorEmpNoGroupUsername, false);
    }

    public static String getUserDataL3CssSanctionInvestigatorNoGroupUsername() {
        return getProperty(sUserDataL3CssSanctionInvestigatorNoGroupUsername, false);
    }

    public static String getUserDataL3CssSanctionSupervisorNoGroupUsername() {
        return getProperty(sUserDataL3CssSanctionSupervisorNoGroupUsername, false);
    }

    public static String getUserDataL3CssSanctionTraineeNoGroupUserName() {
        return getProperty(sUserDataL3CssSanctionTraineeNoGroupUserName, false);
    }

    public static String getUserDataL3CssSanctionInvestigatorEmpNoGroupUsername() {
        return getProperty(sUserDataL3CssSanctionInvestigatorEmpNoGroupUsername, false);
    }

    public static String getUserDataL3CssKycInvestigatorNoGroupUsername() {
        return getProperty(sUserDataL3CssKycInvestigatorNoGroupUsername, false);
    }

    public static String getUserDataL3CssKycSanctionsTraineeNoGroupUsername() {
        return getProperty(sUserDataL3CssKycSanctionsTraineeNoGroupUsername, false);
    }

    public static String getUserDataL3CssKycInvestigatorEmpNoGroupUsername() {
        return getProperty(sUserDataL3CssKycInvestigatorEmpNoGroupUsername, false);
    }

    //CSS lost email
    public static String getUserDataLostEmailManagerUsername() {
        return getProperty(sUserDataLostEmailManagerUsername, false);
    }

    public static String getUserDataLostEmailManagerFiGroupUsername() {
        return getProperty(sUserDataLostEmailManagerFiGroupUsername, false);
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