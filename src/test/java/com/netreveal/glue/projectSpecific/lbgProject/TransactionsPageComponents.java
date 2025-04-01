package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;
import java.text.ParseException;
import java.util.HashMap;
import java.util.List;
import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.Select;
import junit.framework.Assert;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class TransactionsPageComponents extends Common {

    @When("^VerifyTransactionsIdentifiersFields$")
    public void verifyTransactionsIdentifiersFields() {
        Element.isPresent(TransactionsPage.inputTransactionId, "Transaction ID");
        Element.isPresent(TransactionsPage.inputTransactionFromDate, "Transaction From Date");
        Element.isPresent(TransactionsPage.inputTransactionToDate, "Transaction Fo Date");
        Element.isPresent(TransactionsPage.inputValueFrom, "Value From");
        Element.isPresent(TransactionsPage.inputValueTo, "Value To");
        Element.isPresent(TransactionsPage.inputOriginatingCustomer, "Originating Customer");
        Element.isPresent(TransactionsPage.inputAccountId, "Account ID");
        Element.isPresent(TransactionsPage.inputOriginationFromDate, "Origination From Date ");
        Element.isPresent(TransactionsPage.inputOriginationToDate, "Origination To Date ");
        Element.isPresent(TransactionsPage.inputBeneficiaryCustomer, "Beneficiary Customer");
    }

    @When("^SearchTransactionByTransactionID \"([^\\\"]*)\"$")
    public void searchTransactionByTransactionID(String TransactionID) {
        Element.click(TransactionsPage.buttonSelectView, "View");
        if (Element.isDisplayed(TransactionsPage.buttonTransactions)) {
            Element.click(TransactionsPage.buttonTransactions, "Transaction");
        } else {
            Element.click(TransactionsPage.buttonTransactions1, "transaction");
        }
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.inputTransactionId, "Transaction ID", TransactionID);
        Element.click(TransactionsPage.buttonSearch, "Search");
        try {
            String OriginatorName = Element.getText(TransactionsPage.tableHeaderOriginator);
            Constants.name = OriginatorName;
            String OriginatorId = Element.getText(By.xpath("//td[@class=' ORIG_SRC_REF_ID']"));
            Constants.originatorId = OriginatorId;
            String BeneficiaryId = Element.getText(By.xpath("//td[@class=' BENE_SRC_REF_ID']"));
            Constants.BeneficiaryId = BeneficiaryId;
            Reusable.verifySerachResultsInTable(TransactionsPage.tableCellTransactionId, TransactionID, "Transaction ID",
                    "Transaction");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @When("^SearchCBTransactionByTransactionID \"([^\\\"]*)\"$")
    public void searchCBTransactionByTransactionID(String TransactionID) {
        Element.click(TransactionsPage.buttonSelectView, "View");
        if (Element.isDisplayed(TransactionsPage.buttonCbTransactions)) {
            Element.click(TransactionsPage.buttonCbTransactions, "CBTransaction");
        } else {
            Element.click(TransactionsPage.buttonCbTransactions1, "CBtransaction");
        }
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.inputTransactionId, "Transaction ID", TransactionID);
        Element.click(TransactionsPage.buttonSearch, "Search");
        try {
            String OriginatorName = Element.getText(TransactionsPage.tableHeaderOriginator);
            Constants.name = OriginatorName;
            String OriginatorId = Element.getText(By.xpath("//td[@class=' ORIG_SRC_REF_ID']"));
            Constants.originatorId = OriginatorId;
            String BeneficiaryId = Element.getText(By.xpath("//td[@class=' BENE_SRC_REF_ID']"));
            Constants.BeneficiaryId = BeneficiaryId;
            Reusable.verifySerachResultsInTable(TransactionsPage.tableCellTransactionId, TransactionID, "Transaction ID",
                    "Transaction");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @When("^SearchTransactionByAccountID \"([^\\\"]*)\"$")
    public void searchTransactionByAccountID(String AccountNumber) {
        Element.waitFor(2000);
        if (Element.isDisplayed(TransactionsPage.viewCbTransactionsDropdown)) {
            Element.click(TransactionsPage.viewCbTransactionsDropdown, "TransactionID Dropdown");
            Element.waitFor(1000);
            Element.click(TransactionsPage.selectTransactions, "Select Transaction");
        }
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.inputAccountId, "Account ID", AccountNumber);
        Element.click(TransactionsPage.buttonSearch, "Search");
        Reusable.verifySerachResultsInTable(TransactionsPage.tableCellAccountId, AccountNumber, "Account ID",
                "Transaction");
    }

    @When("^SearchTransactionByOriginatingCustomer \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchTransactionByOriginatingCustomer(String AccountNumber, String OriginatingCustomer)
            throws InterruptedException {

        Element.click(TransactionsPage.buttonClear, "Clear");
        if (!Element.isDisplayed(TransactionsPage.tableHeaderOriginator)) {
            Element.click(TransactionsPage.buttonPlusMinusColumns, "+/- Columns");
            Element.javaScriptClick(TransactionsPage.checkboxOriginator, "Originator");
        }
        Element.enterText(TransactionsPage.inputAccountId, "Account ID", AccountNumber);
        Element.enterText(TransactionsPage.inputOriginatingCustomer, "Originating Customer", OriginatingCustomer);
        Element.click(TransactionsPage.buttonSearch, "Search");

        Reusable.verifySerachResultsInTable(TransactionsPage.tableCellFirstPartyName, OriginatingCustomer,
                "Originating Customer", "Transaction");
    }

    @When("^SearchTransactionByTellerID \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchTransactionByTellerID(String AccountNumber, String TellerID) throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.inputAccountId, "Account ID", AccountNumber);
        if (Element.isDisplayed(TransactionsPage.plusButtonOtherTransactionAttributes)) {
            Element.click(TransactionsPage.plusButtonOtherTransactionAttributes, "Other Transaction Attribute plus");
        }
        Element.enterText(TransactionsPage.inputTellerId, "Teller ID", TellerID);
        Element.click(TransactionsPage.buttonSearch, "Search");
        if (!Element.isDisplayed(TransactionsPage.tableCellTellerId)) {
            Element.click(TransactionsPage.buttonPlusMinusColumns, "+/- Columns");
            Element.javaScriptClick(TransactionsPage.checkboxTellerId, "Teller ID");
        }
        Reusable.verifySerachResultsInTable(TransactionsPage.tableCellTellerId, TellerID, "Teller ID",
                "Transaction");
    }

    @When("^SearchTransactionByBranchID \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchTransactionByBranchID(String AccountNumber, String BranchID) throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");
        if (!Element.isDisplayed(TransactionsPage.tableHeaderBranchSortCode)) {
            Element.click(TransactionsPage.buttonPlusMinusColumns, "+/- Columns");
            Element.javaScriptClick(TransactionsPage.checkboxBranchId, "Branch ID");
        }
        Element.enterText(TransactionsPage.inputAccountId, "Account ID", AccountNumber);
        if (Element.isDisplayed(TransactionsPage.plusButtonOtherTransactionAttributes)) {
            Element.click(TransactionsPage.plusButtonOtherTransactionAttributes, "Other Transaction Attribute plus");
        }
        Element.enterText(TransactionsPage.inputBranchId, "Branch ID", BranchID);
        Element.click(TransactionsPage.buttonSearch, "Search");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Reusable.verifySerachResultsInTable(TransactionsPage.tableCellBranchId, BranchID, "Branch ID",
                "Transaction");
    }

    @When("^SearchTransactionByTransactionChannel \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchTransactionByTransactionChannel(String AccountNumber, String TransactionChannel)
            throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");

        /*
         * if
         * (Element.isDisplayed(TransactionsPage.plusbutton_Other_Transaction_Attribute)
         * ) { Element.click(TransactionsPage.plusbutton_Other_Transaction_Attribute,
         * "Other Transaction Attribute plus"); }
         */

        // Element.click(HomePage.button_Refresh1, "Refresh"); //commented by BAE

        Element.enterText(TransactionsPage.inputAccountId, "Account ID", AccountNumber);
        if (Element.isDisplayed(TransactionsPage.plusButtonOtherTransactionAttributes)) {
            Element.click(TransactionsPage.plusButtonOtherTransactionAttributes, "Other Transaction Attribute plus");
        }
        Element.click(TransactionsPage.buttonSearch, "Search");
        Element.click(TransactionsPage.inputTransactionChannel, "Transaction Channel");
        Element.click(By.xpath(".//*[contains(@id,'TransactionChannel')]//li[text()='" + TransactionChannel + "']"),
                TransactionChannel);

        Element.click(TransactionsPage.buttonSearch, "Search");
        if (!Element.isDisplayed(TransactionsPage.tableCellTransactionChannel)) {
            Element.click(TransactionsPage.buttonPlusMinusColumns, "+/- Columns");
            Element.javaScriptClick(TransactionsPage.checkboxTransactionChannel, "Transaction Channel");
        }

        Reusable.verifySerachResultsInTable(TransactionsPage.tableCellTransactionChannel, TransactionChannel,
                "Transaction Channel", "Transaction");
    }

    @When("^SearchTransactionByCounterPartyBank \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchTransactionByCounterPartyBank(String AccountNumber, String counterpartyBank)
            throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.inputAccountId, "Account ID", AccountNumber);
        if (Element.isDisplayed(TransactionsPage.plusButtonOtherTransactionAttributes)) {
            Element.click(TransactionsPage.plusButtonOtherTransactionAttributes, "Other Transaction Attribute plus");
        }

        Element.enterText(TransactionsPage.inputCounterpartyBank, "Counter Party Bank", counterpartyBank);
        Element.click(TransactionsPage.buttonSearch, "Search");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Reusable.verifySerachResultsInTable(TransactionsPage.tableCellCounterpartyBank, counterpartyBank,
                "Counter Party Bank", "Transaction");
    }

    @When("^SearchTransactionByDebitCredit \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchTransactionByDebitCredit(String AccountNumber, String debitCredit) throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");
        if (!Element.isDisplayed(TransactionsPage.tableHeaderDebitCredit)) {
            Element.click(TransactionsPage.buttonPlusMinusColumns, "+/- Columns");
            Element.javaScriptClick(TransactionsPage.checkboxCreditDebit, "Credit/Debit");
        }
        Element.enterText(TransactionsPage.inputAccountId, "Account ID", AccountNumber);
        if (Element.isDisplayed(TransactionsPage.plusButtonOtherTransactionAttributes)) {
            Element.click(TransactionsPage.plusButtonOtherTransactionAttributes, "Other Transaction Attribute plus");
        }
        Element.select(TransactionsPage.dropdownDebitCredit, "Debit/Credit", debitCredit);
        Element.click(TransactionsPage.buttonSearch, "Search");
        Reusable.verifySerachResultsInTable(TransactionsPage.tableCellCreditDebit, debitCredit, "Debit/Credit",
                "Transaction");
    }

    @When("^SearchTransactionByOrginalCurrency \"([^\\\"]*)\"$")
    public void searchTransactionByOrginalCurrency(String AccountNumber) throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.inputAccountId, "Account ID", AccountNumber);
        if (Element.isDisplayed(TransactionsPage.plusButtonOtherTransactionAttributes)) {
            Element.click(TransactionsPage.plusButtonOtherTransactionAttributes, "Other Transaction Attribute plus");
        }
        Element.click(TransactionsPage.buttonSearch, "Search");
        Element.click(TransactionsPage.inputOriginalCurrency, "Original Currency");
        Element.click(TransactionsPage.dropdownOriginalCurrencyGbp, "PoundSterling");
        Element.click(TransactionsPage.buttonSearch, "Search");
        if (!Element.isDisplayed(TransactionsPage.tableCellCurrencyOrig)) {
            Element.click(TransactionsPage.buttonPlusMinusColumns, "+/- Columns");
            Element.javaScriptClick(TransactionsPage.checkboxOriginalCurrency, "Original Currency");
        }
        Reusable.verifySerachResultsInTable(TransactionsPage.tableCellCurrencyOrig, "GBP", "Original Currency",
                "Transaction");
    }

    @When("^SearchTransactionByTransactionStatus \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchTransactionByTransactionStatus(String AccountNumber, String TransactionStatus)
            throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");
        /*
         * if
         * (Element.isDisplayed(TransactionsPage.plusbutton_Other_Transaction_Attribute)
         * ) { Element.click(TransactionsPage.plusbutton_Other_Transaction_Attribute,
         * "Other Transaction Attribute plus"); }
         * Element.click(HomePage.button_Refresh1, "Refresh");
         * Element.enterText(TransactionsPage.input_Account_Id, "Account ID",
         * AccountNumber); Element.enterText(TransactionsPage.input_Transaction_Status,
         * "Transaction Status", TransactionStatus);
         * Element.click(TransactionsPage.button_Search, "Search"); /*
         * while(Element.isDisplayed(AllAlertsPage.popup_processing)) {
         * Element.waitFor(1000); }
         */
        // if (!Element.isDisplayed(TransactionsPage.tableCellTransactionStatus)) {
        // Element.click(TransactionsPage.button_plus_minus_columns, "+/- Columns");
        // Element.check(TransactionsPage.checkbox_Transaction_Status, "Transaction
        // Status");
        // }*/

        if (!Element.isDisplayed(TransactionsPage.tableCellTransactionStatus)) {
            Element.click(TransactionsPage.buttonPlusMinusColumns, "+/- Columns");
            Element.javaScriptClick(TransactionsPage.checkboxTransactionStatus, "Transaction Status");
        }
        Element.enterText(TransactionsPage.inputAccountId, "Account ID", AccountNumber);
        if (Element.isDisplayed(TransactionsPage.plusButtonOtherTransactionAttributes)) {
            Element.click(TransactionsPage.plusButtonOtherTransactionAttributes, "Other Transaction Attribute plus");
        }
        Element.enterText(TransactionsPage.inputTransactionStatus, "Transaction Status", TransactionStatus);
        Element.click(TransactionsPage.buttonSearch, "Search");
        Reusable.verifySerachResultsInTable(TransactionsPage.tableCellTransactionStatus, TransactionStatus,
                "Transaction Status", "Transaction");
    }

    @When("^SearchTransactionByBeneficiaryCustomer \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchTransactionByBeneficiaryCustomer(String AccountNumber, String BeneficiaryCustomer)
            throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");
        if (!Element.isDisplayed(TransactionsPage.tableHeaderBeneficiary)) {
            Element.click(TransactionsPage.buttonPlusMinusColumns, "+/- Columns");
            Element.javaScriptClick(TransactionsPage.checkboxBeneficiary, "Beneficiary");
        }
        Element.enterText(TransactionsPage.inputAccountId, "Account ID", AccountNumber);
        Element.enterText(TransactionsPage.inputBeneficiaryCustomer, "Beneficiary Customer", BeneficiaryCustomer);
        Element.click(TransactionsPage.buttonSearch, "Search");
        Reusable.verifySerachResultsInTable(TransactionsPage.tableCellBeneficiaryCustomerName, BeneficiaryCustomer,
                "Beneficiary Customer", "Transaction");
    }

    @When("^SearchTransactionByTransactionType \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchTransactionByTransactionType(String AccountNumber, String TransactionType,
            String TransactionStatus) throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.inputAccountId, "Account ID", AccountNumber);
        if (Element.isDisplayed(TransactionsPage.plusButtonOtherTransactionAttributes)) {
            Element.click(TransactionsPage.plusButtonOtherTransactionAttributes, "Other Transaction Attribute plus");
        }
        Element.click(TransactionsPage.buttonSearch, "Search");
        Element.click(TransactionsPage.inputTransactionType1, "Transaction Type");
        Element.click(By.xpath(".//*[contains(@id,'TransactionType')]//li[text()='" + TransactionType + "']"),
                TransactionStatus);
        Element.click(TransactionsPage.buttonSearch, "Search");
    }

    @When("^SearchTransactionByFirstPartBank \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchTransactionByFirstPartBank(String AccountNumber, String FirstPartyBank)
            throws InterruptedException {
        if (!Element.isDisplayed(TransactionsPage.tableHeaderOriginatingBank)) {
            Element.click(TransactionsPage.buttonPlusMinusColumns, "+/- Columns");
            Element.javaScriptClick(TransactionsPage.checkboxOriginatingBank, "Orginating Bank");
        }
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.inputAccountId, "Account ID", AccountNumber);
        if (Element.isDisplayed(TransactionsPage.plusButtonOtherTransactionAttributes)) {
            Element.click(TransactionsPage.plusButtonOtherTransactionAttributes, "Other Transaction Attribute plus");
        }
        Element.enterText(TransactionsPage.inputFirstPartyBank, "First_Party_Bank", FirstPartyBank);
        Element.click(TransactionsPage.buttonSearch, "Search");
        Reusable.verifySerachResultsInTable(TransactionsPage.tableCellFirstPartyBank, FirstPartyBank,
                "First_Party_Bank", "Transaction");
    }
    // Transaction search by posting date

    @When("^SearchTransactionByTransactionDate \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchTransactionByTransactionDate(String TransactionDate, String AccountNumber) throws ParseException {
        String[] transactionDate = TransactionDate.split("-");
        Element.click(TransactionsPage.buttonSelectView, "View");
        if (Element.isDisplayed(TransactionsPage.buttonTransactions)) {
            Element.click(TransactionsPage.buttonTransactions, "Transaction");
        } else {
            Element.click(TransactionsPage.buttonTransactions1, "transaction");
        }
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.inputAccountId, "Account ID", AccountNumber);
        Element.enterText(TransactionsPage.inputTransactionFromDate, "Transaction From Date ", transactionDate[0]);
        if (transactionDate.length == 2) {
            Element.enterText(TransactionsPage.inputTransactionToDate, "Transaction To Date", transactionDate[1]);
        }
        Element.javaScriptClick(TransactionsPage.buttonSearch, "Search");
        Element.scrolldown();
        Reusable.verifyDatesInSerachResultsTable(TransactionsPage.tableCellPostingDate, TransactionDate,
                "Transaction Date", "Transaction");
    }

    @When("^SearchTransactionByOriginationDateBetween \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchTransactionByOriginationDateBetween(String AccountNumber, String OriginationDate1)
            throws ParseException, InterruptedException {
        String[] OriginationDate = OriginationDate1.split("-");
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.inputAccountId, "Account ID", AccountNumber);
        Element.enterText(TransactionsPage.inputOriginationFromDate, "Origination From Date ", OriginationDate[0]);
        Element.enterText(TransactionsPage.inputOriginationToDate, "Origination To Date", OriginationDate[1]);
        Element.click(TransactionsPage.buttonSearch, "Search");
        if (!Element.isDisplayed(TransactionsPage.tableCellOriginationDate)) {
            Element.click(TransactionsPage.buttonPlusMinusColumns, "+/- Columns");
            Element.javaScriptClick(TransactionsPage.checkboxOriginationDate, "Origination Date");
        }
        Reusable.verifyDatesInSerachResultsTable(TransactionsPage.tableCellOriginationDate, OriginationDate1,
                "Origination Date", "Transaction");
    }

    @When("^SearchTransactionByBaseCurrencyValue \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchTransactionByBaseCurrencyValue(String AccountNumber, String BaseCurrencyValue)
            throws ParseException, InterruptedException {
        String[] amount = BaseCurrencyValue.split("-");
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.inputAccountId, "Account ID", AccountNumber);
        Element.enterText(TransactionsPage.inputValueFrom, "Base Amount From", amount[0]);
        Element.enterText(TransactionsPage.inputValueTo, "Base Amount To", amount[1]);
        Element.click(TransactionsPage.buttonSearch, "Search");
        if (!Element.isDisplayed(TransactionsPage.tableCellBaseAmount)) {
            Element.click(TransactionsPage.buttonPlusMinusColumns, "+/- Columns");
            Element.javaScriptClick(TransactionsPage.checkboxBaseAmount, "Base Amount");
        }
        Element.waitFor(3000);
        List<WebElement> rows;

        double actualNoOfCases;
        boolean isRangeSatisfied = false;
        rows = Element.getListOfAllElements(TransactionsPage.tableCellBaseAmount);
        for (int i = 0; i < rows.size(); i++) {
            actualNoOfCases = Double.parseDouble(rows.get(i).getText().replace(",", ""));

            double lowerLimit = Double.parseDouble(amount[0]);
            double upperLimit = Double.parseDouble(amount[1]);
            if ((actualNoOfCases >= lowerLimit) && (actualNoOfCases <= upperLimit)) {
                isRangeSatisfied = true;
            } else {
                isRangeSatisfied = false;
                break;
            }
        }

        if (isRangeSatisfied) {

            Allure.step("Base Amount ranges Validated.All amount dispalyed");
            // CRAFT_Report.LogInfo("Validate Base Amount", "Base Amount ranges
            // Validated.All amount dispalyed between
            // "+CRAFT_DB.getData("BaseCurrencyValue"), Status.PASS);
        } else {

            fail("Base Amount ranges Validated.All amount  are not dispalyed");
            // assert.fail("Base Amount ranges Validated.All amount are not dispalyed");
            // CRAFT_Report.LogInfo("Validate Base Amount", "Base Amount ranges
            // Validated.All amount are not dispalyed between
            // "+CRAFT_DB.getData("BaseCurrencyValue"), Status.FAIL);
        }
    }
    /*
     * public void SelectOneTransactionAndCreateCase() {
     * Element.click(CustomersPage.table_column_checkBox,
     * "Check box of Tranaction");
     * Element.click(TransactionsPage.imgbutton_Link_to_new_case,
     * "Create case icon");
     * CreateCasePageComponents.VerifyMandatoryFieldsAndCreateCase();
     *
     * }
     */

    @When("^SelectThreeTransaction$")
    public void SelectThreeTransaction() {
        List<WebElement> transactionCheckboxList = Element.getListOfAllElements(CustomersPage.tableColumnCheckBox);
        List<WebElement> transactionIdList = Element.getListOfAllElements(TransactionsPage.tableCellTransactionId);
        Constants.transactions = "";
        for (int i = 0; i < 3; i++) {
            String transactionId = transactionIdList.get(i).getText();
            Constants.transactions = Constants.transactions + transactionId + "|";
            Element.javaScriptClickWebElement(transactionCheckboxList.get(i), "Check Box of " + transactionId);
        }
    }

    @When("^SelectOneTranscation$")
    public void SelectOneTranscation() {
        Element.waitFor(5000);
        List<WebElement> transactionCheckboxList = Element.getListOfAllElements(CustomersPage.tableColumnCheckBox);
        List<WebElement> transactionIdList = Element.getListOfAllElements(TransactionsPage.tableCellTransactionId);
        Constants.transactions = "";
        for (int i = 0; i < 1; i++) {
            String transactionId = transactionIdList.get(i).getText();
            Constants.transactions = Constants.transactions + transactionId + "|";
            Element.javaScriptClickWebElement(transactionCheckboxList.get(i), "Check Box of " + transactionId);
        }
    }

    @When("^LinkTransactionToCurrentAlert \"([^\\\"]*)\"$")
    public void linkTransactionToCurrentAlert(String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(TransactionsPage.imgButtonLinkToCurrentAlert,
                    "Link selected Transaction(s) to the current Alert");
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
        } else {
            if (!Element.isDisplayed(TransactionsPage.imgButtonLinkToCurrentAlert)) {

                Allure.step("Current alert icon is not shown");
                // CRAFT_Report.LogInfo("Verify the Current alert icon", "Current alert icon is
                // not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Current alert icon is shown");
                // CRAFT_Report.LogInfo("Verify the Current alert icon", "Current alert icon is
                // shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @When("^LinkTransactionToCurrentAlert Other User$")
    public void linkTransactionToCurrentAlertOtherUser() throws InterruptedException {

        {
            if (!Element.isDisplayed(TransactionsPage.imgButtonLinkToCurrentAlert)) {

                Allure.step("Current alert icon is not shown");
                // CRAFT_Report.LogInfo("Verify the Current alert icon", "Current alert icon is
                // not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Current alert icon is shown");
                // CRAFT_Report.LogInfo("Verify the Current alert icon", "Current alert icon is
                // shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @When("^LinkTransactionToCurrentCase \"([^\\\"]*)\"$")
    public void linkTransactionToCurrentCase(String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(TransactionsPage.imgButtonLinkToCurrentCase, "Link to current case");
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
        } else {
            if (!Element.isDisplayed(TransactionsPage.imgButtonLinkToCurrentCase)) {

                Allure.step("Current case icon is not shown");
                // CRAFT_Report.LogInfo("Verify the Current case icon", "Current case icon is
                // not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Current case icon is shown");
                // CRAFT_Report.LogInfo("Verify the Current case icon", "Current case icon is
                // shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }

    }

    @When("^LinkTransactionToCurrentCase Other User$")
    public void linkTransactionToCurrentCaseOtherUser() throws InterruptedException {
        {
            if (!Element.isDisplayed(TransactionsPage.imgButtonLinkToCurrentCase)) {

                Allure.step("Current case icon is not shown");
                // CRAFT_Report.LogInfo("Verify the Current case icon", "Current case icon is
                // not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Current case icon is shown");
                // CRAFT_Report.LogInfo("Verify the Current case icon", "Current case icon is
                // shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }

    }

    @When("^LinkTransactionsoNewCase$")
    public void linkTransactionsoNewCase() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(TransactionsPage.buttonLinkToNewCase, "Create a new case on selected Transaction(s)");
        } else {
            if (!Element.isDisplayed(TransactionsPage.imgButtonLinkToNewCase)) {
                Allure.step("New Case icon is not shown");
                // CRAFT_Report.LogInfo("Verify the New Case icon", "New Case icon is not shown
                // for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("New Case icon is shown");
                // CRAFT_Report.LogInfo("Verify the New Case icon", "New Case icon is shown for
                // "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @When("^LinkTransactionsoNewCase Other User$")
    public void linkTransactionsoNewCaseOtherUser() throws InterruptedException {

        {
            if (!Element.isDisplayed(AllCasesPage.newCaseFromTRx)) {
                Allure.step("New Case icon is not shown");
                // CRAFT_Report.LogInfo("Verify the New Case icon", "New Case icon is not shown
                // for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("New Case icon is shown");
                // CRAFT_Report.LogInfo("Verify the New Case icon", "New Case icon is shown for
                // "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @When("^LinkTransactionsoExistingCase \"([^\\\"]*)\"$")
    public void linkTransactionsoExistingCase(String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(TransactionsPage.imgButtonLinkToExistingCase,
                    "Link selected Transaction(s) to an existing case");
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", "%C%");
            Element.click(AllCasesPage.searchButton, "Search");
            while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
                Element.waitFor(1000);
            }
            Element.click(AllCasesPage.tableColumnSelectCase, "Select Case");
            Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", successMessage);
        } else {
            if (!Element.isDisplayed(TransactionsPage.imgButtonLinkToExistingCase)) {

                Allure.step("Link Existing case icon is not shown");
                // CRAFT_Report.LogInfo("Verify the Link Existing case icon", "Link Existing
                // case icon is not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Link Existing case icon is shown");
                // CRAFT_Report.LogInfo("Verify the Link Existing case icon", "Link Existing
                // case icon is shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }

    }

    @When("^LinkTransactionsoExistingCase for Read OnlyUK User$")
    public void linkTransactionsoExistingCaseForReadOnlyUKUser() throws InterruptedException {

        {
            if (!Element.isDisplayed(TransactionsPage.imgButtonLinkToExistingCase)) {

                Allure.step("Link Existing case icon is not shown");
                // CRAFT_Report.LogInfo("Verify the Link Existing case icon", "Link Existing
                // case icon is not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Link Existing case icon is shown");
                // CRAFT_Report.LogInfo("Verify the Link Existing case icon", "Link Existing
                // case icon is shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }

    }

    @When("^ClickThroughTransaction$")
    public void clickThroughTransaction() {
        Constants.transactions = Element.getText(TransactionsPage.tableCellTransactionId);
        Element.click(TransactionsPage.tableCellTransactionId, "Transaction ID " + Constants.transactions);
    }

    @When("^CreateNewCaseOnTransactionAndVerify \"([^\\\"]*)\"$")
    public void createNewCaseOnTransactionAndVerify(String TransactionID) throws InterruptedException {

        Element.click(TransactionsPage.linkCases, "Select Cases tab");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            // Element.click(TransactionsPage.btn_QuickCreateCaseMenu, "Open Create Case
            // Menu");
            // Element.click(TransactionsPage.btn_CreateManualSARCase, "Create Manual SAR
            // Case on Transaction");

            WebElement we = driver.findElement((By) TransactionsPage.buttonQuickCreateCaseMenu1);
            WebElement we1 = driver.findElement((By) TransactionsPage.buttonCreateManualSarCase);

            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);

            Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
            Element.click(AllCasesPage.listDropdownTransactions, "Transactions form Entities list");

            List<WebElement> transactionIds = Element.getListOfAllElements(TransactionsPage.tableCellTransactionId);
            int i = 0;
            String passOrFail = "";
            while (i < transactionIds.size()) {
                if (transactionIds.get(i).getText().equals(TransactionID)) {
                    passOrFail = "Pass";
                    break;
                } else {
                    i++;
                }
            }
            if (passOrFail.equals("Pass")) {

                Allure.step("Transaction has been linked to the case");
                // CRAFT_Report.LogInfo("Verify Transaction Linked to Case","Transaction has
                // been linked to the case", Status.PASS);
            } else {

                fail("Transaction has not been linked to the case");
                // CRAFT_Report.LogInfo("Verify Transaction Linked to Case","Transaction has not
                // been linked to the case", Status.FAIL);
            }
        } else {
            if (!Element.isDisplayed(TransactionsPage.buttonQuickCreateCaseMenu)) {

                Allure.step("Create Case icon is not shown");
                // CRAFT_Report.LogInfo("Verify the Create Case icon", "Create Case icon is not
                // shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Create Case icon is shown");
                // CRAFT_Report.LogInfo("Verify the Create Case icon", "Create Case icon is
                // shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @When("^CreateNewCaseOnTransactionAndVerify Other User$")
    public void createNewCaseOnTransactionAndVerifyOtherUser() throws InterruptedException {
        WebElement we = driver.findElement((By) AccountsPage.mouseoverLinkingSingleCaseOrAlert);
        WebElement we1 = driver.findElement((By) AccountsPage.disableLinkToNewCase);

        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        Thread.sleep(5000);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        Thread.sleep(5000);

        {
            if (Element.isEnabled(AccountsPage.disableLinkToNewCase)) {
                Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");

            } else {
                fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
            }
        }

    }

    @When("^CreateNewCaseOnTransactionAndVerify Other User Transaction Summary$")
    public void createNewCaseOnTransactionAndVerifyOtherUserTransactionSummary() throws InterruptedException {
        WebElement we = driver.findElement((By) AccountsPage.mouseoverLinkingSingleCaseOrAlert);
        WebElement we1 = driver.findElement((By) AccountsPage.disableLinkToNewCase);

        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        Thread.sleep(5000);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        Thread.sleep(5000);
        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        Thread.sleep(5000);

        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", "CASE_DESCRIPTION");
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.click(CreateCasePage.buttonSave, "Click Save");
        Element.verifyText(CreateCasePage.labelSuccessMessage, "Verify Success Message",
                "CFG-20009 - Workflow action completed.");

    }

    @When("^CreateNewAlertOnTransactionAndVerify \"([^\\\"]*)\"$")
    public void createNewAlertOnTransactionAndVerify(String TransactionID) throws InterruptedException {
        Element.click(TransactionsPage.linkAlerts, "Select Alerts tab");
        Element.click(TransactionsPage.imgButtonCreateAnAlertOnThisTransaction, "Create Alert On This Transaction");
        CreateAlertPageComponents.createAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                "AML - Suspicious Activity", "United Kingdom", "111111", "", "Cash", "", "", "",
                "Large cash withdrawal amount(s)", "", "No","");
        Element.click(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.listDropdownTransactions, "Transactions form Entities list");

        List<WebElement> transactionIds = Element.getListOfAllElements(TransactionsPage.tableCellTransactionId);
        int i = 0;
        String passOrFail = "";
        while (i < transactionIds.size()) {
            if (transactionIds.get(i).getText().equals(TransactionID)) {
                passOrFail = "Pass";
                break;
            } else {
                i++;
            }
        }
        if (passOrFail.equals("Pass")) {
            Allure.step("Transaction has been linked to the case");
        } else {
            fail("Transaction has not been linked to the case");
        }
    }

    @When("^LinkTransactionToNewAlertMassAction$")
    public void linkTransactionToNewAlertMassAction() throws InterruptedException {

        Element.click(TransactionsPage.imgButtonLinkToNewAlert, "Create New Alert on Selected Transactions");

        CreateAlertPageComponents.createAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                "AML - Suspicious Activity", "United Kingdom", "223046", "", "Cash", "", "", "",
                "Large cash withdrawal amount(s)", "", "No", "");

    }

    @When("^verify TransactionType dropdown values$")
    public void verifyTransactionTypeDropdownValues() throws Throwable {
        Element.click(CustomersPage.tabCbTransactions, "CBTransaction");
        Element.javaScriptClick((WebElement) By.xpath("//span[@title='Maximise']"), "Maximize");
        if (Element.isDisplayed(By.xpath("//a[@title='Expand']"))) {
            Element.click(By.xpath("//a[@title='Expand']"), "Supplimentry");
        }

        Select select = new Select(driver.findElement(By.xpath("//select[@name='TXN_TYPE']")));
        List<WebElement> automationToolsList = select.getOptions();
        HashMap<Integer, String> hMap = new HashMap<Integer, String>();
        for (int i = 0; i < automationToolsList.size(); i++) {
            // hashmap doesnt contains value then the if condition is true
            if (!(hMap.containsValue(automationToolsList.get(i).getText()))) {
                hMap.put(i, automationToolsList.get(i).getText());
            }
        }
    }

    @When("^verify OroginalCurrency dropdown values$")
    public void verifyOroginalCurrencyDropdownValues() throws Throwable {
        Select select = new Select(driver.findElement(By.xpath("//select[@name='CURRENCY_ORIG']")));
        List<WebElement> automationToolsList = select.getOptions();
        HashMap<Integer, String> hMap = new HashMap<Integer, String>();
        for (int i = 0; i < automationToolsList.size(); i++) {
            if (!(hMap.containsValue(automationToolsList.get(i).getText()))) {
                hMap.put(i, automationToolsList.get(i).getText());
            }
        }
        Assert.assertEquals(automationToolsList.size(), hMap.size());
    }

    @When("^verify TransactionChannel dropdown values$")
    public void verifyTransactionChannelDropdownValues() throws Throwable {
        Select select = new Select(driver.findElement(By.xpath("//select[@name='TXN_CHANNEL_CODE']")));
        List<WebElement> automationToolsList = select.getOptions();
        HashMap<Integer, String> hMap = new HashMap<Integer, String>();
        for (int i = 0; i < automationToolsList.size(); i++) {
            if (!(hMap.containsValue(automationToolsList.get(i).getText()))) {
                hMap.put(i, automationToolsList.get(i).getText());
            }
        }
        Assert.assertEquals(automationToolsList.size(), hMap.size());
    }

    @Then("^verify (\\d+)Month Dashboard and Unknown value not present in cr/dr chart$")
    public void verifyMonthDashboardAndUnknownValueNotPresentInCrDrChart(int arg1) throws Throwable {
        Element.click(CounterpartiesPage.tableCellName, "CounterName");
        Element.click(CustomersPage.tabCbTransactions, "CBTransaction");
        Element.click(CounterpartiesPage.tabTwelveMonthDashboard, "Dashboard");
        if (Element.isDisplayed(By.xpath("//*[contains(text(),'CREDIT(')]"))
                || Element.isDisplayed(By.xpath("//*[contains(text(),'DEBIT(')]"))) {
            assertTrue(true);
            if (!Element.isDisplayed(By.xpath("//*[text()='unknown(']"))) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else {
            assertTrue(false);
        }

    }

    @When("^verify CBTransaction option is present in Entities$")
    public void verifyCBTransactionOptionIsPresentInEntities() throws Throwable {
        Element.scrolldown();
        Element.scrolldown();
        if (Element.isDisplayed(AllCasesPage.tableColumnCaseId)) {
            Element.click(AllCasesPage.tableColumnCaseId, "caseId");
        } else {
            Element.click(AllAlertsPage.tableCellAlertId, "AlertId");
        }
        Element.mouseOver((WebElement) By.xpath("//a[contains(@title,'Transactions') and  contains(@class,'menuClickPoint')]"),
                "Entities");
        if (Element.isDisplayed(By.xpath(
                "//a//span[contains(@id,'Entities_CBTransactions')]|//a//span[contains(@id,'Entities_CB_Transactions')]"))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @When("^verify CBTransaction is present$")
    public void verifyCBTransactionIsPresent() throws Throwable {
        Element.click(By.xpath(
                "//a//span[contains(@id,'Entities_CBTransactions')]|//a//span[contains(@id,'Entities_CB_Transactions')]"),
                "CB Transaction");
        if (Element.isDisplayed(CustomersPage.tabCbTransactions)) {
            assertTrue(true);
        } else {
            assertTrue("CB Transaction Tab is not displayed", false);
        }
    }

    @Then("^verify Search for CBTransaction Expanded by default$")
    public void verifySearchForCBTransactionExpandedByDefault() throws Throwable {
        Element.click(CustomersPage.tabCbTransactions, "CBTransaction");
        Assert.assertFalse("Not Expanded by default", Element.isDisplayed(By.xpath("//*[@title='Maximise']")));

    }

    @Then("^verify (\\d+) ListView CBTransaction are displayed$")
    public void verifyListViewCBTransactionAreDisplayed(int arg1) throws Throwable {
        Element.click(TransactionsPage.tabListView, "List View");
        Element.enterText(TransactionsPage.inputTransactionId, "TransactionID", "t%");
        Element.click(TransactionsPage.buttonSearch, "Search");
        Element.click(TransactionsPage.tabListView, "List View");
        assertTrue("Transaction ID is not displayed", Element.isDisplayed(TransactionsPage.tableCellTransactionId));

    }

    @Then("^verify Transation screen is displayed$")
    public void verifyTransationScreenisDisplayed() throws Throwable {
        Element.scrolldown();
        String TransactionID = Element.getText(TransactionsPage.tableCellTransactionId);
        Element.javaScriptClick(TransactionsPage.tableCellTransactionId, "TransactionID");
        Assert.assertEquals(TransactionID,
                Element.getText(By.xpath("//input[contains(@name,'TXN_NUM')]/..//span")));
        Element.click(HomePage.buttonBack, "BACK");

    }

    @Then("^verify previously entered values are displayed in Search CBTransaction$")
    public void verifyPreviouslyEnteredValuesAreDisplayedInSearchCBTransaction() throws Throwable {
        String TransactionId = Element.getTextByValue(TransactionsPage.inputTransactionId);
        assertNotNull("Transaction ID Not Null", TransactionId);

    }

    @When("^navigate \"([^\"]*)\" tab in CBTransaction$")
    public void navigateTabInCBTransaction(String Subjects) throws Throwable {
        Element.click(By.xpath("//a[text()='" + Subjects + "']"), "Tab");
        Element.click(CustomersPage.tabCbTransactions, "CBTransaction");

    }

    @When("^LinkTransactionsToCaseUsingName \"([^\"]*)\",\"([^\"]*)\"$")
    public void linktransactionstocaseusingname(String name, String successMessage) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllCasesPage.listDropdownTransactions, "Transactions form Entities list");
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.click(AllCasesPage.imgButtonLinkTransactionToCase, "Link Transaction to the case");
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.inputOriginationToDate, "Origination_To_Date","21/07/2023" );
        Element.enterText(TransactionsPage.inputTransactionToDate, "Transaction_To_Date","21/07/2023" );
        Element.enterText((WebElement)By.xpath("//input[@name='ORIG_NAME']"), "Name", name);
        Element.click(TransactionsPage.buttonSearch, "Search");
    }

    @When("^Select (\\d+) Transaction In Listview and Link to Current\"([^\"]*)\"$")
    public void selectTransactionInListviewAndLinkToCurrent(int num, String AlertorCase) throws Throwable {

        for (int i = 1; i <= num; i++) {
            int j = i - 20;
            int k = j - 20;
            if (i >= 1 && i <= 20) {
                Element.click(By.xpath("//a[text()='1']"), "page1");
                Element.javaScriptClick(driver.findElement(
                        By.xpath("(//td/input[@type='checkbox'])[" + i + "]")), "Select Transaction");
            } else if (i >= 21 && i <= 40) {
                Element.click(By.xpath("//a[text()='2']"), "page2");
                Element.javaScriptClick(driver.findElement(
                        By.xpath("(//td/input[@type='checkbox'])[" + j + "]")), "Select Transaction");
            } else if (i >= 41) {
                Element.click(By.xpath("//a[text()='3']"), "page3");
                Element.javaScriptClick(driver.findElement(
                        By.xpath("(//td/input[@type='checkbox'])[" + k + "]")), "Select Transaction");
            }
        }
        if (AlertorCase.equalsIgnoreCase("case")) {
            Element.click(TransactionsPage.imgButtonLinkToCurrentCase, "Link to current case");
        } else {
            Element.click(TransactionsPage.imgButtonLinkToCurrentAlert, "Link to current Alert");
        }
    }

    @When("^Validate (\\d+) MainPartyTransaction$")
    public void validateMainPartyTransaction(int num) throws Throwable {
        for (int i = 1; i < num + 1; i++) {
            Element.click(By.xpath("(//div[@id='LBG_DISC_API_AutoMainPartyTrans']//a)[" + i + "]"), "Edit3B");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Amount", "10000");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Currency", "Euro");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Type", "Unknown");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "DebitCredit", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Other", 1);
            Element.click(AllDisclosuresPage.buttoValidateAndSave, "save");
        }
    }

    @When("^LinkTransactionsToCaseUsingId \"([^\"]*)\",\"([^\"]*)\"$")
    public void linktransactionstocaseusingid(String ID, String TransactionOrCBTransaction) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllCasesPage.listDropdownTransactions, "Transactions form Entities list");
        Element.click(AllCasesPage.imgButtonLinkTransactionToCase, "Link Transaction to the case");
        Element.click(TransactionsPage.buttonClear, "Clear");
        if (TransactionOrCBTransaction.equalsIgnoreCase("Transaction")) {
            Element.click(TransactionsPage.buttonSelectView, "View");
            if (Element.isDisplayed(TransactionsPage.buttonTransactions)) {
                Element.click(TransactionsPage.buttonTransactions, "Transaction");
            } else {
                Element.click(TransactionsPage.buttonTransactions1, "transaction");
            }
        } else {
            Element.click(TransactionsPage.buttonSelectView, "View");
            if (Element.isDisplayed(TransactionsPage.buttonCbTransactions)) {
                Element.click(TransactionsPage.buttonCbTransactions, "CBTransaction");
            } else {
                Element.click(TransactionsPage.buttonCbTransactions1, "CBtransaction");
            }
        }
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(driver.findElement(By.xpath("//input[contains(@name,'TXN_NUM')]")), "ID", ID);
        Element.click(TransactionsPage.buttonSearch, "Search");
        if (Constants.type.equals("")) {
            String TransactionType = Element.getText(TransactionsPage.tableCellTransactionType);
            Constants.type = TransactionType;
        }
    }

    @Then("^Search for transactions with originating date, region and sub instrument$")
    public void searchTransactionWithDateRegionSubinstrument() {
        Element.waitFor(2000);
        Element.click(TransactionsPage.buttonClear, "Clear Button");
        if (Element.isDisplayed(TransactionsPage.viewCbTransactionsDropdown)) {
            Element.click(TransactionsPage.viewCbTransactionsDropdown, "TransactionID Dropdown");
            Element.waitFor(1000);
            Element.click(TransactionsPage.selectTxn, "TransactionID");
        }
        if (Element.isDisplayed(TransactionsPage.transactionsDropdown)) {
            Element.click(TransactionsPage.transactionsDropdown, "TransactionID Dropdown");
            Element.waitFor(1000);
            Element.click(TransactionsPage.selectTxn, "TransactionID");
        }
        Element.click(TransactionsPage.inputOriginationToDate, "Origination_To_Date");
        Element.click(TransactionsPage.todayButtonCalendar, "Today Button");
        if (Element.isDisplayed(TransactionsPage.plusButtonOtherTransactionAttributes1)) {
            Element.click(TransactionsPage.plusButtonOtherTransactionAttributes1, "Other Transaction Attributes attributes plus button");
        }
        Element.waitFor(1000);
        Element.scrolldown();
        Element.click(TransactionsPage.regionSelect, "Region");
        Element.click(TransactionsPage.domesticSelect, "Domestic");
        Element.click(TransactionsPage.lbgSubInstrument, "SUB Instrument");
        Element.click(TransactionsPage.lbgSubInstrumentCash, "CASH");
        Element.javaScriptClick(TransactionsPage.buttonSearch, "Search");
        Element.scrolldown();
        if (Element.isDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the counterparty search");
        }
    }

    @Then("^Search for CB transactions with originating date and currency$")
    public void searchCBTransactionWithDateCurrency() {
        Element.waitFor(2000);
        Element.click(TransactionsPage.buttonClear, "Clear Button");
        if (Element.isDisplayed(TransactionsPage.transactionsDropdown)) {
            Element.click(TransactionsPage.transactionsDropdown, "TransactionID Dropdown");
            Element.waitFor(1000);
            Element.javaScriptClick(TransactionsPage.selectCbTxn, "CB TransactionID");
        }
        if (Element.isDisplayed(TransactionsPage.viewCbTransactionsDropdown)) {
            Element.click(TransactionsPage.viewCbTransactionsDropdown, "TransactionID Dropdown");
            Element.waitFor(1000);
            Element.javaScriptClick(TransactionsPage.selectCbTxn, "CB TransactionID");
        }
        Element.click(TransactionsPage.originationDateTo, "Origination_To_Date");
        Element.click(TransactionsPage.todayButtonCalendar, "Today Button");
        if (Element.isDisplayed(TransactionsPage.plusButtonSupplementaryAttributes)) {
            Element.click(TransactionsPage.plusButtonSupplementaryAttributes, "Other Transaction Attributes attributes plus button");
        }
        Element.waitFor(1000);
        Element.scrolldown();
        Element.select(TransactionsPage.selectCurrency, "Currency","Euro");
        Element.javaScriptClick(TransactionsPage.buttonSearch, "Search");
        Element.scrolldown();
        if (Element.isDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the counterparty search");
        }
    }

    @Then("^CreateNewAlertTransaction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewAlertTransaction(String alertDescription, String alertTypeOrSubType, String alertOrgUnit,
            String reportingSortCode, String e2e, String category, String alertReason, String reportedBy,
            String alertType, String subCategory, String dueDate, String bureau, String consent)
            throws InterruptedException {
        Element.javaScriptClick(CustomersPage.alertTabCp, "Alert Tab");
        Element.javaScriptClick(CustomersPage.createAlertOnTxn, "New Alert");
        CreateAlertPageComponents.createAlertAndVerify(alertDescription, alertTypeOrSubType, alertOrgUnit,
                reportingSortCode, e2e, category, alertReason, reportedBy, alertType, subCategory, dueDate, bureau,
                consent);
    }

    @Then("^CreateNewAlertFromTransactionThroughMainAction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewAlertTransactionThroughMainAction(String alertDescription, String alertTypeOrSubType, String alertOrgUnit,
            String reportingSortCode, String e2e, String category, String alertReason, String reportedBy,
            String alertType, String subCategory, String dueDate, String bureau, String consent)
            throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewAlertFromMainAction, "Create NewAlert FromMain");
        CreateAlertPageComponents.createAlertAndVerify(alertDescription, alertTypeOrSubType, alertOrgUnit,
                reportingSortCode, e2e, category, alertReason, reportedBy, alertType, subCategory, dueDate, bureau,
                consent);
    }

    @When("^Navigate to unlocked transaction details page from search results$")
    public void Navigate_to_unlocked_customer_details_page_from_customer_search_results() throws Throwable {
        Element.waitFor(5000);
        Element.waitForProcessingPopup();
        boolean unlocked = false;
        int i = 1;
        selectTrx(i);
        Element.waitFor(1000);
        unlocked = Element.isDisplayed(CustomersPage.lockedCustomerMessage);
        while (unlocked == true) {
            Element.click(AllAlertsPage.buttonBackLink, "Back");
            Element.waitFor(2000);
            selectTrx(i);
            unlocked = Element.isDisplayed(CustomersPage.lockedCustomerMessage);
            i++;
        }
    }

    public void selectTrx(Integer i) {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        String moveToTrx = TransactionsPage.moveToTransactionName.replaceAll("Z", Integer.toString(i));
        WebElement tableresults = driver.findElement(By.xpath(moveToTrx));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        String selectTrx = TransactionsPage.selectTransactionName.replaceAll("Z", Integer.toString(i));
        By selectTrxName = By.xpath(selectTrx);
        Element.click(selectTrxName,"Trx");
    }

    @When("^SelectTransactionCheckbox$")
    public void SelectTransactionCheckbox() {
        Element.waitFor(3000);
        Element.waitForProcessingPopup();
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.selectCheckBox,"Select Customer");
    }

    @Then("^CreateNewAlertFromSelectedTransaction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewAlertFromSelectedTransaction(String alertDescription, String alertTypeOrSubType, String alertOrgUnit,
            String reportingSortCode, String e2e, String category, String alertReason, String reportedBy,
            String alertType, String subCategory, String dueDate, String bureau, String consent)
            throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(TransactionsPage.createNewAlertFromSelectedTxn, "Create NewAlert From Trx");
        CreateAlertPageComponents.createAlertAndVerify(alertDescription, alertTypeOrSubType, alertOrgUnit,
                reportingSortCode, e2e, category, alertReason, reportedBy, alertType, subCategory, dueDate, bureau,
                consent);
    }

    @When("^CreateNewCaseFromTransaction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewCaseFromTransaction(String caseName, String caseDescription,
            String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.caseTab, "createNewCase");
        Element.javaScriptClick(CustomersPage.createCaseTxn, "createNewCase");
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }

    @When("^CreateNewCaseFromTransactionThroughMainAction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewCaseFromTransactionThroughMainAction(String caseName, String caseDescription,
            String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewCaseFromMain, "Create New Case FromMain");
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }

    @When("^CreateNewCaseFromSelectedTransaction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewCaseFromSelectedTransaction(String caseName, String caseDescription,
            String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.javaScriptClick(TransactionsPage.createNewCaseFromSelectedTxn, "Create New Case From Trx");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }
}