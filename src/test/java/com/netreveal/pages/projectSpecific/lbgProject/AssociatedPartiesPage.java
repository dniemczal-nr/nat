package com.netreveal.pages.projectSpecific.lbgProject;



import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.WebElement;

import org.openqa.selenium.support.FindBy;


//import com.netreveal.resuable.Constants;
//import com.netreveal.resuable.Element;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;

public class AssociatedPartiesPage extends CommonNetRevealPage<HomePage> {
	@FindBy(xpath = "//a[text()='Associated Party (Personal) Summary']|//a[text()='Other Associated Parties']")
	public static WebElement tabs_AssociatedParty;

	@FindBy(xpath = "//a[text()='Subjects']")
	public static WebElement tabs_Subject;

	/*****************************************Input Field Objects*******************************************************************/
// Core Attributes input fields
	@FindBy(name = "ASSOCIATED_PARTY_NAME")
	public static WebElement input_Associated_PartyName;

	@FindBy(name = "TAX_NUMBER")
	public static WebElement input_Tax_Number;

	@FindBy(name = "OCCUPATION")
	public static WebElement input_Occupation;

	@FindBy(name = "PRIMARY_ACTIVITY")
	public static WebElement input_Primary_Activity;

	// Supplementary input fields
	@FindBy(name = "PARTY_TYPE_CODE")
	public static WebElement input_Associated_Party_Type;

	@FindBy(name = "PARTY_CATEGORY_CODE")
	public static WebElement input_Category;

	@FindBy(name = "SOURCE_SYSTEM")
	public static WebElement input_Source;

	// CDD/KYC Risk Attributes
	@FindBy(name = "ASSOC_PARTY_SOURCE_OF_FUNDS")
	public static WebElement input_Source_Of_Funds;

	@FindBy(name = "PEP_FLAG")
	public static WebElement input_PEP;

	@FindBy(name = "SANCTIONED_FLAG")
	public static WebElement input_Sanctioned;

	@FindBy(name = "BLACK_LISTED_FLAG")
	public static WebElement input_On_Other_Watch_List;

	@FindBy(name = "BANKRUPT_FLAG")
	public static WebElement input_Bankrupt;

	// Personal associated Party fields
	@FindBy(name = "PERSON_TITLE")
	public static WebElement input_Title;

	@FindBy(name = "FIRSTNAME")
	public static WebElement input_FirstName;

	@FindBy(name = "MIDDLENAME")
	public static WebElement input_MiddleName;

	@FindBy(name = "LASTNAME")
	public static WebElement input_LastName;

	@FindBy(name = "SUFFIX")
	public static WebElement input_Suffix;

	@FindBy(xpath = "//*[@name='OCCUPATION' and contains(@id,'CreateAssociatedParty')]")
	public static WebElement input_AssociatedPartyOccupation;

	@FindBy(xpath = "//*[@name='TAX_NUMBER' and contains(@id,'CreateAssociatedParty')]")
	public static WebElement input_AssociatedParty_TaxNumber;

	@FindBy(xpath = "//*[@name='DATE_OF_BIRTH']")
	public static WebElement input_AssociatedParty_DOB;

	// Corporate
	@FindBy(xpath = "//*[@name='COMPANYNAME' and contains(@id,'AssociatedParty')]")
	public static WebElement input_CompanyName;

	@FindBy(xpath = "//*[@name='PRIMARYACTIVITY']")
	public static WebElement input_AssociatedPartyPrimaryActivity;

	@FindBy(xpath = "//*[@name='DATEOFINCORPORATION' and contains(@id,'AssociatedParty')]")
	public static WebElement input_DateOfIncorporation;

	@FindBy(xpath = "//*[@name='REGISTRATIONNUMBER' and contains(@id,'AssociatedParty')]")
	public static WebElement input_RegisterationNumber;

	@FindBy(xpath = "//*[@name='SECONDARYACTIVITY' and contains(@id,'AssociatedParty')]")
	public static WebElement input_SecondaryActivity;

	@FindBy(xpath = "//*[@name='VAT' and contains(@id,'AssociatedParty')]")
	public static WebElement input_VAT_Number;

