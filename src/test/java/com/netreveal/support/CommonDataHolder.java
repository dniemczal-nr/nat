package com.netreveal.support;

import com.netreveal.support.helperRecords.Orgunit;
import com.util.Config;
import org.apache.logging.log4j.*;

import java.util.HashSet;
import java.util.HashMap;

public class CommonDataHolder {
    private static final Logger logger = LogManager.getLogger();
    private static CommonDataHolder dataHolderInstance;
    private String customerId;
    private String orgUnit;
    private String customers;
    private String accounts;
    private String accountId;
    private String cusAccLink;
    private int numberOfSignals;
    private int numberOfMatchingReasons;
    private String secondAlertId;
    private String firstAlertId;
    private String assignedToUser;
    private String assignedByUser;
    private String alertStatus;
    private String mtMessage;
    private String secondAlertAssignee;
    private HashSet<Orgunit> orgunits;
    private HashMap<String, String> parsedFields;
    private String currentAlertId;
    private String mxResponse;
    private int setNumberOfSuccessfulBatches;
    private boolean skipOutcome;
    private HashMap<String, HashSet<String>> parsedFieldsAlert;
    private String currentTimestmap;

    private CommonDataHolder() {
        customerId = "";
        orgUnit = "";
        customers = "";
        accounts = "";
        cusAccLink = "";
        numberOfMatchingReasons = 0;
    }

    public void setParsedFields(HashMap<String, String> parsedFields) {
        logger.trace("Setting parsed fields to: %s".formatted(parsedFields));
        this.parsedFields = parsedFields;
    }

    public HashMap<String, String> getParsedFields() {
        return parsedFields;
    }

    public void setMtMessage(String mtMessage) {
        this.mtMessage = mtMessage;
    }

    public String getMtMessage() {
        logger.trace("Fetching mt message as: %s".formatted(mtMessage));
        return mtMessage;
    }

    public static CommonDataHolder getInstance() {
        if (dataHolderInstance == null) {
            dataHolderInstance = new CommonDataHolder();
        }
        return dataHolderInstance;
    }

    public String getCustomerId() {
        return this.customerId;
    }

    public void setCustomerId(String customerId) {
        this.customerId = customerId;
    }

    public String getOrgUnit() {
        return orgUnit;
    }

    public void setOrgUnit(String orgUnit) {
        this.orgUnit = orgUnit;
    }

    public String getFirstLevelResponseOutputQueueOne() {
        if (orgUnit.equals("80007")) {
            return Config.getCusRomOneQueueName();
        }
        return Config.getCusSloOneQueueName();
    }

    public String getFirstLevelResponseWlmOutputQueueImiCib() {
        return Config.getWlmImiCibOutputOneQueueName();
    }

    public String getFirstLevelResponseWlmOutputQueueHo() {
        return Config.getWlmHoOutputOneQueueName();
    }

    public String getCustomersBatch() {
        return customers;
    }

    public void setCustomers(String customers) {
        this.customers = customers;
    }

    public void appendToCustomers(String customerRow) {
        this.customers += customerRow;
    }

    public String getAccounts() {
        return accounts;
    }

    public void appendToAccounts(String account) {
        accounts += account;
        cusAccLink += String.format("%s|%s|||\n", accountId, customerId);
    }

    public void setAccountId(String accountId) {
        this.accountId = accountId;
    }

    public String getCusAccLink() {
        return this.cusAccLink;
    }

    public int getNumberOfSignals() {
        return numberOfSignals;
    }

    public void setNumberOfSignals(int numberOfSignals) {
        this.numberOfSignals = numberOfSignals;
    }

    public int getNumberOfMatchingReasons() {
        return numberOfMatchingReasons;
    }

    public void setNumberOfMatchingReasons(int numberOfMatchingReasons) {
        logger.trace("""
                Number of reasons related to this customer for specified check found: %d
                """.formatted(numberOfMatchingReasons));
        this.numberOfMatchingReasons = numberOfMatchingReasons;
    }

    public void setSecondAlertId(String secondAlertId) {
        logger.trace("Setting second alert id to: %s".formatted(secondAlertId));
        this.secondAlertId = secondAlertId;
    }

    public void setFirstAlertId(String firstAlertId) {
        logger.trace("Setting first alert id to: %s".formatted(firstAlertId));
        this.firstAlertId = firstAlertId;
    }

    public String getSecondAlertId() {
        logger.trace("Fetching second alert id as: %s".formatted(secondAlertId));
        return secondAlertId;
    }

    public String getFirstAlertId() {
        logger.trace("Fetching first alert id as: %s".formatted(firstAlertId));
        return firstAlertId;
    }

    public void setAssignedToUser(String assignedToUser) {
        this.assignedToUser = assignedToUser == null ? "" : assignedToUser;
    }

    public void setAssignedByUser(String assignedByUser) {
        this.assignedByUser = assignedByUser == null ? "" : assignedByUser;
    }

    public String getAssignedToUser() {
        logger.trace("Fetching alert assignee to: %s".formatted(firstAlertId));
        return assignedToUser;
    }

    public String getAssignedByUser() {
        logger.trace("Fetching alert assigner as: %s".formatted(firstAlertId));
        return assignedByUser;
    }

    public void setAlertStatus(String alertStatus) {
        logger.trace("Setting alert status to: %s".formatted(firstAlertId));
        this.alertStatus = alertStatus;
    }

    public String getAlertStatus() {
        logger.trace("Fetching alert status: %s".formatted(alertStatus));
        return alertStatus;
    }

    public void setSecondAlertAssignee(String text) {
        logger.trace("Setting second alert assignee to: %s".formatted(firstAlertId));
        this.secondAlertAssignee = text;
    }

    public String getSecondAlertAssignee() {
        logger.trace("Fetching second alert assignee to: %s".formatted(firstAlertId));
        return secondAlertAssignee;
    }

    public HashSet<Orgunit> getOrgunits() {
        return orgunits;
    }

    public void setOrgunits(HashSet<Orgunit> orgunits) {
        this.orgunits = orgunits;
    }

    public void setCurrentAlertId(String alertIdFromAlertManagement) {
        this.currentAlertId = alertIdFromAlertManagement;
    }

    public String getCurrentAlertId() {
        logger.info("Fetching current alert id as: %s".formatted(currentAlertId));
        return currentAlertId;
    }

    public void setMxResponse(String msgContaining) {
        logger.info("Setting mx response to: %s".formatted(msgContaining));
        this.mxResponse = msgContaining;
    }

    public String getMxResponse() {
        return mxResponse;
    }

    public void setNumberOfSuccessfulBatches(int numberOfSuccessfulBatches) {
        this.setNumberOfSuccessfulBatches = numberOfSuccessfulBatches;
    }

    public int getNumberOfSuccessfulBatches() {
        return setNumberOfSuccessfulBatches;
    }

    public void setSkipOutcome(boolean skipOutcome) {
        this.skipOutcome = skipOutcome;
    }

    public boolean isSkipOutcome() {
        return skipOutcome;
    }

    public void setParsedFieldsAlert(HashMap<String, HashSet<String>> parsedFieldsAlert) {
        this.parsedFieldsAlert = parsedFieldsAlert;
    }

    public HashMap<String, HashSet<String>> getParsedFieldsAlert() {
        return parsedFieldsAlert;
    }

    public void setCurrentTimestmap(String currentTimestmap) {
        this.currentTimestmap = currentTimestmap;
    }

    public String getCurrentTimestmap() {
        return currentTimestmap;
    }
}
