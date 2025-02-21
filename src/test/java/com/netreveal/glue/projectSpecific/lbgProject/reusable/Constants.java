package com.netreveal.glue.projectSpecific.lbgProject.reusable;

public class Constants {

	public static String caseId = "";
	public static String alertId = "";
	public static String alertId1 ="";
	public static String alert_Assigned_To = "";
	public static String MinorGroupName = "";
	public static String MinorGroupID = "";
	public static String notificationMessage = "";
	public static String TaskDescription = "";
	public static String Customers = "";
	public static String accounts = "";
	public static String transactions = "";
	public static String currentUserRole = "";
	public static String CurrentUserName = "";
	public static String DisclosureId = "";
	public static String logout = "";
	public static String alertAction = "";
//below new variables added by BAE
	public static String AssociatedPartyName;
	public static String AssociatedPartyFirstName;
	public static String AssociatedPartyLastName;
	public static String Name;
	public static String originatorId;
	public static String BeneficiaryId;
	public static String TaxNo;
	public static String CreatedFrom;
	public static String CreatedTo;
	public static boolean apDetails = false;
	public static boolean Query_Details = false;
	public static boolean caseDetails = false;
	public static boolean alertDetails = false;
	public static boolean createdDatesDetails = false;
	public static String CounterParties="";
	public static String status ="";
	//-------------------->Below new variables are added due NCA changes.   
	//-------------------->Updated by BAE
	public static String email="";
	public static String CurrentAddress="";
	public static String CurrentAddress1="";
	public static String CurrentAddress2 ="";
	public static String AddressLineOne="";
	public static String AddressLineOne1="";
	public static String AddressLineTwo ="";
	public static String AlertTypeOrSubType ="";
	public static String IntialQueueSize ="";
	
	public static String Type="";
	public static String Type1="";
	public static String Type2="";
	public static String genderByValue1 = "";
	public static String genderByValue2 = "";
	public static String Asso_genderByValue = "";
	public static String Asso_genderByValue2 = "";
	public static String alertType ="";
	public static String Query="";
	public static String MainSubject="";
	public static String OtherCustomer="";
	public static String number ="";
	public static String Number1="";
	public static String RequestDefenceorThresholdVariation="";
	public static String expDate="";
	public static String PEP="";
	public static String PEPType="";
	public static String PEP1="";
	public static String PEPType1="";
	public static String Country="";
	public static String Country1="";
	public static  String Nationality1="";
	public static  String Nationality2="";
	public static String QueueSize= "";
	public static final String SearchHistoricDisclosureError1 = "The field \"Forename\" must be searched on in conjunction with at least 1 other field";
	public static final String SearchHistoricDisclosureError2 = "The field \"Last Name\" must be searched on in conjunction with at least 1 other field";
    public static final String QAReview ="WRN5603 - Case has already passed QA Review";
    public static final String SearchErrorTrade="WRN5610 - At least one search criteria must be specified in the 'Trade Identifiers' region of the screen.";
    public static String FilePath="";
    public static String CustomerName="";
    public static String ActionDate = "";

	public static String getCaseId() {
		return caseId;
	}
	public static String getQuery() {
		return Query;
	}
	public static void setCaseId(String Case_ID) {
		caseId = Case_ID;
	}
	public static void setQuery(String query) {
		Query = query;
	}
	public static String getAlertId() {
		return alertId;
	}

	public static void setAlertId(String Alert_ID) {
		alertId = Alert_ID;
	}

	public static String getMinorGroupName() {
		return MinorGroupName;
	}

	public static void setMinorGroupName(String minorGroupName) {
		MinorGroupName = minorGroupName;
	}

	public static String getMinorGroupID() {
		return MinorGroupID;
	}

	public static void setMinorGroupID(String minorGroupID) {
		MinorGroupID = minorGroupID;
	}

	public static String getCustomers() {
		return Customers;
	}

	public static void setCustomers(String customers) {
		Customers = customers;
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
		return AssociatedPartyName;
	}

	public static void setAssociatedPartyName(String associatedPartyName) {
		AssociatedPartyName = associatedPartyName;
	}

	public static String getTaxNo() {
		return TaxNo;
	}
	// public static void setTaxNo(String taxNo) {
	// TaxNo = taxNo;
	// }
	// public static String AssociatedPartyName="";
	// public static String TaxNo="";

	// below new functions added by BAE
	public static void setTaxNo(String AssociatedPartyTaxNumber) {
		TaxNo = AssociatedPartyTaxNumber;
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

	//added by BAE
	public static String getCreatedFrom() {
		return CreatedFrom;
	}

	//added by BAE
	public static void setCreatedFrom(String created_from) {
		CreatedFrom = created_from;
	}

	//added by BAE
	public static String getCreatedTo() {
		return CreatedTo;
	}

	//added by BAE
	public static void setCreatedTo(String created_to) {
		CreatedTo = created_to;
	}

}
