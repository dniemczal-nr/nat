package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;


public class AllDisclosuresPage extends CommonNetRevealPage<HomePage> {

        @FindBy(name = "CASE_NAME")
        public static WebElement inputCaseName;

        @FindBy(name = "CASE_IDENTIFIER")
        public static WebElement inputCaseId;

        @FindBy(name = "CREATED_DATE_FROM")
        public static WebElement inputCreatedDateFrom;

        @FindBy(name = "CREATED_DATE_TO")
        public static WebElement inputCreatedDateTo;

        @FindBy(name = "UPDT_DATE_FROM")
        public static WebElement inputUpdatedDateFrom;

        @FindBy(name = "UPDT_DATE_TO")
        public static WebElement inputUpdatedDateTo;

        @FindBy(name = "DISC_KEY_SEARCH")
        public static WebElement inputDisclosureId;

        @FindBy(name = "URN")
        public static WebElement inputNcaUrn;

        @FindBy(name = "SUBJECT_NAME")
        public static WebElement inputSubjectName;

        @FindBy(name = "SUBJECT_ID")
        public static WebElement inputSubjectId;

        @FindBy(xpath = "//input[@name='VAT_NUMBER']")
        public static WebElement inputTaxNumber;

        @FindBy(name = "TIN_ACCOUNT_KEY_SEARCH")
        public static WebElement inputAccountId;

        @FindBy(name = "DATE_FILED_FROM")
        public static WebElement input_Filed_Between_From;

        @FindBy(name = "DATE_FILED_TO")
        public static WebElement input_Filed_Between_To;

        @FindBy(name = "CREATED_BY")
        public static WebElement inputCreatedBy;

        @FindBy(name = "LAST_UPDATED_BY")
        public static WebElement inputLastUpdatedBy;

        @FindBy(name = "ASSIGNED_TO_NAME")
        public static WebElement inputAssignedTo;

        // Continue the conversion for the rest of the locators
        // ...

        @FindBy(xpath = "//span[text()='Delete']")
        public static WebElement Button_Delete;

        @FindBy(xpath = "(//span[text()='Delete'])[2]")
        public static WebElement buttonDelete2;

        @FindBy(xpath = "//*[@id='DISC_SearchDiscSuppAttributes_1']")
        public static WebElement plusButtonSupplementaryAttributes;

        @FindBy(xpath = "//a[contains(@id,'SearchOtherAttributes')]")
        public static WebElement plusButtonSupplementaryAttributes1;

        @FindBy(xpath = "//img[contains(@src,'plusbottom.gif')]")
        public static WebElement plusButtonAccountFolder;

    @FindBy(xpath = "//td[contains(@class,'closed')]//div[contains(@id,'AccTrans')]//a[@class='minMaxButton']")
    public static WebElement expandButtonAccounts;

    @FindBy(xpath = "//*[text()='Search']")
    public static WebElement buttonSearch;

    public static String keyActionStatus = "//*[text()='X']";

    @FindBy(id = "clear_spanicon")
    public static WebElement buttonClear;

    @FindBy(xpath = "//td[contains(@class,'closed')]//div[contains(@id,'ReportingSource')]//a[@class='minMaxButton']")
    public static WebElement expandButtonReportingSource;

    @FindBy(xpath = "//td[contains(@class,'closed')]//div[contains(@id,'RepDetailsAndReason')]//a[@class='minMaxButton']")
    public static WebElement expandButtonReportingDetailsReason;

    // Image Buttons
    @FindBy(xpath = "//img[@alt='Manually Add a new Transaction']")
    public static WebElement imgButtonAddManualTransaction;

    @FindBy(xpath = "//img[@alt='Export to CSV' or @alt='Export CSV']")
    public static WebElement imgExportToCSV;

    @FindBy(xpath = "//img[@alt='Add Main Party Manual Account']")
    public static WebElement imgButtonAddAccount;

    @FindBy(xpath = "//img[@alt='Add Main Party Manual Transaction']")
    public static WebElement imgButtonAddTransaction;

    // Dropdowns
    @FindBy(xpath = "//*[@id='LBG_DISC_SearchDisclosuresSearchDisclosures__STATUS_ID']")
    public static WebElement dropdownDisclosureStatus;

    @FindBy(name = "DOMAIN_ID")
    public static WebElement dropdownTypeSubType;

    @FindBy(name = "ORGUNIT_CODE")
    public static WebElement dropdownOrgUnit;