	// Button
	@FindBy(xpath = ".//*[@id='EIM_SearchAssocPartyIDPartition']/img[contains(@src,'plus.gif')]")
	public static WebElement plusbutton_CoreAttributes;

	@FindBy(xpath = ".//*[contains(@id,'CDDRiskPartition')]/img[contains(@src,'plus.gif')]")
	public static WebElement plusbutton_CDDKYCRiskAttributes;

	@FindBy(xpath = "//*[@id='LBG_EIM__SearchAssociatedParty_CDDRiskPartition' and contains(@class,'ab-collapse collapsed')]")
	public static WebElement plusbutton_CDDKYCRiskAttributes1;

	@FindBy(id = "clear_spanicon")
	public static WebElement button_Clear;

	@FindBy(id = "Search_spanicon")
	public static WebElement button_Search;

	@FindBy(xpath = "//*[@id='LBG_EIM_AlertSubjects_AssociatedPartiesLBG_EIM_AlertAssocParties_CreateNewParty4_spanicon']/img")
	public static WebElement button_Create_New_AssociatedPArty;

	@FindBy(xpath = "//img[contains(@alt,'Create Associated Party')]")
	public static WebElement button_Create_New_AssociatedPArty1;

	@FindBy(xpath = "//*[@id='LBG_EIM_AlertSubjects_AssociatedPartiesLBG_EIM_AlertAssocParties_CreateNewParty4_dd_icon']")
	public static WebElement button_Create_New_AssociatedPArty2;

	@FindBy(xpath = "//*[@id='topButtons-LBG_EIM_AlertSubjects_AssociatedParties']/div[2]/span/ul/li/span")
	public static WebElement button_Create_New_AssociatedPArty3;

	@FindBy(xpath = "//*[@id='LBG_EIM_AlertSubjects_AssociatedPartiesLBG_EIM_AlertAssocParties_NavigateToSearch_12']")
	public static WebElement button_Create_New_AssociatedPArty_Disabled;

	@FindBy(xpath = "//a[@title='Save']")
	public static WebElement button_Save;

	@FindBy(xpath = "//a[@title='Link another Associated Party' and contains(@class,'disabledButton')]")
	public static WebElement button_Save_Disbled;

	@FindBy(xpath = "//img[contains(@src,'Copy')]")
	public static WebElement button_Copy;

	@FindBy(xpath = "//a[span='Delete']")
	public static WebElement button_Delete;

	@FindBy(xpath = ".//a[span='+/- Columns']")
	public static WebElement button_plus_minus_columns;

	@FindBy(xpath = "//*[contains(@id,'EIM_AssociatedPartyManualOnWatchList_EditEIM_AssociatedPartyOnWatchListSave10_spanicon')]")
	public static WebElement button_OnWatchList_Save;

	@FindBy(xpath = "//span[@id='EIM_AssociatedPartyManualSanctionedUpdateEIM_AssociatedPartySanctionedSave10_spanicon']")
	public static WebElement button_Sanctioned_Save;

	@FindBy(id = "LBG_EIM_AssocatedPartyPersCDDRiskFactorsEIM_AssocatedPartyCDDRiskFactors_Save_110")
	public static WebElement button_CDDKYC_Save;

	// Image button
	@FindBy(xpath = "//a[@class='menuClickPoint']/img[@alt='Create Case on selected Associated Parties']")
	public static WebElement imgbutton_Create_Case_FOr_Selected_AssociatedPArty;

	@FindBy(xpath = "//*[@id='LBG_EIM_ListAssociatedPartiesMatchingLBG_EIM_AssociatedParty_CreateCase2_spanicon']/img")
	public static WebElement imgbutton_Create_Case_FOr_Selected_AssociatedPArty1;

	@FindBy(xpath = "//a[@class='menuClickPoint']/img[@alt='Create Alert on selected Associated Parties']")
	public static WebElement imgbutton_Create_Alert_FOr_Selected_AssociatedPArty;

	@FindBy(xpath = "//img[@alt='Link selected Associated Parties to the Current Case']")
	public static WebElement imgbutton_link_to_current_case;

	@FindBy(xpath = "//img[@alt='Link to Current Alert']")
	public static WebElement imgbutton_link_to_current_Alert;

