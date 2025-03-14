package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;


public  class CustomersPage extends CommonNetRevealPage<HomePage> {

    /****************************
     * Input fields
     ************************************************************************/
    @FindBy(xpath = "//input[contains(@name,'CUSTOMER_SOURCE_REF_ID')]")
    public static WebElement inputCustomerId;

    @FindBy(name = "TAX_NUMBER")
    public static WebElement inputTaxNumber;

    @FindBy(name = "RELATIONSHIP_MANAGER")
    public static WebElement inputRelationshipManager;

    @FindBy(name = "CS_ASSOCIATED_RESPONDENT_ID")
    public static WebElement input_Associated_RespondentID;

    @FindBy(name = "CUSTOMER_NAME")
    public static WebElement inputCustomerName;

    @FindBy(name = "BRANCH_NAME")
    public static WebElement inputBranchName;

    @FindBy(name = "SORT_CODE")
    public static WebElement inputSortCode;

    @FindBy(name = "CS_ASSOCIATED_RESPONDENT_NAME")
    public static WebElement input_Associated_Respondent_Name;

    // Supplementary Attributes
    @FindBy(name = "CUSTOMER_SEGMENT")
    public static WebElement inputCustomerSegment;

    @FindBy(name = "DATE_OF_BIRTH_FROM")
    public static WebElement inputDateOfBirthFrom;

    @FindBy(name = "DATE_OF_BIRTH_TO")
    public static WebElement inputDateOfBirthTo;

    @FindBy(name = "OCCUPATION")
    public static WebElement inputOccupation;

    @FindBy(name = "EMPLOYER_NAME")
    public static WebElement input_EMPLOYER_NAME;

    @FindBy(name = "REGISTERED_NUMBER")
    public static WebElement input_Company_Reg_No;

    @FindBy(name = "CONCAT_NATIONALITIES")
    public static WebElement inputNationality;

    @FindBy(name = "FIRST_NAME")
    public static WebElement input_Cutomer_First_Name;

    @FindBy(name = "LAST_NAME")
    public static WebElement input_Customer_Last_Name;

    @FindBy(name = "LBG_LEGAL_ENTITY_NUMBER")
    public static WebElement input_Legal_Entity_Number;

    /********************************
     * Drop Down
     *****************************************************************************/

    // Supplementary Attributes
    @FindBy(name = "CUSTOMER_TYPE_CODE")
    public static WebElement dropdownCustomerType;

    @FindBy(name = "RANGE_NAME")
    public static WebElement dropdownCustomerFor;

    @FindBy(name = "ORGUNIT_ID")
    public static WebElement dropdownOrgUnit;

    @FindBy(name = "RISK_SCORE_NAME")
    public static WebElement dropdownCddRisk;

    @FindBy(name = "CUSTOMER_CATEGORY_CODE")
    public static WebElement dropdownCustomerCategory;

    // CDD/KYC Risk Attributes
    @FindBy(name = "PEP_FLAG")
    public static WebElement dropdownPep;

    @FindBy(name = "ON_OTHER_WATCH_LIST_FLAG")
    public static WebElement dropdownOnOtherWatchlist;

    @FindBy(name = "SANCTIONED_FLAG")
    public static WebElement dropdownSanctioned;

    @FindBy(name = "BANKRUPT_FLAG")
    public static WebElement dropdownBankrupt;

    // list dropdown
    @FindBy(xpath = "//*[@id='LBG_EIM_ListCustomersMatchingAML_SA_CustomerSearchBOCreateCaseOneClickLBG_EIM_MatchingCustomers_CustomerSearchBOCreateCase20_spanicon']")
    public static WebElement listDropdownAmlSuspiciousActivity;

    /*******************************
     * Check Box
     *****************************************************************************/

    @FindBy(name = "LBG_ADVERSE_MEDIA")
    public static WebElement checkbox_Adverse_Media;

    @FindBy(xpath = "//input[@name='EMPLOYEE_FLAG']")
    public static WebElement checkboxOnlyIncludeEmployees;

    @FindBy(name = "checkedRow2923")
    public static WebElement check_Customer_Box;

    @FindBy(xpath = "//span[contains(@id,'ListCustomersMatchingEIM')]/img[contains(@src,'LinkNewCases.png')]")
    public static WebElement create_Case_Icon;

    @FindBy(xpath = "//label[text()='Select All']")
    public static WebElement selectAll;

    /****************************
     * Button
     ***********************************************************************************/

