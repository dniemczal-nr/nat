package com.netreveal.pages.projectSpecific.lbgProject;



import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
//import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
//import com.netreveal.resuable.Element;
//import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;

public class TransactionsPage extends CommonNetRevealPage<HomePage> {

    // Label
    @FindBy(id = "main-content")
    public static WebElement label_page_title;

    /*********************** Input fields <input> ****************************************************************************/
    // TRANSACTION IDENTIFIERS fields
    @FindBy(name = "ACCOUNT_SOURCE_REF_ID")
    public static WebElement input_Account_Id;

    @FindBy(name = "POSTING_DATE_FROM")
    public static WebElement input_Transaction_From_Date;

    @FindBy(name = "POSTING_DATE_TO")
    public static WebElement input_Transaction_To_Date;

    @FindBy(name = "TXN_DATE_FROM")
    public static WebElement input_Orignation_From_Date;

    @FindBy(name = "TXN_DATE_TO")
    public static WebElement input_Origination_To_Date;

    @FindBy(name = "AMOUNT_FROM")
    public static WebElement input_Value_From;

    @FindBy(name = "AMOUNT_TO")
    public static WebElement input_Value_To;

    @FindBy(name = "ORIGINATING_CUSTOMER")
    public static WebElement input_Orginating_Customer;

    @FindBy(name = "BENEFICIARY_NAME")
    public static WebElement input_Beneficiary_Customer;

    // OTHER TRANSACTION ATTRIBUTES fields
    @FindBy(name = "TELLER_ID")
    public static WebElement input_Teller_ID;

    @FindBy(name = "BRANCH_ID")
    public static WebElement input_Branch_Id;

    @FindBy(name = "ORIGINATING_BANK")
    public static WebElement input_First_Party_Bank;

    @FindBy(name = "BENEFICIARY_BANK")
    public static WebElement input_Counter_Party_Bank;

    @FindBy(name = "TXN_STATUS_CODE")
    public static WebElement input_Transaction_Status;

    @FindBy(xpath = ".//div[contains(@id,'TransactionType')]")
    public static WebElement input_Transaction_Type;

    @FindBy(id = "EIMBD_Search_TxnAttributesPartition_1")
    public static WebElement input_Transaction_Type1;

    @FindBy(xpath = ".//*[contains(@id,'Currency')]/ul/li/input")
    public static WebElement input_Original_Currency;

    @FindBy(xpath = ".//*[contains(@id,'TransactionChannel')]/ul/li/input")
    public static WebElement input_Transaction_Chennal;

    @FindBy(xpath = ".//*[contains(@id,'TransactionChannel')]")
    public static WebElement input_Transaction_Chenna11;

    // Checkboxes
    @FindBy(xpath = "//td/input[@type='checkbox']")
    public static WebElement checkbox_transaction;

    @FindBy(xpath = "//span[text()='Teller ID']/preceding-sibling::input")
    public static WebElement checkbox_Teller_Id;

    @FindBy(xpath = "//span[text()='Original Currency']/preceding-sibling::input")
    public static WebElement checkbox_Original_Currency;

    @FindBy(xpath = "//span[text()='Branch Sort Code']/preceding-sibling::input")
    public static WebElement checkbox_Branch_Id;

    @FindBy(xpath = "//span[text()='Transaction Status']/preceding-sibling::input")
    public static WebElement checkbox_Transaction_Status;

    @FindBy(xpath = "//span[text()='Counterparty Name']/preceding-sibling::input")
    public static WebElement checkbox_Beneficiary_Customer;

    @FindBy(xpath = "//span[text()='Origination Date']/preceding-sibling::input")
    public static WebElement checkbox_Origination_Date;

    @FindBy(xpath = "//span[text()='Base Amount']/preceding-sibling::input")
    public static WebElement checkbox_Base_Amount;

    @FindBy(xpath = "//span[text()='Originator']/preceding-sibling::input")
    public static WebElement checkbox_Originator;

    @FindBy(xpath = "//span[text()='Originating Bank']/preceding-sibling::input")
    public static WebElement checkbox_OriginatingBank;

    @FindBy(xpath = "//span[text()='Beneficiary']/preceding-sibling::input")
    public static WebElement checkbox_Beneficiary;

    @FindBy(xpath = "//span[text()='Debit/Credit']/preceding-sibling::input")
    public static WebElement checkbox_CreditDebit;

    @FindBy(xpath = "//span[text()='Transaction Channel']/preceding-sibling::input")
    public static WebElement checkbox_Transaction_Channel;

    /******************************** Dropdown (Dropdown tag name will be <select>) **********************************/
    @FindBy(name = "CREDIT_DEBIT_CODE")
    public static WebElement dropdown_Debit_Credit;

    @FindBy(xpath = ".//*[contains(@id,'TransactionChannel')]//li[text()='INBRANCH']")
    public static WebElement dropdown_Transaction_channel_InBranch;