	@FindBy(xpath = "//img[@alt='Link Associated Parties to an existing case']")
	public static WebElement imgbutton_link_to_existing_case;

	@FindBy(xpath = "//span/img[@alt='Create an Alert on this Associated Party']")
	public static WebElement imgbutton_CreateAlertOnThisAssociatedParty;

	@FindBy(xpath = "//*[contains(@id,'AssociatedPartyManualOnWatchList')]")
	public static WebElement imgbutton_On_Other_Watch_List;

	@FindBy(xpath = "//*[contains(@id,'AssociatedPartyManualSanctionedUpdate')]")
	public static WebElement imgbutton_Sanctioned;

	@FindBy(xpath = "//img[@alt='Link another customer']")
	public static WebElement imgbutton_Linkanothercustomer;

	// Links
	@FindBy(xpath = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a")
	public static WebElement link_AssociatedPartyName;

	@FindBy(xpath = "//a[text()='Alerts']")
	public static WebElement link_Alert_tab;

	// Mouse over options
	@FindBy(xpath = "//*[@id='LBG_EIM_Case_OtherAssociatedPartiesEIM_AssociatedParties_CreatePersonal_2LBG_EIM_Case_OtherAssocParties_LinkNewParty1']")
	public static WebElement option_Personal_Associated_Party;

	@FindBy(xpath = "//a[contains(@title,'Create Personal Associated Party') and contains(@id,'CreateNewParty1')]")
	public static WebElement option_Personal_Associated_Party1;

	@FindBy(xpath = "//*[@id='LBG_EIM_AlertSubjects_AssociatedPartiesLBG_EIM_ALertSubject_AddCorporateAPLBG_EIM_AlertAssocParties_CreateNewParty2']")
	public static WebElement option_Corporate_Associated_Party;

	@FindBy(xpath = "//a[span='AML - Suspicious Activity' and contains(@id,'AssociatedParty_CreateCase')]")
	public static WebElement option_Create_Case_AML_Suspicious_Activity;

	@FindBy(xpath = "//a[span='AML - Manual SAR' and contains(@id,'AssociatedParty_CreateCase')]")
	public static WebElement option_Create_Case_AML_ManualSAR;

	@FindBy(xpath = "//a[span='AML - Suspicious Activity' and contains(@id,'AssociatedParty_CreateAlert')]")
	public static WebElement option_Create_Alert_AML_Suspicious_Activity;

	@FindBy(xpath = "//a[span='AML - Manual SAR' and contains(@id,'AssociatedParty_CreateAlert')]")
	public static WebElement option_Create_Alert_AML_ManualSAR;

	// DropDown
	@FindBy(name = "PARTY_TYPE_CODE")
	public static WebElement dropdown_Associated_Party_Type;

	@FindBy(name = "GENDER")
	public static WebElement dropdown_Gender;

	@FindBy(name = "CATEGORY")
	public static WebElement dropdown_category;

	@FindBy(name = "NATIONALITY")
	public static WebElement dropdown_Nationality;

	@FindBy(name = "COUNTRYOFRESIDENCE")
	public static WebElement dropdown_CountryResidense;

	@FindBy(xpath = "//*[@name='COUNTRYOFINCORPORATION' and contains(@id,'AssociatedParty')]")
	public static WebElement dropdown_CountryofIncorporation;

	@FindBy(name = "PARTY_CATEGORY_CODE")
	public static WebElement dropdown_search_category;

	@FindBy(name = "ASSOC_PARTY_BANKRUPT")
	public static WebElement dropdown_Bankrupt; // xpath modified WebElement BAE

	@FindBy(name = "CONNECTED_PARTY_SANCTIONED")
	public static WebElement dropdown_Sanctioned; // xpath modified WebElement BAE

	@FindBy(name = "ASSOC_PARTY_BLACK_LISTED_FLAG")
	public static WebElement dropdown_On_Other_Watch_List; // xpath modified WebElement BAE

	@FindBy(xpath = "//table[@id='LBG_EIM_ListAssociatedPartiesMatching_interactiveListTable']//tbody/tr")
	public static WebElement tablerow_AssociatedParties; // xpath modified WebElement BAE

	@FindBy(xpath = "//td[contains(@class,'TAX_NUMBER')]")
	public static WebElement table_Cell_TaxNumber;

	@FindBy(xpath = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a")
	public static WebElement table_cell_Name;

	public static By table_cell_Name1 = By.xpath("//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a");

	@FindBy(xpath = "//td[contains(@class,'OCCUPATION')]")
	public static WebElement table_cell_occupation;

	@FindBy(xpath = "//td[contains(@class,'PARTY_TYPE')]")
	public static WebElement table_cell_AssociatedPartyType;

	@FindBy(xpath = "//td[contains(@class,'SOURCE')]")
	public static WebElement table_cell_Source; // xpath modified WebElement BAE

	@FindBy(xpath = "//td[contains(@class,'CATEGORY')]")
	public static WebElement table_cell_Category;

	@FindBy(xpath = "//td[contains(@class,'PRIMARY_ACTIVITY')]")
	public static WebElement table_cell_PrimaryActivity;

	@FindBy(xpath = "//td[contains(@class,'BANKRUPT_FLAG')]")
	public static WebElement table_cell_Bankrupt;

	@FindBy(xpath = "//td[contains(@class,'SANCTIONED_FLAG')]")
	public static WebElement table_cell_Sanctioned;

	@FindBy(xpath = "//td[contains(@class,'BLACK_LISTED_FLAG')]")
	public static WebElement table_cell_On_Other_Watchlist;

	@FindBy(xpath = "//td[contains(@class,'PEP_FLAG')]")
	public static WebElement table_cell_PEP;

	@FindBy(xpath = "//td[contains(@class,'SELECT_ASSOC_PARTY')]/a")
	public static WebElement table_cell_Name_Select;

	@FindBy(xpath = "//div[span='New Associated Party (Personal)' ]/span[@class='ui-dialog-title']")
	public static WebElement label_Personal_Associated_Party_popup;

	@FindBy(xpath = "//div[span='New Associated Party (Corporate)' ]/span[@class='ui-dialog-title']")
	public static WebElement label_Corporate_Associated_Party_popup;

	@FindBy(xpath = "//td[contains(@class,'check')]/input")
	public static WebElement checkbox_Associated_Parties;

	@FindBy(xpath = "//span[text()='Bankrupt']/preceding-sibling::input")
	public static WebElement checkbox_Bankrupt;

	@FindBy(xpath = "//span[text()='Sanctioned']/preceding-sibling::input")
	public static WebElement checkbox_Sanctioned;

	@FindBy(xpath = "//span[text()='On Other Watch List']/preceding-sibling::input")
	public static WebElement checkbox_On_Other_Watchlist;

	@FindBy(xpath = "//span[text()='PEP']/preceding-sibling::input")
	public static WebElement checkbox_PEP;

	@FindBy(xpath = "//*[@id='LBG_AML_AssociatedPartySummary_CasesEIM_AssociatedPartyCase_CreateCaseLink_11_dd_icon']")
	public static WebElement createCaseViaDetails_Dropdown;

	@FindBy(xpath = "//*[@id='LBG_AML_AssociatedPartySummary_CasesAML_MANSAR_AssociatedPartyCase_CreateCaseLinkOneClick_1EIM_AssociatedPartyCase_CreateCaseLink_130']")
	public static WebElement createCaseViaDetails_ManualSAR;

	@FindBy(xpath = "/html/body/header/nav/div[1]/h1")
	public static WebElement header_text; // new xpath added WebElement BAE

	@FindBy(xpath = "//span[contains(text(),'Supplementary Attributes')]//preceding-sibling::a")
	public static WebElement plusbutton_SupplementaryAttributes; // xpath modified WebElement BAE on 7/7/2022

	@FindBy(xpath = "//select[@name='ASSOC_PARTY_GENDER']//option[@selected='selected']")
	public static WebElement genderValue;

	@FindBy(xpath = "//select[@name='ASSOC_PARTY_GENDER']")
	public static WebElement dropdown_PartyGender;

	@FindBy(xpath = "//select[@name='ASSOC_PARTY_NATIONALITY']")
	public static WebElement dropdown_Nationality1;

	@FindBy(xpath = "//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a")
	public static WebElement table_AssociatedParty;

	@FindBy(xpath = "(//td[@class='ASSOCIATED_PARTY_NAME sorting_1'])[1]")
	public static WebElement Table_CaseDetail_AssociatedParty_1;

	@FindBy(xpath = "(//td[@class='ASSOCIATED_PARTY_NAME sorting_1'])[2]")
	public static WebElement Table_CaseDetail_AssociatedParty_2;

	@FindBy(xpath = "//select[@name='PHONETYPE']")
	public static WebElement dropdown_NumberType; // updated on 7/7/2022

	@FindBy(xpath = "//input[@id='LBG_EIM_SearchCounterparties__EIM_Counterparty_Name_1']")
	public static WebElement Type_counterpartyName;

	@FindBy(xpath = "/html[1]/body[1]/table[1]/tbody[1]/tr[2]/td[1]/div[1]/div[2]/div[1]/div[1]/div[2]/form[1]/div[1]/table[1]/tbody[1]/tr[1]/td[3]/a[1]/span[1]")
	public static WebElement select_Table_counter_1;

	@FindBy(xpath = "//a[@class='ab-collapse collapsed']")
	public static WebElement Link_plusbutton_SupplementaryAttributes;

	@FindBy(xpath = "//a[text()='Associated Party (Personal) Summary']")
	public static WebElement tab_AssociatedPartySummary;

	@FindBy(xpath = "//div[contains(@class,'success')]")
	public static WebElement label_Sucess_Message;

	@FindBy(xpath = "(//*[@class='left iconButtonDropdown']//a[@title='AML - Suspicious Activity'])[1]")
	public static WebElement ddn_SuspiciousActivity;

	@FindBy(xpath = "//a[@title='Create Case on selected Associated Parties']//img|//a[@title='Create a new case on Associated Party']//img")
	public static WebElement img_NewCase;

	@FindBy(xpath = "//span[@id='LBG_EIM_ListAssociatedPartiesMatchingLBG_EIM_AssociatedParty_CreateAssociatedParty2_spanicon']")
	public static WebElement imgbutton_CreateAssociatedParty; // new xpath added WebElement BAE

	@FindBy(xpath = "//a[contains(@id,'EIM_AssociatedPartyManualPersonaPEP_Edit')]")
	public static WebElement imgbutton_PEP; // new xpath added WebElement BAE

	@FindBy(xpath = "//select[@name='ASSOC_PARTY_PEP_FLAG']")
	public static WebElement dropdown_PEP; // xpath modified WebElement BAE

	@FindBy(xpath = "//span[@id='LBG_EIM_AssociatedPartyManualPersonaPEP_EditLBG_EIM_AssociatedPartyPersonaPEPSave10_spanicon']")
	public static WebElement button_PEP_Save; // new xpath added WebElement BAE

	@FindBy(xpath = "//a//span[text()='Personal']")
	public static WebElement option_PersonalAssociatedParty; // new xpath added WebElement BAE

	@FindBy(xpath = "//a//span[text()='Corporate']")
	public static WebElement option_CorporateAssociatedParty; // new xpath added WebElement BAE

	@FindBy(xpath = "//*[contains(@id,'GoToAlertDetails')]/img")
	public static WebElement currentAlert_dropdown;

	@FindBy(xpath = "//*[@class='ddbutton ']//a[contains(@id,'SubjectsLBG') and contains(@id,'GoToAlertDetails') and contains(@onclick,'submitButton')]")
	public static WebElement currentAlert_subjectLink;

	@FindBy(xpath = "//a[text()='Associated Party (Personal) Summary']|//a[text()='Counterparties']")
	public static WebElement tabs_CounterParty;


		@FindBy(xpath = "//img[@alt='Link Counterparty']")
		public static WebElement link_CounterParty;

		@FindBy(xpath = "(//input[@type='checkbox'])[2]")
		public static WebElement selectCPCheckbox;

		@FindBy(xpath = "//img[@alt='Link to Current Alert']")
		public static WebElement linkTOCurrentAlert;

		@FindBy(xpath = "//a[contains(@id,'AlertCP_MakeMain_')]")
		public static WebElement makeMainCP;

		@FindBy(xpath = "//td[contains(@class,'AlertCP_IsMain')]//*")
		public static WebElement table_IsMainCp;

		@FindBy(xpath = "//li/a[text()='Alerts']")
		public static WebElement alert_Tab;

		@FindBy(xpath = "//img[@alt='Create an Alert on this Associated Party']")
		public static WebElement createAlert_Img;

		@FindBy(xpath = "//img[@alt='Link another customer']")
		public static WebElement linkCustomer;

		@FindBy(xpath = "//input[contains(@name,'ASSOCIATED_PARTY_NAME')]")
		public static WebElement enterAPName;

		@FindBy(xpath = "//li/a[text()='Associated Information']")
		public static WebElement associatedInformationTab;

		@FindBy(xpath = "//img[@alt='PEP']")
		public static WebElement pepImg;

		@FindBy(xpath = "//select[@name='ASSOC_PARTY_PEP_FLAG']")
		public static WebElement inputPEPFlag;

		@FindBy(xpath = "//select[@name='ASSOC_PARTY_PEP_TYPE']")
		public static WebElement inputPEPType;

		@FindBy(name = "ASSOC_PARTY_COMMENT")
		public static WebElement pepComment;

		@FindBy(xpath = "//*[text()='Save']//parent::a[contains(@id,'EIM_AssociatedPartyManualPersonaPEP')]")
		public static WebElement pepSaveBTN;

		@FindBy(xpath = "//input[contains(@name,'ASSOC_PARTY_SOURCE_OF_FUNDS')]")
		public static WebElement sourceOfFund;

		@FindBy(xpath = "//img[@alt='Sanctioned']")
		public static WebElement sanctionedImg;

		@FindBy(name = "CONNECTED_PARTY_SANCTIONED")
		public static WebElement selectSanctionedDropDown;

		@FindBy(xpath = "//*[text()='Save']//parent::a[contains(@id,'AssociatedPartyManualSanctioned')]")
		public static WebElement sanctionSaveBTN;

		@FindBy(xpath = "//img[@alt='On Other Watch List']")
		public static WebElement watchListImg;

		@FindBy(xpath = "//select[@name='ASSOC_PARTY_BLACK_LISTED_FLAG']")
		public static WebElement watchListFlag;

		@FindBy(xpath = "//*[text()='Save']//parent::a[contains(@id,'AssociatedPartyManualOnWatchList')]")
		public static WebElement saveWatchListBTN;

		@FindBy(name = "ASSOC_PARTY_BANKRUPT")
		public static WebElement bankrupt;

		@FindBy(xpath = "//*[text()='Save']//parent::a[contains(@id,'AssocatedPartyPersCDDRiskFactors')]")
		public static WebElement saveKYCCDDButton;

		@FindBy(xpath = "(//td[contains(@class,'SELECT_ASSOC_PARTY')]/a)[1]")
		public static WebElement selectAssoNameFromTable;

		@FindBy(xpath = "//img[@alt='Create Alert on selected Associated Parties']")
		public static WebElement createAlertOnSelectedAP;

		@FindBy(xpath = "//img[@alt='Create Case on selected Associated Parties']")
		public static WebElement createCaseOnSelectedAP;

		@FindBy(xpath = "//a[text()='Other Associated Parties']")
		public static WebElement assosiatedPartyTab;

		@FindBy(xpath = "//a[text()='Customers' and contains(@id,'CaseAssociatedCustomerstab')]")
		public static WebElement customerTab;

		@FindBy(xpath = "//a[text()='Counterparties' and contains(@id,'CaseCounterpartiestab')]")
		public static WebElement counterPartyTab;

		@FindBy(xpath = "//img[@alt='Linked As']")
		public static WebElement makeCustomerAsMainBubble;

		@FindBy(xpath = "//select[@name='PARENT_LINK_CODE']")
		public static WebElement relationshipTypeDropDown;

		@FindBy(xpath = "//img[@alt='Linked As']")
		public static WebElement AssosiatedAsBubble;

		@FindBy(xpath = "//select[@name='LINK_CODE']")
		public static WebElement relatedAsDropdown;

		@FindBy(xpath = "//select[@name='RELATIONSHIP_STATUS']")
		public static WebElement relationshipstatusDropdown;

		@FindBy(xpath = "//a[@title='Save']//span[text()='Save']")
		public static WebElement saverelatedAsDtls;

}
