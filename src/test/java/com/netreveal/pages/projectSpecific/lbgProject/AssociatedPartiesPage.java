package com.netreveal.pages.projectSpecific.lbgProject;



import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

//import com.netreveal.resuable.Constants;
//import com.netreveal.resuable.Element;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;

public class AssociatedPartiesPage {

	//tabs
	public static By tabs_AssociatedParty					=By.xpath("//a[text()='Associated Party (Personal) Summary']|//a[text()='Other Associated Parties']");
    public static By tabs_Subject                           =By.xpath("//a[text()='Subjects']");

/*****************************************Input Field Objects*******************************************************************/	
	//Core Attributes input fields
	public static By input_Associated_PartyName				=By.name("ASSOCIATED_PARTY_NAME");
	public static By input_Tax_Number						=By.name("TAX_NUMBER");
	public static By input_Occupation						=By.name("OCCUPATION");
	public static By input_Primary_Activity					=By.name("PRIMARY_ACTIVITY");
	//supplementary input fields
	public static By input_Associated_Party_Type			=By.name("PARTY_TYPE_CODE");
	public static By input_Category							=By.name("PARTY_CATEGORY_CODE");
	public static By input_Source							=By.name("SOURCE_SYSTEM");
	//CDD/KYC Risk Attributes
	public static By input_Source_Of_Funds= By.name("ASSOC_PARTY_SOURCE_OF_FUNDS"); //new xpath added by BAE
	public static By input_PEP = By.name("PEP_FLAG"); //new xpath added by BAE
	public static By input_Sanctioned						=By.name("SANCTIONED_FLAG");
	public static By input_On_Other_Watch_List				=By.name("BLACK_LISTED_FLAG");			
	public static By input_Bankrupt							=By.name("BANKRUPT_FLAG");
	//Personal associated Part fields
	public static By input_Title							=By.name("PERSON_TITLE");
	public static By input_FirstName						=By.name("FIRSTNAME");
	public static By input_MiddleName						=By.name("MIDDLENAME");
	public static By input_LastName							=By.name("LASTNAME");
	public static By input_Suffix							=By.name("SUFFIX");
	//public static By input_Gender							=By.name("GENDER");
	public static By input_AssociatedPartyOccupation		=By.xpath("//*[@name='OCCUPATION' and contains(@id,'CreateAssociatedParty')]");//see above
	public static By input_AssociatedParty_TaxNumber		=By.xpath("//*[@name='TAX_NUMBER' and contains(@id,'CreateAssociatedParty')]");
	public static By input_AssociatedParty_DOB 				=By.xpath("//*[@name='DATE_OF_BIRTH']");
	//Corporate
	public static By input_CompanyName						=By.xpath("//*[@name='COMPANYNAME' and contains(@id,'AssociatedParty')]");
	public static By input_AssociatedPartyPrimaryActivity	=By.xpath("//*[@name='PRIMARYACTIVITY']");
	public static By input_DateOfIncorporation				=By.xpath("//*[@name='DATEOFINCORPORATION' and contains(@id,'AssociatedParty')]");
	public static By input_RegisterationNumber				=By.xpath("//*[@name='REGISTRATIONNUMBER' and contains(@id,'AssociatedParty')]");
	public static By input_SecondaryActivity				=By.xpath("//*[@name='SECONDARYACTIVITY' and contains(@id,'AssociatedParty')]");
	public static By input_VAT_Number						=By.xpath("//*[@name='VAT' and contains(@id,'AssociatedParty')]");
	
	
	//button

	public static By plusbutton_CoreAttributes				=By.xpath(".//*[@id='EIM_SearchAssocPartyIDPartition']/img[contains(@src,'plus.gif')]");
	//public static By plusbutton_SupplementaryAttributes		=By.xpath("//*[@id='LBG_EIM_SearchAssocPartyAttributesPartition']");
	//public static By plusbutton_CDDKYCRiskAttributes		=By.xpath("//*[@id='LBG_EIM__SearchAssociatedParty_CDDRiskPartition']");
	public static By plusbutton_CDDKYCRiskAttributes = By
			.xpath(".//*[contains(@id,'CDDRiskPartition')]/img[contains(@src,'plus.gif')]"); //xpath modified by BAE
	public static By plusbutton_CDDKYCRiskAttributes1		=By.xpath("//*[@id='LBG_EIM__SearchAssociatedParty_CDDRiskPartition' and contains(@class,'ab-collapse collapsed')]");

	public static By button_Clear							=By.id("clear_spanicon");
	public static By button_Search							=By.id("Search_spanicon");