    @FindBy(name = "CONSENT_REQUIRED")
    public static WebElement dropdownConsentRequired;

    @FindBy(name = "MAIN_SUBJECT_ID")
    public static WebElement dropdownMainSubjectId;

    @FindBy(name = "SUBJECT_STATUS")
    public static WebElement dropdownSubjectStatus;

    @FindBy(name = "ADDRESS_TYPE_CODE")
    public static WebElement dropdownAddressType;

    @FindBy(xpath = "//select[@name='ADDRESS_TYPE_CODE']//option")
    public static WebElement dropdownAddressTypeOption;

    @FindBy(name = "CURRENCY_CODE_ORIG")
    public static WebElement dropdownOriginationCurrency;

    @FindBy(name = "ACCOUNT_ID")
    public static WebElement dropdownAccountId;

    @FindBy(name = "CREDIT_DEBIT_CODE")
    public static WebElement dropdownCreditDebitCode;

    @FindBy(name = "NCA_TXN_TYPE_CODE")
    public static WebElement dropdownTransactionType;

    @FindBy(name = "DISC_REASON")
    public static WebElement dropdown_Disclosure_Reason;

    @FindBy(name = "SORT_CODE")
    public static WebElement dropdownBranchSortCode;

    @FindBy(xpath = "//select[@name='OTHER_PARTY_SUBJECT']")
    public static WebElement dropdownOtherPartySubject;

    @FindBy(xpath = "//select[@name='PROPERTY_CURRENCY']")
    public static WebElement dropdownPropertyCurrency;

    @FindBy(xpath = "//select[@name='LOCATION_TYPE']")
    public static WebElement dropdownLocationType;

    @FindBy(xpath = "(//select[@name='COUNTRY'])[2]")
    public static WebElement dropdownAddCountry;

    @FindBy(xpath = "//select[@name='NCA_TYPE']")
    public static WebElement dropdownType;

    @FindBy(xpath = "//select[@name='CURRENCY_CODE']")
    public static WebElement dropdownAccountCurrency;

    @FindBy(xpath = "//select[@name='NCA_FPAYMENT_SENT']")
    public static WebElement dropdownForeignPaymentSent;

    @FindBy(xpath = "//select[@name='NCA_FPAYMENT_RECEIVED']")
    public static WebElement dropdownForeignPaymentReceived;

    @FindBy(xpath = "//select[contains(@name,'COUNTRY')]")
    public static WebElement dropdownCountry;

    @FindBy(xpath = "//select[@name='DISC_TYPE_CODE']")
    public static WebElement dropdownSarType;

    @FindBy(xpath = "//select[@name='TYPE_OP']")
    public static WebElement dropdownTypeOtherParty;

    @FindBy(xpath = "//select[@name='PHONE_TYPE_CODE']")
    public static WebElement dropdownNumberType;

    // CSS Dropdown List Options
    @FindBy(xpath = "//li[text()='Arms/Military Goods - XXPBRXX']")
    public static WebElement cssDropdownOptionArmsMilitaryGoods;

    @FindBy(xpath = "//li[text()='Benefit Fraud - XXF1XX']")
    public static WebElement cssDropdownOptionBenefitFraud;

    @FindBy(xpath = "//li[text()='Bribery and Corruption - XXD9XX']")
    public static WebElement cssDropdownOptionBriberyAndCorruption;

    @FindBy(xpath = "//li[text()='No codes apply']")
    public static WebElement cssDropdownOptionNoCodes;

    // Disclosure Search Results Table Columns
    @FindBy(xpath = "//td[contains(@class,'Resend')]")
    public static WebElement tableColumnResend;

    @FindBy(xpath = "//td[contains(@class,'DISC_KEY')]")
    public static WebElement tableColumnDisclosureId;

    @FindBy(xpath = "//td[contains(@class,'CREATED_DATE')]")
    public static WebElement tableColumnDateCreated;

    @FindBy(xpath = "//td[contains(@class,'CREATED_BY_RESULT')]")
    public static WebElement tableColumnCreatedBy;

    @FindBy(xpath = "//td[contains(@class,'SUBJECT_NAME')]")
    public static WebElement tableColumnSubjectName;

    @FindBy(xpath = "//td[contains(@class,'UPDT_DATE')]")
    public static WebElement tableColumnDateUpdated;

    @FindBy(xpath = "//td[contains(@class,'LAST_UPDATED_BY_RESULT')]")
    public static WebElement tableColumnLastUpdatedBy;

