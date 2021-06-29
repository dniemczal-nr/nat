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

import static com.util.Config.*;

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
    private Accounts accounts;

    public Transactions getTransactions() {
        return transactions;
    }

    public Accounts getAccounts() {
        return accounts;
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
    private Customers customers;
    private ReportBuilder reportBuilder;

    public MyAlerts getMyAlerts() {
        return myAlerts;
    }

    public Customers getCustomers() {
        return customers;
    }

    public ReportBuilder getReportBuilder() {
        return reportBuilder;
    }

    public void setMyAlertsList(List<Map<String, String>> list) {
        myAlerts = new MyAlerts();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            myAlerts.setValues(field, value);
        }
    }

    public void setCustomersList(List<Map<String, String>> list) {
        customers = new Customers();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            customers.setValues(field, value);
        }
    }

    public void setReportBuilderList(List<Map<String, String>> list) {
        reportBuilder = new ReportBuilder();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            reportBuilder.setValues(field, value);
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

    public static String setUploadDir(String dir) {
        switch (dir) {
            case "SMBD acquisition folder":
                return getIspSmbdAcquisitionFolder();
            case "ISP Waiting Folder":
                return getIspWaitingFolder();
            case "Hortonworks Folder":
                return getIspHortonworksCbTransactions();
            case "Hortonworks Ds Folder":
                return getIspHortonworksDsTransactions();
            case "Scripts Folder":
                return getIspHortonworksScripts();
            case "Ds Scripts Folder":
                return getIspHortonworksDsScripts();
            case "SMBD bin directory":
                return getIspSmbdBinDirectory();
            case "SWIFT":
                return getIspQaBatchSwiftMessagesDirectory();
            default:
                throw new IllegalArgumentException();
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

    private LoginHelper loginHelper;

    @Step
    public LoginHelper getLoginHelper() {
        return new LoginHelper();
    }

    public void setAccounts(List<Map<String, String>> list) {
        accounts = new Accounts();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            accounts.setValues(field, value);
        }
    }
}