	public static By button_Create_New_AssociatedPArty		=By.xpath("//*[@id='LBG_EIM_AlertSubjects_AssociatedPartiesLBG_EIM_AlertAssocParties_CreateNewParty4_spanicon']/img");
	public static By button_Create_New_AssociatedPArty1		=By.xpath("//img[contains(@alt,'Create Associated Party')]");

	public static By button_Create_New_AssociatedPArty2		=By.xpath("//*[@id='LBG_EIM_AlertSubjects_AssociatedPartiesLBG_EIM_AlertAssocParties_CreateNewParty4_dd_icon']");

	public static By button_Create_New_AssociatedPArty3		=By.xpath("//*[@id='topButtons-LBG_EIM_AlertSubjects_AssociatedParties']/div[2]/span/ul/li/span");

	
	
	
	public static By button_Create_New_AssociatedPArty_Disabled		=By.xpath("//*[@id='LBG_EIM_AlertSubjects_AssociatedPartiesLBG_EIM_AlertAssocParties_NavigateToSearch_12']");
	
		
	public static By button_Save							=By.xpath("//a[@title='Save']");
	public static By button_Save_Disbled					=By.xpath("//a[@title='Link another Associated Party' and contains(@class,'disabledButton')]");
	public static By button_Copy							=By.xpath("//img[contains(@src,'Copy')]");
	public static By button_Delete							=By.xpath("//a[span='Delete']");
	public static By button_plus_minus_columns				=By.xpath(".//a[span='+/- Columns']");
	public static By button_OnWatchList_Save=By.xpath("//*[contains(@id,'EIM_AssociatedPartyManualOnWatchList_EditEIM_AssociatedPartyOnWatchListSave10_spanicon')]"); //new xpath added by BAE
	public static By button_Sanctioned_Save=By.xpath("//span[@id='EIM_AssociatedPartyManualSanctionedUpdateEIM_AssociatedPartySanctionedSave10_spanicon']"); //new xpath added by BAE
	public static By button_CDDKYC_Save=By.id("LBG_EIM_AssocatedPartyPersCDDRiskFactorsEIM_AssocatedPartyCDDRiskFactors_Save_110"); //new xpath added by BAE
	//image buttom
	public static By imgbutton_Create_Case_FOr_Selected_AssociatedPArty=By.xpath("//a[@class='menuClickPoint']/img[@alt='Create Case on selected Associated Parties']");
	public static By imgbutton_Create_Case_FOr_Selected_AssociatedPArty1=By.xpath("//*[@id='LBG_EIM_ListAssociatedPartiesMatchingLBG_EIM_AssociatedParty_CreateCase2_spanicon']/img");

	public static By imgbutton_Create_Alert_FOr_Selected_AssociatedPArty=By.xpath("//a[@class='menuClickPoint']/img[@alt='Create Alert on selected Associated Parties']");
	public static By imgbutton_link_to_current_case			=By.xpath("//img[@alt='Link selected Associated Parties to the Current Case']");
	public static By imgbutton_link_to_current_Alert		=By.xpath("//img[@alt='Link to Current Alert']");
	public static By imgbutton_link_to_existing_case		=By.xpath("//img[@alt='Link Associated Parties to an existing case']");
	public static By imgbutton_CreateAlertOnThisAssociatedParty=By.xpath("//span/img[@alt='Create an Alert on this Associated Party']");
	
	public static By imgbutton_On_Other_Watch_List = By.xpath("//*[contains(@id,'AssociatedPartyManualOnWatchList')]"); //new xpath added by BAE
	public static By imgbutton_Sanctioned = By.xpath("//*[contains(@id,'AssociatedPartyManualSanctionedUpdate')]"); //new xpath added by BAE
	public static By imgbutton_Linkanothercustomer          =By.xpath("//img[@alt='Link another customer']");
	
	
	
	
	//links
	public static By link_AssociatedPartyName				=By.xpath("//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a");//updated on 25/08/2022
	public static By link_Alert_tab    						=By.xpath("//a[text()='Alerts']");
	
	//mouse over options
	//public static By option_Personal_Associated_Party		=By.xpath("//*[@id='LBG_EIM_AlertSubjects_AssociatedPartiesLBG_EIM_ALertSubject_AddPersonalAPLBG_EIM_AlertAssocParties_CreateNewParty1']");
	public static By option_Personal_Associated_Party		=By.xpath("//*[@id='LBG_EIM_Case_OtherAssociatedPartiesEIM_AssociatedParties_CreatePersonal_2LBG_EIM_Case_OtherAssocParties_LinkNewParty1']");