    @FindBy(xpath = "//td[contains(@class,'CASE_IDENTIFIER')]/a")
    public static WebElement tableColumnCaseId;


    @FindBy(xpath = "//td[contains(@class,'CASE_NAME')]")
    public static WebElement tableColumnCaseName;

    @FindBy(xpath = "//td[contains(@class,'STATUS_NAME')]")
    public static WebElement tableColumnDisclosureStatus;

    @FindBy(xpath = "//td[contains(@class,'URN')]")
    public static WebElement tableColumnNcaUrn;

    @FindBy(xpath = "//td[contains(@class,'ASSIGNED_TO_NAME_RESULT')]")
    public static WebElement table_column_Assigned_To;

    @FindBy(xpath = "//td[contains(@class,'FILING_TYPE')]")
    public static WebElement table_column_Filing_Type;

    @FindBy(xpath = "//td[contains(@class,'DISC_TYPE_CODE')]")
    public static WebElement tableColumnSarType;

    @FindBy(xpath = "//td[contains(@class,'ACTION_CODE')]/a")
    public static WebElement tableColumnAction;

    @FindBy(xpath = "//td[contains(@class,'ACTION_CODE')]/a[text()='Rework']")
    public static WebElement tableColoumnActionRework;

    @FindBy(xpath = "//td[contains(@class,'AuditView')]/a")
    public static WebElement table_column_View;

    @FindBy(xpath = "//td[contains(@class,'PREVIEW_ACTION_CODE')]/a")
    public static WebElement tableColumnPreview;

    // Disclosure Pending for Approval Table
    @FindBy(xpath = "//td[contains(@class,'Disclosure') and contains(@class,'ID')]")
    public static WebElement tableCellDisclosureIdPendingForApprovalTable;

    //Disclosure details
    @FindBy(xpath="//table[@id='LBG_DISC_CaseDiscContent_listTable']//tbody//tr//td//span")
    public By tableCellDisclosureIdDisclosureDetails;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_DISC_PenApp_Consents')]")
    public static WebElement table_cell_Consent;

    @FindBy(xpath = "//tr[@id='LBG_DISC_CaseDiscContentrow0']//td[6]//span|//td[@class=' STATUS_NAME']|//td[@class=' STATUS_RESOURCE_KEY']")
    public static WebElement tableCellDisclosureStatus;

    @FindBy(xpath = "//a[text()='Update SAR ID']|//a[text()='Update URN']")
    public static WebElement table_cell_UpdateSARID;

    @FindBy(xpath = "//td[contains(@class,'Action')]")
    public static WebElement table_cell_ActionStatus;

    // Audit Log Table
    @FindBy(xpath = "//td[contains(@class,'Audit')][1]")
    public static WebElement tableCellDate;

    @FindBy(xpath = "//td[contains(@class,'Audit')][2]")
    public static WebElement tableCellAction;

        @FindBy(xpath="//td[contains(@class,'AuditLog_PerformedBy')]//span|//td[contains(@class,'AuditPerformedBy')]")
        public By tableCellPerformedBy;

        @FindBy(xpath="//td[contains(@class,'AuditLog_FromStatus')]|//td[contains(@class,'AuditFromStatus')]")
        public By tableCellFrom;

        @FindBy(xpath="//td[contains(@class,'AuditLog_ToStatus')]//span|//td[contains(@class,'AuditToStatus')]//span")
        public By tableCellTo;

        @FindBy(xpath="//td[contains(@class,'AuditLog_Comment')]|//td[contains(@class,'AuditComment')]")
        public By tableCellComment;

        @FindBy(xpath="//td[contains(@class,'Audit')][7]//span")
        public By tableCellReason;

        //label
        @FindBy(xpath="//span[contains(@class,'MainSubject') and contains(@class,'Right')]")
        public By label_Main_Subject_Name;

        @FindBy(xpath="//span[contains(@class,'Subject_Type') and contains(@class,'Right')]")
        public By label_Subject_Type;

        @FindBy(xpath="//div[contains(@class,'success')]//p")
        public By labelSuccessMessage;

        @FindBy(xpath="//div[@class='ab-notification success']")
        public By labelSuccessMessage1;

        @FindBy(xpath=".//span[contains(@class,'ValidationRequired') and contains(@class,'Right')]")
        public By labelValidationRequiredFlag;

        @FindBy(xpath="//div[contains(@id,'Subjects')]//a[contains(text(),'(')]")
        public By linkSubjects;

