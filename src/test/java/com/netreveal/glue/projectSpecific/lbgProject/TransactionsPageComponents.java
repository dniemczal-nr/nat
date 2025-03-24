package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;

import java.text.ParseException;
import java.util.HashMap;
import java.util.List;

//import com.netreveal.pageobjects.*;
import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.Select;
//
//import com.cucumber.listener.Reporter;
//import com.netreveal.resuable.Constants;
//import com.netreveal.resuable.Element;
//import com.netreveal.resuable.Reusable;

//import SeleniumHelper.SeleniumHelper;
//import SupportLibraries.CRAFT_DB;
//import SupportLibraries.CRAFT_Report;
//import SupportLibraries.CRAFT_Report.Status;
//import commonFunctions.Common;
//import cucumber.api.java.en.Then;
//import cucumber.api.java.en.When;
import junit.framework.Assert;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class TransactionsPageComponents extends Common {

    @When("^VerifyTransactionsIdentifiersFields$")
    public void VerifyTransactionsIdentifiersFields() {
        Element.IsPresent(TransactionsPage.inputTransactionId, "Transaction ID");
        Element.IsPresent(TransactionsPage.input_Transaction_From_Date, "Transaction From Date");
        Element.IsPresent(TransactionsPage.input_Transaction_To_Date, "Transaction Fo Date");
        Element.IsPresent(TransactionsPage.input_Value_From, "Value From");
        Element.IsPresent(TransactionsPage.input_Value_To, "Value To");
        Element.IsPresent(TransactionsPage.input_Orginating_Customer, "Originating Customer");
        Element.IsPresent(TransactionsPage.input_Account_Id, "Account ID");
        Element.IsPresent(TransactionsPage.input_Orignation_From_Date, "Origination From Date ");
        Element.IsPresent(TransactionsPage.input_Origination_To_Date, "Origination To Date ");
        Element.IsPresent(TransactionsPage.input_Beneficiary_Customer, "Beneficiary Customer");
    }

    @When("^SearchTransactionByTransactionID \"([^\\\"]*)\"$")
    public void SearchTransactionByTransactionID(String TransactionID) {
        Element.click(TransactionsPage.Button_Select_view, "View");
        if (Element.IsDisplayed(TransactionsPage.Button_Transaction)) {
            Element.click(TransactionsPage.Button_Transaction, "Transaction");
        } else {
            Element.click(TransactionsPage.Button_Transaction1, "transaction");
        }
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.inputTransactionId, "Transaction ID", TransactionID);
        Element.click(TransactionsPage.buttonSearch, "Search");
        try {
            String OriginatorName = Element.getText(TransactionsPage.table_header_originator);
            Constants.name = OriginatorName;
            String OriginatorId = Element.getText(By.xpath("//td[@class=' ORIG_SRC_REF_ID']"));
            Constants.originatorId = OriginatorId;
            String BeneficiaryId = Element.getText(By.xpath("//td[@class=' BENE_SRC_REF_ID']"));
            Constants.BeneficiaryId = BeneficiaryId;
            Reusable.VerifySerachResultsInTable(TransactionsPage.tableCellTransactionId, TransactionID, "Transaction ID",
                    "Transaction");

        } catch (Exception e) {
            // TODO: handle exception
        }
    }@When("^SearchCBTransactionByTransactionID \"([^\\\"]*)\"$")
    public void SearchCBTransactionByTransactionID(String TransactionID) {
            Element.click(TransactionsPage.Button_Select_view, "View");
            if (Element.IsDisplayed(TransactionsPage.Button_CBTransaction)) {
                Element.click(TransactionsPage.Button_CBTransaction, "CBTransaction");
            } else {
                Element.click(TransactionsPage.Button_CBTransaction1, "CBtransaction");
        }
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.inputTransactionId, "Transaction ID", TransactionID);
        Element.click(TransactionsPage.buttonSearch, "Search");
        try {
            String OriginatorName = Element.getText(TransactionsPage.table_header_originator);
            Constants.name = OriginatorName;
            String OriginatorId = Element.getText(By.xpath("//td[@class=' ORIG_SRC_REF_ID']"));
            Constants.originatorId = OriginatorId;
            String BeneficiaryId = Element.getText(By.xpath("//td[@class=' BENE_SRC_REF_ID']"));
            Constants.BeneficiaryId = BeneficiaryId;
            Reusable.VerifySerachResultsInTable(TransactionsPage.tableCellTransactionId, TransactionID, "Transaction ID",
                    "Transaction");

        } catch (Exception e) {
            // TODO: handle exception
        }
    }

    @When("^SearchTransactionByAccountID \"([^\\\"]*)\"$")
    public void SearchTransactionByAccountID(String AccountNumber) {
        Element.waitFor(2000);
           if (Element.IsDisplayed(TransactionsPage.viewCbTransactionDropdown)) {
                Element.click(TransactionsPage.viewCbTransactionDropdown, "TransactionID Dropdown");
                Element.waitFor(1000);
                Element.click(TransactionsPage.SelectTransaction, "Select Transaction");
           }
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.input_Account_Id, "Account ID", AccountNumber);
        Element.click(TransactionsPage.buttonSearch, "Search");
        Reusable.VerifySerachResultsInTable(TransactionsPage.table_cell_Account_Id, AccountNumber, "Account ID",
                "Transaction");
    }

    @When("^SearchTransactionByOriginatingCustomer \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchTransactionByOriginatingCustomer(String AccountNumber, String OriginatingCustomer)
            throws InterruptedException {

        Element.click(TransactionsPage.buttonClear, "Clear");
        if (!Element.IsDisplayed(TransactionsPage.table_header_originator)) { // uncommented by BAE
            Element.click(TransactionsPage.button_plus_minus_columns, "+/- Columns");
            // Element.check(TransactionsPage.checkbox_Originator, "Originator");
            // //commented by BAE
            Element.javaScriptClick(TransactionsPage.checkbox_Originator, "Originator"); // added by BAE
        }
        // 11049310044169
        Element.enterText(TransactionsPage.input_Account_Id, "Account ID", AccountNumber);
        Element.enterText(TransactionsPage.input_Orginating_Customer, "Originating Customer", OriginatingCustomer);
        Element.click(TransactionsPage.buttonSearch, "Search");

        Reusable.VerifySerachResultsInTable(TransactionsPage.table_cell_First_Party_Name, OriginatingCustomer,
                "Originating Customer", "Transaction");
    }

    @When("^SearchTransactionByTellerID \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchTransactionByTellerID(String AccountNumber, String TellerID) throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");
        // Element.enterText(TransactionsPage.input_Transaction_Id, "Transaction ID",
        // CRAFT_DB.getData("TransactionID"));
        Element.enterText(TransactionsPage.input_Account_Id, "Account ID", AccountNumber);
        if (Element.IsDisplayed(TransactionsPage.plusbutton_Other_Transaction_Attribute)) {
            Element.click(TransactionsPage.plusbutton_Other_Transaction_Attribute, "Other Transaction Attribute plus");
        }
        Element.enterText(TransactionsPage.input_Teller_ID, "Teller ID", TellerID);
        Element.click(TransactionsPage.buttonSearch, "Search");
        if (!Element.IsDisplayed(TransactionsPage.table_cell_TELLER_ID)) {
            Element.click(TransactionsPage.button_plus_minus_columns, "+/- Columns");
            // Element.check(TransactionsPage.checkbox_Teller_Id, "Teller ID"); //commented
            // by BAE
            Element.javaScriptClick(TransactionsPage.checkbox_Teller_Id, "Teller ID"); // added by BAE
        }
        Reusable.VerifySerachResultsInTable(TransactionsPage.table_cell_TELLER_ID, TellerID, "Teller ID",
                "Transaction");
    }

    @When("^SearchTransactionByBranchID \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchTransactionByBranchID(String AccountNumber, String BranchID) throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");
        if (!Element.IsDisplayed(TransactionsPage.table_header_BRANCH_sortcode)) {
            Element.click(TransactionsPage.button_plus_minus_columns, "+/- Columns");
            // Element.check(TransactionsPage.checkbox_Branch_Id, "Branch ID"); //commented
            // by BAE
            Element.javaScriptClick(TransactionsPage.checkbox_Branch_Id, "Branch ID"); // added by BAE
        }
        // Element.click(TransactionsPage.button_Search, "Search");
        Element.enterText(TransactionsPage.input_Account_Id, "Account ID", AccountNumber);
        if (Element.IsDisplayed(TransactionsPage.plusbutton_Other_Transaction_Attribute)) {
            Element.click(TransactionsPage.plusbutton_Other_Transaction_Attribute, "Other Transaction Attribute plus");
        }
        Element.enterText(TransactionsPage.input_Branch_Id, "Branch ID", BranchID);
        Element.click(TransactionsPage.buttonSearch, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }

        Reusable.VerifySerachResultsInTable(TransactionsPage.table_cell_BRANCH_ID, BranchID, "Branch ID",
                "Transaction");
    }

    @When("^SearchTransactionByTransactionChannel \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchTransactionByTransactionChannel(String AccountNumber, String TransactionChannel)
            throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");

        /*
         * if
         * (Element.IsDisplayed(TransactionsPage.plusbutton_Other_Transaction_Attribute)
         * ) { Element.click(TransactionsPage.plusbutton_Other_Transaction_Attribute,
         * "Other Transaction Attribute plus"); }
         */

        // Element.click(HomePage.button_Refresh1, "Refresh"); //commented by BAE

        Element.enterText(TransactionsPage.input_Account_Id, "Account ID", AccountNumber);
        if (Element.IsDisplayed(TransactionsPage.plusbutton_Other_Transaction_Attribute)) {
            Element.click(TransactionsPage.plusbutton_Other_Transaction_Attribute, "Other Transaction Attribute plus");
        }
        Element.click(TransactionsPage.buttonSearch, "Search");
        // Element.enterText(TransactionsPage.input_Transaction_Chenna11, "Transaction
        // Channel", TransactionChannel);
        Element.click(TransactionsPage.input_Transaction_Chennal, "Transaction Channel");
        Element.click(By.xpath(".//*[contains(@id,'TransactionChannel')]//li[text()='" + TransactionChannel + "']"),
                TransactionChannel);

        Element.click(TransactionsPage.buttonSearch, "Search");
        if (!Element.IsDisplayed(TransactionsPage.table_cell_Transaction_Chennal)) { // added by BAE
            Element.click(TransactionsPage.button_plus_minus_columns, "+/- Columns");
            Element.javaScriptClick(TransactionsPage.checkbox_Transaction_Channel, "Transaction Channel");
        }

        Reusable.VerifySerachResultsInTable(TransactionsPage.table_cell_Transaction_Chennal, TransactionChannel,
                "Transaction Channel", "Transaction");
    }

    @When("^SearchTransactionByCounterPartyBank \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchTransactionByCounterPartyBank(String AccountNumber, String CounterPartyBank)
            throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.input_Account_Id, "Account ID", AccountNumber);
        if (Element.IsDisplayed(TransactionsPage.plusbutton_Other_Transaction_Attribute)) {
            Element.click(TransactionsPage.plusbutton_Other_Transaction_Attribute, "Other Transaction Attribute plus");
        }

        Element.enterText(TransactionsPage.input_Counter_Party_Bank, "Counter Party Bank", CounterPartyBank);
        Element.click(TransactionsPage.buttonSearch, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Reusable.VerifySerachResultsInTable(TransactionsPage.table_cell_Counter_Party_Bank, CounterPartyBank,
                "Counter Party Bank", "Transaction");
    }

    @When("^SearchTransactionByDebitCredit \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchTransactionByDebitCredit(String AccountNumber, String Debit_Credit) throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");
        if (!Element.IsDisplayed(TransactionsPage.table_header_DEBIT_CREDIT)) {
            Element.click(TransactionsPage.button_plus_minus_columns, "+/- Columns");
            // Element.check(TransactionsPage.checkbox_CreditDebit, "Credit/Debit");
            // //commented by BAE
            Element.javaScriptClick(TransactionsPage.checkbox_CreditDebit, "Credit/Debit"); // added by BAE
        }
        Element.enterText(TransactionsPage.input_Account_Id, "Account ID", AccountNumber);
        if (Element.IsDisplayed(TransactionsPage.plusbutton_Other_Transaction_Attribute)) {
            Element.click(TransactionsPage.plusbutton_Other_Transaction_Attribute, "Other Transaction Attribute plus");
        }
        Element.select(TransactionsPage.dropdown_Debit_Credit, "Debit/Credit", Debit_Credit);
        Element.click(TransactionsPage.buttonSearch, "Search");
        Reusable.VerifySerachResultsInTable(TransactionsPage.table_cell_Credit_Debit, Debit_Credit, "Debit/Credit",
                "Transaction");
    }

    @When("^SearchTransactionByOrginalCurrency \"([^\\\"]*)\"$")
    public void SearchTransactionByOrginalCurrency(String AccountNumber) throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.input_Account_Id, "Account ID", AccountNumber);
        if (Element.IsDisplayed(TransactionsPage.plusbutton_Other_Transaction_Attribute)) {
            Element.click(TransactionsPage.plusbutton_Other_Transaction_Attribute, "Other Transaction Attribute plus");
        }
        Element.click(TransactionsPage.buttonSearch, "Search");
        Element.click(TransactionsPage.input_Original_Currency, "Original Currency");
        Element.click(TransactionsPage.dropdown_Orgnial_Currency_GBP, "PoundSterling");
        Element.click(TransactionsPage.buttonSearch, "Search");
        if (!Element.IsDisplayed(TransactionsPage.table_cell_CURRENCY_ORIG)) {
            Element.click(TransactionsPage.button_plus_minus_columns, "+/- Columns");
            // Element.check(TransactionsPage.checkbox_Original_Currency, "Original
            // Currency"); //commented by BAE
            Element.javaScriptClick(TransactionsPage.checkbox_Original_Currency, "Original Currency"); // added by BAE
        }
        Reusable.VerifySerachResultsInTable(TransactionsPage.table_cell_CURRENCY_ORIG, "GBP", "Original Currency",
                "Transaction");
    }