    @FindBy(xpath = "//span/img[@alt='Create an Alert on this customer']")
    public static WebElement buttonCreateNewAlertOnCustomer;

    @FindBy(xpath = "//span/img[@alt='Create a new case on customer']")
    public static WebElement buttonCreateNewCaseOnCustomer;

    @FindBy(xpath = "//*[@id='LBG_CustAccountCasesPersonal_1LBG_EIM_SubjectCaseListAddCase_1_12_spanicon']/img")
    public static WebElement btn_create_New_Case_On_Customer1;

    @FindBy(id = "clear_spanicon")
    public static WebElement buttonClear;

    @FindBy(xpath = "//*[text()='Search']")
    public static WebElement buttonSearch;

    @FindBy(xpath = "//*[@alt='View Full Details']")
    public static WebElement buttonViewFullDetails;

    @FindBy(xpath = "//*[@id='back']")
    public static WebElement buttonBack;

    @FindBy(xpath = "//span[text()='+/- Columns']")
    public static WebElement buttonAddRemoveColumns;

    @FindBy(xpath = "//span[text()='CDD Risk']")
    public static WebElement buttonCddRisk;

    @FindBy(xpath = "//span[text()='Customer Category']")
    public static WebElement buttonCustomerCategory;

    @FindBy(xpath = "//button[text()='Done']")
    public static WebElement buttonDone;

    @FindBy(xpath = "//*[@id='topButtons-LBG_EIM_ListCustomersMatching']/div[1]/span[1]/ul/li/span|//img[@alt='Create a new case on customer']")
    public static WebElement imgButtonCreateCaseOnSelectedCustomers;

    @FindBy(xpath = "//a/span/img[@alt='Create Alert on selected customer(s)']")
    public static WebElement imgButtonCreateAlertOnSelectCustomers;

    @FindBy(xpath = "//span/img[@alt='Link selected customer(s) to the current case']")
    public static WebElement imgButtonLinkSelectedCustomersToCurrentCase;

    @FindBy(xpath = "//img[@alt='Link to Current Alert']|//*[text()='Link to Current Alert']")
    public static WebElement imgButtonLinkSelectedCustomersToCurrentAlert;

    @FindBy(xpath = "//span/img[@alt='Link customer(s) to an existing case']")
    public static WebElement imgButtonLinkSelectedCustomersToExistingCase;

    @FindBy(xpath = "*//a[contains(@id,'OtherCustAttributesPartition')]")
    public static WebElement plusButtonSupplementaryAttributes;

    @FindBy(xpath = "*//a[contains(@id,'CDDRiskPartition')]")
    public static WebElement plusButtonCddRiskAttributes;

    /*****************************
     * Tab
     *************************************************************************************/

    @FindBy(xpath = "//li/h3/a[contains(@id,'SearchCustomertab')]")
    public static WebElement tab_Search_Cutomer;

    /**************************************
     * Table
     *************************************************************************/

    @FindBy(xpath = "//table[contains(@id,'CustomersMatching')]//tbody/tr")
    public static WebElement tablerow_Customer;

    @FindBy(xpath = "//td[contains(@class,'CUSTOMER_SOURCE_REF_ID')]")
    public static WebElement tableCellCustomerId;

    @FindBy(xpath = "//td[contains(@class,'TAX_NUMBER')]")
    public static WebElement tableCellTaxNumber;

    @FindBy(xpath = "//td[contains(@class,'CUSTOMER_SEGMENT')]")
    public static WebElement tableCellCustomerSegment;

    @FindBy(xpath = "//td[contains(@class,'CUSTOMER_CATEGORY')]")
    public static WebElement tableCellCustomerCategory;

    @FindBy(xpath = "//td[contains(@class,'RISK_SCORE')]")
    public static WebElement tablecellCddRisk;

    @FindBy(xpath = "//td[contains(@class,'NATIONALITY_1')]")
    public static WebElement tableCellNationality1;

    @FindBy(xpath = "//td[contains(@class,'DATE_OF_BIRTH')]")
    public static WebElement tableCellDateOfBirth;

    @FindBy(xpath = "//td[contains(@class,'OCCUPATION')]")
    public static WebElement tableCellOccupation;

    // @FindBy(xpath = "//td[contains(@class,'check')]")
    // public static WebElement table_column_checkBox;

    @FindBy(xpath = "//th[contains(@class,'CustDiscURN')]/a")
    public static WebElement tableHeaderDisclosureNcaUrn;

    @FindBy(xpath = "//td[contains(@class,'Counterparty')]/a")
    public static WebElement tableCounterpartyName;