        @FindBy(xpath=".//*[contains(@id,'Addresses')]/div/a")
        public By link_Main_subject_Address;

        @FindBy(xpath="//div[contains(@id,'Other  Customer')]//a")
        public By linkOtherSubjectAddress;

        @FindBy(xpath="//div[contains(@id,'Main Subject/Other Information')]//a")
        public By linkMainSubjectOtherInfo;

        @FindBy(xpath="//a[contains(text(),'Account :')]")
        public By linkAccounts;

        @FindBy(xpath="//div[contains(@id,'Transactions')]")
        public By linkTransactions;

        @FindBy(xpath="//span[a='Report Details']/a")
        public By linkReportDetails;

        @FindBy(xpath="//span[a='Reasons']/a")
        public By linkReasons;

        @FindBy(xpath="//a[contains(text(),') ***VALIDATE***')]")
        public By linkOtherSubject;

        @FindBy(xpath="//a[contains(text(),'Main Subject')]")
        public By linkMainSubjectName;

        @FindBy(xpath="//div[contains(@id,'Main Subject/Addresses')]//div//a")
        public By linkMainSubjectAddress;

        @FindBy(xpath="//div[contains(@id,'Addresse')]//div//a")
        public By linkAddress;

        @FindBy(xpath="//*[text()='Reporting Source']")
        public By linkReportingSource;

        @FindBy(xpath="//tr[contains(@id,'LBG_EIM_CaseCorrespondenceAttachedFilerow')]//a[last()]")
        public By linkDownloadRtf;

        @FindBy(xpath="//a[text()=\"Send File\"]")
        public By linkSendFile;

        @FindBy(xpath="//div[@id='LBG_DISC_API_AutoMainPartyTrans']//a")
        public By linkStep3B;

        @FindBy(xpath="(//div[contains(@id,'Other Information')])[1]//div//a")
        public By linkOtherInformation1;

        @FindBy(xpath="(//div[contains(@id,'Other Information')])[2]//div//a")
        public By linkOtherInformation2;

        @FindBy(xpath="//a[contains(@id,'CriminalTerroristProperty_NodeTitle__LBG_DISC_API_Edit')]//img")
        public By linkEditTerrorist;

        @FindBy(xpath="//a[contains(text(),'***VALIDATE***')]")
        public By linkValidate;

        @FindBy(xpath="(//div[@id='LBG_DISC_API_ManualMainPartyTrans']//div//div//a)[2]")
        public By linkEditMainPartyManualTransaction;

        @FindBy(xpath="(//div[contains(@id,'Other Information')]//a)[1]")
        public By linkDrivingLicense;

        @FindBy(xpath="(//div[contains(@id,'Other Information')]//a)[2]")
        public By linkDrivingLicense2;

        //checkbox
        @FindBy(xpath="//table[contains(@id,'AddAdditionalAccount')]//td/input[@type='checkbox']")
        public By checkboxAccountsTable;

        @FindBy(xpath="//table[contains(@id,'Add_Transaction')]//td/input[@type='checkbox']")
        public By checkboxTransactionsTable;

        @FindBy(xpath="//input[contains(@id,'ConsentRequiered') and @type='checkbox']")
        public By checkboxConsentRequired;

        //radio button
        @FindBy(xpath="//input[@value='PoCA2002']")
        public By radio_PoCA2002;

        @FindBy(xpath="//input[@value='Terrorism Act 2000']")
        public By radioTerrorismAct2000;

        @FindBy(xpath="//input[@name='PEP_FLAG'][2]")
        public By radioIsPepNo;

        @FindBy(xpath="//input[@name='PEP_FLAG']")
        public By radioIsPepYes;

        //error message
        @FindBy(xpath="//p[@id='ab-notification-description']")
        public By errorMsgNarrative;

        @FindBy(xpath="//td[@class='cell_LBG_DISC_DisclosureID_1']//span|//h1[contains(text(),'EIM:  NCA Disclosures')]")
        public By getDisclosureId;

        @FindBy(xpath="//a[text()=\"Attached Files\"]")
        public By tabAttachedFile;

        @FindBy(xpath="//div[contains(@id,'Main Subject/Other Information')]//div//a[contains(text(),'Car Registration')]")
        public By linkCar;

        @FindBy(xpath="//div[contains(@id,'Main Subject/Other Information')]//div//a[contains(text(),'Pass ID Number')]")
        public By linkPassId;

