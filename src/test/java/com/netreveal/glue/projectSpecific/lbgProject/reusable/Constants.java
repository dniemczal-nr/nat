package com.netreveal.glue.projectSpecific.lbgProject.reusable;

public class Constants {

    public static String caseId = "";
    public static String alertId = "";
    public static String alertId1 ="";
    public static String alertAssignedTo = "";
    public static String minorGroupName = "";
    public static String minorGroupId = "";
    public static String notificationMessage = "";
    public static String taskDescription = "";
    public static String customers = "";
    public static String accounts = "";
    public static String transactions = "";
    public static String currentUserRole = "";
    public static String currentUsername = "";
    public static String disclosureId = "";
    public static String logout = "";
    public static String alertAction = "";
    public static String associatedPartyName;
    public static String associatedPartyFirstName;
    public static String associatedPartyLastName;
    public static String name;
    public static String originatorId;
    public static String BeneficiaryId;
    public static String taxNo;
    public static String createdFrom;
    public static String createdTo;
    public static boolean apDetails = false;
    public static boolean queryDetails = false;
    public static boolean caseDetails = false;
    public static boolean alertDetails = false;
    public static boolean createdDatesDetails = false;
    public static String counterparties ="";
    public static String status ="";
    //-------------------->Below new variables are added due NCA changes.
    //-------------------->Updated by BAE
    public static String email="";
    public static String currentAddress ="";
    public static String currentAddress1 ="";
    public static String currentAddress2 ="";
    public static String addressLineOne ="";
    public static String addressLineOne1 ="";
    public static String addressLineTwo ="";
    public static String alertTypeOrSubType ="";
    public static String initialQueueSize ="";

    public static String type ="";
    public static String type1 ="";
    public static String type2 ="";
    public static String genderByValue1 = "";
    public static String genderByValue2 = "";
    public static String associatedPartyGenderByValue = "";
    public static String associatedPartyGenderByValue2 = "";
    public static String alertType ="";
    public static String query ="";
    public static String mainSubject ="";
    public static String otherCustomer ="";
    public static String number ="";
    public static String number1 ="";
    public static String requestDefenceOrThresholdVariation ="";
    public static String expDate="";
    public static String pep ="";
    public static String pepType ="";
    public static String pep1 ="";
    public static String pepType1 ="";
    public static String country ="";
    public static String country1 ="";
    public static  String nationality1 ="";
    public static  String nationality2 ="";
    public static String queueSize = "";
    public static final String searchHistoricDisclosureError1 = "The field \"Forename\" must be searched on in conjunction with at least 1 other field";
    public static final String searchHistoricDisclosureError2 = "The field \"Last Name\" must be searched on in conjunction with at least 1 other field";
    public static final String QAReview ="WRN5603 - Case has already passed QA Review";
    public static final String searchErrorTrade ="WRN5610 - At least one search criteria must be specified in the 'Trade Identifiers' region of the screen.";
    public static String filePath ="";
    public static String customerName ="";
    public static String ActionDate = "";

    public static String getCaseId() {
        return caseId;
    }
    public static String getQuery() {
        return query;
    }
    public static void setCaseId(String Case_ID) {
        caseId = Case_ID;
    }
    public static void setQuery(String query) {
        Constants.query = query;
    }
    public static String getAlertId() {
        return alertId;
    }

    public static void setAlertId(String Alert_ID) {
        alertId = Alert_ID;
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
    // public static void setTaxNo(String taxNo) {
    // TaxNo = taxNo;
    // }
    // public static String AssociatedPartyName="";
    // public static String TaxNo="";

    // below new functions added by BAE
    public static void setTaxNo(String AssociatedPartyTaxNumber) {
        taxNo = AssociatedPartyTaxNumber;
    }

    public static String getAssociatedPartyFirstName() {
        return associatedPartyFirstName;
    }

    public static void setAssociatedPartyFirstName(String associatedPartyFirstName) {
        Constants.associatedPartyFirstName = associatedPartyFirstName;
    }

    public static String getAssociatedPartyLastName() {
        return associatedPartyLastName;
    }

    public static void setAssociatedPartyLastName(String associatedPartyLastName) {
        Constants.associatedPartyLastName = associatedPartyLastName;
    }

    //added by BAE
    public static String getCreatedFrom() {
        return createdFrom;
    }

    //added by BAE
    public static void setCreatedFrom(String created_from) {
        createdFrom = created_from;
    }

    //added by BAE
    public static String getCreatedTo() {
        return createdTo;
    }

    //added by BAE
    public static void setCreatedTo(String created_to) {
        createdTo = created_to;
    }

}
