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
    private List<String> alertTypeCodeList;

    private CommonDataHolder() {
        customerId = "";
        orgUnit = "";
        customers = "";
        accounts = "";
        cusAccLink = "";
        numberOfMatchingReasons = 0;
    }

    public void setParsedFields(HashMap<String, String> parsedFields) {
        this.parsedFields = parsedFields;
    }

    public HashMap<String, String> getParsedFields() {
        return parsedFields;
    }

    public void setMtMessage(String mtMessage) {
        this.mtMessage = mtMessage;
    }

    public String getMtMessage() {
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


    public void setAlertTypeCodeList(List<String> alertTypeCodeList) {
        this.alertTypeCodeList = alertTypeCodeList;
    }

    public List<String> getAlertTypeCodeList() {
        return alertTypeCodeList;
    }

    public String getOrgUnit() {
        return orgUnit;
    }

    public void setOrgUnit(String orgUnit) {
        this.orgUnit = orgUnit;
    }

    public String getFirstLevelResponseOutputQueueOne() {
        if (orgUnit.equals("80007")) {
            return "MockQueue";
        }
        return "2MockQueue";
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
        if (this.customers.isEmpty()) {
            this.customers = customerRow;
        } else {
            this.customers += "\n" + customerRow;
        }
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

    public String getAccountId() {
        return this.accountId;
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
        this.numberOfMatchingReasons = numberOfMatchingReasons;
    }

    public void setSecondAlertId(String secondAlertId) {
        this.secondAlertId = secondAlertId;
    }

    public void setFirstAlertId(String firstAlertId) {
        this.firstAlertId = firstAlertId;
    }

    public String getSecondAlertId() {
        return secondAlertId;
    }

    public String getFirstAlertId() {
        return firstAlertId;
    }

    public void setAssignedToUser(String assignedToUser) {
        this.assignedToUser = assignedToUser == null ? "" : assignedToUser;
    }

    public void setAssignedByUser(String assignedByUser) {
        this.assignedByUser = assignedByUser == null ? "" : assignedByUser;
    }

    public String getAssignedToUser() {
        return assignedToUser;
    }

    public String getAssignedByUser() {
        return assignedByUser;
    }

    public void setAlertStatus(String alertStatus) {
        this.alertStatus = alertStatus;
    }

    public String getAlertStatus() {
        return alertStatus;
    }

    public void setSecondAlertAssignee(String text) {
        this.secondAlertAssignee = text;
    }

    public String getSecondAlertAssignee() {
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
        return currentAlertId;
    }

}