    /***************************************
     * Link
     **************************************************************************/

    @FindBy(xpath = "//span[contains(@class,'branchName')]//b")
    public static WebElement linkBranchName;

    @FindBy(xpath = "//span[contains(@class,'relManager')]//b")
    public static WebElement linkRelationshipManagerName;

    @FindBy(xpath = "//span[contains(@class,'EmployeeYesNo')]//b")
    public static WebElement linkEmployeeFlag;

    @FindBy(xpath = "//*[text()='Content']")
    public static WebElement linkContent;

    @FindBy(xpath = "//li[a='Disclosures']/a")
    public static WebElement linkDisclosures;

    @FindBy(xpath = "//a[text()='CDD/KYC Risk Factors']")
    public static WebElement linkCddKycTab;

// public static static By edit_Input_Number=By.id("EIM_EditPassport_4__EIM_AddPassport_Number_5");
//	public static static By edit_ddn_CountryOfIssue=By.id("EIM_EditPassport_4__COUNTRYOFISSUE");
// public static static By Btn_AddPassport_Save=By.id("EIM_AddPassport_2EIM_CreateAssociatedInfoStep2_141_spanicon");

    @FindBy(xpath = "//a[@title='Add Address']")
    public static WebElement buttonAddAddress;

    // public static static By Btn_AddAddress_Save=By.xpath("//a[@title='Save']//span");
    @FindBy(xpath = "//span[text()='Copy']")
    public static WebElement buttonCopy;

    @FindBy(xpath = "//a[@id='LBG_EIM_AssocInfo_TreeViewEIM_AssocInfo_AddPhoneNoItem_1EIM_AssocInfo_AddInfoItem_17']")
    public static WebElement buttonAddPhoneNumber;

    @FindBy(xpath = "//span[@class='ab-icon ab-icon-arrow-left']")
    public static WebElement backArrow;

    @FindBy(xpath = "//a[text()='Subjects']")
    public static WebElement subject;

    @FindBy(id = "ab-notification-description")
    public static WebElement errorMessage;

    @FindBy(xpath = "//span[@title='Go To Next Page']")
    public static WebElement btn_NextPage;

    @FindBy(xpath = "//div[contains(@id,'Passport')]//a[@title='Save']")
    public static WebElement buttonPassportSave;

    @FindBy(xpath = "//div[contains(@id,'OtherSt')]//a[@title='Save']")
    public static WebElement buttonOtherStandardSave;

    @FindBy(xpath = "//a[text()='Associated Information']")
    public static WebElement tabAssociatedInformation;

    @FindBy(xpath = "//a[text()='Biographical Summary']")
    public static WebElement tabBiographicalSummary;

    @FindBy(xpath = "//div[@id='dAddresses']//div//a")
    public static WebElement addressTreeView;

    @FindBy(xpath = "//div[contains(@id,'AssociatedInformation')]//a[@title='Save']")
    public static WebElement editSave;

    @FindBy(xpath = "//div[@id='dAddresses']//img")
    public static WebElement editAddress;

    @FindBy(xpath = "//input[@name='ADDRESSLINE1']")
    public static WebElement editAddressLine1;

    @FindBy(xpath = "//select[@name='ADDRESS_TYPE_CODE']")
    public static WebElement editType;

    @FindBy(xpath = "//select[@name='ADDRESS_TYPE_CODE']//option[@selected]")
    public static WebElement editTypeSelected;

    @FindBy(xpath = "//select[@name='CURRENTADDRESS']//option[@selected]")
    public static WebElement editCurrentAddressSelected;

    @FindBy(xpath = "//span[text()=\"Delete\"]")
    public static WebElement editDelete;

    @FindBy(xpath = "//div[@id='dEmail Addresses']//img")
    public static WebElement editEmail;

    // public static static By Email_Save=By.xpath("//div[contains(@id,'NewAssociatedInformationEmail')]//span[text()=\"Save\"]");
    @FindBy(xpath = "//div[@id='dPhones']//img")
    public static WebElement editPhone;

    @FindBy(xpath = "//a[@id='popup_LBG_EIM_AssocInfo_PhoneNodebranch0__LBG_EIM_NODETITLE__LBG_EIM_EditAssociatedInformationPhoneNumber_4']")
    public static WebElement Edit_Number;

    @FindBy(xpath = "//div[@id='dPhones']//div//a")
    public static WebElement phoneTreeView;

