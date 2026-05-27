package com.netreveal.support;

import com.netreveal.support.helperRecords.*;
import com.util.*;
import org.apache.logging.log4j.*;

import java.util.*;

public class CommonDataHolder {
    private static final Logger logger = LogManager.getLogger();
    private static CommonDataHolder dataHolderInstance;
    private String customerId;
    private String orgUnit;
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
    private String secondAlertAssignee;
    private HashSet<Orgunit> orgunits;
    private String customers;
    private String mtMessage;
    private HashMap<String, String> parsedFields;
    private String currentAlertId;
    private String mxResponse;
    private int setNumberOfSuccessfulBatches;
    private boolean skipOutcome;
    private String wlmTfRawMessage;
    private List<String> wlmTfMessages;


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

    public String getFirstLevelResponseOutputQueueOne() {
        if (orgUnit.equals("80007")) {
            return Config.getCusRomOneQueueName();
        }
        return Config.getCusSloOneQueueName();
    }

    public void setCurrentAlertId(String alertIdFromAlertManagement) {
        this.currentAlertId = alertIdFromAlertManagement;
    }

    public String getCurrentAlertId() {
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

    public void setCustomers(String customers) {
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
        logger.info(String.format(
                "Number of reasons related to this customer for specified check found: %d", numberOfMatchingReasons));
        this.numberOfMatchingReasons = numberOfMatchingReasons;
    }

    public void setSecondAlertId(String secondAlertId) {
        logger.info(String.format("Setting second alert id to: %s", secondAlertId));
        this.secondAlertId = secondAlertId;
    }

    public void setFirstAlertId(String firstAlertId) {
        logger.info(String.format("Setting first alert id to: %s", firstAlertId));
        this.firstAlertId = firstAlertId;
    }

    public String getSecondAlertId() {
        logger.info(String.format("Fetching second alert id as: %s", secondAlertId));
        return secondAlertId;
    }

    public String getFirstAlertId() {
        logger.info(String.format("Fetching first alert id as: %s", firstAlertId));
        return firstAlertId;
    }

    public void setAssignedToUser(String assignedToUser) {
        this.assignedToUser = assignedToUser == null ? "" : assignedToUser;
    }

    public void setAssignedByUser(String assignedByUser) {
        this.assignedByUser = assignedByUser == null ? "" : assignedByUser;
    }

    public String getAssignedToUser() {
        logger.info(String.format("Fetching alert assignee to: %s", firstAlertId));
        return assignedToUser;
    }

    public String getAssignedByUser() {
        logger.info(String.format("Setting alert assigner to: %s", firstAlertId));
        return assignedByUser;
    }

    public void setAlertStatus(String alertStatus) {
        logger.info(String.format("Setting alert status to: %s", firstAlertId));
        this.alertStatus = alertStatus;
    }

    public String getAlertStatus() {
        logger.info(String.format("Fetching alert status: %s", alertStatus));
        return alertStatus;
    }

    public void setSecondAlertAssignee(String text) {
        logger.info(String.format("Setting second alert assignee to: %s", firstAlertId));
        this.secondAlertAssignee = text;
    }

    public String getSecondAlertAssignee() {
        logger.info(String.format("Fetching second alert assignee to: %s", firstAlertId));
        return secondAlertAssignee;
    }

    public HashSet<Orgunit> getOrgunits() {
        return orgunits;
    }

    public void setOrgunits(HashSet<Orgunit> orgunits) {
        this.orgunits = orgunits;
    }

    public String getCustomersBatch() {
        return customers;
    }

    public void appendToCustomers(String customerRow) {
        this.customers += customerRow;
    }

    public String getFirstLevelResponseWlmOutputQueueImiCib() {
        return Config.getWlmImiCibOutputOneQueueName();
    }

    public String getFirstLevelResponseWlmOutputQueueHo() {
        return Config.getWlmHoOutputOneQueueName();
    }

    public void setWlmTfRawMessage(String message) {
        this.wlmTfRawMessage = message;
    }

    public String getWlmTfRawMessage() {
        return wlmTfRawMessage;
    }

    public void setWlmTfMessages(List<String> messages) {
        this.wlmTfMessages = messages;
    }

    public List<String> getWlmTfMessages() {
        return wlmTfMessages;
    }

    private String wlmTfRawMessageId;

    public void setWlmTfRawMessageId(String id) {
        this.wlmTfRawMessageId = id;
    }

    public String getWlmTfRawMessageId() {
        return this.wlmTfRawMessageId;
    }

    private List<String> wlmTfRawMessageIds;

    public void setWlmTfRawMessageIds(List<String> ids) {
        this.wlmTfRawMessageIds = ids;
        if (ids != null && !ids.isEmpty()) {
            this.wlmTfRawMessageId = ids.get(0);
        }
    }

    public List<String> getWlmTfRawMessageIds() {
        return this.wlmTfRawMessageIds;
    }

    private List<String> wlmTfMatchedResponses;

    public void setWlmTfMatchedResponses(List<String> responses) {
        this.wlmTfMatchedResponses = responses;
    }

    public List<String> getWlmTfMatchedResponses() {
        return this.wlmTfMatchedResponses;
    }

    private String rememberedFieldValue;

    public void setRememberedFieldValue(String value) {
        logger.info(String.format("Remembering field value: '%s'", value));
        this.rememberedFieldValue = value;
    }

    public String getRememberedFieldValue() {
        logger.info(String.format("Fetching remembered field value: '%s'", rememberedFieldValue));
        return rememberedFieldValue;
    }

    private String rememberedTransactionId;

    public void setRememberedTransactionId(String transactionId) {
        logger.info(String.format("Remembering transaction ID: '%s'", transactionId));
        this.rememberedTransactionId = transactionId;
    }

    public String getRememberedTransactionId() {
        logger.info(String.format("Fetching remembered transaction ID: '%s'", rememberedTransactionId));
        return rememberedTransactionId;
    }

    /**
     * Universal method to get any remembered value - checks transactionId first, then fieldValue
     */
    public String getRememberedValue() {
        if (rememberedTransactionId != null && !rememberedTransactionId.isEmpty()) {
            logger.info(String.format("Fetching remembered transaction ID as remembered value: '%s'", rememberedTransactionId));
            return rememberedTransactionId;
        }
        logger.info(String.format("Fetching remembered field value as remembered value: '%s'", rememberedFieldValue));
        return rememberedFieldValue;
    }

}