        @FindBy(xpath="//div[contains(@id,'Main Subject/Other Information')]//div//a[contains(text(),'Website Address')]")
        public By linkWebsiteAddress;

        @FindBy(xpath="//div[contains(@id,'Main Subject/Other Information')]//div//a[contains(text(),'National Health Service Number')]")
        public By linkNhs;

        @FindBy(xpath="//div[contains(@id,'Main Subject/Other Information')]//div//a[contains(text(),'Other')]")
        public By linkOther;

        @FindBy(xpath="(//div[contains(@id,'Other Information')])[2]//div//a[contains(text(),'Car Registration')]")
        public By linkCar1;

        @FindBy(xpath="(//div[contains(@id,'Other Information')])[2]//div//a[contains(text(),'Pass ID Number')]")
        public By linkPassId1;

        @FindBy(xpath="/html[1]/body[1]/table[1]/tbody[1]/tr[2]/td[1]/div[1]/div[2]/div[1]/div[1]/div[2]/table[1]/tbody[1]/tr[1]/td[2]/span[2]/a[1]")
        public By link_reportingSource;

        @FindBy(xpath="//*[text()='Edit']")
        public By link_editDis;

        @FindBy(xpath="//a[text()='Submit Disclosure']")
        public By linkSubmitDisclosure;

        @FindBy(xpath="//a[text()='Manually Submit File']|//a[text()='Manually Send File']")
        public By linkManuallySubmitFile;

        @FindBy(xpath="(//*[text()='View'])[2]")
        public By Link_view;

        @FindBy(xpath="(//div[contains(@id,'Other Information')])[2]//div//a[contains(text(),'National Health Service Number')]")
        public By linkNhs1;

        @FindBy(xpath="(//div[contains(@id,'Other Information')])[2]//div//a[contains(text(),'Other')]")
        public By linkOther1;

        @FindBy(xpath="//a[text()='Defence Request Details']")
        public By linkDefenceRequestDetail;

        @FindBy(xpath="//span[text()='N/A - Request Defence or Threshold Variation not equal to DAML/DATF']")
        public By textDropdown;

        @FindBy(xpath="//div[contains(@id,'Main Subject/Other Information')]//a[contains(text(),'Passport Number')]")
        public By linkPassport;

        @FindBy(xpath="(//div[contains(@id,'Other Information')])[2]//a[contains(text(),'Passport Number')]")
        public By linkPassport1;

        @FindBy(xpath="//a[text()='Audit Log']")
        public By linkAuditLog;

        @FindBy(xpath="//a[contains(text(),'Mobile')]|//a[contains(text(),'Fixed')]")
        public By linkPhone;

        @FindBy(xpath="//label[text()='Acquiring']")
        public By checkboxAcquiring;

        @FindBy(xpath="//label[text()='Insuring']")
        public By checkboxInsuring;

        @FindBy(xpath="//input[@id='checkbox_LBG_DISC_API_Step4_EditDefenceRequest_DATF__LBG_DISC_API_Funding_NCA']//following-sibling::label[text()='field.LBG_DISC_API_Funding_NCA.caption']")
        public By Checkbox_Funding;

        @FindBy(xpath="//input[contains(@id,'LBG_DISC_API_Arranging_NCA')][2]")
        public By checkboxArranging2;

        @FindBy(xpath="//input[contains(@id,'LBG_DISC_API_Arranging_NCA')][@type='checkbox']")
        public By checkboxArranging;

        @FindBy(xpath="//label[text()='Select Row']")
        public By checkboxAdditionalSubject;

        @FindBy(xpath="//label[text()='PoCA2002']")
        public By checkboxPoca2002;

        @FindBy(xpath="//label[text()='Terrorism Act 2000']")
        public By Checkbox_TerrorismAct200;

            @FindBy(xpath = "//input[contains(@name,'FUNDS_TO_OVERSEAS')][1]")
            public static WebElement radioFundsToOverseasYes;

            @FindBy(xpath = "//input[contains(@name,'FUNDS_TO_OVERSEAS')][2]")
            public static WebElement radioFundsToOverseasNo;

            @FindBy(xpath = "//input[@name='LEA_INTEREST_FLAG'][1]")
            public static WebElement radioKnownLeaYes;

            @FindBy(xpath = "//input[@name='LEA_INTEREST_FLAG'][2]")
            public static WebElement radioKnownLeaNo;

            @FindBy(xpath = "//input[@class='ab-value ab-mandatory ab-control  mandatoryFieldBkgColour  radio']")
            public static WebElement radio_isPEP;

