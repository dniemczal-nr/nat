package com.netreveal.pages.projectSpecific.lbgProject;



import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import org.openqa.selenium.support.FindBy;


//import com.netreveal.resuable.Constants;
//import com.netreveal.resuable.Element;


public class AssociatedPartiesPage extends CommonNetRevealPage<HomePage> {
    @FindBy(xpath = "//a[text()='Associated Party (Personal) Summary']|//a[text()='Other Associated Parties']")
    public static WebElement tabAssociatedParty;

    @FindBy(xpath = "//a[text()='Subjects']")
    public static WebElement tabsSubject;

    /*****************************************Input Field Objects*******************************************************************/
// Core Attributes input fields
    @FindBy(name = "ASSOCIATED_PARTY_NAME")
    public static WebElement inputAssociatedPartyName;

    @FindBy(name = "TAX_NUMBER")
    public static WebElement inputTaxNumber;

    @FindBy(name = "OCCUPATION")
    public static WebElement inputOccupation;

    @FindBy(name = "PRIMARY_ACTIVITY")
    public static WebElement inputPrimaryActivity;

    // Supplementary input fields
    @FindBy(name = "PARTY_TYPE_CODE")
    public static WebElement inputAssociatedPartyType;

    @FindBy(name = "PARTY_CATEGORY_CODE")
    public static WebElement inputCategory;

    @FindBy(name = "SOURCE_SYSTEM")
    public static WebElement inputSource;

    // CDD/KYC Risk Attributes
    @FindBy(name = "ASSOC_PARTY_SOURCE_OF_FUNDS")
    public static WebElement inputSourceOfFunds;

    @FindBy(name = "PEP_FLAG")
    public static WebElement inputPep;

    @FindBy(name = "SANCTIONED_FLAG")
    public static WebElement inputSanctioned;

    @FindBy(name = "BLACK_LISTED_FLAG")
    public static WebElement inputOnOtherWatchlist;

    @FindBy(name = "BANKRUPT_FLAG")
    public static WebElement inputBankrupt;

    // Personal associated Party fields
    @FindBy(name = "PERSON_TITLE")
    public static WebElement inputTitle;

    @FindBy(name = "FIRSTNAME")
    public static WebElement inputFirstName;

    @FindBy(name = "MIDDLENAME")
    public static WebElement inputMiddleName;

    @FindBy(name = "LASTNAME")
    public static WebElement inputLastName;

    @FindBy(name = "SUFFIX")
    public static WebElement inputSuffix;

    @FindBy(xpath = "//*[@name='OCCUPATION' and contains(@id,'CreateAssociatedParty')]")
    public static WebElement inputAssociatedPartyOccupation;

    @FindBy(xpath = "//*[@name='TAX_NUMBER' and contains(@id,'CreateAssociatedParty')]")
    public static WebElement inputAssociatedPartyTaxNumber;

    @FindBy(xpath = "//*[@name='DATE_OF_BIRTH']")
    public static WebElement inputAssociatedPartyDob;

    // Corporate
    @FindBy(xpath = "//*[@name='COMPANYNAME' and contains(@id,'AssociatedParty')]")
    public static WebElement inputCompanyName;

    @FindBy(xpath = "//*[@name='PRIMARYACTIVITY']")
    public static WebElement inputAssociatedPartyPrimaryActivity;

    @FindBy(xpath = "//*[@name='DATEOFINCORPORATION' and contains(@id,'AssociatedParty')]")
    public static WebElement inputDateOfIncorporation;

    @FindBy(xpath = "//*[@name='REGISTRATIONNUMBER' and contains(@id,'AssociatedParty')]")
    public static WebElement inputRegistrationNumber;

    @FindBy(xpath = "//*[@name='SECONDARYACTIVITY' and contains(@id,'AssociatedParty')]")
    public static WebElement inputSecondaryActivity;

    @FindBy(xpath = "//*[@name='VAT' and contains(@id,'AssociatedParty')]")
    public static WebElement inputVatNumber;