//Below function flow is modified by BAE
    @When("^SearchTransactionByTransactionStatus \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchTransactionByTransactionStatus(String AccountNumber, String TransactionStatus)
            throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");
        /*
         * if
         * (Element.IsDisplayed(TransactionsPage.plusbutton_Other_Transaction_Attribute)
         * ) { Element.click(TransactionsPage.plusbutton_Other_Transaction_Attribute,
         * "Other Transaction Attribute plus"); }
         * Element.click(HomePage.button_Refresh1, "Refresh");
         * Element.enterText(TransactionsPage.input_Account_Id, "Account ID",
         * AccountNumber); Element.enterText(TransactionsPage.input_Transaction_Status,
         * "Transaction Status", TransactionStatus);
         * Element.click(TransactionsPage.button_Search, "Search"); /*
         * while(Element.IsDisplayed(AllAlertsPage.popup_processing)) {
         * Element.waitFor(1000); }
         */
        // if (!Element.IsDisplayed(TransactionsPage.table_cell_Transaction_STATUS)) {
        // Element.click(TransactionsPage.button_plus_minus_columns, "+/- Columns");
        // Element.check(TransactionsPage.checkbox_Transaction_Status, "Transaction
        // Status");
        // }*/

        if (!Element.IsDisplayed(TransactionsPage.table_cell_Transaction_STATUS)) {
            Element.click(TransactionsPage.button_plus_minus_columns, "+/- Columns");
            Element.javaScriptClick(TransactionsPage.checkbox_Transaction_Status, "Transaction Status");
        }
        Element.enterText(TransactionsPage.input_Account_Id, "Account ID", AccountNumber);
        if (Element.IsDisplayed(TransactionsPage.plusbutton_Other_Transaction_Attribute)) {
            Element.click(TransactionsPage.plusbutton_Other_Transaction_Attribute, "Other Transaction Attribute plus");
        }
        Element.enterText(TransactionsPage.input_Transaction_Status, "Transaction Status", TransactionStatus);
        Element.click(TransactionsPage.buttonSearch, "Search");
        Reusable.VerifySerachResultsInTable(TransactionsPage.table_cell_Transaction_STATUS, TransactionStatus,
                "Transaction Status", "Transaction");
    }

    @When("^SearchTransactionByBeneficiaryCustomer \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchTransactionByBeneficiaryCustomer(String AccountNumber, String BeneficiaryCustomer)
            throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");
        if (!Element.IsDisplayed(TransactionsPage.table_header_Beneficiary)) {
            Element.click(TransactionsPage.button_plus_minus_columns, "+/- Columns");
            // Element.check(TransactionsPage.checkbox_Beneficiary, "Beneficiary");
            // //commented by BAE
            Element.javaScriptClick(TransactionsPage.checkbox_Beneficiary, "Beneficiary"); // added by BAE
        }
        Element.enterText(TransactionsPage.input_Account_Id, "Account ID", AccountNumber);

        Element.enterText(TransactionsPage.input_Beneficiary_Customer, "Beneficiary Customer", BeneficiaryCustomer);
        Element.click(TransactionsPage.buttonSearch, "Search");

        Reusable.VerifySerachResultsInTable(TransactionsPage.table_cell_Beneficiary_Customer_Name, BeneficiaryCustomer,
                "Beneficiary Customer", "Transaction");
    }

    @When("^SearchTransactionByTransactionType \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchTransactionByTransactionType(String AccountNumber, String TransactionType,
            String TransactionStatus) throws InterruptedException {
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.input_Account_Id, "Account ID", AccountNumber);
        if (Element.IsDisplayed(TransactionsPage.plusbutton_Other_Transaction_Attribute)) {
            Element.click(TransactionsPage.plusbutton_Other_Transaction_Attribute, "Other Transaction Attribute plus");
        }

        // driver.findElement(By.xpath(".//div[contains(@id,'TransactionType')]")).click();
        // Element.click(HomePage.button_Refresh1, "Refresh");
        Element.click(TransactionsPage.buttonSearch, "Search");
        Element.click(TransactionsPage.input_Transaction_Type1, "Transaction Type");
        Element.click(By.xpath(".//*[contains(@id,'TransactionType')]//li[text()='" + TransactionType + "']"),
                TransactionStatus);
        Element.click(TransactionsPage.buttonSearch, "Search");