    @FindBy(xpath = "//a[@id='popup_LBG_EIM_CustomerAssociatedCustomersrow0__EIM_CusAssocCus_LinkedAs_1__LBG_EIM_ChangeCustomerToCustomerAssociation']//img[@alt='Related as']")
    public static WebElement Edit_relatedas;

    @FindBy(xpath = "//div[@id='dEmail Addresses']//div//a")
    public static WebElement emailTreeView;

    @FindBy(xpath = "//td[@data-smt='{collapsed=false, collapsible=false, direction=standard, collapsibleClass=opened_horizontal}'][2]")
    public static WebElement disclosurestep4;

    @FindBy(xpath = "//span[@class='cs-icon cs-icon-delete']|//button[@title='Close']")
    public static WebElement linkClose;

    @FindBy(xpath = "//span[text()=\"Email Address\"]")
    public static WebElement linkAddEmail;

    @FindBy(xpath = "//span[text()='Other (Standard)']")
    public static WebElement linkAddOtherStandard;

    @FindBy(xpath = "//span[text()='Other Identification']")
    public static WebElement linkAddOtherIdentification;

    @FindBy(xpath = "//a[@title='Add Passport Details']")
    public static WebElement linkAddPassport;

    @FindBy(id = "LBG_EIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem_11_spanicon")
    public static WebElement imgAddItem;

    @FindBy(xpath = "//div[@id='dOther Identification']//img")
    public static WebElement imgOtherIdentification;

    @FindBy(xpath = "//a[contains(@id,'EditPassport')]")
    public static WebElement imgEditPassport;

    @FindBy(xpath = "//table[contains(@id,'LBG_EIM_CaseAssociatedCustomers_interactiveListTable')]//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]")
    public static WebElement listCustomersName;

    @FindBy(xpath = "//table[@id='LBG_EIM__SearchCustomer_SearchResult_interactiveListTable']//tbody//tr//td[2]/a")
    public static WebElement tableCellSelectCustomer;

    @FindBy(xpath = "//div[@id='dPassports']//a")
    public static WebElement treeViewPassport;

    @FindBy(xpath = "//input[@name='ADDRESSLINE1']")
    public static WebElement inputAddressLine1;

    @FindBy(xpath = "//input[@name='ADDRESSLINE2']")
    public static WebElement inputAddressLine2;

    @FindBy(xpath = "//input[@name='ADDRESSLINE3']")
    public static WebElement inputAddAddressLine3;

    @FindBy(xpath = "//input[@name='CITY']")
    public static WebElement inputState;

    @FindBy(xpath = "//input[@name='NUMBERID']")
    public static WebElement inputNumber;

    @FindBy(xpath = "//input[@name='ZIP']")
    public static WebElement inputZip;

    @FindBy(xpath = "//input[@name='VALID_FROM']")
    public static WebElement inputFrom;

    @FindBy(xpath = "//input[@name='VALID_TO']")
    public static WebElement inputTo;

    @FindBy(xpath = "//input[@name='EMAIL']")
    public static WebElement inputEmail;

    @FindBy(xpath = "//input[contains(@id,'Value')]")
    public static WebElement inputInformationValue; // updated on 24/08/2022

    @FindBy(xpath = "//input[@name='ID_NUMBER']")
    public static WebElement inputIdNumber;

    @FindBy(xpath = "//textarea[@name='ID_DETAILS']")
    public static WebElement inputIdDetails;

    @FindBy(xpath = "//input[@name='PHONENUMBER']")
    public static WebElement inputPhoneNumber;

    @FindBy(xpath = "//input[@name='VALID_FROM']")
    public static WebElement inputValidFrom;

    @FindBy(xpath = "//input[@name='VALID_TO']")
    public static WebElement inputValidTo;

    @FindBy(xpath = "//input[@name='TRADE_TIMESTAMP_FROM']")
    public static WebElement inputTradeTimestampFrom;

    @FindBy(xpath = "//input[@name='TRADE_TIMESTAMP_TO']")
    public static WebElement inputTradeTimestampTo;

    @FindBy(xpath = "//input[@name='SETTLEMENT_DATE_FROM']")
    public static WebElement inputSettlementDateFrom;

    @FindBy(xpath = "//input[@name='SETTLEMENT_DATE_TO']")
    public static WebElement inputSettlementDateTo;

    @FindBy(xpath = "//select[@name='COUNTRYOFISSUE']")
    public static WebElement dropdownCountryOfIssue;

    @FindBy(xpath = "//select[@name='CONSENT']")
    public static WebElement dropdownConsent;