            @FindBy(id = "DISC_EditOtherSubjectCorporate__LBG_DISC_API_AliasOfMainSubject__0")
            public static WebElement radioNoAliasOfMainCorporate;

            @FindBy(id = "DISC_EditOtherSubjectPersonal__LBG_DISC_API_AliasOfMainSubject__0")
            public static WebElement radioNoAliasOfMainPersonal;

            @FindBy(id = "DISC_EditOtherSubjectCorporate__LBG_DISC_API_AliasOfMainSubject__1")
            public static WebElement radioYesAliasOfMainCorporate;

            @FindBy(id = "DISC_EditOtherSubjectPersonal__LBG_DISC_API_AliasOfMainSubject__1")
            public static WebElement radio_yes_AliasOfMain_personal;

            @FindBy(xpath = "//select[@name='NCA_TYPE']//option[@selected]")
            public static WebElement dropdownTypeSelected;

            @FindBy(xpath = "//select[@name='GENDER_CODE']//option[@selected]")
            public static WebElement dropdownGenderSelected;

            @FindBy(xpath = "//select[@name='GENDER_CODE']")
            public static WebElement dropdownGender;

            @FindBy(name = "CP_SUBJ_TYPE_UPDATE")
            public static WebElement dropdownCounterpartyType;

            @FindBy(xpath = "//select[contains(@name,'PEP_TYPE')]")
            public static WebElement dropdownPepType;

            @FindBy(xpath = "//select[contains(@name,'PEP_TYPE')]//option")
            public static WebElement dropdownPepTypeSelected;

            @FindBy(xpath = "//select[@id='LBG_DISC_ReportDetails__REQ_DEF_THSH_VAR']")
            public static WebElement dropdownRequestDefence;

            @FindBy(id = "LBG_DISC_EditMainSubjectCorporate__SUBJECT_STATUS")
            public static WebElement dropdown_subStatus;

            @FindBy(xpath = "//select[@name='CURRENT_ADDRESS']")
            public static WebElement dropdown_CurrentAddress;

            @FindBy(xpath = "//select[@name='LEA_INTEREST_LOCATION']")
            public static WebElement dropdownLea;

            @FindBy(xpath = "//select[@name='DESTINATION_TYPE']")
            public static WebElement dropdownDestinationType;

            @FindBy(xpath = "//select[@name='STATUS_ID']")
            public static WebElement dropdownStatus;

            @FindBy(xpath = "//select[@name='STATUS_ID']//option")
            public static WebElement dropdownStatusList;

            @FindBy(xpath = "//select[contains(@name,'CURRENT')]")
            public static WebElement dropdownCurrentAddress;

            @FindBy(xpath = "//select[contains(@name,'PEP_FLAG')]")
            public static WebElement dropdownPep;

            @FindBy(xpath = "//select[@name='COUNTRY_CODE']")
            public static WebElement dropdownCountryOfIssue;

            @FindBy(xpath = "//select[@name='COUNTRY_CODE']//option[@selected='selected']")
            public static WebElement dropdownCountryOfIssueSelected;

            @FindBy(xpath = "//select[@name='SUMMARY_REASON']")
            public static WebElement dropdownSummaryReason;

            @FindBy(xpath = "//select[@name='COUNTRY_CODE']")
            public static WebElement dropdownNationality;

            @FindBy(xpath = "//select[@name='COUNTRY_CODE_1']")
            public static WebElement dropdownNationality2;

            @FindBy(xpath = "//select[@name='COUNTRY_CODE_2']")
            public static WebElement dropdownNationality3;

            @FindBy(xpath = "//select[@name='TYPE_MP']|//select[@name='NCA_TYPE']")
            public static WebElement dropdownTypeMainParty;

            @FindBy(xpath = "//a[text()='Edit']")
            public static WebElement buttonEdit;

            @FindBy(xpath = "//span[@id='DISC_PreviewReport_AvailableDISC_ReportPreview1_spanicon']")
            public static WebElement buttonPreview;

            @FindBy(xpath = "//*[text()='Cancel']")
            public static WebElement buttonCancel;

            @FindBy(xpath = "//span[text()='Related Reports']//preceding-sibling::*")
            public static WebElement buttonRelatedReports;

            @FindBy(xpath = "//span[text()='Append Glossary Codes']")
            public static WebElement buttonAppendGlossaryCodes;

