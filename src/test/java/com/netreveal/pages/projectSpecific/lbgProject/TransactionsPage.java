package com.netreveal.pages.projectSpecific.lbgProject;



import org.openqa.selenium.By;

//import com.netreveal.resuable.Element;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;

public class TransactionsPage {
	
	/**
	 *This class contains all the objects/locators of  
	 **/
	//label
	public static By label_page_title=By.id("main-content");
	
	/***********************input fields <input>****************************************************************************/
	//TRANSACTION IDENTIFIERS fields
	public static By input_Account_Id=By.name("ACCOUNT_SOURCE_REF_ID");
	public static By input_Transaction_From_Date=By.name("POSTING_DATE_FROM");
	public static By input_Transaction_To_Date=By.name("POSTING_DATE_TO");
	public static By input_Orignation_From_Date=By.name("TXN_DATE_FROM");
	public static By input_Origination_To_Date=By.name("TXN_DATE_TO");
	public static By input_Value_From=By.name("AMOUNT_FROM");
	public static By input_Value_To=By.name("AMOUNT_TO");
	public static By input_Orginating_Customer=By.name("ORIGINATING_CUSTOMER");
	public static By input_Beneficiary_Customer=By.name("BENEFICIARY_NAME");
	//OTHER TRANSACTION ATTRIBUTES fields
	public static By input_Teller_ID=By.name("TELLER_ID");
	public static By input_Branch_Id=By.name("BRANCH_ID");
	public static By input_First_Party_Bank=By.name("ORIGINATING_BANK");
	public static By input_Counter_Party_Bank=By.name("BENEFICIARY_BANK");
	public static By input_Transaction_Status=By.name("TXN_STATUS_CODE");
	public static By input_Transaction_Type=By.xpath(".//div[contains(@id,'TransactionType')]");
	//public static By input_Transaction_Type1=By.xpath(".//div[contains(@id,'EIMBD_Search_TransactionType_1_tokenised_dropdown_LBG_EIMBD_TransactionsSearch_select_tokenised_chosen')]");
public static By input_Transaction_Type1=By.id("EIMBD_Search_TxnAttributesPartition_1"); //xpath modified by BAE
	public static By input_Original_Currency=By.xpath(".//*[contains(@id,'Currency')]/ul/li/input");
	public static By input_Transaction_Chennal=By.xpath(".//*[contains(@id,'TransactionChannel')]/ul/li/input");
	public static By input_Transaction_Chenna11=By.xpath(".//*[contains(@id,'TransactionChannel')]");

	
	//public static By checkbox_transaction=By.xpath("//td[@class=' check']");
	public static By checkbox_transaction=By.xpath("//td/input[@type='checkbox']"); //xpath modified by BAE
	public static By checkbox_Teller_Id=By.xpath("//span[text()='Teller ID']/preceding-sibling::input");
	public static By checkbox_Original_Currency=By.xpath("//span[text()='Original Currency']/preceding-sibling::input");
	public static By checkbox_Branch_Id=By.xpath("//span[text()='Branch Sort Code']/preceding-sibling::input");
	public static By checkbox_Transaction_Status=By.xpath("//span[text()='Transaction Status']/preceding-sibling::input");
	public static By checkbox_Beneficiary_Customer=By.xpath("//span[text()='Counterparty Name']/preceding-sibling::input");
	public static By checkbox_Origination_Date=By.xpath("//span[text()='Origination Date']/preceding-sibling::input");
	public static By checkbox_Base_Amount=By.xpath("//span[text()='Base Amount']/preceding-sibling::input");
	public static By checkbox_Originator=By.xpath("//span[text()='Originator']/preceding-sibling::input");
	public static By checkbox_OriginatingBank=By.xpath("//span[text()='Originating Bank']/preceding-sibling::input");
	public static By checkbox_Beneficiary=By.xpath("//span[text()='Beneficiary']/preceding-sibling::input");
	public static By checkbox_CreditDebit=By.xpath("//span[text()='Debit/Credit']/preceding-sibling::input");
public static By checkbox_Transaction_Channel=By.xpath("//span[text()='Transaction Channel']/preceding-sibling::input"); //new xpath added by BAE
	/***************************************Drop Down (Drowdown tag  name will be <select>)**********************************/
	public static By dropdown_Debit_Credit=By.name("CREDIT_DEBIT_CODE");
	public static By dropdown_Transaction_channel_InBranch=By.xpath(".//*[contains(@id,'TransactionChannel')]//li[text()='INBRANCH']");
	public static By dropdown_Transaction_channel_SWIFT=By.xpath(".//*[contains(@id,'TransactionChannel')]//li[text()='SWIFT']");
	