    @FindBy(xpath = ".//*[contains(@id,'TransactionChannel')]//li[text()='SWIFT']")
    public static WebElement dropdown_Transaction_channel_SWIFT;

    @FindBy(xpath = ".//*[contains(@id,'Currency')]//li[text()='Pound Sterling']")
    public static WebElement dropdown_Orgnial_Currency_GBP;

    @FindBy(xpath = ".//*[contains(@id,'TransactionType')]//li[text()='Electronic Transfer']")
    public static WebElement dropdown_TransactionType_ElectronicTransafer;

    @FindBy(xpath = ".//*[contains(@id,'TransactionType')]//li[text()='Cash']")
    public static WebElement dropdown_TransactionType_Cash;

    @FindBy(xpath = ".//*[contains(@id,'TransactionType')]//li[text()='Currency']")
    public static WebElement dropdown_TransactionType_Currency;

    /*************************************** Button *******************************************************************/
    @FindBy(id = "clear_spanicon")
    public static WebElement button_Clear;

    @FindBy(id = "Search_spanicon")
    public static WebElement button_Search;

    @FindBy(xpath = ".//a[span='Save View']")
    public static WebElement button_Save_View;

    @FindBy(xpath = ".//a[span='Load View']")
    public static WebElement button_Load_View;

    @FindBy(xpath = ".//a[span='Reset to Default View']")
    public static WebElement button_Default_View;

    @FindBy(xpath = "//a/img[contains(@alt,'Create a new Case')]")
    public static WebElement btn_QuickCreateCaseMenu;

    @FindBy(xpath = "//img[@alt='Create a new Case on this transaction']")
    public static WebElement btn_QuickCreateCaseMenu1;

    @FindBy(xpath = "//span[text()='AML - Manual SAR' and contains(@id,'Txn')]")
    public static WebElement btn_CreateManualSARCase;

    @FindBy(xpath = "//a[@title='Select to hide or show columns']")
    public static WebElement button_plus_minus_columns;

    @FindBy(xpath = "//span/img[@alt='Create an Alert on Transaction']")
    public static WebElement imgbutton_CreateAnAlertOnThisTransaction;

    @FindBy(id = "LBG_EIMBD_TransactionsSearchResultsLBG_EIM_MatchTxnCases2_spanicon")
    public static WebElement btn_LinkTransactionToCurrentCase;

    @FindBy(xpath = "//span/img[@alt='Create a new case on selected Transaction(s)']")
    public static WebElement imgbutton_Link_to_new_case;

    @FindBy(xpath = "//span/img[@alt='Link selected Transaction(s) to an existing case']")
    public static WebElement imgbutton_Link_to_existing_case;

    @FindBy(xpath = "//span/img[@alt='Create a new alert on selected Transaction(s)']")
    public static WebElement imgbutton_Link_to_new_alert;

    @FindBy(xpath = "//span/img[@alt='Link to Current Alert']|//img[contains(@alt,' current alert')]")
    public static WebElement imgbutton_Link_to_current_alert;

    @FindBy(xpath = "//a[contains(@id,'EIMBD_Search_TxnAttributesPartition_1')]")
    public static WebElement plusbutton_Other_Transaction_Attribute;

    /************************************** Table *********************************************************************/
    @FindBy(xpath = ".//table[contains(@id,'TransactionsSearchResults')]")
    public static WebElement table_Transaction_Search_Result_Table;

    @FindBy(xpath = ".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr")
    public static WebElement table_rows_Transaction_Search_Result_Table;

    @FindBy(xpath = ".//table[contains(@id,'TransactionsSearchResults')]/thead//th")
    public static WebElement table_headers_Transaction_Search_Result_Table;

    // Table cells
    @FindBy(xpath = ".//table//td[contains(@class,'TXN_NUM')]/a")
    public static WebElement table_cell_Transaction_Id;

    @FindBy(xpath = ".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class," +
            "'ACCOUNT_SOURCE_REF_ID')]")
    public static WebElement table_cell_Account_Id;

    // ... Other table cells here ...

    // Table columns
    @FindBy(xpath = ".//th[contains(@class,'DEBIT_CREDIT')]")
    public static WebElement table_header_DEBIT_CREDIT;

    // ... Other table columns here ...

    // Links
    @FindBy(xpath = "//a[text()='Cases']")
    public static WebElement link_Cases;

    @FindBy(xpath = "//a[text()='Alerts']")
    public static WebElement link_Alerts;


    @FindBy(id = "LBG_EIMBD_TransactionsSearchResultsLBG_EIM_MatchTxnNewCase1_spanicon")
    public static WebElement btn_Link_to_new_case; //xpath modified by BAE

    @FindBy(id = "LBG_EIMBD_TransactionsSearchResultsLBG_EIM_MatchTxnCases2_spanicon")
    public static WebElement btn_Link_to_current_case;

