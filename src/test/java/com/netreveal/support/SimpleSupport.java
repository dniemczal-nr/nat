package com.netreveal.support;

import com.netreveal.support.glue.LoginHelper;
import com.netreveal.support.pages.*;
import io.qameta.allure.Step;

import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.*;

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

    public String generateReportOfFailures(List<String[]> data, String[] headerColumns) {
        StringBuilder report = new StringBuilder();

        // Determine the column widths based on header and data
        int[] columnWidths = calculateColumnWidths(data, headerColumns);

        // Build the format strings based on calculated widths
        String headerFooterFormat = buildHeaderFooterFormat(columnWidths);
        String rowFormat = buildRowFormat(columnWidths);

        // Append headers with the specified format
        report.append(String.format(headerFooterFormat));
        report.append(String.format(rowFormat, (Object[]) headerColumns));
        report.append(String.format(headerFooterFormat));

        // Append data rows
        for (String[] row : data) {
            report.append(String.format(rowFormat, (Object[]) row));
        }

        // Append footer
        report.append(String.format(headerFooterFormat));

        return report.toString();
    }

    private static int[] calculateColumnWidths(List<String[]> data, String[] headerColumns) {
        int[] columnWidths = new int[headerColumns.length];

        // Initialize with header lengths
        for (int i = 0; i < headerColumns.length; i++) {
            columnWidths[i] = headerColumns[i].length();
        }

        // Calculate the maximum width needed for each column
        for (String[] row : data) {
            for (int i = 0; i < row.length; i++) {
                int cellLength = row[i] == null ? 4 : row[i].length(); // "null" is 4 chars
                if (cellLength > columnWidths[i]) {
                    columnWidths[i] = cellLength;
                }
            }
        }
        // Add padding
        for (int i = 0; i < columnWidths.length; i++) {
            columnWidths[i] += 2; // Add some padding
        }
        return columnWidths;
    }

    private static String buildRowFormat(int[] columnWidths) {
        StringBuilder formatBuilder = new StringBuilder();
        formatBuilder.append('|');
        for (int width : columnWidths) {
            formatBuilder.append(" %-").append(width).append("s |");
        }
        formatBuilder.append("%n");
        return formatBuilder.toString();
    }

    private static String buildHeaderFooterFormat(int[] columnWidths) {
        StringBuilder formatBuilder = new StringBuilder();
        formatBuilder.append('+');
        for (int width : columnWidths) {
            for (int i = 0; i < width + 2; i++) { // +2 for padding around content
                formatBuilder.append('-');
            }
            formatBuilder.append('+');
        }
        formatBuilder.append("%n");
        return formatBuilder.toString();
    }

    public String[] findRiskModelEntry(List<String[]> riskModelData, String orgUnit, String custType, String custRisk) {
        for (String[] riskModelEntry : riskModelData) {
            String modelOrgUnit = riskModelEntry[0];
            String modelCustType = riskModelEntry[1];
            String risk = riskModelEntry[2];

            if (modelOrgUnit.equals(orgUnit) && modelCustType.equals(custType)
                    && risk.equals(custRisk)) {
                return riskModelEntry;
            }
        }
        return null; // No matching risk model entry found
    }

    public List<String[]> readCsv(String filePath) throws IOException {
        List<String[]> data = new ArrayList<>();
        try (BufferedReader br = new BufferedReader(new FileReader(filePath))) {
            String line;

            // Read and ignore the header line
            br.readLine();

            // Read each line from the CSV file
            while ((line = br.readLine()) != null) {
                String[] values = line.split("\\|");

                // Optionally check if the line has at least a certain number of columns
                if (values.length < 3) {
                    continue; // skip if the line does not have enough values
                }

                // Process and trim each value if necessary
                for (int i = 0; i < values.length; i++) {
                    values[i] = values[i].replaceAll("\"", "").trim();
                }

                data.add(values);
            }
        }
        return data;
    }
}
