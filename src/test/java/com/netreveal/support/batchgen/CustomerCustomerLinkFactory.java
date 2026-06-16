package com.netreveal.support.batchgen;

public class CustomerCustomerLinkFactory {
    final String relevantLinkTemplate = "${customerId}|${mandateId}|Investor|80|N|19000101000000|99991231000000|-1||";
    final String irrelevantLinkTemplate = "${customerId}|${mandateId}|Person|80|N|19000101000000|99991231000000|-1||";

    public String produceAmlRelevantLinkRow(String customerId, String mandateId) {
        return relevantLinkTemplate.replace("${mandateId}", mandateId).replace("${customerId}", customerId);
    }

    public String produceAmlIrrelevantLinkRow(String customerId, String mandateId) {
        return irrelevantLinkTemplate.replace("${mandateId}", mandateId).replace("${customerId}", customerId);
    }
}