            @FindBy(xpath = "//*[text()='Update']")
            public static WebElement buttonUpdate;

            @FindBy(xpath = "//a[@id='LBG_EIM_AssociatedPartyManualPersonaPEP_EditLBG_EIM_AssociatedPartyPersonaPEPSave10']")
            public static WebElement Save2;

            @FindBy(xpath = "//a[@id='popup_null__EIM_AssocPartyPEP_1__LBG_EIM_AssociatedPartyManualPersonaPEP_Edit']")
            public static WebElement editPep;

            @FindBy(xpath = "//a[@title='Select Checked Subjects']")
            public static WebElement buttonSelectCheckedSubjects;

            @FindBy(xpath = "//img[@alt='Edit Additional Subject']")
            public static WebElement imgButtonEditAdditionalSubject;

            @FindBy(xpath = "//a[@title='Go To Next Page']")
            public static WebElement buttonNextPage;

            @FindBy(xpath = "//a[text()='1']")
            public static WebElement buttonPage1;

            @FindBy(id = "LBG_DISC_API_RelatedReports")
            public static WebElement relatedReport;

            @FindBy(xpath = "//*[text()='Related to Main As']")
            public static WebElement verifyRelatedField;

            @FindBy(xpath = "//input[@id='LBG_DISC_ReportDetails__LBG_DISC_API_RelatedReportID_2']")
            public static WebElement RelatedReportValue20;

            @FindBy(xpath = "//*[contains(text(),'Related Report ')]")
            public static WebElement relatedReportFields20;

            @FindBy(className = "collapsed")
            public static WebElement Collapsed_ProhibitedActs;

            @FindBy(className = "expanded")
            public static WebElement Expanded_ProhibitedActs;

            @FindBy(xpath = "//p[@id='ab-notification-description']")
            public static WebElement labelErrorMsg;

            @FindBy(xpath = "//label[text()='Count of Other Parties']//parent::span//following-sibling::span//span")
            public static WebElement labelCountOfOtherParties;

            @FindBy(xpath = "//span[contains(@class,'OtherPartySubjectID')]")
            public static WebElement labelOtherPartySubjectId;

            @FindBy(xpath = "(//div[@id='LBG_DISC_API_ManualMainPartyAcc']//div//div//div//a)[2]")
            public static WebElement editStep3CMainPartyManualAccounts;

            @FindBy(xpath = "(//div[@id='LBG_DISC_API_AutoMainPartyAcc']//div//div//a)[2]")
            public static WebElement editStep3AMainPartyAccounts;

            @FindBy(xpath = "//span[@id='LBG_DISC_API_ManualMainPartyAccLBG_DISC_API_AddManualMainPartyAcc0_spanicon']//img")
            public static WebElement addStep3cMainPartyManualAcc;

            @FindBy(xpath = "//*[contains(@class,'icon-arrow-left')]")
            public static WebElement applicationBackArrow;

            // The remaining locators should be converted similarly...

            @FindBy(name = "COMMENT")
            public static WebElement enterComment;

            @FindBy(xpath = "//select[@name='REASON_CODE']")
            public static WebElement selectReviewReason;

            @FindBy(name = "ACTION_DATE_TO")
            public static WebElement actionToDate;

            @FindBy(xpath = "//button[text()='Today']")
            public static WebElement buttonToday;

            @FindBy(xpath = "//*[text()='Search']")
            public static WebElement searchAction;

            // ...

            @FindBy(name = "CUSTOMER_MANAGEMENT_CATEGORY")
            public static WebElement customerManCategory;

            @FindBy(name = "LBG_PENDING_DAYS")
            public static WebElement pendingPeriod;

            @FindBy(xpath = "//img[@alt='Add Criminal/Terrorist Property']")
            public static WebElement addItemsImg;

            @FindBy(xpath = "(//*[contains(@class,'PropertyDescription')]//*[contains(@id,'PropertyDescription')])[1]")
            public static WebElement properyDesc;

            @FindBy(xpath = "//input[contains(@id,'PropertyValue')]")
            public static WebElement propertyValue;

            @FindBy(name = "PROPERTY_CURRENCY")
            public static WebElement properyCurrency;

            @FindBy(name = "LOCATION_TYPE")
            public static WebElement locationType;

            @FindBy(name = "LOCATION_DESCRIPTION")
            public static WebElement locationDes;

            @FindBy(xpath = "//*[text()='Save']")
            public static WebElement saveProperty;

