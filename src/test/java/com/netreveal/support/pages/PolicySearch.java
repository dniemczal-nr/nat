package com.netreveal.support.pages;

public class PolicySearch {
    private String policyNumber;
    private String agentNumber;
    private String inceptionDate;
    private String productName;
    private String policyStatus;
    private String policyAddress;
    private String surrenderDateFrom;
    private String surrenderDateTo;
    private String agentName;
    private String intermediaryAddress;

    public void setValues(String field, String value) {
        switch (field) {
            case "Policy Number":
                policyNumber = value;
                break;
            case "Agent / Broker Number":
                agentNumber = value;
                break;
            case "Inception date":
                inceptionDate = value;
                break;
            case "Product Name":
                productName = value;
                break;
            case "Policy Status":
                policyStatus = value;
                break;
            case "Policy Address":
                policyAddress = value;
                break;
            case "Surrender Date From":
                surrenderDateFrom = value;
                break;
            case "Surrender Date To":
                surrenderDateTo = value;
                break;
            case "Agent / Broker Name":
                agentName = value;
                break;
            case "Intermediary Adress":
                intermediaryAddress = value;
                break;
            default:
                break;
        }
    }

    public String getPolicyNumber() {
        return policyNumber;
    }

    public String getAgentNumber() {
        return agentNumber;
    }

    public String getInceptionDate() {
        return inceptionDate;
    }

    public String getProductName() {
        return productName;
    }

    public String getPolicyStatus() {
        return policyStatus;
    }

    public String getPolicyAddress() {
        return policyAddress;
    }

    public String getSurrenderDateFrom() {
        return surrenderDateFrom;
    }

    public String getSurrenderDateTo() {
        return surrenderDateTo;
    }

    public String getAgentName() {
        return agentName;
    }

    public String getIntermediaryAddress() {
        return intermediaryAddress;
    }
}