    // Button
    @FindBy(xpath = ".//*[@id='EIM_SearchAssocPartyIDPartition']/img[contains(@src,'plus.gif')]")
    public static WebElement plusButtonCoreAttributes;

    @FindBy(xpath = ".//*[contains(@id,'CDDRiskPartition')]/img[contains(@src,'plus.gif')]")
    public static WebElement plusButtonCddKycRiskAttributes;

    @FindBy(xpath = "//*[@id='LBG_EIM__SearchAssociatedParty_CDDRiskPartition' and contains(@class,'ab-collapse collapsed')]")
    public static WebElement plusButtonCddKycRiskAttributes1;

    @FindBy(id = "clear_spanicon")
    public static WebElement buttonClear;

    @FindBy(id = "Search_spanicon")
    public static WebElement buttonSearch;

    @FindBy(xpath = "//*[@id='LBG_EIM_AlertSubjects_AssociatedPartiesLBG_EIM_AlertAssocParties_CreateNewParty4_spanicon']/img")
    public static WebElement buttonCreateNewAssociatedParty;

    @FindBy(xpath = "//img[contains(@alt,'Create Associated Party')]")
    public static WebElement buttonCreateNewAssociatedParty1;

    @FindBy(xpath = "//*[@id='LBG_EIM_AlertSubjects_AssociatedPartiesLBG_EIM_AlertAssocParties_CreateNewParty4_dd_icon']")
    public static WebElement buttonCreateNewAssociatedPArty2;

    @FindBy(xpath = "//*[@id='topButtons-LBG_EIM_AlertSubjects_AssociatedParties']/div[2]/span/ul/li/span")
    public static WebElement buttonCreateNewAssociatedPArty3;

    @FindBy(xpath = "//*[@id='LBG_EIM_AlertSubjects_AssociatedPartiesLBG_EIM_AlertAssocParties_NavigateToSearch_12']")
    public static WebElement buttonCreateNewAssociatedPartyDisabled;

    @FindBy(xpath = "//a[@title='Save']")
    public static WebElement buttonSave;

    @FindBy(xpath = "//a[@title='Link another Associated Party' and contains(@class,'disabledButton')]")
    public static WebElement buttonSaveDisabled;

    @FindBy(xpath = "//img[contains(@src,'Copy')]")
    public static WebElement buttonCopy;

    @FindBy(xpath = "//a[span='Delete']")
    public static WebElement buttonDelete;

    @FindBy(xpath = ".//a[span='+/- Columns']")
    public static WebElement buttonPlusMinusColumns;

    @FindBy(xpath = "//*[contains(@id,'EIM_AssociatedPartyManualOnWatchList_EditEIM_AssociatedPartyOnWatchListSave10_spanicon')]")
    public static WebElement buttonOnWatchlistSave;

    @FindBy(xpath = "//span[@id='EIM_AssociatedPartyManualSanctionedUpdateEIM_AssociatedPartySanctionedSave10_spanicon']")
    public static WebElement buttonSanctionedSave;

    @FindBy(id = "LBG_EIM_AssocatedPartyPersCDDRiskFactorsEIM_AssocatedPartyCDDRiskFactors_Save_110")
    public static WebElement buttonCddKycSave;

    // Image button
    @FindBy(xpath = "//a[@class='menuClickPoint']/img[@alt='Create Case on selected Associated Parties']")
    public static WebElement imgButtonCreateCaseForSelectedAssociatedParty;

    @FindBy(xpath = "//*[@id='LBG_EIM_ListAssociatedPartiesMatchingLBG_EIM_AssociatedParty_CreateCase2_spanicon']/img")
    public static WebElement imgButtonCreateCaseForSelectedAssociatedParty1;

    @FindBy(xpath = "//a[@class='menuClickPoint']/img[@alt='Create Alert on selected Associated Parties']")
    public static WebElement imgButtonCreateAlertForSelectedAssociatedParty;

    @FindBy(xpath = "//img[@alt='Link selected Associated Parties to the Current Case']")
    public static WebElement imgButtonLinkToCurrentCase;

    @FindBy(xpath = "//img[@alt='Link to Current Alert']")
    public static WebElement imgButtonLinkToCurrentAlert;