	public static By option_Personal_Associated_Party1		=By.xpath("//a[contains(@title,'Create Personal Associated Party') and contains(@id,'CreateNewParty1')]");

	public static By option_Corporate_Associated_Party		=By.xpath("//*[@id='LBG_EIM_AlertSubjects_AssociatedPartiesLBG_EIM_ALertSubject_AddCorporateAPLBG_EIM_AlertAssocParties_CreateNewParty2']");
	public static By option_Create_Case_AML_Suspicious_Activity	=By.xpath("//a[span='AML - Suspicious Activity' and contains(@id,'AssociatedParty_CreateCase')]");
	public static By option_Create_Case_AML_ManualSAR	=By.xpath("//a[span='AML - Manual SAR' and contains(@id,'AssociatedParty_CreateCase')]");
	public static By option_Create_Alert_AML_Suspicious_Activity=By.xpath("//a[span='AML - Suspicious Activity' and contains(@id,'AssociatedParty_CreateAlert')]");
	public static By option_Create_Alert_AML_ManualSAR			=By.xpath("//a[span='AML - Manual SAR' and contains(@id,'AssociatedParty_CreateAlert')]");
	
	//DropDown
	public static By dropdown_Associated_Party_Type			=By.name("PARTY_TYPE_CODE");
	public static By dropdown_Gender						=By.name("GENDER");
	public static By dropdown_category						=By.name("CATEGORY");
	public static By dropdown_Nationality					=By.name("NATIONALITY");
	public static By dropdown_CountryResidense				=By.name("COUNTRYOFRESIDENCE");

	public static By dropdown_CountryofIncorporation		=By.xpath("//*[@name='COUNTRYOFINCORPORATION' and contains(@id,'AssociatedParty')]");
	//public static By dropdown_PEP							=By.name("PEP_FLAG");
	public static By dropdown_search_category				=By.name("PARTY_CATEGORY_CODE");
	//public static By dropdown_Bankrupt						=By.name("BANKRUPT_FLAG");
	public static By dropdown_Bankrupt = By.name("ASSOC_PARTY_BANKRUPT"); //xpath modified by BAE
	//public static By dropdown_Sanctioned					=By.name("SANCTIONED_FLAG");
	public static By dropdown_Sanctioned = By.name("CONNECTED_PARTY_SANCTIONED"); //xpath modified by BAE
	//public static By dropdown_On_Other_Watch_List			=By.name("BLACK_LISTED_FLAG");
public static By dropdown_On_Other_Watch_List = By.name("ASSOC_PARTY_BLACK_LISTED_FLAG"); //xpath modified by BAE
	
	//table

	//public static By tablerow_AssociatedParties				=By.xpath("//table[@id='EIM_ListAssociatedPartiesMatching_interactiveListTable']//tbody/tr");
	public static By tablerow_AssociatedParties = By
			.xpath("//table[@id='LBG_EIM_ListAssociatedPartiesMatching_interactiveListTable']//tbody/tr"); //xpath modified by BAE
	public static By table_Cell_TaxNumber					=By.xpath("//td[contains(@class,'TAX_NUMBER')]");
	public static By table_cell_Name						=By.xpath("//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a");
	public static By table_cell_occupation					=By.xpath("//td[contains(@class,'OCCUPATION')]");
	public static By table_cell_AssociatedPartyType			=By.xpath("//td[contains(@class,'PARTY_TYPE')]");
	//public static By table_cell_Source						=By.xpath("//td[contains(@class,'SOURCE_SYSTEM')]");
	public static By table_cell_Source = By.xpath("//td[contains(@class,'SOURCE')]"); //xpath modified by BAE
	public static By table_cell_Category					=By.xpath("//td[contains(@class,'CATEGORY')]");
	public static By table_cell_PrimaryActivity				=By.xpath("//td[contains(@class,'PRIMARY_ACTIVITY')]") ;
	public static By table_cell_Bankrupt					=By.xpath("//td[contains(@class,'BANKRUPT_FLAG')]") ;
	public static By table_cell_Sanctioned					=By.xpath("//td[contains(@class,'SANCTIONED_FLAG')]") ;
	public static By table_cell_On_Other_Watchlist			=By.xpath("//td[contains(@class,'BLACK_LISTED_FLAG')]") ;
	public static By table_cell_PEP							=By.xpath("//td[contains(@class,'PEP_FLAG')]") ;
	public static By table_cell_Name_Select				    =By.xpath("//td[contains(@class,'SELECT_ASSOC_PARTY')]/a");
	
	
	//label

