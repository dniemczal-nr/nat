package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class TransactionsPage extends CommonNetRevealPage<HomePage> {

    // Label
    @FindBy(id = "main-content")
    public static WebElement labelPageTitle;

    /*********************** Input fields <input> ****************************************************************************/
    // TRANSACTION IDENTIFIERS fields
    @FindBy(name = "ACCOUNT_SOURCE_REF_ID")
    public static WebElement inputAccountId;

    @FindBy(name = "POSTING_DATE_FROM")
    public static WebElement inputTransactionFromDate;

    @FindBy(name = "")
    public static WebElement tableCellTransactionStatus;

    @FindBy(name = "")
    public static WebElement tableCellTransactionType;

    @FindBy(name = "")
    public static WebElement tableCellBaseAmount;

    @FindBy(name = "")
    public static WebElement tableCellOriginationDate;

    @FindBy(name = "")
    public static WebElement tableCellPostingDate;

    @FindBy(name = "")
    public static WebElement tableCellFirstPartyBank;

    @FindBy(name = "")
    public static WebElement tableHeaderOriginatingBank;

    @FindBy(name = "")
    public static WebElement tableCellBeneficiaryCustomerName;

    @FindBy(name = "")
    public static WebElement tableHeaderBeneficiary;

    @FindBy(name = "")
    public static WebElement tableCellTellerId;

    @FindBy(name = "")
    public static WebElement tableCellCurrencyOrig;

    @FindBy(name = "")
    public static WebElement tableCellCreditDebit;

    @FindBy(name = "")
    public static WebElement tableCellCounterpartyBank;

    @FindBy(name = "")
    public static WebElement tableCellTransactionChannel;

    @FindBy(name = "")
    public static WebElement tableCellBranchId;

    @FindBy(name = "")
    public static WebElement tableHeaderBranchSortCode;

    @FindBy(name = "")
    public static WebElement tableCellFirstPartyName;

    @FindBy(name = "")
    public static WebElement tableHeaderOriginator;

    @FindBy(name = "POSTING_DATE_TO")
    public static WebElement inputTransactionToDate;

    @FindBy(name = "TXN_DATE_FROM")
    public static WebElement inputOriginationFromDate;

    @FindBy(name = "TXN_DATE_TO")
    public static WebElement inputOriginationToDate;

    @FindBy(name = "AMOUNT_FROM")
    public static WebElement inputValueFrom;

    @FindBy(name = "AMOUNT_TO")
    public static WebElement inputValueTo;

    @FindBy(name = "ORIGINATING_CUSTOMER")
    public static WebElement inputOriginatingCustomer;

    @FindBy(name = "BENEFICIARY_NAME")
    public static WebElement inputBeneficiaryCustomer;

    // OTHER TRANSACTION ATTRIBUTES fields
    @FindBy(name = "TELLER_ID")
    public static WebElement inputTellerId;

    @FindBy(name = "BRANCH_ID")
    public static WebElement inputBranchId;

    @FindBy(name = "ORIGINATING_BANK")
    public static WebElement inputFirstPartyBank;

    @FindBy(name = "BENEFICIARY_BANK")
    public static WebElement inputCounterpartyBank;

    @FindBy(name = "TXN_STATUS_CODE")
    public static WebElement inputTransactionStatus;

    @FindBy(xpath = ".//div[contains(@id,'TransactionType')]")
    public static WebElement inputTransactionType;

    @FindBy(id = "EIMBD_Search_TxnAttributesPartition_1")
    public static WebElement inputTransactionType1;

    @FindBy(xpath = ".//*[contains(@id,'Currency')]/ul/li/input")
    public static WebElement inputOriginalCurrency;

    @FindBy(xpath = ".//*[contains(@id,'TransactionChannel')]/ul/li/input")
    public static WebElement inputTransactionChannel;

    @FindBy(xpath = ".//*[contains(@id,'TransactionChannel')]")
    public static WebElement inputTransactionChannel1;

    // Checkboxes
    @FindBy(xpath = "//td/input[@type='checkbox']")
    public static WebElement checkboxTransaction;

    @FindBy(xpath = "//span[text()='Teller ID']/preceding-sibling::input")
    public static WebElement checkboxTellerId;

    @FindBy(xpath = "//span[text()='Original Currency']/preceding-sibling::input")
    public static WebElement checkboxOriginalCurrency;

    @FindBy(xpath = "//span[text()='Branch Sort Code']/preceding-sibling::input")
    public static WebElement checkboxBranchId;

    @FindBy(xpath = "//span[text()='Transaction Status']/preceding-sibling::input")
    public static WebElement checkboxTransactionStatus;

    @FindBy(xpath = "//span[text()='Counterparty Name']/preceding-sibling::input")
    public static WebElement checkboxBeneficiaryCustomer;

    @FindBy(xpath = "//span[text()='Origination Date']/preceding-sibling::input")
    public static WebElement checkboxOriginationDate;

    @FindBy(xpath = "//span[text()='Base Amount']/preceding-sibling::input")
    public static WebElement checkboxBaseAmount;

    @FindBy(xpath = "//span[text()='Originator']/preceding-sibling::input")
    public static WebElement checkboxOriginator;

    @FindBy(xpath = "//span[text()='Originating Bank']/preceding-sibling::input")
    public static WebElement checkboxOriginatingBank;

    @FindBy(xpath = "//span[text()='Beneficiary']/preceding-sibling::input")
    public static WebElement checkboxBeneficiary;

    @FindBy(xpath = "//span[text()='Debit/Credit']/preceding-sibling::input")
    public static WebElement checkboxCreditDebit;

    @FindBy(xpath = "//span[text()='Transaction Channel']/preceding-sibling::input")
    public static WebElement checkboxTransactionChannel;

    //*************************************** Dropdown (Dropdown tag name will be select) **********************************
    @FindBy(name = "CREDIT_DEBIT_CODE")
    public static WebElement dropdownDebitCredit;

    @FindBy(xpath = ".//*[contains(@id,'TransactionChannel')]//li[text()='INBRANCH']")
    public static WebElement dropdownTransactionChannelInBranch;

    @FindBy(xpath = ".//*[contains(@id,'TransactionChannel')]//li[text()='SWIFT']")
    public static WebElement dropdownTransactionChannelSwift;

    @FindBy(xpath = ".//*[contains(@id,'Currency')]//li[text()='Pound Sterling']")
    public static WebElement dropdownOriginalCurrencyGbp;

    @FindBy(xpath = ".//*[contains(@id,'TransactionType')]//li[text()='Electronic Transfer']")
    public static WebElement dropdownTransactionTypeElectronicTransfer;

    @FindBy(xpath = ".//*[contains(@id,'TransactionType')]//li[text()='Cash']")
    public static WebElement dropdownTransactionTypeCash;

    @FindBy(xpath = ".//*[contains(@id,'TransactionType')]//li[text()='Currency']")
    public static WebElement dropdownTransactionTypeCurrency;

    /*************************************** Button *************************************************************************/
    @FindBy(id = "clear_spanicon")
    public static WebElement buttonClear;

    @FindBy(id = "Search_spanicon")
    public static WebElement buttonSearch;

    @FindBy(xpath = ".//a[span='Save View']")
    public static WebElement buttonSaveView;

    @FindBy(xpath = ".//a[span='Load View']")
    public static WebElement buttonLoadView;

    @FindBy(xpath = ".//a[span='Reset to Default View']")
    public static WebElement buttonDefaultView;

    @FindBy(xpath = "//a/img[contains(@alt,'Create a new Case')]")
    public static WebElement buttonQuickCreateCaseMenu;

    @FindBy(xpath = "//img[@alt='Create a new Case on this transaction']")
    public static WebElement buttonQuickCreateCaseMenu1;

    @FindBy(xpath = "//span[text()='AML - Manual SAR' and contains(@id,'Txn')]")
    public static WebElement buttonCreateManualSarCase;

    @FindBy(xpath = "//a[@title='Select to hide or show columns']")
    public static WebElement buttonPlusMinusColumns;

    @FindBy(xpath = "//span/img[@alt='Create an Alert on Transaction']")
    public static WebElement imgButtonCreateAnAlertOnThisTransaction;

    @FindBy(id = "LBG_EIMBD_TransactionsSearchResultsLBG_EIM_MatchTxnCases2_spanicon")
    public static WebElement buttonLinkTransactionToCurrentCase;

    @FindBy(xpath = "//span/img[@alt='Create a new case on selected Transaction(s)']")
    public static WebElement imgButtonLinkToNewCase;

    @FindBy(xpath = "//span/img[@alt='Link selected Transaction(s) to an existing case']")
    public static WebElement imgButtonLinkToExistingCase;

    @FindBy(xpath = "//span/img[@alt='Create a new alert on selected Transaction(s)']")
    public static WebElement imgButtonLinkToNewAlert;

    @FindBy(xpath = "//span/img[@alt='Link to Current Alert']|//img[contains(@alt,' current alert')]")
    public static WebElement imgButtonLinkToCurrentAlert;

    @FindBy(xpath = "//a[contains(@id,'EIMBD_Search_TxnAttributesPartition_1')]")
    public static WebElement plusButtonOtherTransactionAttributes;

    @FindBy(xpath = "//a[@title='Expand']//parent::*//*[text()='OTHER TRANSACTION ATTRIBUTES']//parent::*//a")
    public static WebElement plusButtonOtherTransactionAttributes1;

    /************************************** Table ****************************************************************************/
    @FindBy(xpath = ".//table[contains(@id,'TransactionsSearchResults')]")
    public static WebElement tableTransactionSearchResultsTable;

    @FindBy(xpath = ".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr")
    public static WebElement tableRowsTransactionSearchResultsTable;

    @FindBy(xpath = ".//table[contains(@id,'TransactionsSearchResults')]/thead//th")
    public static WebElement tableHeadersTransactionSearchResultsTable;

    // Table cells
    @FindBy(xpath = ".//table//td[contains(@class,'TXN_NUM')]/a")
    public static WebElement tableCellTransactionId;

    @FindBy(xpath = ".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]")
    public static WebElement tableCellAccountId;

    // Table columns
    @FindBy(xpath = ".//th[contains(@class,'DEBIT_CREDIT')]")
    public static WebElement tableHeaderDebitCredit;

    // Links
    @FindBy(xpath = "//a[text()='Cases']")
    public static WebElement linkCases;

    @FindBy(xpath = "//a[text()='Alerts']")
    public static WebElement linkAlerts;

    @FindBy(id = "LBG_EIMBD_TransactionsSearchResultsLBG_EIM_MatchTxnNewCase1_spanicon")
    public static WebElement buttonLinkToNewCase;

    @FindBy(id = "LBG_EIMBD_TransactionsSearchResultsLBG_EIM_MatchTxnCases2_spanicon")
    public static WebElement buttonLinkToCurrentCase;

    @FindBy(id = "LBG_EIMBD_TransactionsSearchResultsLBG_EIM_MatchTxnLinkToCase3_spanicon")
    public static WebElement buttonLinkToExistingCase;

    @FindBy(xpath = "//img[contains(@src,'urrent Case') or contains(@src,'LinkCurrentCases.png')]")
    public static WebElement imgButtonLinkToCurrentCase;

    @FindBy(xpath = "//input[contains(@name,'TXN_NUM')]")
    public static WebElement inputTransactionId;

    @FindBy(xpath = "//a[text()='List View']")
    public static WebElement tabListView;

    @FindBy(xpath = "//a[text()='12 Month Customer CB Transaction Dashboard']")
    public static WebElement tab12MonthCustomerCbTransactionDashboard;

    @FindBy(xpath = "//*[text()='Run Transactions Volumes and Values Report']")
    public static WebElement transactionsVolumesAndValuesReport;

    @FindBy(xpath = "//*[text()='Matching Transactions']")
    public static WebElement matchingTransactions;

    @FindBy(xpath = "//*[text()='Run Report']")
    public static WebElement buttonRunReport;

    @FindBy(xpath = "//td[@class='cell_LBG_EIM_Month']")
    public static WebElement tableHeaderMonth;

    @FindBy(xpath = "//img[@alt='Export To CSV']")
    public static WebElement buttonExportToCsv;

    @FindBy(xpath = "//a[@title='Select View']")
    public static WebElement buttonSelectView;

    @FindBy(xpath = "(//span[text()='CB Transactions'])[3]")
    public static WebElement buttonCbTransactions;

    @FindBy(xpath = "(//span[text()='CB Transactions'])[2]")
    public static WebElement buttonCbTransactions1;

    @FindBy(xpath = "(//span[text()='Transactions'])[3]")
    public static WebElement buttonTransactions;

    @FindBy(xpath = "(//span[text()='Transactions'])[2]")
    public static WebElement buttonTransactions1;

    @FindBy(xpath = "//*[text()='Today']")
    public static WebElement todayButtonCalendar;

    @FindBy(xpath = "//select[contains(@id,'TxnSearchRegion')]//parent::*//input")
    public static WebElement regionSelect;

    @FindBy(xpath = "//*[contains(@id,'TransactionsSearch')]//li[text()='DOMESTIC']")
    public static WebElement domesticSelect;

    @FindBy(xpath = "//select[contains(@id,'TxnSearchSub_instrument')]//parent::*//input")
    public static WebElement lbgSubInstrument;

    @FindBy(xpath = "//*[contains(@id,'TransactionsSearch')]//li[text()='CASH']")
    public static WebElement lbgSubInstrumentCash;

    @FindBy(name = "ORIGINATION_DATE_TO")
    public static WebElement originationDateTo;

    @FindBy(xpath = "//a[@title='Expand']//parent::*//*[text()='Supplementary Attributes']//parent::*//a")
    public static WebElement plusButtonSupplementaryAttributes;

    @FindBy(name = "CURRENCY_CODE_ORIG")
    public static WebElement selectCurrency;

    @FindBy(xpath = "//*[text()='CB Transactions']")
    public static WebElement cbTransactionsDropdown;

    @FindBy(xpath = "//*[text()='View: Transactions']")
    public static WebElement transactionsDropdown;

    @FindBy(xpath = "//*[text()='View: CB Transactions']")
    public static WebElement viewCbTransactionsDropdown;

    @FindBy(xpath = "//*[text()='Transactions']")
    public static WebElement selectTransactions;

    public static String moveToTransactionName = "//table[contains(@id,'TransactionsSearchResults')]//tr[Z]//td[contains(@class,'SOURCE_TXN_NUM')]";

    public static String selectTransactionName = "//table[contains(@id,'TransactionsSearchResults')]//tr[Z]//td[contains(@class,'SOURCE_TXN_NUM')]/a";

    @FindBy(xpath = "//img[@alt='Create a new alert on selected Transaction(s)']")
    public static WebElement createNewAlertFromSelectedTxn;

    @FindBy(xpath = "//img[@alt='Create a new case on selected Transaction(s)']")
    public static WebElement createNewCaseFromSelectedTxn;

    @FindBy(xpath = "//a[@title='Correspondent Banking Transactions']")
    public static WebElement selectCbTxn;

    @FindBy(xpath = "//a[@title='Select Transactions']")
    public static WebElement selectTxn;

}