	public static By dropdown_Orgnial_Currency_GBP=By.xpath(".//*[contains(@id,'Currency')]//li[text()='Pound Sterling']");
	public static By dropdown_TransactionType_ElectronicTransafer=By.xpath(".//*[contains(@id,'TransactionType')]//li[text()='Electronic Transfer']");
	public static By dropdown_TransactionType_Cash=By.xpath(".//*[contains(@id,'TransactionType')]//li[text()='Cash']");
	public static By dropdown_TransactionType_Currency=By.xpath(".//*[contains(@id,'TransactionType')]//li[text()='Currency']");
	/***************************************Button***************************************************************************/
	public static By button_Clear=By.id("clear_spanicon");
	public static By button_Search=By.id("Search_spanicon");
	public static By button_Save_View=By.xpath(".//a[span='Save View']");
	public static By button_Load_View=By.xpath(".//a[span='Load View']");
	public static By button_Default_View=By.xpath(".//a[span='Reset to Default View']");
	public static By btn_QuickCreateCaseMenu = By.xpath("//a/img[contains(@alt,'Create a new Case')]");
	public static By btn_QuickCreateCaseMenu1 = By.xpath("//img[@alt='Create a new Case on this transaction']");

    public static By btn_CreateManualSARCase = By.xpath("//span[text()='AML - Manual SAR' and contains(@id,'Txn')]");
	//public static By button_plus_minus_columns=By.xpath(".//a[span='+/- Columns']");
	public static By button_plus_minus_columns=By.xpath("//a[@title='Select to hide or show columns']"); //xpath modified by BAE
	public static By imgbutton_CreateAnAlertOnThisTransaction=By.xpath("//span/img[@alt='Create an Alert on Transaction']");
	
	public static By btn_LinkTransactionToCurrentCase = By.id("LBG_EIMBD_TransactionsSearchResultsLBG_EIM_MatchTxnCases2_spanicon");
	