    @FindBy(xpath = "//img[@alt='Link Associated Parties to an existing case']")
    public static WebElement imgButtonLinkToExistingCase;

    @FindBy(xpath = "//span/img[@alt='Create an Alert on this Associated Party']")
    public static WebElement imgButtonCreateAlertOnThisAssociatedParty;

    @FindBy(xpath = "//*[contains(@id,'AssociatedPartyManualOnWatchList')]")
    public static WebElement imgButtonOnOtherWatchlist;

    @FindBy(xpath = "//*[contains(@id,'AssociatedPartyManualSanctionedUpdate')]")
    public static WebElement imgButtonSanctioned;

    @FindBy(xpath = "//img[@alt='Link another customer']")
    public static WebElement imgButtonLinkAnotherCustomer;

    // Links
    @FindBy(xpath = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a")
    public static WebElement linkAssociatedPartyName;

    @FindBy(xpath = "//a[text()='Alerts']")
    public static WebElement linkAlertTab;

    // Mouse over options
    @FindBy(xpath = "//*[@id='LBG_EIM_Case_OtherAssociatedPartiesEIM_AssociatedParties_CreatePersonal_2LBG_EIM_Case_OtherAssocParties_LinkNewParty1']")
    public static WebElement optionPersonalAssociatedParty2;

    @FindBy(xpath = "//a[contains(@title,'Create Personal Associated Party') and contains(@id,'CreateNewParty1')]")
    public static WebElement optionPersonalAssociatedParty1;

    @FindBy(xpath = "//*[@id='LBG_EIM_AlertSubjects_AssociatedPartiesLBG_EIM_ALertSubject_AddCorporateAPLBG_EIM_AlertAssocParties_CreateNewParty2']")
    public static WebElement optionCorporateAssociatedParty2;

    @FindBy(xpath = "//a[span='AML - Suspicious Activity' and contains(@id,'AssociatedParty_CreateCase')]")
    public static WebElement optionCreateCaseAmlSuspiciousActivity;

    @FindBy(xpath = "//a[span='AML - Manual SAR' and contains(@id,'AssociatedParty_CreateCase')]")
    public static WebElement optionCreateCaseAmlManualSar;

    @FindBy(xpath = "//a[span='AML - Suspicious Activity' and contains(@id,'AssociatedParty_CreateAlert')]")
    public static WebElement optionCreateAlertAmlSuspiciousActivity;

    @FindBy(xpath = "//a[span='AML - Manual SAR' and contains(@id,'AssociatedParty_CreateAlert')]")
    public static WebElement optionCreateAlertAmlManualSar;

    // DropDown
    @FindBy(name = "PARTY_TYPE_CODE")
    public static WebElement dropdownAssociatedPartyType;

    @FindBy(name = "GENDER")
    public static WebElement dropdownGender;

    @FindBy(name = "CATEGORY")
    public static WebElement dropdownCategory;

    @FindBy(name = "NATIONALITY")
    public static WebElement dropdownNationality;

    @FindBy(name = "COUNTRYOFRESIDENCE")
    public static WebElement dropdownCountryOfResidence;

    @FindBy(xpath = "//*[@name='COUNTRYOFINCORPORATION' and contains(@id,'AssociatedParty')]")
    public static WebElement dropdownCountryOfIncorporation;

    @FindBy(name = "PARTY_CATEGORY_CODE")
    public static WebElement dropdownSearchCategory;

    @FindBy(name = "ASSOC_PARTY_BANKRUPT")
    public static WebElement dropdownBankrupt;

    @FindBy(name = "CONNECTED_PARTY_SANCTIONED")
    public static WebElement dropdownSanctioned;

    @FindBy(name = "ASSOC_PARTY_BLACK_LISTED_FLAG")
    public static WebElement dropdownOnOtherWatchlist;

    @FindBy(xpath = "//table[@id='LBG_EIM_ListAssociatedPartiesMatching_interactiveListTable']//tbody/tr")
    public static WebElement tableRowAssociatedParties; //

    @FindBy(xpath = "//td[contains(@class,'TAX_NUMBER')]")
    public static WebElement tableCellTaxNumber;

    @FindBy(xpath = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a")
    public static WebElement tableCellName;

    public static By tableCellName1 = By.xpath("//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a");

    @FindBy(xpath = "//td[contains(@class,'OCCUPATION')]")
    public static WebElement tableCellOccupation;

    @FindBy(xpath = "//td[contains(@class,'PARTY_TYPE')]")
    public static WebElement tableCellAssociatedPartyType;

    @FindBy(xpath = "//td[contains(@class,'SOURCE')]")
    public static WebElement tableCellSource;

    @FindBy(xpath = "//td[contains(@class,'CATEGORY')]")
    public static WebElement tableCellCategory;

    @FindBy(xpath = "//td[contains(@class,'PRIMARY_ACTIVITY')]")
    public static WebElement tableCellPrimaryActivity;

    @FindBy(xpath = "//td[contains(@class,'BANKRUPT_FLAG')]")
    public static WebElement tableCellBankrupt;

    @FindBy(xpath = "//td[contains(@class,'SANCTIONED_FLAG')]")
    public static WebElement tableCellSanctioned;

    @FindBy(xpath = "//td[contains(@class,'BLACK_LISTED_FLAG')]")
    public static WebElement tableCellOnOtherWatchlist;

    @FindBy(xpath = "//td[contains(@class,'PEP_FLAG')]")
    public static WebElement tableCellPep;

    @FindBy(xpath = "//td[contains(@class,'SELECT_ASSOC_PARTY')]/a")
    public static WebElement tableCellNameSelect;

    @FindBy(xpath = "//div[span='New Associated Party (Personal)' ]/span[@class='ui-dialog-title']")
    public static WebElement labelPersonalAssociatedPartyPopup;

    @FindBy(xpath = "//div[span='New Associated Party (Corporate)' ]/span[@class='ui-dialog-title']")
    public static WebElement labelCorporateAssociatedPartyPopup;

    @FindBy(xpath = "//td[contains(@class,'check')]/input")
    public static WebElement checkboxAssociatedParties;

    @FindBy(xpath = "//span[text()='Bankrupt']/preceding-sibling::input")
    public static WebElement checkboxBankrupt;

    @FindBy(xpath = "//span[text()='Sanctioned']/preceding-sibling::input")
    public static WebElement checkboxSanctioned;

    @FindBy(xpath = "//span[text()='On Other Watch List']/preceding-sibling::input")
    public static WebElement checkboxOnOtherWatchlist;

    @FindBy(xpath = "//span[text()='PEP']/preceding-sibling::input")
    public static WebElement checkboxPep;

    @FindBy(xpath = "//*[@id='LBG_AML_AssociatedPartySummary_CasesEIM_AssociatedPartyCase_CreateCaseLink_11_dd_icon']")
    public static WebElement createCaseViaDetailsDropdown;

    @FindBy(xpath = "//*[@id='LBG_AML_AssociatedPartySummary_CasesAML_MANSAR_AssociatedPartyCase_CreateCaseLinkOneClick_1EIM_AssociatedPartyCase_CreateCaseLink_130']")
    public static WebElement createCaseViaDetailsManualSar;

    @FindBy(xpath = "/html/body/header/nav/div[1]/h1")
    public static WebElement headerText;

    @FindBy(xpath = "//span[contains(text(),'Supplementary Attributes')]//preceding-sibling::a")
    public static WebElement plusButtonSupplementaryAttributes;

    @FindBy(xpath = "//select[@name='ASSOC_PARTY_GENDER']//option[@selected='selected']")
    public static WebElement genderValue;

    @FindBy(xpath = "//select[@name='ASSOC_PARTY_GENDER']")
    public static WebElement dropdownAssociatedPartyGender;

    @FindBy(xpath = "//select[@name='ASSOC_PARTY_NATIONALITY']")
    public static WebElement dropdownNationality1;

    @FindBy(xpath = "//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a")
    public static WebElement tableAssociatedParty;

    @FindBy(xpath = "(//td[@class='ASSOCIATED_PARTY_NAME sorting_1'])[1]")
    public static WebElement tableCaseDetailAssociatedParty1;

    @FindBy(xpath = "(//td[@class='ASSOCIATED_PARTY_NAME sorting_1'])[2]")
    public static WebElement tableCaseDetailAssociatedParty2;

    @FindBy(xpath = "//select[@name='PHONETYPE']")
    public static WebElement dropdownNumberType;

    @FindBy(xpath = "//input[@id='LBG_EIM_SearchCounterparties__EIM_Counterparty_Name_1']")
    public static WebElement typeCounterpartyName;

    @FindBy(xpath = "/html[1]/body[1]/table[1]/tbody[1]/tr[2]/td[1]/div[1]/div[2]/div[1]/div[1]/div[2]/form[1]/div[1]/table[1]/tbody[1]/tr[1]/td[3]/a[1]/span[1]")
    public static WebElement selectTableCounter1;

    @FindBy(xpath = "//a[@class='ab-collapse collapsed']")
    public static WebElement linkPlusButtonSupplementaryAttributes;

    @FindBy(xpath = "//a[text()='Associated Party (Personal) Summary']")
    public static WebElement tabAssociatedPartySummary;

    @FindBy(xpath = "//div[contains(@class,'success')]")
    public static WebElement labelSuccessMessage;

    @FindBy(xpath = "(//*[@class='left iconButtonDropdown']//a[@title='AML - Suspicious Activity'])[1]")
    public static WebElement dropdownSuspiciousActivity;

    @FindBy(xpath = "//a[@title='Create Case on selected Associated Parties']//img|//a[@title='Create a new case on Associated Party']//img")
    public static WebElement imgNewCase;

    @FindBy(xpath = "//span[@id='LBG_EIM_ListAssociatedPartiesMatchingLBG_EIM_AssociatedParty_CreateAssociatedParty2_spanicon']")
    public static WebElement imgButtonCreateAssociatedParty;

    @FindBy(xpath = "//a[contains(@id,'EIM_AssociatedPartyManualPersonaPEP_Edit')]")
    public static WebElement imgButtonPep;

    @FindBy(xpath = "//select[@name='ASSOC_PARTY_PEP_FLAG']")
    public static WebElement dropdownPep;

    @FindBy(xpath = "//span[@id='LBG_EIM_AssociatedPartyManualPersonaPEP_EditLBG_EIM_AssociatedPartyPersonaPEPSave10_spanicon']")
    public static WebElement buttonPepSave;

    @FindBy(xpath = "//a//span[text()='Personal']")
    public static WebElement optionPersonalAssociatedParty;

    @FindBy(xpath = "//a//span[text()='Corporate']")
    public static WebElement optionCorporateAssociatedParty;

    @FindBy(xpath = "//*[contains(@id,'GoToAlertDetails')]/img")
    public static WebElement currentAlertDropdown;

    @FindBy(xpath = "//*[@class='ddbutton ']//a[contains(@id,'SubjectsLBG') and contains(@id,'GoToAlertDetails') and contains(@onclick,'submitButton')]")
    public static WebElement currentAlertSubjectLink;

    @FindBy(xpath = "//a[text()='Associated Party (Personal) Summary']|//a[text()='Counterparties']")
    public static WebElement tabCounterparty;

    @FindBy(xpath = "//img[@alt='Link Counterparty']")
    public static WebElement linkCounterparty;

    @FindBy(xpath = "(//input[@type='checkbox'])[2]")
    public static WebElement selectCpCheckbox;

    @FindBy(xpath = "//img[@alt='Link to Current Alert']")
    public static WebElement linkToCurrentAlert;

    @FindBy(xpath = "//a[contains(@id,'AlertCP_MakeMain_')]")
    public static WebElement makeMainCp;

    @FindBy(xpath = "//td[contains(@class,'AlertCP_IsMain')]//*")
    public static WebElement tableIsMainCp;

    @FindBy(xpath = "//li/a[text()='Alerts']")
    public static WebElement alertTab;

    @FindBy(xpath = "//img[@alt='Create an Alert on this Associated Party']")
    public static WebElement createAlertImg;

    @FindBy(xpath = "//img[@alt='Link another customer']")
    public static WebElement linkCustomer;

    @FindBy(xpath = "//input[contains(@name,'ASSOCIATED_PARTY_NAME')]")
    public static WebElement enterApName;

    @FindBy(xpath = "//li/a[text()='Associated Information']")
    public static WebElement associatedInformationTab;

    @FindBy(xpath = "//img[@alt='PEP']")
    public static WebElement pepImg;

    @FindBy(xpath = "//select[@name='ASSOC_PARTY_PEP_FLAG']")
    public static WebElement inputPepFlag;

    @FindBy(xpath = "//select[@name='ASSOC_PARTY_PEP_TYPE']")
    public static WebElement inputPepType;

    @FindBy(name = "ASSOC_PARTY_COMMENT")
    public static WebElement pepComment;

    @FindBy(xpath = "//*[text()='Save']//parent::a[contains(@id,'EIM_AssociatedPartyManualPersonaPEP')]")
    public static WebElement pepSaveButton;

    @FindBy(xpath = "//input[contains(@name,'ASSOC_PARTY_SOURCE_OF_FUNDS')]")
    public static WebElement sourceOfFund;

    @FindBy(xpath = "//img[@alt='Sanctioned']")
    public static WebElement sanctionedImg;

    @FindBy(name = "CONNECTED_PARTY_SANCTIONED")
    public static WebElement selectSanctionedDropDown;

    @FindBy(xpath = "//*[text()='Save']//parent::a[contains(@id,'AssociatedPartyManualSanctioned')]")
    public static WebElement sanctionSaveButton;

    @FindBy(xpath = "//img[@alt='On Other Watch List']")
    public static WebElement watchlistImg;

    @FindBy(xpath = "//select[@name='ASSOC_PARTY_BLACK_LISTED_FLAG']")
    public static WebElement watchlistFlag;

    @FindBy(xpath = "//*[text()='Save']//parent::a[contains(@id,'AssociatedPartyManualOnWatchList')]")
    public static WebElement saveWatchlistButton;

    @FindBy(name = "ASSOC_PARTY_BANKRUPT")
    public static WebElement bankrupt;

    @FindBy(xpath = "//*[text()='Save']//parent::a[contains(@id,'AssocatedPartyPersCDDRiskFactors')]")
    public static WebElement saveKycCddButton;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_ASSOC_PARTY')]/a)[1]")
    public static WebElement selectAssocPartyNameFromTable;

    @FindBy(xpath = "//img[@alt='Create Alert on selected Associated Parties']")
    public static WebElement createAlertOnSelectedAP;

    @FindBy(xpath = "//img[@alt='Create Case on selected Associated Parties']")
    public static WebElement createCaseOnSelectedAP;

    @FindBy(xpath = "//a[text()='Other Associated Parties']")
    public static WebElement associatedPartyTab;

    @FindBy(xpath = "//a[text()='Customers' and contains(@id,'CaseAssociatedCustomerstab')]")
    public static WebElement customersTab;

    @FindBy(xpath = "//a[text()='Counterparties' and contains(@id,'CaseCounterpartiestab')]")
    public static WebElement counterpartyTab;

    @FindBy(xpath = "//img[@alt='Linked As']")
    public static WebElement makeCustomerAsMainBubble;

    @FindBy(xpath = "//select[@name='PARENT_LINK_CODE']")
    public static WebElement relationshipTypeDropDown;

    @FindBy(xpath = "//img[@alt='Linked As']")
    public static WebElement associatedAsBubble;

    @FindBy(xpath = "//select[@name='LINK_CODE']")
    public static WebElement relatedAsDropdown;

    @FindBy(xpath = "//select[@name='RELATIONSHIP_STATUS']")
    public static WebElement relationshipStatusDropdown;

    @FindBy(xpath = "//a[@title='Save']//span[text()='Save']")
    public static WebElement saveRelatedAsDetails;

}