            @FindBy(xpath = "//*[text()='Validate and Save']")
            public static WebElement validateAndSave;

            @FindBy(xpath = "//img[@alt='Queue Size']")
            public static WebElement queueSizeBubble;

            @FindBy(xpath = "//input[@name='QUEUE_SIZE']//parent::*//span")
            public static WebElement getQueueSize;

            @FindBy(xpath = "//button[@title='Close']")
            public static WebElement closeBubble;

            @FindBy(xpath = "//span[text()='Get Next Alert']")
            public static WebElement getNextAlert;

            @FindBy(xpath = "//*[text()='Delete']")
            public static WebElement deleteDisclosure;

            @FindBy(xpath = "//*[text()='Confirm']")
            public static WebElement confirmDisclosure;

            @FindBy(xpath = "(//a[text()='View'])[2]")
            public static WebElement viewDisclosure;

            @FindBy(xpath = "//label[text()='Pending Date']//parent::span//following-sibling::span//span")
            public static WebElement getPendingDate;

            @FindBy(xpath = "//a[text()='Main Party Transaction']")
            public static WebElement mainPartyTxn;

            @FindBy(xpath = "//*[text()='Main Party Account Information']")
            public static WebElement mainAccountInfo;

            @FindBy(xpath = "//*[text()='Other Party Account Information']")
            public static WebElement otherPartyAccountInfo;

            @FindBy(xpath = "//input[@name='TXN_AMOUNT_ORIG']")
            public static WebElement enterOriginalAmount;

            @FindBy(xpath = "//*[@id='ab-notification-description']")
            public static WebElement getNotification;

            @FindBy(xpath = "//img[@alt='Add Main Party Manual Transaction']")
            public static WebElement addManualTrx;

            @FindBy(xpath = "//select[@name='CURRENCY_CODE_ORIG']")
            public static WebElement currencyCode;

            @FindBy(xpath = "//input[@name='POSTING_DATETIME']")
            public static WebElement postingDate;

            @FindBy(xpath = "//button[text()='Now']")
            public static WebElement postingDateNow;

            @FindBy(xpath = "//select[@name='NCA_TXN_TYPE_CODE']")
            public static WebElement selectTyepCode;

            @FindBy(xpath = "//select[@name='OTHER_PARTY_SUBJECT']")
            public static WebElement otherPartySub;

            @FindBy(xpath = "//select[@name='CREDIT_DEBIT_CODE']")
            public static WebElement credtiDebit;

            @FindBy(xpath = "//a[text()='Main Party Manual Transaction']")
            public static WebElement mainPartyManualTrx;

            @FindBy(xpath = "//*[text()='Delete']")
            public static WebElement delDisclosureBTN;

            @FindBy(xpath = "//a[@title='Confirm Delete Disclosure']")
            public static WebElement confirmDelete;

            @FindBy(xpath = "(//a[text()='View'])[1]")
            public static WebElement viewHyperLink;

            @FindBy(xpath = "//a[@title='Preview']")
            public static WebElement previewButton;

            @FindBy(xpath = "//span[contains(@class,'icon-arrow-left')]")
            public static WebElement backNavigation;

            @FindBy(xpath = "(//td[@class=' CASE_IDENTIFIER']/a)[1]")
            public static WebElement caseIdLink;

            @FindBy(xpath = "(//td[contains(@class,'DiscViewPreview')]//a[text()='View'])[1]")
            public static WebElement viewDisHyperLink;

            @FindBy(xpath = "(//td[contains(@class,'CaseAttachedFile_DocumentName')]//a[2])[1]")
            public static WebElement downloadDocLink;

            @FindBy(xpath = "//a//*[text()='Mass Validate Subject']")
            public static WebElement buttonMassValidateSubject;

            @FindBy(xpath = "//a[text()='Rework']")
            public static WebElement reworkButton;

            @FindBy(xpath = "//a//*[text()='Send for Approval']")
            public static WebElement sendForApproval;

            @FindBy(xpath = "//label[text()='Further Information']")
            public static WebElement furtherInformationLabel;

            @FindBy(xpath = "//textarea[contains(@id,'Further_Information')]")
            public static WebElement getFurtherInformation;

            @FindBy(xpath = "//span[text()='Note: Prepopulated Information above has been added to ensure the uniqueness of the records submitted to NCA. If this is removed or overwritten, please provide sufficient commentary to ensure the uniqueness of transaction records, else the disclosure might be rejected.']")
            public static WebElement mainPartyTrxNoteOne;

}