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

    public static class ValidationResult {
        private final int expectedCount;
        private final int receivedCount;
        private final int processedCount;
        private final int passedCount;
        private final List<String> validationErrors;
        private final List<String> missingIds;
        private final List<String> transactionIds;

        public ValidationResult(int expectedCount, int receivedCount, int processedCount, int passedCount,
                              List<String> validationErrors, List<String> missingIds, List<String> transactionIds) {
            this.expectedCount = expectedCount;
            this.receivedCount = receivedCount;
            this.processedCount = processedCount;
            this.passedCount = passedCount;
            this.validationErrors = validationErrors;
            this.missingIds = missingIds;
            this.transactionIds = transactionIds;
        }

        public int getExpectedCount() {
            return expectedCount;
        }

        public int getReceivedCount() {
            return receivedCount;
        }

        public int getProcessedCount() {
            return processedCount;
        }

        public int getPassedCount() {
            return passedCount;
        }

        public int getFailedCount() {
            return validationErrors.size();
        }

        public int getMissingCount() {
            return missingIds.size();
        }

        public List<String> getValidationErrors() {
            return validationErrors;
        }

        public List<String> getMissingIds() {
            return missingIds;
        }

        public List<String> getTransactionIds() {
            return transactionIds;
        }

        public boolean isSuccess() {
            return validationErrors.isEmpty() && missingIds.isEmpty();
        }

        public void printSummary() {
            System.out.println("\n📊 VALIDATION SUMMARY");
            System.out.println("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
            System.out.println("   Total Expected:       " + expectedCount);
            System.out.println("   Responses Received:   " + receivedCount);
            System.out.println("   Processed:            " + processedCount);
            System.out.println("   ✅ Passed:            " + passedCount);
            System.out.println("   ❌ Failed:            " + getFailedCount());
            System.out.println("   ⚠️  Missing:           " + getMissingCount());
            System.out.println("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");

            if (!missingIds.isEmpty()) {
                System.out.println("\n⚠️ MISSING RESPONSES (" + missingIds.size() + "):");
                for (int i = 0; i < Math.min(20, missingIds.size()); i++) {
                    System.out.println("   - " + missingIds.get(i));
                }
                if (missingIds.size() > 20) {
                    System.out.println("   ... and " + (missingIds.size() - 20) + " more");
                }
            }

            if (!validationErrors.isEmpty()) {
                System.out.println("\n❌ VALIDATION ERRORS (" + validationErrors.size() + "):");
                for (int i = 0; i < Math.min(20, validationErrors.size()); i++) {
                    System.out.println("   " + validationErrors.get(i));
                }
                if (validationErrors.size() > 20) {
                    System.out.println("   ... and " + (validationErrors.size() - 20) + " more errors");
                }
            }

            if (!transactionIds.isEmpty()) {
                System.out.println("\n💾 Remembered " + transactionIds.size() + " transaction ID(s)");
            }
        }

        public String buildErrorMessage() {
            StringBuilder errorMessage = new StringBuilder();
            errorMessage.append("Validation failed!\n");
            errorMessage.append("  Expected: ").append(expectedCount).append(" messages\n");
            errorMessage.append("  Received: ").append(receivedCount).append(" responses\n");
            errorMessage.append("  Passed: ").append(passedCount).append("\n");
            errorMessage.append("  Failed: ").append(getFailedCount()).append("\n");
            errorMessage.append("  Missing: ").append(getMissingCount()).append("\n");
            errorMessage.append("\nSee detailed output above for specific failures.");
            return errorMessage.toString();
        }
    }
}
