package com.netreveal.support;

import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.*;

public class SimpleSupport {

    public static String getXpathForListOfElementInElement(String webElementId) {
        return ".//table//div[@id='" + webElementId + "']//tbody/tr[not(contains(@id,'HeaderRow'))]"
                + "[not(contains(@id,'Limiter'))] | .//table[@id='" + webElementId
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]";
    }

    private AllAlerts allAlerts;

    public AllAlerts getAllAlerts() {
        return allAlerts;
    }

    public void setAllAlerts(List<Map<String, String>> list) {
        allAlerts = new AllAlerts();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            allAlerts.setValues(field, value);
        }
    }

    private CreateAlert createAlert;

    public CreateAlert getCreateAlert() {
        return createAlert;
    }

    public void setCreateAlert(List<Map<String, String>> list) {
        createAlert = new CreateAlert();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            createAlert.setValues(field, value);
        }
    }

    public Date dateYesterday() {
        Calendar calendar = Calendar.getInstance();
        calendar.add(Calendar.DATE,-1);
        return calendar.getTime();
    }

    public String getDateString(Date date) {
        DateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy");
        return dateFormat.format(date);
    }

    private Transactions transactions;

    public Transactions getTransactions() {
        return transactions;
    }

    public void setTransactions(List<Map<String, String>> list) {
        transactions = new Transactions();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            transactions.setValues(field, value);
        }
    }

    private MyCases myCases;

    public MyCases getMyCases() {
        return myCases;
    }

    public void setMyCasesList(List<Map<String, String>> list) {
        myCases = new MyCases();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            myCases.setValues(field, value);
        }
    }

    private MyAlerts myAlerts;

    public MyAlerts getMyAlerts() {
        return myAlerts;
    }

    public void setMyAlertsList(List<Map<String, String>> list) {
        myAlerts = new MyAlerts();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            myAlerts.setValues(field, value);
        }
    }

    private CreateCase createCase;

    public CreateCase getCreateCase() {
        return createCase;
    }

    public void setCreateCaseList(List<Map<String, String>> list) {
        createCase = new CreateCase();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            createCase.setValues(field, value);
        }
    }

    private TransactionSummaryDetails transactionSummaryDetails;

    public TransactionSummaryDetails getTransactionSummaryDetails() {
        return transactionSummaryDetails;
    }

    public void setTransactionSummaryDetails(String amount, String currency, String amountInOperationCurrency) {
        transactionSummaryDetails = new TransactionSummaryDetails(amount, currency, amountInOperationCurrency);
    }

    private AlertDetails alertDetails;

    public AlertDetails getAlertDetails() {
        return alertDetails;
    }

    public void setAlertDetails(String type, String value) {
        alertDetails = new AlertDetails();
        alertDetails.setValues(type, value);
    }

    private Accounts accounts;

    public Accounts getAccounts() {
        return accounts;
    }

    public void setAccounts(List<Map<String, String>> list) {
        accounts = new Accounts();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            accounts.setValues(field, value);
        }
    }

    private Customers customers;

    public Customers getCustomers() {
        return customers;
    }

    public void setCustomers(List<Map<String, String>> list) {
        customers = new Customers();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            customers.setValues(field, value);
        }
    }

    private SearchCase searchCase;

    public SearchCase getSearchCase() {
        return searchCase;
    }

    public void setSearchCase(List<Map<String, String>> list) {
        searchCase = new SearchCase();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            searchCase.setValues(field, value);
        }
    }

    private SearchAssociatedParty searchAssociatedParty;

    public SearchAssociatedParty getAssociatedParty() {
        return searchAssociatedParty;
    }

    public void setAssociatedParty(List<Map<String, String>> list) {
        searchAssociatedParty = new SearchAssociatedParty();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            searchAssociatedParty.setValues(field, value);
        }
    }

    private AllCases allCases;

    public AllCases getAllCases() {
        return allCases;
    }

    public void setAllCases(List<Map<String, String>> list) {
        allCases = new AllCases();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            allCases.setValues(field, value);
        }
    }

    private AlertAuditLog alertAuditLog;

    public AlertAuditLog getAlertAuditLog() {
        return alertAuditLog;
    }

    public void setAlertAuditLog(List<Map<String, String>> list) {
        alertAuditLog = new AlertAuditLog();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value.equals("/Today/")) {
                value = getDateString(new Date());
            }
            alertAuditLog.setValues(field, value);
        }
    }

    private CaseAuditLog caseAuditLog;

    public CaseAuditLog getCaseAuditLog() {
        return caseAuditLog;
    }

    public void setCaseAuditLog(List<Map<String, String>> list) {
        caseAuditLog = new CaseAuditLog();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value.equals("/Today/")) {
                value = getDateString(new Date());
            }
            caseAuditLog.setValues(field, value);
        }
    }

    public List<String> getUserExpectedValuesList(List<Map<String, String>> mapList, String required) {
        List<String> tempList = new ArrayList<>();
        if (required.equals("value") || required.equals("field")) {
            for (Map<String, String> aList : mapList) {
                String value = aList.get(required);
                if (value != null) {
                    tempList.add(value);
                }
            }
            return tempList;
        } else {
            ExceptionHelper.wrongTestValueExc(required);
            return null;
        }
    }

    private AttachFile attachFile;

    public AttachFile getAttachFile() {
        return attachFile;
    }

    public void setAttachFile(List<Map<String, String>> list) {
        attachFile = new AttachFile();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            attachFile.setValues(field, value);
        }
    }

}