    @FindBy(xpath = "//select[@name='ADDRESS_TYPE_CODE']")
    public static WebElement dropdownAddAddressType;

    @FindBy(xpath = "//select[@name='CURRENTADDRESS']")
    public static WebElement dropdownCurrentAddress;

    @FindBy(xpath = "//select[@name='CURRENT_EMAIL_FLAG']")
    public static WebElement dropdown_CurrentAddressEmail;

    @FindBy(xpath = "//select[@name='EMAIL_TYPE']")
    public static WebElement dropdownEmailType;

    @FindBy(xpath = "//select[@name='STYPE']")
    public static WebElement dropdownInformationType;

    @FindBy(xpath = "//select[@name='ID_TYPE']")
    public static WebElement dropdownIdType;

    @FindBy(xpath = "//select[contains(@name,'COUNTRY')]//option[@selected='selected']")
    public static WebElement editDropdownCountryOfIssueSelected;

    @FindBy(xpath = "//select[@id='LBG_EIM_NewAssociatedInformationPhoneNumber_2__BUSINESSUSE']")
    public static WebElement dropdownNumPersonalBusiness;

    @FindBy(xpath = "//select[@id='LBG_EIM_EditAssociatedInformationPhoneNumber_4__BUSINESSUSE']")
    public static WebElement dropdown_edit_perBus;

    @FindBy(xpath = "//select[@name='PHONETYPE']")
    public static WebElement dropdownEditNumberType;

    @FindBy(xpath = "//select[@id='LBG_EIM_ChangeCustomerToCustomerAssociation__RELATED_AS']")
    public static WebElement dropdown_relatedas;

    @FindBy(xpath = "//select[@name='BUSINESSUSE']//option[@selected]")
    public static WebElement PersonalorBusiness_Selected;

    @FindBy(xpath = "//select[@name='PHONETYPE']//option[@selected]")
    public static WebElement numberTypeSelected;

    @FindBy(xpath = "//label[text()='Nationality']//parent::span//following-sibling::span//span")
    public static WebElement labelNationality;

    @FindBy(xpath = "//label[text()='Select All']")
    public static WebElement checkboxCustomerAll;

    @FindBy(xpath = "/html[1]/body[1]/table[1]/tbody[1]/tr[3]/td[1]/div[1]/div[2]/div[1]/div[1]/div[2]/div[1]/form[1]/div[1]/div[4]/table[1]/tbody[1]/tr[1]/td[4]/a[1]")
    public static WebElement Table_cust1;

    @FindBy(xpath = "/html[1]/body[1]/table[1]/tbody[1]/tr[3]/td[1]/div[1]/div[2]/div[1]/div[1]/div[2]/div[1]/form[1]/div[1]/div[4]/table[1]/tbody[1]/tr[2]/td[4]/a[1]")
    public static WebElement Table_cust2;

    // Updated on 02/09/2022
    @FindBy(xpath = "//span[text()='Driving License']")
    public static WebElement buttonAddDrivingLicense;

    @FindBy(xpath = "//a[@title='Cancel']")
    public static WebElement buttonCancel;

    @FindBy(xpath = "//input[@name='NUMBERID']")
    public static WebElement inputDrivingLicenseNumber;

    @FindBy(xpath = "(//a[contains(@id,'EditOtherStd')]//img)[1]")
    public static WebElement editOtherStandard;

    @FindBy(xpath = "//div[@id='dOther - Standard']//a")
    public static WebElement treeViewOtherStandard;

    @FindBy(xpath = "//div[@id='dDriving Licenses']//img")
    public static WebElement editDrivingLicense;

    @FindBy(xpath = "//div[@id='dDriving Licenses']//div//a")
    public static WebElement drivingLicenceTreeView;

    @FindBy(xpath = "//input[contains(@name,'VAT_NUMBER')]")
    public static WebElement input_VAT_NUMBER;

    @FindBy(xpath = "//td[contains(@class,'check')]//label")
    public static WebElement tableColumnCheckBox; // xpath modified by BAE

    public static By tableColumnCheckbox1 = By.xpath("//td[contains(@class,'check')]//label");

    @FindBy(xpath = "//td[contains(@class,'CUSTOMER_NAME')]/a")
    public static WebElement tableCellCustomerName;

    @FindBy(xpath = "(//*[text()='Save'])[2]")
    public static WebElement editSave1;

    @FindBy(xpath = "(//*[text()='Save'])[3]")
    public static WebElement editSave2;