	public static By imgbutton_Link_to_new_case=By.xpath("//span/img[@alt='Create a new case on selected Transaction(s)']");
	public static By imgbutton_Link_to_existing_case=By.xpath("//span/img[@alt='Link selected Transaction(s) to an existing case']");
	public static By imgbutton_Link_to_new_alert=By.xpath("//span/img[@alt='Create a new alert on selected Transaction(s)']");
	public static By imgbutton_Link_to_current_alert=By.xpath("//span/img[@alt='Link to Current Alert']|//img[contains(@alt,' current alert')]");
	public static By plusbutton_Other_Transaction_Attribute=By.xpath("//a[contains(@id,'EIMBD_Search_TxnAttributesPartition_1')]");
	/**************************************Table****************************************************************************/
	public static By table_Transaction_Search_Result_Table=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]");
	public static By table_rows_Transaction_Search_Result_Table=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr");
	public static By table_headers_Transaction_Search_Result_Table=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]/thead//th");
	//Table cells
	public static By table_cell_Transaction_Id=By.xpath(".//table//td[contains(@class,'TXN_NUM')]/a");
	public static By table_cell_Account_Id=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]");
	public static By table_cell_Credit_Debit=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'DEBIT_CREDIT')]");
	public static By table_cell_Base_Amount=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,' AMOUNT')]");
	public static By table_cell_Transaction_Type=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'TXN_TYPE_DESC')]");
	public static By table_cell_Transaction_Chennal=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'TXN_CHANNEL_DESC')]");
	public static By table_cell_First_Party_Name=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'ORIGINATING_CUSTOMER')]");
	public static By table_cell_First_Party_Bank=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'ORIGINATING_BANK')]");
	public static By table_cell_Beneficiary_Customer_Name=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'BENEFICIARY_NAME')]");
	public static By table_cell_Counter_Party_Bank=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'BENEFICIARY_BANK')]");
	public static By table_cell_Description=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'MENTION')]");
	public static By table_cell_Orgin_Amount=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'AMOUNT_ORIG')]");
	public static By table_cell_BRANCH_ID=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'BRANCH_ID')]");
	public static By table_cell_CARD_ID=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'CARD_ID')]");
	public static By table_cell_CURRENCY=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'CURRENCY')]");
	public static By table_cell_CURRENCY_ORIG=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'CURRENCY_ORIG')]");
	public static By table_cell_DEVICE_ID=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'DEVICE_ID')]");
	public static By table_cell_INSTRUMENT_Type=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'INSTRUMENT')]");
	public static By table_cell_ORG_UNIT=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'ORG_UNIT_CODE')]");
	public static By table_cell_POSTING_DATE=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'POSTING_DATE')]");
	public static By table_cell_SCOPE=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'SCOPE')]");
	public static By table_cell_TELLER_ID=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'TELLER_ID')]");
	public static By table_cell_ORIGINATION_DATE=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'ORIGINATION_DATE')]");
	public static By table_cell_LOCATION=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'TRANSACTION_LOCATION')]");
	public static By table_cell_SOURCE_SYSTEM=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'SOURCE_SYSTEM_CODE')]");
	public static By table_cell_Transaction_STATUS=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'TXN_STATUS_CODE')]");
	//public static By table_cell_Transaction_DATE=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'POSTING_DATE')]");
	public static By table_cell_Transaction_DATE=By.xpath(".//table[contains(@id,'TransactionsSearchResults')]//tbody/tr/td[contains(@class,'TRANSACTION_DATE')]"); //xpath modified by BAE
	//columns
	public static By table_header_DEBIT_CREDIT=By.xpath(".//th[contains(@class,'DEBIT_CREDIT')]");
	public static By table_header_BRANCH_sortcode=By.xpath(".//th[contains(@class,'BRANCH_ID')]");
	public static By table_header_Beneficiary=By.xpath(".//th[contains(@class,'BENEFICIARY_NAME')]");
	public static By table_header_originator=By.xpath(".//th[contains(@class,'ORIGINATING_CUSTOMER')]|//td[@class='ORIG_NAME sorting_1']");
	public static By table_header_originatingBank=By.xpath(".//th[contains(@class,'ORIGINATING_BANK')]");

	//link
	public static By link_Cases              = By.xpath("//a[text()='Cases']");
	public static By link_Alerts              = By.xpath("//a[text()='Alerts']");

	//public static By btn_Link_to_new_case = By.xpath("//*[@id='LBG_EIMBD_TransactionsSearchResultsLBG_EIM_MatchTxnNewCase1_spanicon']/img");
    public static By btn_Link_to_new_case = By.id("LBG_EIMBD_TransactionsSearchResultsLBG_EIM_MatchTxnNewCase1_spanicon"); //xpath modified by BAE
	public static By btn_Link_to_current_case = By.id("LBG_EIMBD_TransactionsSearchResultsLBG_EIM_MatchTxnCases2_spanicon");
	public static By btn_Link_to_existing_case = By.id("LBG_EIMBD_TransactionsSearchResultsLBG_EIM_MatchTxnLinkToCase3_spanicon");
	public static By imgbutton_Link_to_currentcase=By.xpath("//img[contains(@src,'urrent Case') or contains(@src,'LinkCurrentCases.png')]");
    public static By input_Transaction_Id=By.xpath("//input[contains(@name,'TXN_NUM')]");
    public static By Tab_ListView=By.xpath("//a[text()='List View']");
    public static By Tab_12MonthCustomerCBTransactionDashboard=By.xpath("//a[text()='12 Month Customer CB Transaction Dashboard']");
    public static By  Transactions_Volumes_and_Values_Report=By.xpath("//*[text()='Run Transactions Volumes and Values Report']");
    public static By  Matching_Transactions=By.xpath("//*[text()='Matching Transactions']");
	public static By button_RunReport=By.xpath("//*[text()='Run Report']");
	public static By Tabel_Header_Month=By.xpath("//td[@class='cell_LBG_EIM_Month']");
	public static By Button_Export_CSV=By.xpath("//img[@alt='Export To CSV']");
	public static By Button_Select_view=By.xpath("//a[@title='Select View']");
	public static By Button_CBTransaction=By.xpath("(//span[text()='CB Transactions'])[3]");
	public static By Button_CBTransaction1=By.xpath("(//span[text()='CB Transactions'])[2]");
	public static By Button_Transaction=By.xpath("(//span[text()='Transactions'])[3]");
	public static By Button_Transaction1=By.xpath("(//span[text()='Transactions'])[2]");
	public static By Today_Button_Calendar=By.xpath("//*[text()='Today']");
	public static By plusbutton_OtherTransactionAttributes=By.xpath("//a[@title='Expand']//parent::*//*[text()='OTHER TRANSACTION ATTRIBUTES']//parent::*//a");
	public static By RegionSelect=By.xpath("//select[contains(@id,'TxnSearchRegion')]//parent::*//input");
	public static By DomesticSelect=By.xpath("//*[contains(@id,'TransactionsSearch')]//li[text()='DOMESTIC']");
	public static By LBG_SUB_INSTRUMENT=By.xpath("//select[contains(@id,'TxnSearchSub_instrument')]//parent::*//input");
	public static By LBG_SUB_INSTRUMENT_Cash=By.xpath("//*[contains(@id,'TransactionsSearch')]//li[text()='CASH']");
	public static By ORG_Date_To=By.name("ORIGINATION_DATE_TO");
	public static By plusbutton_SupplementaryAttributes=By.xpath("//a[@title='Expand']//parent::*//*[text()='Supplementary Attributes']//parent::*//a");
	public static By Select_Currency=By.name("CURRENCY_CODE_ORIG");
	public static By CBTransaction_DD=By.xpath("//*[text()='CB Transactions']");
	public static By Transaction_DD=By.xpath("//*[text()='View: Transactions']");
	public static By ViewCBTransaction_DD=By.xpath("//*[text()='View: CB Transactions']");
	public static By SelectTransaction = By.xpath("//*[text()='Transactions']");
	public static String MoveToTransactionName = "//table[contains(@id,'TransactionsSearchResults')]//tr[Z]//td[contains(@class,'SOURCE_TXN_NUM')]";
	public static String SelectTransactionName = "//table[contains(@id,'TransactionsSearchResults')]//tr[Z]//td[contains(@class,'SOURCE_TXN_NUM')]/a";
	public static By createNewAlertFromSelectedTrx=By.xpath("//img[@alt='Create a new alert on selected Transaction(s)']");
	public static By createNewCaseFromSelectedTrx=By.xpath("//img[@alt='Create a new case on selected Transaction(s)']");
	public static By selectCBTrx=By.xpath("//a[@title='Correspondent Banking Transactions']");
	public static By selectTrx=By.xpath("//a[@title='Select Transactions']");
}