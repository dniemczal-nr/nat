package com.netreveal.support;

import com.netreveal.support.glue.LoginHelper;
import com.netreveal.support.pages.*;
import io.qameta.allure.Step;

import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import java.util.Map;

public class SimpleSupport {

    private User user;

    public User getUser() {
        return user;
    }

    public void setUser(List<Map<String, String>> list) {
        user = new User();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            user.setValues(field, value);
        }
    }

    public static String getXpathForListOfElementInElement(String webElementId) {
        return ".//table//div[@id='" + webElementId + "']//tbody/tr[not(contains(@id,'HeaderRow'))]"
                + "[not(contains(@id,'Limiter'))] | .//table[@id='" + webElementId
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]";
    }

    /**
     * Builds an XPath selector for a filter input element in the filter row.
     * Useful for locating table filter inputs by their title attribute.
     *
     * @param columnTitle The title attribute of the filter input (e.g., "Alert Identifier", "Status")
     * @return XPath string to locate the filter input
     */
    public static String getXpathForFilterInput(String columnTitle) {
        return "//tr[contains(@class,'filterRow')]//input[@title='" + columnTitle + "' and contains(@class,'il_filter')]";
    }

    /**
     * Builds an XPath selector for any filter element (input or select) in the filter row.
     *
     * @param columnTitle The title attribute of the filter element
     * @return XPath string to locate the filter element
     */
    public static String getXpathForFilterElement(String columnTitle) {
        return "//tr[contains(@class,'filterRow')]//*[@title='" + columnTitle + "']";
    }

    private AllAlerts allAlerts;

    public AllAlerts getAllAlerts() {
        return allAlerts;
    }

    private TransactionWorklist allTransactions;

    public TransactionWorklist getAllTransactions() {
        return allTransactions;
    }

    public void setAllAlerts(List<Map<String, String>> list) {
        allAlerts = new AllAlerts();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            allAlerts.setValues(field, value);
        }
    }

    public void setAllTransactions(List<Map<String, String>> list) {
        allTransactions = new TransactionWorklist();

        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (field != null && value != null) {
                allTransactions.setValues(field, value);
            } else {
                System.out.println("Field or Value is null. Field: " + field + ", Value: " + value);
            }
        }
    }

    public void setAlertDetails(List<Map<String, String>> list) {
        alertDetails = new AlertDetails();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            alertDetails.setValues(field, value);
        }
    }

    public void setAlertDetails(String type, String value) {
        alertDetails = new AlertDetails();
        alertDetails.setValues(type, value);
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
        calendar.add(Calendar.DATE, -1);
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

    private CaseDetails caseDetails;

    public CaseDetails getCaseDetails() {
        return caseDetails;
    }

    public void setEditCaseDetailsList(List<Map<String, String>> list) {
        caseDetails = new CaseDetails();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            caseDetails.setValues(field, value);
        }
    }

    private AlertCheckEntry phantomAlertCheckEntry;

    public void setPhantomAlert(List<Map<String, String>> listOfFieldMaps) {
        phantomAlertCheckEntry = new AlertCheckEntry();
        for (Map<String, String> fieldMap : listOfFieldMaps) {
            String field = fieldMap.get("field");
            String value = fieldMap.get("value");
            phantomAlertCheckEntry.setFieldValue(field, value);
        }
    }

    public AlertCheckEntry getPhantomAlert() {
        return phantomAlertCheckEntry;
    }

    private LoginHelper loginHelper;

    @Step
    public LoginHelper getLoginHelper() {
        return new LoginHelper();
    }
}