    @FindBy(xpath = "//span[contains(@id,'SaveAssociatedInformationPhone')] | //span[contains(@id,'_CreateAssociatedInfoStep2')]")
    public static WebElement editPhoneSave;

    @FindBy(xpath = "//select[contains(@name,'COUNTRY')]")
    public static WebElement dropdownNationality;

    @FindBy(xpath = "//span[text()='Entities']//img")
    public static WebElement tabEntities;

    @FindBy(xpath = "//a[text()='Current Alerts']")
    public static WebElement tabCurrentAlerts;

    @FindBy(xpath = "//span[text()='CB Transactions']")
    public static WebElement Tab_CBTransaction;

    @FindBy(xpath = "//a[text()='Alerts *']|//a[@id='LBG_AML_CustomerAlerts_Alerts_1tab']")
    public static WebElement tabAlerts;

    @FindBy(xpath = "//a[text()='Cases *']")
    public static WebElement tabCases;

    @FindBy(xpath = "//a[text()='Trades']")
    public static WebElement Tab_Trades;

    @FindBy(xpath = "//img[@alt='Export to CSV']")
    public static WebElement Btn_ExportToCSU;

    @FindBy(xpath = "//img[@alt='MainActionButton']")
    public static WebElement buttonMainActionButton;

    @FindBy(xpath = "//a[@title='Create an Alert on this customer']")
    public static WebElement buttonCreateAlertOnCustomer;

    // Trade List view

    @FindBy(xpath = "//input[@title='Trade Timestamp From'][@placeHolder='from']")
    public static WebElement filterTradeTimestampFrom;

    @FindBy(xpath = "//input[@title='Trade Timestamp To'][@placeHolder='to']")
    public static WebElement filter_TradeTimestampTo;

    @FindBy(xpath = "//input[@title='Settlement Date From'][@placeHolder='from']")
    public static WebElement filterSettlementDateFrom;

    @FindBy(xpath = "//input[@title='Settlement Date To'][@placeHolder='to']")
    public static WebElement filter_SettlementDateTo;

    @FindBy(xpath = "//td[@class=' TRADE_TIMESTAMP']")
    public static WebElement tableTradeTimestamp;

    @FindBy(xpath = "//td[@class=' SETTLEMENT_DATE']")
    public static WebElement tableSettlementDate;

    @FindBy(xpath = "//table[contains(@id,'ListCustomersMatching_interactiveListTable')]//tr[1]//td[@clASS=' CUSTOMER_NAME']")
    public static WebElement moveToCustomerFromTableTo;

    @FindBy(xpath = "//table[contains(@id,'ListCustomersMatching_interactiveListTable')]//tr[1]//td[@clASS=' CUSTOMER_NAME']/a")
    public static WebElement selectCustomerFromTable;

    @FindBy(xpath = "//a[@id='LBG_EIM_CustAssocSubjectsHeadSubjectstab']")
    public static WebElement subjectTabInCustomerDetail;

    @FindBy(xpath = "//a[@id='EIM_CustSubj_SearchCounterpartiestab']")
    public static WebElement counterpartyTabSelect;

    @FindBy(xpath = "//input[@id='LBG_EIM_CustSubj_SearchCounterparties__LBG_EIM_CustSubj_Counterparty_ID']")
    public static WebElement enterCounterpartyId;

    @FindBy(xpath = "//*[@id='LBG_EIM_CustSubj_SupplementaryAttribs' and @title='Expand']")
    public static WebElement supplementaryAttribute;

    @FindBy(name = "CS_ORGUNIT_CODE")
    public static WebElement selectSupplementaryDropdown;

    @FindBy(xpath = "//*[contains(text(),'System Error! A general error occurred while trying to perform the requested action')]")
    public static WebElement counterpartyErrorText;

    @FindBy(xpath = "(//tr[@role='row' and @class='odd']//*[contains(@class,'check')]//input[@type='checkbox'])[1]")
    public static WebElement selectCustomerCheckBoxOdd;

    @FindBy(xpath = "//img[contains(@alt,'Create Alert on selected customer')]")
    public static WebElement createAlertOnSelecteCustomer;

    @FindBy(xpath = "//img[contains(@alt,'Create Alert on selected Counterparties')]")
    public static WebElement createAlertOnSelectedCp;

    @FindBy(xpath = "//img[contains(@alt,'Create Alert on selected Associated Parties')]")
    public static WebElement createAlertOnAp;

    @FindBy(xpath = "//img[contains(@alt,'Create Alert on selected customer')]")
    public static WebElement createAlertIcon;