    @FindBy(id = "LBG_EIMBD_TransactionsSearchResultsLBG_EIM_MatchTxnLinkToCase3_spanicon")
    public static WebElement btn_Link_to_existing_case;

    @FindBy(xpath = "//img[contains(@src,'urrent Case') or contains(@src,'LinkCurrentCases.png')]")
    public static WebElement imgbutton_Link_to_currentcase;

    @FindBy(xpath = "//input[contains(@name,'TXN_NUM')]")
    public static WebElement input_Transaction_Id;

    @FindBy(xpath = "//a[text()='List View']")
    public static WebElement Tab_ListView;

    @FindBy(xpath = "//a[text()='12 Month Customer CB Transaction Dashboard']")
    public static WebElement Tab_12MonthCustomerCBTransactionDashboard;

    @FindBy(xpath = "//*[text()='Run Transactions Volumes and Values Report']")
    public static WebElement Transactions_Volumes_and_Values_Report;

    @FindBy(xpath = "//*[text()='Matching Transactions']")
    public static WebElement Matching_Transactions;

    @FindBy(xpath = "//*[text()='Run Report']")
    public static WebElement button_RunReport;

    @FindBy(xpath = "//td[@class='cell_LBG_EIM_Month']")
    public static WebElement Tabel_Header_Month;

    @FindBy(xpath = "//img[@alt='Export To CSV']")
    public static WebElement Button_Export_CSV;

    @FindBy(xpath = "//a[@title='Select View']")
    public static WebElement Button_Select_view;

    @FindBy(xpath = "(//span[text()='CB Transactions'])[3]")
    public static WebElement Button_CBTransaction;

    @FindBy(xpath = "(//span[text()='CB Transactions'])[2]")
    public static WebElement Button_CBTransaction1;

    @FindBy(xpath = "(//span[text()='Transactions'])[3]")
    public static WebElement Button_Transaction;

    @FindBy(xpath = "(//span[text()='Transactions'])[2]")
    public static WebElement Button_Transaction1;

    @FindBy(xpath = "//*[text()='Today']")
    public static WebElement Today_Button_Calendar;

    @FindBy(xpath = "//a[@title='Expand']//parent::*//*[text()='OTHER TRANSACTION ATTRIBUTES']//parent::*//a")
    public static WebElement plusbutton_OtherTransactionAttributes;

    @FindBy(xpath = "//select[contains(@id,'TxnSearchRegion')]//parent::*//input")
    public static WebElement RegionSelect;

    @FindBy(xpath = "//*[contains(@id,'TransactionsSearch')]//li[text()='DOMESTIC']")
    public static WebElement DomesticSelect;

    @FindBy(xpath = "//select[contains(@id,'TxnSearchSub_instrument')]//parent::*//input")
    public static WebElement LBG_SUB_INSTRUMENT;

    @FindBy(xpath = "//*[contains(@id,'TransactionsSearch')]//li[text()='CASH']")
    public static WebElement LBG_SUB_INSTRUMENT_Cash;

    @FindBy(name = "ORIGINATION_DATE_TO")
    public static WebElement ORG_Date_To;

    @FindBy(xpath = "//a[@title='Expand']//parent::*//*[text()='Supplementary Attributes']//parent::*//a")
    public static WebElement plusbutton_SupplementaryAttributes;

    @FindBy(name = "CURRENCY_CODE_ORIG")
    public static WebElement Select_Currency;

    @FindBy(xpath = "//*[text()='CB Transactions']")
    public static WebElement CBTransaction_DD;

    @FindBy(xpath = "//*[text()='View: Transactions']")
    public static WebElement Transaction_DD;

    @FindBy(xpath = "//*[text()='View: CB Transactions']")
    public static WebElement ViewCBTransaction_DD;

    @FindBy(xpath = "//*[text()='Transactions']")
    public static WebElement SelectTransaction;

    public static String MoveToTransactionName
            = "//table[contains(@id,'TransactionsSearchResults')]//tr[Z]//td[contains(@class,'SOURCE_TXN_NUM')]";

    public static String SelectTransactionName
            = "//table[contains(@id,'TransactionsSearchResults')]//tr[Z]//td[contains(@class,'SOURCE_TXN_NUM')]/a";

    @FindBy(xpath = "//img[@alt='Create a new alert on selected Transaction(s)']")
    public static WebElement createNewAlertFromSelectedTrx;

    @FindBy(xpath = "//img[@alt='Create a new case on selected Transaction(s)']")
    public static WebElement createNewCaseFromSelectedTrx;

    @FindBy(xpath = "//a[@title='Correspondent Banking Transactions']")
    public static WebElement selectCBTrx;

    @FindBy(xpath = "//a[@title='Select Transactions']")
    public static WebElement selectTrx;





}