	public static By label_Personal_Associated_Party_popup	=By.xpath("//div[span='New Associated Party (Personal)' ]/span[@class='ui-dialog-title']");

	public static By label_Corporate_Associated_Party_popup	=By.xpath("//div[span='New Associated Party (Corporate)' ]/span[@class='ui-dialog-title']");
	//check box
	public static By checkbox_Associated_Parties			=By.xpath("//td[contains(@class,'check')]/input");
	public static By checkbox_Bankrupt						=By.xpath("//span[text()='Bankrupt']/preceding-sibling::input");
	public static By checkbox_Sanctioned					=By.xpath("//span[text()='Sanctioned']/preceding-sibling::input");

	public static By checkbox_On_Other_Watchlist			=By.xpath("//span[text()='On Other Watch List']/preceding-sibling::input");
	public static By checkbox_PEP							=By.xpath("//span[text()='PEP']/preceding-sibling::input");

//marc

	public static By createCaseViaDetails_Dropdown = By.xpath("//*[@id='LBG_AML_AssociatedPartySummary_CasesEIM_AssociatedPartyCase_CreateCaseLink_11_dd_icon']");

	public static By createCaseViaDetails_ManualSAR = By.xpath("//*[@id='LBG_AML_AssociatedPartySummary_CasesAML_MANSAR_AssociatedPartyCase_CreateCaseLinkOneClick_1EIM_AssociatedPartyCase_CreateCaseLink_130']");

public static By header_text		=By.xpath("/html/body/header/nav/div[1]/h1"); //new xpath added by BAE

//----------------------------------------->Below codes were added due to NCA Changes
//------------------------------------------>Updated by BAE
public static By plusbutton_SupplementaryAttributes = By.xpath("//span[contains(text(),'Supplementary Attributes')]//preceding-sibling::a"); //xpath modified by BAE on 7/7/2022
public static By genderValue=By.xpath("//select[@name='ASSOC_PARTY_GENDER']//option[@selected='selected']");
public static By dropdown_PartyGender=By.xpath("//select[@name='ASSOC_PARTY_GENDER']");
public static By dropdown_Nationality1=By.xpath("//select[@name='ASSOC_PARTY_NATIONALITY']");
public static By table_AssociatedParty=By.xpath("//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a");

public static By Table_CaseDetail_AssociatedParty_1=By.xpath("(//td[@class='ASSOCIATED_PARTY_NAME sorting_1'])[1]");
public static By Table_CaseDetail_AssociatedParty_2=By.xpath("(//td[@class='ASSOCIATED_PARTY_NAME sorting_1'])[2]");

public static By dropdown_NumberType=By.xpath("//select[@name='PHONETYPE']");//updated on 7/7/2022

public static By Type_counterpartyName=By.xpath("//input[@id='LBG_EIM_SearchCounterparties__EIM_Counterparty_Name_1']");
public static By select_Table_counter_1=By.xpath("/html[1]/body[1]/table[1]/tbody[1]/tr[2]/td[1]/div[1]/div[2]/div[1]/div[1]/div[2]/form[1]/div[1]/table[1]/tbody[1]/tr[1]/td[3]/a[1]/span[1]");
public static By Link_plusbutton_SupplementaryAttributes =By.xpath("//a[@class='ab-collapse collapsed']");	
public static By tab_AssociatedPartySummary              =By.xpath("//a[text()='Associated Party (Personal) Summary']");
public static By label_Sucess_Message					=By.xpath("//div[contains(@class,'success')]");
//updated by Tarun Jain 
public static By ddn_SuspiciousActivity=By.xpath("(//*[@class='left iconButtonDropdown']//a[@title='AML - Suspicious Activity'])[1]");
public static By img_NewCase = By.xpath("//a[@title='Create Case on selected Associated Parties']//img|//a[@title='Create a new case on Associated Party']//img");
public static By imgbutton_CreateAssociatedParty = By.xpath("//span[@id='LBG_EIM_ListAssociatedPartiesMatchingLBG_EIM_AssociatedParty_CreateAssociatedParty2_spanicon']"); //new xpath added by BAE
public static By imgbutton_PEP = By.xpath("//a[contains(@id,'EIM_AssociatedPartyManualPersonaPEP_Edit')]"); //new xpath added by BAE
public static By dropdown_PEP = By.xpath("//select[@name='ASSOC_PARTY_PEP_FLAG']"); // xpath modified by BAE
public static By button_PEP_Save=By.xpath("//span[@id='LBG_EIM_AssociatedPartyManualPersonaPEP_EditLBG_EIM_AssociatedPartyPersonaPEPSave10_spanicon']"); //new xpath added by BAE

public static By option_PersonalAssociatedParty = By.xpath("//a//span[text()='Personal']"); //new xpath added by BAE
public static By option_CorporateAssociatedParty = By.xpath("//a//span[text()='Corporate']"); //new xpath added by BAE
public static By currentAlert_dropdown = By.xpath("//*[contains(@id,'GoToAlertDetails')]/img");
public static By currentAlert_subjectLink = By.xpath("//*[@class='ddbutton ']//a[contains(@id,'SubjectsLBG') and contains(@id,'GoToAlertDetails') and contains(@onclick,'submitButton')]");
public static By tabs_CounterParty =By.xpath("//a[text()='Associated Party (Personal) Summary']|//a[text()='Counterparties']");
public static By link_CounterParty = By.xpath("//img[@alt='Link Counterparty']");
public static By selectCPCheckbox= By.xpath("(//input[@type='checkbox'])[2]");
public static By linkTOCurrentAlert = By.xpath("//img[@alt='Link to Current Alert']");
public static By makeMainCP = By.xpath("//a[contains(@id,'AlertCP_MakeMain_')]");
public static By table_IsMainCp = By.xpath("//td[contains(@class,'AlertCP_IsMain')]//*");
public static By alert_Tab=By.xpath("//li/a[text()='Alerts']");
public static By createAlert_Img=By.xpath("//img[@alt='Create an Alert on this Associated Party']");
public static By linkCustomer=By.xpath("//img[@alt='Link another customer']");
public static By enterAPName=By.xpath("//input[contains(@name,'ASSOCIATED_PARTY_NAME')]");
public static By associatedInformationTab=By.xpath("//li/a[text()='Associated Information']");
public static By pepImg=By.xpath("//img[@alt='PEP']");
public static By inputPEPFlag =By.xpath("//select[@name='ASSOC_PARTY_PEP_FLAG']");
public static By inputPEPType =By.xpath("//select[@name='ASSOC_PARTY_PEP_TYPE']");
public static By pepComment=By.name("ASSOC_PARTY_COMMENT");
public static By pepSaveBTN=By.xpath("//*[text()='Save']//parent::a[contains(@id,'EIM_AssociatedPartyManualPersonaPEP')]");
public static By sourceOfFund=By.xpath("//input[contains(@name,'ASSOC_PARTY_SOURCE_OF_FUNDS')]");
public static By sanctionedImg=By.xpath("//img[@alt='Sanctioned']");
public static By selectSanctionedDropDown=By.name("CONNECTED_PARTY_SANCTIONED");
public static By sanctionSaveBTN=By.xpath("//*[text()='Save']//parent::a[contains(@id,'AssociatedPartyManualSanctioned')]");
public static By watchListImg=By.xpath("//img[@alt='On Other Watch List']");
public static By watchListFlag=By.xpath("//select[@name='ASSOC_PARTY_BLACK_LISTED_FLAG']");
public static By saveWatchListBTN =By.xpath("//*[text()='Save']//parent::a[contains(@id,'AssociatedPartyManualOnWatchList')]");
public static By bankrupt=By.name("ASSOC_PARTY_BANKRUPT");
public static By saveKYCCDDButton=By.xpath("//*[text()='Save']//parent::a[contains(@id,'AssocatedPartyPersCDDRiskFactors')]");
public static By selectAssoNameFromTable=By.xpath("(//td[contains(@class,'SELECT_ASSOC_PARTY')]/a)[1]");
public static By createAlertOnSelectedAP=By.xpath("//img[@alt='Create Alert on selected Associated Parties']");
public static By createCaseOnSelectedAP=By.xpath("//img[@alt='Create Case on selected Associated Parties']");
public static By assosiatedPartyTab=By.xpath("//a[text()='Other Associated Parties']");
public static By customerTab=By.xpath("//a[text()='Customers' and contains(@id,'CaseAssociatedCustomerstab')]");
public static By counterPartyTab=By.xpath("//a[text()='Counterparties' and contains(@id,'CaseCounterpartiestab')]");
public static By makeCustomerAsMainBubble=By.xpath("//img[@alt='Linked As']");
public static By relationshipTypeDropDown=By.xpath("//select[@name='PARENT_LINK_CODE']");
public static By AssosiatedAsBubble=By.xpath("//img[@alt='Linked As']");
public static By relatedAsDropdown=By.xpath("//select[@name='LINK_CODE']");
public static By relationshipstatusDropdown=By.xpath("//select[@name='RELATIONSHIP_STATUS']");
public static By saverelatedAsDtls=By.xpath("//a[@title='Save']//span[text()='Save']");

}