    @FindBy(xpath = "(//tr[@role='row' and @class='odd']//*[contains(@class,'check')]//label)[1]")
    public static WebElement selectCustomerByCheckBoxOdd;

    @FindBy(xpath = "//tr[@role='row' and contains(@class,'selected')]//td[contains(@class,'CUSTOMER_NAME')]")
    public static WebElement getCustomerName;

    @FindBy(xpath = "//*[contains(@class,'cs-heading-navigation')]//h1")
    public static WebElement getHeaderDetails;

    @FindBy(xpath = "//tr[@role='row' and contains(@class,'selected')]//td[contains(@class,'ASSOCIATED_PARTY_NAME')]")
    public static WebElement getAssociatedPartyName;

    @FindBy(xpath = "(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//parent::tr//td[contains(@class,' ROW_LOCK')]/img)[X]")
    public static WebElement checkAPlockedState;

    @FindBy(xpath = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//parent::tr//td[contains(@class,' ROW_LOCK')]")
    public static WebElement totalAP;

    @FindBy(xpath = "(//tr[@role='row' and @class='odd']//*[contains(@class,'check')]//label)[X]")
    public static WebElement selectApByCheckboxOdd;

    @FindBy(xpath = "//img[contains(@alt,'Create Alert on selected Associated Parties')]")
    public static WebElement createAlertAp;

    @FindBy(xpath = "(//tr[@class='odd']//*[contains(@class,'checkbox')])[1]")
    public static WebElement selectCp;

    @FindBy(xpath = "(//tr[@class='odd']//*[contains(@class,'checkbox')])[1]")
    public static WebElement selectCounterparty;

    @FindBy(xpath = "(//tr[@class='odd']//*[contains(@class,'Counterparty')]//span)[1]")
    public static WebElement getCpName;

    @FindBy(xpath = "//*[contains(@title,'People and businesses related to the alert')][1]")
    public static WebElement subjectDropdown;


        @FindBy(xpath = "//*[contains(@id,'AssembleViewAlertInformation')]//*[text()='Other Associated Parties']")
        public static WebElement OtherAssociatedParty;

        @FindBy(xpath = "//*[@title='Link another Associated Party']")
        public static WebElement linkAssociatedParty;

        @FindBy(xpath = "//input[contains(@id,'SearchAssocParty_TaxNumber')]")
        public static WebElement searchByTaxNumber;

        @FindBy(xpath = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a")
        public static WebElement linkAp;

        @FindBy(xpath = "//*[contains(@id,'AssembleViewAlertInformation')]//*[text()='Entities']")
        public static WebElement entityDropdown;

        @FindBy(xpath = "//*[contains(@id,'AssembleViewAlertInformation')]//*[text()='Related Alerts']")
        public static WebElement relatedAlerts;

        @FindBy(xpath = "//*[text()='Select All']")
        public static WebElement selectAllAlert;

        @FindBy(xpath = "//a[@class='iconbutton left']//*[text()='Assign']")
        public static WebElement assignButton;

        @FindBy(xpath = "//*[contains(@class,'ALERT_IDENTIFIER')]/a[contains(@title,'Alert Identifier')]")
        public static WebElement selectAlertId;

        public static  String moveAlertId = "//*[contains(@class,'ALERT_IDENTIFIER')]/a[contains(@title,'Alert Identifier')]";
        public static  String scrollToMatchingAlert = "//input[contains(@id,'checkedRow')]";

        @FindBy(xpath = "//*[@title='Assign']")
        public static WebElement assignSearchAlert;

        @FindBy(xpath = "//input[contains(@id,'checkedRow')]//parent::td//label")
        public static WebElement selectMatchingAlert;

        @FindBy(xpath = "//*[contains(text(),'System Error! A general error occurred while trying to perform the requested action')]")
        public static WebElement errorText;

        @FindBy(xpath = "//select[@name='PEP_FLAG']")
        public static WebElement pepFlag;

        @FindBy(xpath = "//select[@name='SANCTIONED_FLAG']")
        public static WebElement sanctionedFlag;

        @FindBy(xpath = "//li/a[text()='Subjects']")
        public static WebElement subjectTab;

        @FindBy(xpath = "//*[contains(text(),'CFG-80017')]")
        public static WebElement lockedCustomerMessage;

        public static  String moveToCustomerDetails = "//table[contains(@id,'ListCustomersMatching_interactiveListTable')]//tr[X]//td[@clASS=' CUSTOMER_NAME']";
        public static  String selectCustomerFromTableToDtls = "//table[contains(@id,'ListCustomersMatching_interactiveListTable')]//tr[X]//td[@clASS=' CUSTOMER_NAME']/a";

        @FindBy(xpath = "//li/a[text()='Content']")
        public static WebElement contentTabSelect;

        @FindBy(xpath = "//li/a[text()='Notes']")
        public static WebElement notesTabSelect;

        @FindBy(xpath = "//img[contains(@alt,'Add a New Note')]")
        public static WebElement addNewNote;

        @FindBy(xpath = "//textarea[contains(@name,'NOTE')]")
        public static WebElement labelFirstRowNote;

        @FindBy(xpath = "//li/a[text()='Customers']")
        public static WebElement customerTab;

        @FindBy(xpath = "//li/a[text()='Summary']")
        public static WebElement summaryTab;

        @FindBy(xpath = "(//td[contains(@class,'SELECT_CUSTOMER')]/a)[1]")
        public static WebElement selectCutomer;

        @FindBy(xpath = "//img[@alt='Link another Customer']")
        public static WebElement linkAnotherCustomer;

        @FindBy(xpath = "//select[contains(@name,'CUSTOMER_CATEGORY_CODE')]")
        public static WebElement selectCategory;

        @FindBy(xpath = "//img[@alt='Create New Alert']")
        public static WebElement createNewAlertImg;

        @FindBy(xpath = "//img[@alt='MainActionButton']")
        public static WebElement customerMainAction;

        @FindBy(xpath = "//*[text()='Link to New Alert']")
        public static WebElement createNewAlertFromMainAction;

        @FindBy(xpath = "(//td[contains(@class,'check')]//label[contains(@for,'checkedRow')])[1]")
        public static WebElement selectCheckBox;

        @FindBy(xpath = "//img[@alt='Create Alert on selected customer(s)']")
        public static WebElement createNewAlertFromSelectedCus;

        @FindBy(xpath = "//img[@alt='Create New Case']")
        public static WebElement createNewCaseImg;

        @FindBy(xpath = "//*[text()='Link to New Case']")
        public static WebElement createNewCaseFromMain;

        @FindBy(xpath = "//img[@alt='Create case on selected customer(s)']")
        public static WebElement createNewCaseFromSelectedCus;

        @FindBy(xpath = "//a[contains(@id,'LBG_AML_CustomerAlerts')]")
        public static WebElement alertTab;

        @FindBy(xpath = "//img[@alt='Create an Alert on this customer']")
        public static WebElement createAlertOnCustomer;

        @FindBy(xpath = "//a[text()='Alerts']")
        public static WebElement alertTabCp;

        @FindBy(xpath = "//img[@alt='Create an Alert on this counterparty']")
        public static WebElement createAlertOnCp;

        @FindBy(xpath = "//img[@alt='Create an Alert on this Account']")
        public static WebElement createAlertOnAccount;

        @FindBy(xpath = "//img[@alt='Create an Alert on Transaction']")
        public static WebElement createAlertOnTRX;

        @FindBy(xpath = "//a[contains(text(),'Cases *')]")
        public static WebElement caseTabCustomer;

        @FindBy(xpath = "//img[@alt='Create a new case on customer']")
        public static WebElement createCaseOnCus;

        @FindBy(xpath = "//a[text()='Cases']")
        public static WebElement caseTab;

        @FindBy(xpath = "//img[@alt='Create a new case on Associated Party']")
        public static WebElement createCaseAp;

        @FindBy(xpath = "//img[@alt='Create a new case on counterparty']")
        public static WebElement createCaseCp;

        @FindBy(xpath = "//img[@alt='Create new case on Account']")
        public static WebElement createCaseAcnt;

        @FindBy(xpath = "//img[@alt='Create a new Case on this transaction']")
        public static WebElement createCaseTrx;

        @FindBy(name = "csr.CUSTOMER_TYPE_CODE")
        public static WebElement customerTypeDropDown;

        @FindBy(xpath = "(//a[text()='Assign to me'])[1]")
        public static WebElement assignToMeLink;

        @FindBy(xpath = "//img[@alt='Related As']")
        public static WebElement relatedAsBubble;

        @FindBy(xpath = "//a[contains(text(),'12 Month Counterparty CB Transaction Dashboard')]")
        public static WebElement twelveMonthsTxnTab;

        @FindBy(xpath = "//*[contains(text(),'has been locked by user')]")
        public static WebElement lockedNotification;


}