//		Reusable.VerifySerachResultsInTableIgnoreCase(TransactionsPage.table_cell_Transaction_Type, TransactionType,
//				"Transaction Type", "Transaction");
    }

    @When("^SearchTransactionByFirstPartBank \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchTransactionByFirstPartBank(String AccountNumber, String FirstPartyBank)
            throws InterruptedException {
        if (!Element.IsDisplayed(TransactionsPage.table_header_originatingBank)) {
            Element.click(TransactionsPage.button_plus_minus_columns, "+/- Columns");
            // Element.check(TransactionsPage.checkbox_OriginatingBank, "Orginating Bank");
            // //commented by BAE
            Element.javaScriptClick(TransactionsPage.checkbox_OriginatingBank, "Orginating Bank"); // added by BAE
        }
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.input_Account_Id, "Account ID", AccountNumber);
        if (Element.IsDisplayed(TransactionsPage.plusbutton_Other_Transaction_Attribute)) {
            Element.click(TransactionsPage.plusbutton_Other_Transaction_Attribute, "Other Transaction Attribute plus");
        }
        Element.enterText(TransactionsPage.input_First_Party_Bank, "First_Party_Bank", FirstPartyBank);
        Element.click(TransactionsPage.buttonSearch, "Search");
        Reusable.VerifySerachResultsInTable(TransactionsPage.table_cell_First_Party_Bank, FirstPartyBank,
                "First_Party_Bank", "Transaction");
    }
    // Transaction search by posting date

    @When("^SearchTransactionByTransactionDate \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchTransactionByTransactionDate(String TransactionDate, String AccountNumber) throws ParseException {
        String[] Transaction_Date = TransactionDate.split("-");
        Element.click(TransactionsPage.Button_Select_view, "View");
        if (Element.IsDisplayed(TransactionsPage.Button_Transaction)) {
            Element.click(TransactionsPage.Button_Transaction, "Transaction");
        } else {
            Element.click(TransactionsPage.Button_Transaction1, "transaction");
        }
        Element.click(TransactionsPage.buttonClear, "Clear");

        Element.enterText(TransactionsPage.input_Account_Id, "Account ID", AccountNumber);
        Element.enterText(TransactionsPage.input_Transaction_From_Date, "Transaction From Date ", Transaction_Date[0]);
        System.out.println("length:" + Transaction_Date.length);
        if (Transaction_Date.length == 2) {
            Element.enterText(TransactionsPage.input_Transaction_To_Date, "Transaction To Date", Transaction_Date[1]);
        }
        // Element.enterText(TransactionsPage.input_Account_Id, "Account ID",
        // CRAFT_DB.getData("AccountNumber"));

        Element.javaScriptClick(TransactionsPage.buttonSearch, "Search");
        Element.scrolldown();
        Reusable.VerifyDatesInSerachResultsTable(TransactionsPage.table_cell_POSTING_DATE, TransactionDate,
                "Transaction Date", "Transaction"); // modified & uncommented by BAE
    }

    @When("^SearchTransactionByOriginationDateBetween \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchTransactionByOriginationDateBetween(String AccountNumber, String OriginationDate1)
            throws ParseException, InterruptedException {
        String[] OriginationDate = OriginationDate1.split("-");
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.input_Account_Id, "Account ID", AccountNumber);
        Element.enterText(TransactionsPage.input_Orignation_From_Date, "Origination From Date ", OriginationDate[0]);
        Element.enterText(TransactionsPage.input_Origination_To_Date, "Origination To Date", OriginationDate[1]);
        Element.click(TransactionsPage.buttonSearch, "Search");
        if (!Element.IsDisplayed(TransactionsPage.table_cell_ORIGINATION_DATE)) {
            Element.click(TransactionsPage.button_plus_minus_columns, "+/- Columns");
            // Element.check(TransactionsPage.checkbox_Origination_Date, "Origination
            // Date"); //commented by BAE
            Element.javaScriptClick(TransactionsPage.checkbox_Origination_Date, "Origination Date"); // added by BAE
        }
        Reusable.VerifyDatesInSerachResultsTable(TransactionsPage.table_cell_ORIGINATION_DATE, OriginationDate1,
                "Origination Date", "Transaction");
    }

    @When("^SearchTransactionByBaseCurrencyValue \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchTransactionByBaseCurrencyValue(String AccountNumber, String BaseCurrencyValue)
            throws ParseException, InterruptedException {
        String[] amount = BaseCurrencyValue.split("-");
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.input_Account_Id, "Account ID", AccountNumber);
        Element.enterText(TransactionsPage.input_Value_From, "Base Amount From", amount[0]);
        Element.enterText(TransactionsPage.input_Value_To, "Base Amount To", amount[1]);
        Element.click(TransactionsPage.buttonSearch, "Search");
        if (!Element.IsDisplayed(TransactionsPage.table_cell_Base_Amount)) {
            Element.click(TransactionsPage.button_plus_minus_columns, "+/- Columns");
            // Element.check(TransactionsPage.checkbox_Base_Amount, "Base Amount");
            // //commented by BAE
            Element.javaScriptClick(TransactionsPage.checkbox_Base_Amount, "Base Amount"); // added by BAE
        }
        Element.waitFor(3000);
        List<WebElement> rows;

        double actual_no_of_Cases;
        boolean isRangeSatisfied = false;
        rows = Element.GetListOfAllElements(TransactionsPage.table_cell_Base_Amount);
        for (int i = 0; i < rows.size(); i++) {
            actual_no_of_Cases = Double.parseDouble(rows.get(i).getText().replace(",", ""));

            double lower_limit = Double.parseDouble(amount[0]);
            double upper_limit = Double.parseDouble(amount[1]);
            if ((actual_no_of_Cases >= lower_limit) && (actual_no_of_Cases <= upper_limit)) {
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
        List<WebElement> transaction_checkbox_list = Element.GetListOfAllElements(CustomersPage.tableColumnCheckBox);
        List<WebElement> transaction_id_list = Element.GetListOfAllElements(TransactionsPage.tableCellTransactionId);
        Constants.transactions = "";
        for (int i = 0; i < 3; i++) {
            String transaction_id = transaction_id_list.get(i).getText();
            Constants.transactions = Constants.transactions + transaction_id + "|";
            // checkbox_list.get(i).click();
            Element.javaScriptClickWebElement(transaction_checkbox_list.get(i), "Check Box of " + transaction_id); // modified
                                                                                                                    // by
                                                                                                                    // BAE

        }

    }

    @When("^SelectOneTranscation$")
    public void SelectOneTranscation() {
        Element.waitFor(5000);
        List<WebElement> transaction_checkbox_list = Element.GetListOfAllElements(CustomersPage.tableColumnCheckBox);
        List<WebElement> transaction_id_list = Element.GetListOfAllElements(TransactionsPage.tableCellTransactionId);
        Constants.transactions = "";
        for (int i = 0; i < 1; i++) {
            String transaction_id = transaction_id_list.get(i).getText();
            Constants.transactions = Constants.transactions + transaction_id + "|";
            Element.javaScriptClickWebElement(transaction_checkbox_list.get(i), "Check Box of " + transaction_id); // modified
                                                                                                                    // by
                                                                                                                    // BAE

        }
    }

    @When("^LinkTransactionToCurrentAlert \"([^\\\"]*)\"$")
    public void LinkTransactionToCurrentAlert(String SuccessMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(TransactionsPage.imgButtonLinkToCurrentAlert,
                    "Link selected Transaction(s) to the current Alert");
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", SuccessMessage);
        } else {
            if (!Element.IsDisplayed(TransactionsPage.imgButtonLinkToCurrentAlert)) {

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
    public void LinkTransactionToCurrentAlert_Other_User() throws InterruptedException {

        {
            if (!Element.IsDisplayed(TransactionsPage.imgButtonLinkToCurrentAlert)) {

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
    public void LinkTransactionToCurrentCase(String SuccessMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(TransactionsPage.imgButtonLinkToCurrentCase, "Link to current case");
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Success Message", SuccessMessage);
        } else {
            if (!Element.IsDisplayed(TransactionsPage.imgButtonLinkToCurrentCase)) {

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
    public void LinkTransactionToCurrentCase_Other_User() throws InterruptedException {
        {
            if (!Element.IsDisplayed(TransactionsPage.imgButtonLinkToCurrentCase)) {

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
    public void LinkTransactionsoNewCase() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(TransactionsPage.btn_Link_to_new_case, "Create a new case on selected Transaction(s)");
        } else {
            if (!Element.IsDisplayed(TransactionsPage.imgButtonLinkToNewCase)) {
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
    public void LinkTransactionsoNewCase_Other_User() throws InterruptedException {

        {
            if (!Element.IsDisplayed(AllCasesPage.newCaseFromTRx)) {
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
    public void LinkTransactionsoExistingCase(String SuccessMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(TransactionsPage.imgbutton_Link_to_existing_case,
                    "Link selected Transaction(s) to an existing case");
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", "%C%");
            Element.click(AllCasesPage.searchButton, "Search");
            while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
                Element.waitFor(1000);
            }
            Element.click(AllCasesPage.tableColumnSelectCase, "Select Case");
            Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", SuccessMessage);
        } else {
            if (!Element.IsDisplayed(TransactionsPage.imgbutton_Link_to_existing_case)) {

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
    public void LinkTransactionsoExistingCase_for_Read_OnlyUK_User() throws InterruptedException {

        {
            if (!Element.IsDisplayed(TransactionsPage.imgbutton_Link_to_existing_case)) {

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
    public void ClickThroughTransaction() {
        Constants.transactions = Element.getText(TransactionsPage.tableCellTransactionId);
        Element.click(TransactionsPage.tableCellTransactionId, "Transaction ID " + Constants.transactions);
    }

    @When("^CreateNewCaseOnTransactionAndVerify \"([^\\\"]*)\"$")
    public void CreateNewCaseOnTransactionAndVerify(String TransactionID) throws InterruptedException {

        Element.click(TransactionsPage.link_Cases, "Select Cases tab");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            // Element.click(TransactionsPage.btn_QuickCreateCaseMenu, "Open Create Case
            // Menu");
            // Element.click(TransactionsPage.btn_CreateManualSARCase, "Create Manual SAR
            // Case on Transaction");

            WebElement we = driver.findElement(TransactionsPage.btn_QuickCreateCaseMenu1);
            WebElement we1 = driver.findElement(TransactionsPage.btn_CreateManualSARCase);

            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);

            Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
            Element.click(AllCasesPage.listDropdownTransactions, "Transactions form Entities list");

            List<WebElement> transactionIds = Element.GetListOfAllElements(TransactionsPage.tableCellTransactionId);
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
            if (!Element.IsDisplayed(TransactionsPage.btn_QuickCreateCaseMenu)) {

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
    public void CreateNewCaseOnTransactionAndVerify_Other_User() throws InterruptedException {
        WebElement we = driver.findElement(AccountsPage.mouseoverLinkingSingleCaseOrAlert);
        WebElement we1 = driver.findElement(AccountsPage.disableLinkToNewCase);

        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        Thread.sleep(5000);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        Thread.sleep(5000);

        {
            if (Element.IsEnabled(AccountsPage.disableLinkToNewCase)) {
                Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");

            } else {
                fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
            }
        }

    }

    @When("^CreateNewCaseOnTransactionAndVerify Other User Transaction Summary$")
    public void CreateNewCaseOnTransactionAndVerify_Other_User_Transaction_Summary() throws InterruptedException {
        WebElement we = driver.findElement(AccountsPage.mouseoverLinkingSingleCaseOrAlert);
        WebElement we1 = driver.findElement(AccountsPage.disableLinkToNewCase);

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
    public void CreateNewAlertOnTransactionAndVerify(String TransactionID) throws InterruptedException {
        Element.click(TransactionsPage.linkAlerts, "Select Alerts tab");
        Element.click(TransactionsPage.imgbutton_CreateAnAlertOnThisTransaction, "Create Alert On This Transaction");
        // Element.click(TransactionsPage.btn_CreateManualSARCase, "Create Manual SAR
        // Case on Transaction");
        CreateAlertPageComponents.createAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                "AML - Suspicious Activity", "United Kingdom", "111111", "", "Cash", "", "", "",
                "Large cash withdrawal amount(s)", "", "No",""); // parameter modified by BAE
        Element.click(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.listDropdownTransactions, "Transactions form Entities list");

        List<WebElement> transactionIds = Element.GetListOfAllElements(TransactionsPage.tableCellTransactionId);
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
    }

    @When("^LinkTransactionToNewAlertMassAction$")
    public void LinkTransactionToNewAlertMassAction() throws InterruptedException {

        Element.click(TransactionsPage.imgbutton_Link_to_new_alert, "Create New Alert on Selected Transactions");

        CreateAlertPageComponents.createAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                "AML - Suspicious Activity", "United Kingdom", "223046", "", "Cash", "", "", "",
                "Large cash withdrawal amount(s)", "", "No","");

    }

    @When("^verify TransactionType dropdown values$")
    public void verify_TransactionType_dropdown_values() throws Throwable {
        Element.click(CustomersPage.tabCbTransactions, "CBTransaction");
        Element.javaScriptClick(By.xpath("//span[@title='Maximise']"), "Maximize");
        if (Element.IsDisplayed(By.xpath("//a[@title='Expand']"))) {
            Element.click(By.xpath("//a[@title='Expand']"), "Supplimentry");
        }

        Select select = new Select(driver.findElement(By.xpath("//select[@name='TXN_TYPE']")));
        List<WebElement> automationToolsList = select.getOptions();
        System.out.println("The size of the list is :: " + automationToolsList.size());
        HashMap<Integer, String> hMap = new HashMap<Integer, String>();
        for (int i = 0; i < automationToolsList.size(); i++) {
            // hashmap doesnt contains value then the if condition is true
            if (!(hMap.containsValue(automationToolsList.get(i).getText()))) {
                hMap.put(i, automationToolsList.get(i).getText());
            } else {
                System.out.println(
                        "Duplicate dropdown value in TransactionType =" + automationToolsList.get(i).getText());
            }
        }
        System.out.println("The size of the hMAP :: " + hMap.size());

//		Assert.assertEquals(automationToolsList.size(), hMap.size());
    }

    @When("^verify OroginalCurrency dropdown values$")
    public void verify_OroginalCurrency_dropdown_values() throws Throwable {
        Select select = new Select(driver.findElement(By.xpath("//select[@name='CURRENCY_ORIG']")));
        List<WebElement> automationToolsList = select.getOptions();
        System.out.println("The size of the list is :: " + automationToolsList.size());
        HashMap<Integer, String> hMap = new HashMap<Integer, String>();
        for (int i = 0; i < automationToolsList.size(); i++) {
            // hashmap doesnt contains value then the if condition is true
            if (!(hMap.containsValue(automationToolsList.get(i).getText()))) {
                hMap.put(i, automationToolsList.get(i).getText());
            } else {
                System.out.println(
                        "Duplicate dropdown value in OriginalCurrency  " + automationToolsList.get(i).getText());
            }
        }
        System.out.println("The size of the hMAP :: " + hMap.size());

        Assert.assertEquals(automationToolsList.size(), hMap.size());
    }

    @When("^verify TransactionChannel dropdown values$")
    public void verify_TransactionChannel_dropdown_values() throws Throwable {
        Select select = new Select(driver.findElement(By.xpath("//select[@name='TXN_CHANNEL_CODE']")));
        List<WebElement> automationToolsList = select.getOptions();
        System.out.println("The size of the list is :: " + automationToolsList.size());
        HashMap<Integer, String> hMap = new HashMap<Integer, String>();
        for (int i = 0; i < automationToolsList.size(); i++) {
            // hashmap doesnt contains value then the if condition is true
            if (!(hMap.containsValue(automationToolsList.get(i).getText()))) {
                hMap.put(i, automationToolsList.get(i).getText());
            } else {
                System.out.println(
                        "Duplicate dropdown value in TransactionChannel  " + automationToolsList.get(i).getText());
            }
        }
        System.out.println("The size of the hMAP :: " + hMap.size());

        Assert.assertEquals(automationToolsList.size(), hMap.size());
    }

    @Then("^verify (\\d+)Month Dashboard and Unknown value not present in cr/dr chart$")
    public void verify_Month_Dashboard_and_Unknown_value_not_present_in_cr_dr_chart(int arg1) throws Throwable {
        Element.click(CounterpartiesPage.tableCellName, "CounterName");
        Element.click(CustomersPage.tabCbTransactions, "CBTransaction");
        Element.click(CounterpartiesPage.tab_12MonthDashboard, "Dashboard");
        if (Element.IsDisplayed(By.xpath("//*[contains(text(),'CREDIT(')]"))
                || Element.IsDisplayed(By.xpath("//*[contains(text(),'DEBIT(')]"))) {
            assertTrue(true);
            if (!Element.IsDisplayed(By.xpath("//*[text()='unknown(']"))) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else {
            assertTrue(false);
        }

    }

    @When("^verify CBTransaction option is present in Entities$")
    public void verify_CBTransaction_option_is_present_in_Entities() throws Throwable {
        Element.scrolldown();
        Element.scrolldown();
        if (Element.IsDisplayed(AllCasesPage.tableColumnCaseId)) {
            Element.click(AllCasesPage.tableColumnCaseId, "caseId");
        } else {
            Element.click(AllAlertsPage.tableCellAlertId, "AlertId");
        }
        Element.MouseOver(By.xpath("//a[contains(@title,'Transactions') and  contains(@class,'menuClickPoint')]"),
                "Entities");
        if (Element.IsDisplayed(By.xpath(
                "//a//span[contains(@id,'Entities_CBTransactions')]|//a//span[contains(@id,'Entities_CB_Transactions')]"))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @When("^verify CBTransaction is present$")
    public void verify_CBTransaction_is_present() throws Throwable {
        Element.click(By.xpath(
                "//a//span[contains(@id,'Entities_CBTransactions')]|//a//span[contains(@id,'Entities_CB_Transactions')]"),
                "CB Transaction");
        if (Element.IsDisplayed(CustomersPage.tabCbTransactions)) {
            assertTrue(true);
        } else {
            assertTrue("CB Transaction Tab is not displayed", false);
        }
    }

    @Then("^verify Search for CBTransaction Expanded by default$")
    public void verify_Search_for_CBTransaction_Expanded_by_default() throws Throwable {
        Element.click(CustomersPage.tabCbTransactions, "CBTransaction");
        Assert.assertFalse("Not Expanded by default", Element.IsDisplayed(By.xpath("//*[@title='Maximise']")));

    }

    @Then("^verify (\\d+) ListView CBTransaction are displayed$")
    public void verify_ListView_CBTransaction_are_displayed(int arg1) throws Throwable {
        Element.click(TransactionsPage.Tab_ListView, "List View");
        Element.enterText(TransactionsPage.inputTransactionId, "TransactionID", "t%");
        Element.click(TransactionsPage.buttonSearch, "Search");
        Element.click(TransactionsPage.Tab_ListView, "List View");
        assertTrue("Transaction ID is not displayed", Element.IsDisplayed(TransactionsPage.tableCellTransactionId));

    }

    @Then("^verify Transation screen is displayed$")
    public void verify_Transation_screen_is_displayed() throws Throwable {
        Element.scrolldown();
        String TransactionID = Element.getText(TransactionsPage.tableCellTransactionId);
        Element.javaScriptClick(TransactionsPage.tableCellTransactionId, "TransactionID");
        Assert.assertEquals(TransactionID,
                Element.getText(By.xpath("//input[contains(@name,'TXN_NUM')]/..//span")));
        Element.click(HomePage.buttonBack, "BACK");

    }

    @Then("^verify previously entered values are displayed in Search CBTransaction$")
    public void verify_previously_entered_values_are_displayed_in_Search_CBTransaction() throws Throwable {
        String TransactionId = Element.getTextByValue(TransactionsPage.inputTransactionId);
        assertNotNull("Transaction ID Not Null", TransactionId);

    }

    @When("^navigate \"([^\"]*)\" tab in CBTransaction$")
    public void navigate_tab_in_CBTransaction(String Subjects) throws Throwable {
        Element.click(By.xpath("//a[text()='" + Subjects + "']"), "Tab");
        Element.click(CustomersPage.tabCbTransactions, "CBTransaction");

    }
    @When("^LinkTransactionsToCaseUsingName \"([^\"]*)\",\"([^\"]*)\"$")
    public void linktransactionstocaseusingname(String name, String SuccessMessage) throws Throwable {
        // Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities");
        // //commented by BAE
        Element.javaScriptClick(AllCasesPage.imgButtonEntitiesDropdown, "Entities"); // added by BAE
        Element.click(AllCasesPage.listDropdownTransactions, "Transactions form Entities list");
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.click(AllCasesPage.imgButtonLinkTransactionToCase, "Link Transaction to the case");
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.input_Origination_To_Date, "Origination_To_Date","21/07/2023" );
        Element.enterText(TransactionsPage.input_Transaction_To_Date, "Transaction_To_Date","21/07/2023" );
        Element.enterText(By.xpath("//input[@name='ORIG_NAME']"), "Name", name);
        Element.click(TransactionsPage.buttonSearch, "Search");

    }

    @When("^Select (\\d+) Transaction In Listview and Link to Current\"([^\"]*)\"$")
    public void select_Transaction_In_Listview_and_Link_to_Current(int num, String AlertorCase) throws Throwable {

        for (int i = 1; i <= num; i++) {
            int j = i - 20;
            int k = j - 20;
            if (i >= 1 && i <= 20) {
                Element.click(By.xpath("//a[text()='1']"), "page1");
                Element.javaScriptClick(By.xpath("(//td/input[@type='checkbox'])[" + i + "]"), "Select Transaction"); // added
                                                                                                                        // BAE
            } else if (i >= 21 && i <= 40) {
                Element.click(By.xpath("//a[text()='2']"), "page2");
                Element.javaScriptClick(By.xpath("(//td/input[@type='checkbox'])[" + j + "]"), "Select Transaction"); // added
                                                                                                                        // BAE
            } else if (i >= 41) {
                Element.click(By.xpath("//a[text()='3']"), "page3");
                Element.javaScriptClick(By.xpath("(//td/input[@type='checkbox'])[" + k + "]"), "Select Transaction"); // added
            }
            System.out.println("I value is " + i);
        }
        if (AlertorCase.equalsIgnoreCase("case")) {
            Element.click(TransactionsPage.imgButtonLinkToCurrentCase, "Link to current case");
        } else {
            Element.click(TransactionsPage.imgButtonLinkToCurrentAlert, "Link to current Alert");
        }
//	Element.verifyText(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);	}
    }

    @When("^Validate (\\d+) MainPartyTransaction$")
    public void validate_MainPartyTransaction(int num) throws Throwable {

        for (int i = 1; i < num + 1; i++) {
            Element.click(By.xpath("(//div[@id='LBG_DISC_API_AutoMainPartyTrans']//a)[" + i + "]"), "Edit3B");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Amount", "10000");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Currency	", "Euro");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Type", "Unknown");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "DebitCredit", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Other", 1);
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");

        }
    }

    @When("^LinkTransactionsToCaseUsingId \"([^\"]*)\",\"([^\"]*)\"$")
    public void linktransactionstocaseusingid(String ID, String TransactionOrCBTransaction) throws Throwable {
        // Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities");
        // //commented by BAE
        Element.javaScriptClick(AllCasesPage.imgButtonEntitiesDropdown, "Entities"); // added by BAE
        Element.click(AllCasesPage.listDropdownTransactions, "Transactions form Entities list");
//		Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
//				"Assemble and View Case Information");
        Element.click(AllCasesPage.imgButtonLinkTransactionToCase, "Link Transaction to the case");
        Element.click(TransactionsPage.buttonClear, "Clear");
        if (TransactionOrCBTransaction.equalsIgnoreCase("Transaction")) {
            Element.click(TransactionsPage.Button_Select_view, "View");
            if (Element.IsDisplayed(TransactionsPage.Button_Transaction)) {
                Element.click(TransactionsPage.Button_Transaction, "Transaction");
            } else {
                Element.click(TransactionsPage.Button_Transaction1, "transaction");
            }
        } else {
            Element.click(TransactionsPage.Button_Select_view, "View");
            if (Element.IsDisplayed(TransactionsPage.Button_CBTransaction)) {
                Element.click(TransactionsPage.Button_CBTransaction, "CBTransaction");
            } else {
                Element.click(TransactionsPage.Button_CBTransaction1, "CBtransaction");
            }
        }
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(By.xpath("//input[contains(@name,'TXN_NUM')]"), "ID", ID);
        Element.click(TransactionsPage.buttonSearch, "Search");
        if (Constants.type.equals("")) {

            String TransactionType = Element.getText(TransactionsPage.table_cell_Transaction_Type);
            Constants.type = TransactionType;
            System.out.println("Transaction Type " + Constants.type + "==" + TransactionType);
        }
//		 Element.click(TransactionsPage.checkbox_transaction, "Select Transaction");
        // //commented by BAE

    }

   @Then("^Search for transactions with originating date, region and sub instrument$")
   public void searchTransactionWithDateRegionSubinstrument() {
       Element.waitFor(2000);
       Element.click(TransactionsPage.buttonClear, "Clear Button");
       if (Element.IsDisplayed(TransactionsPage.viewCbTransactionDropdown)) {
            Element.click(TransactionsPage.viewCbTransactionDropdown, "TransactionID Dropdown");
            Element.waitFor(1000);
            Element.click(TransactionsPage.selectTrx, "TransactionID");
       }
       if (Element.IsDisplayed(TransactionsPage.transactiondropdown)) {
            Element.click(TransactionsPage.transactiondropdown, "TransactionID Dropdown");
            Element.waitFor(1000);
            Element.click(TransactionsPage.selectTrx, "TransactionID");
       }
       Element.click(TransactionsPage.input_Origination_To_Date, "Origination_To_Date");
       Element.click(TransactionsPage.Today_Button_Calendar, "Today Button");
       if (Element.IsDisplayed(TransactionsPage.plusbutton_OtherTransactionAttributes)) {
            Element.click(TransactionsPage.plusbutton_OtherTransactionAttributes, "Other Transaction Attributes attributes plus button");
       }
       Element.waitFor(1000);
       Element.scrolldown();
       Element.click(TransactionsPage.RegionSelect, "Region");
       Element.click(TransactionsPage.DomesticSelect, "Domestic");
       Element.click(TransactionsPage.LBG_SUB_INSTRUMENT, "SUB Instrument");
       Element.click(TransactionsPage.LBG_SUB_INSTRUMENT_Cash, "CASH");
        Element.javaScriptClick(TransactionsPage.buttonSearch, "Search");
        Element.scrolldown();
        if (Element.IsDisplayed(CustomersPage.errorText)) {
               fail("Error message displayed for the counterparty search");
        }
   }
   
   @Then("^Search for CB transactions with originating date and currency$")
   public void searchCBTransactionWithDateCurrency() {
       Element.waitFor(2000);
       Element.click(TransactionsPage.buttonClear, "Clear Button");
       if (Element.IsDisplayed(TransactionsPage.transactiondropdown)) {
            Element.click(TransactionsPage.transactiondropdown, "TransactionID Dropdown");
            Element.waitFor(1000);
            Element.javaScriptClick(TransactionsPage.selectCBTrx, "CB TransactionID");
       }
       if (Element.IsDisplayed(TransactionsPage.viewCbTransactionDropdown)) {
            Element.click(TransactionsPage.viewCbTransactionDropdown, "TransactionID Dropdown");
            Element.waitFor(1000);
            Element.javaScriptClick(TransactionsPage.selectCBTrx, "CB TransactionID");
       }
       Element.click(TransactionsPage.ORG_Date_To, "Origination_To_Date");
       Element.click(TransactionsPage.Today_Button_Calendar, "Today Button");
       if (Element.IsDisplayed(TransactionsPage.plusbutton_SupplementaryAttributes)) {
            Element.click(TransactionsPage.plusbutton_SupplementaryAttributes, "Other Transaction Attributes attributes plus button");
       }
       Element.waitFor(1000);
       Element.scrolldown();
       Element.select(TransactionsPage.Select_Currency, "Currency","Euro");
       Element.javaScriptClick(TransactionsPage.buttonSearch, "Search");
       Element.scrolldown();
        if (Element.IsDisplayed(CustomersPage.errorText)) {
               fail("Error message displayed for the counterparty search");
        }
   }
   
   @Then("^CreateNewAlertTransaction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewAlertTransaction(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit,
            String ReportingSortCode, String E2E, String Category, String Alert_Reason, String Reported_By,
            String Alert_Type, String Sub_Category, String Due_Date, String Bureau, String consent)
            throws InterruptedException {
       Element.javaScriptClick(CustomersPage.alertTabCp, "Alert Tab");
        Element.javaScriptClick(CustomersPage.createAlertOnTxn, "New Alert");
        CreateAlertPageComponents.createAlertAndVerify(Alert_Description, AlertTypeOrSubType, AlertOrgUnit,
                ReportingSortCode, E2E, Category, Alert_Reason, Reported_By, Alert_Type, Sub_Category, Due_Date, Bureau,
                consent);
    }
   
   @Then("^CreateNewAlertFromTransactionThroughMainAction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewAlertTransactionThroughMainAction(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit,
            String ReportingSortCode, String E2E, String Category, String Alert_Reason, String Reported_By,
            String Alert_Type, String Sub_Category, String Due_Date, String Bureau, String consent)
            throws InterruptedException {
       Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewAlertFromMainAction, "Create NewAlert FromMain");
        CreateAlertPageComponents.createAlertAndVerify(Alert_Description, AlertTypeOrSubType, AlertOrgUnit,
                ReportingSortCode, E2E, Category, Alert_Reason, Reported_By, Alert_Type, Sub_Category, Due_Date, Bureau,
                consent);
    }
   
    @When("^Navigate to unlocked transaction details page from search results$")
    public void Navigate_to_unlocked_customer_details_page_from_customer_search_results() throws Throwable {
        Element.waitFor(5000);
        Element.waitForProcessingPopup();
        boolean unlocked=false;
        int i=1;
        selectTrx(i);
        Element.waitFor(1000);
        unlocked=Element.IsDisplayed(CustomersPage.lockedCustomerMessage);
        while(unlocked==true) {
            Element.click(AllAlertsPage.buttonBackLink, "Back");
            Element.waitFor(2000);
            selectTrx(i);
            unlocked=Element.IsDisplayed(CustomersPage.lockedCustomerMessage);
            i++;
        }
    }

    public void selectTrx(Integer i) {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        String moveToTrx=TransactionsPage.MoveToTransactionName.replaceAll("Z", Integer.toString(i));
        WebElement tableresults = driver.findElement(By.xpath(moveToTrx));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        String selectTrx=TransactionsPage.SelectTransactionName.replaceAll("Z", Integer.toString(i));
        By selectTrxName= By.xpath(selectTrx);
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
    public void CreateNewAlertFromSelectedTransaction(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit,
            String ReportingSortCode, String E2E, String Category, String Alert_Reason, String Reported_By,
            String Alert_Type, String Sub_Category, String Due_Date, String Bureau, String consent)
            throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(TransactionsPage.createNewAlertFromSelectedTrx, "Create NewAlert From Trx");
        CreateAlertPageComponents.createAlertAndVerify(Alert_Description, AlertTypeOrSubType, AlertOrgUnit,
                ReportingSortCode, E2E, Category, Alert_Reason, Reported_By, Alert_Type, Sub_Category, Due_Date, Bureau,
                consent);
    }

    @When("^CreateNewCaseFromTransaction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewCaseFromTransaction(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.caseTab, "createNewCase");
        Element.javaScriptClick(CustomersPage.createCaseTxn, "createNewCase");
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
    }

    @When("^CreateNewCaseFromTransactionThroughMainAction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewCaseFromTransactionThroughMainAction(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewCaseFromMain, "Create New Case FromMain");
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
    }

    @When("^CreateNewCaseFromSelectedTransaction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewCaseFromSelectedTransaction(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.javaScriptClick(TransactionsPage.createNewCaseFromSelectedTrx, "Create New Case From Trx");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
    }
}
