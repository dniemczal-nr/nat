package com.netreveal.glue.projectSpecific.lbgProject.reusable;


public class Constants {

    public static String caseId = "";
    public static String alertId = "";
    public static String alertId1 = "";
    public static String alert_Assigned_To = "";
    public static String minorGroupName = "";
    public static String minorGroupId = "";
    public static String notificationMessage = "";
    public static String taskDescription = "";
    public static String customers = "";
    public static String accounts = "";
    public static String transactions = "";
    public static String currentUserRole = "";
    public static String CurrentUserName = "";
    public static String disclosureId = "";
    public static String logout = "";
    public static String alertAction = "";
    public static String associatedPartyName;
    public static String AssociatedPartyFirstName;
    public static String AssociatedPartyLastName;
    public static String Name;
    public static String originatorId;
    public static String BeneficiaryId;
    public static String taxNo;
    public static String CreatedFrom;
    public static String CreatedTo;
    public static boolean apDetails = false;
    public static boolean Query_Details = false;
    public static boolean caseDetails = false;
    public static boolean alertDetails = false;
    public static boolean createdDatesDetails = false;
    public static String CounterParties = "";
    public static String status = "";

    public static String email = "";
    public static String currentAddress = "";
    public static String currentAddress1 = "";
    public static String currentAddress2 = "";
    public static String addressLineOne = "";
    public static String AddressLineOne1 = "";
    public static String addressLineTwo = "";
    public static String AlertTypeOrSubType = "";
    public static String IntialQueueSize = "";

    public static String type = "";
    public static String type1 = "";
    public static String type2 = "";
    public static String genderByValue1 = "";
    public static String genderByValue2 = "";
    public static String Asso_genderByValue = "";
    public static String Asso_genderByValue2 = "";
    public static String alertType = "";
    public static String Query = "";
    public static String mainSubject = "";
    public static String otherCustomer = "";
    public static String number = "";
    public static String number1 = "";
    public static String RequestDefenceorThresholdVariation = "";
    public static String expDate = "";
    public static String pep = "";
    public static String pepType = "";
    public static String pep1 = "";
    public static String pepType1 = "";
    public static String country = "";
    public static String country1 = "";
    public static String nationality1 = "";
    public static String nationality2 = "";
    public static String QueueSize = "";
    public static final String SearchHistoricDisclosureError1 = "The field \"Forename\" must be searched on in conjunction with at least 1 other field";
    public static final String SearchHistoricDisclosureError2 = "The field \"Last Name\" must be searched on in conjunction with at least 1 other field";
    public static final String QAReview = "WRN5603 - Case has already passed QA Review";
    public static final String SearchErrorTrade = "WRN5610 - At least one search criteria must be specified in the 'Trade Identifiers' region of the screen.";
    public static String FilePath = "";
    public static String CustomerName = "";
    public static String ActionDate = "";

    public static String getCaseId() {
        return caseId;
    }

    public static String getQuery() {
        return Query;
    }

    public static void setCaseId(String caseID) {
        caseId = caseID;
    }

    public static void setQuery(String query) {
        Query = query;
    }

    public static String getAlertId() {
        return alertId;
    }

    public static void setAlertId(String alertID) {
        alertId = alertID;
    }

    public static String getMinorGroupName() {
        return minorGroupName;
    }

    public static void setMinorGroupName(String minorGroupName) {
        Constants.minorGroupName = minorGroupName;
    }

    public static String getMinorGroupID() {
        return minorGroupId;
    }

    public static void setMinorGroupID(String minorGroupID) {
        minorGroupId = minorGroupID;
    }

    public static String getCustomers() {
        return customers;
    }

    public static void setCustomers(String customers) {
        Constants.customers = customers;
    }

    public static String getAccounts() {
        return accounts;
    }

    public static void setAccounts(String accounts) {
        Constants.accounts = accounts;
    }

    public static String getTransactions() {
        return transactions;
    }

    public static void setTransactions(String transactions) {
        Constants.transactions = transactions;
    }

    public static String getAssociatedPartyName() {
        return associatedPartyName;
    }

    public static void setAssociatedPartyName(String associatedPartyName) {
        Constants.associatedPartyName = associatedPartyName;
    }

    public static String getTaxNo() {
        return taxNo;
    }

    public static void setTaxNo(String AssociatedPartyTaxNumber) {
        taxNo = AssociatedPartyTaxNumber;
    }

    public static String getAssociatedPartyFirstName() {
        return AssociatedPartyFirstName;
    }

    public static void setAssociatedPartyFirstName(String associatedPartyFirstName) {
        AssociatedPartyFirstName = associatedPartyFirstName;
    }

    public static String getAssociatedPartyLastName() {
        return AssociatedPartyLastName;
    }

    public static void setAssociatedPartyLastName(String associatedPartyLastName) {
        AssociatedPartyLastName = associatedPartyLastName;
    }

    public static String getCreatedFrom() {
        return CreatedFrom;
    }

    public static void setCreatedFrom(String createdFrom) {
        CreatedFrom = createdFrom;
    }

    public static String getCreatedTo() {
        return CreatedTo;
    }

    public static void setCreatedTo(String createdTo) {
        CreatedTo = createdTo;
    }

}
