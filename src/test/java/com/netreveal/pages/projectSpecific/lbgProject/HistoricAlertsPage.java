package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class HistoricAlertsPage extends CommonNetRevealPage<HomePage> {

    @FindBy(name = "ALERT_ID_CHAR")
    public static WebElement inputAlertId;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintPersonalNameDetails;

    @FindBy(name = "")
    public static WebElement buttonExportToCsv;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintDisclosureCode;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintInstitutionName;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintElmerIntelId;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintConsent;

    @FindBy(name = "")
    public static WebElement disclosureDetailsSummaryDisclosureType;

    @FindBy(name = "")
    public static WebElement labelHistoricalAlertIdDisclosure;

    @FindBy(name = "")
    public static WebElement labelFurtherInformationDisclosure;

    @FindBy(name = "")
    public static WebElement labelFinInstitutionNameDisclosure;

    @FindBy(name = "")
    public static WebElement labelFinInstitutionAddressDisclosure;

    @FindBy(name = "")
    public static WebElement labelElmerIntelIdDisclosure;

    @FindBy(name = "")
    public static WebElement labelConstructiveTrustDisclosure;

    @FindBy(name = "")
    public static WebElement labelBranchCodeDisclosure;

    @FindBy(name = "")
    public static WebElement labelDisclosureTypeDisclosure;

    @FindBy(name = "")
    public static WebElement labelDisclosureDateDisclosure;

    @FindBy(name = "")
    public static WebElement labelDisclosureCodeDisclosure;

    @FindBy(name = "")
    public static WebElement labelConsentDisclosure;

    @FindBy(name = "")
    public static WebElement disclosureDetailsSummaryReason;

    @FindBy(name = "")
    public static WebElement disclosureDetailsSummaryInstitutionAddress;

    @FindBy(name = "")
    public static WebElement disclosureDetailsSummaryFurtherInformation;

    @FindBy(name = "")
    public static WebElement disclosureDetailsSummaryElmerIntelId;

    @FindBy(name = "")
    public static WebElement disclosureDetailsSummaryBranchCode;

    @FindBy(name = "")
    public static WebElement disclosureDetailsSummaryDisclosureCode;

    @FindBy(name = "")
    public static WebElement disclosureDetailsSummaryConsent;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintBranchCode;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintFurtherInformation;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintDisclosureDate;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintTrust;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintDisclosureType;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintInstitutionAddress;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintHaId;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintReasonForDisclosure;

    @FindBy(name = "")
    public static WebElement disclosureDetails_Print;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintDob;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintReason;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintGender;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintName;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintOccupation;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintEmployer;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintMainOrAssociated;

    @FindBy(name = "")
    public static WebElement disclosureDetailsPrintStatus;

    @FindBy(name = "SOURCE_REFERENCE_CHAR")
    public static WebElement inputSourceReference;

    @FindBy(name = "")
    public static WebElement error;

    @FindBy(xpath = "//input[contains(@id,'FID')]")
    public static WebElement inputFid;

    @FindBy(name = "SORT_CODE")
    public static WebElement inputSortCode;

    @FindBy(name = "ACCOUNT_NUMBER")
    public static WebElement inputAccountNumber;

    @FindBy(name = "CUSTOMER_ID")
    public static WebElement inputCustomerId;

    @FindBy(xpath = "//input[@name='FIRST_NAME']")
    public static WebElement inputForename;

    @FindBy(xpath = "//input[@name='LAST_NAME']")
    public static WebElement inputLastName;

    @FindBy(name = "POSTCODE")
    public static WebElement inputPostCode;

    @FindBy(xpath = "//input[@name='COMPANY_NAME']")
    public static WebElement inputCompanyName;

    @FindBy(name = "IDENTITY_PROOF")
    public static WebElement inputProofOfIdentity;

    @FindBy(name = "DOB_FROM")
    public static WebElement inputDateOfBirthFrom;

    @FindBy(name = "DOB_TO")
    public static WebElement inputDateOfBirthTo;

    @FindBy(name = "OCCUPATION")
    public static WebElement inputOccupation;

    @FindBy(name = "COUNTRY")
    public static WebElement inputCountry;

    @FindBy(name = "NATIONALITY")
    public static WebElement inputNationality;

    @FindBy(name = "ASSOCIATION_FROM")
    public static WebElement inputAssociationDateFrom;

    @FindBy(name = "ASSOCIATION_TO")
    public static WebElement inputAssociationDateTo;

    @FindBy(id = "LBG_HA_SearchHistoricAlertsCustomer_Results_sort0")
    public static WebElement tableColumnCustomerId;

    @FindBy(id = "LBG_HA_SearchHistoricAlertsCustomer_Results_sort1")
    public static WebElement tableColumnCustomerName;

    @FindBy(id = "LBG_HA_SearchHistoricAlertsCustomer_Results_sort2")
    public static WebElement tableColumnDob;

    @FindBy(id = "LBG_HA_SearchHistoricAlertsCustomer_Results_sort3")
    public static WebElement tableColumnCustomerAddress;

    @FindBy(id = "LBG_HA_SearchHistoricAlertsCustomer_Results_sort4")
    public static WebElement tableColumnAssociationDate;

    @FindBy(id = "LBG_HA_SearchHistoricAlertsCustomer_Results_sort5")
    public static WebElement tableColumnNationality;

    @FindBy(id = "LBG_HA_SearchHistoricAlertsCustomer_Results_sort6")
    public static WebElement tableColumnOccupation;

    @FindBy(id = "LBG_HA_SearchHistoricAlertsCustomer_Results_sort7")
    public static WebElement tableColumnPoi;

    @FindBy(xpath = "//th[@class='cell_LBG_HA_SearchHACustRes_MoreInformation']")
    public static WebElement tableColumnMoreInfo;

    @FindBy(xpath = "//td[@class='cell_LBG_HA_SearchHACustRes_CustomerID']/a/span")
    public static WebElement customerHyperlink;

    @FindBy(xpath = "//img[@alt='More Customer Information']")
    public static WebElement moreInfoPopup;

    @FindBy(id = "screenPopupContainer")
    public static WebElement popupWindow;

    @FindBy(id = "LBG_HA_CustomerHistoricAlertsHeadtab")
    public static WebElement historicAlertTab;

    @FindBy(xpath = "//label[contains(text(),'Historic Alerts For')]")
    public static WebElement historicAlertsFor;

    @FindBy(xpath = "//label[contains(text(),'Customer Category')]")
    public static WebElement customerCategory;

    @FindBy(xpath = "//label[contains(text(),'Subject Remediation Type')]")
    public static WebElement subjectRemediationType;

    @FindBy(xpath = "//label[contains(text(),'Customer Status')]")
    public static WebElement customerStatus;

    @FindBy(xpath = "//a[contains(text(),'List')]")
    public static WebElement listView;

    @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort0")
    public static WebElement tableColumnAlertId;

    @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort1")
    public static WebElement tableColumnOriginalScore;

    @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort2")
    public static WebElement tableColumnAlertType;

    @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort3")
    public static WebElement tableColumnSubType;

    @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort4")
    public static WebElement tableColumnExternalAlertStatus;

    @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort5")
    public static WebElement tableColumnExternalAlertPrevStatus;

    @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort6")
    public static WebElement tableColumnDateRaised;

    @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort7")
    public static WebElement tableColumnExternalStatusDate;

    @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort8")
    public static WebElement tableColumnLbgUcaType;

    @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort9")
    public static WebElement tableColumnDomain;

    @FindBy(xpath = "//img[@alt='Export to CSV']")
    public static WebElement buttonExportCsv;

    @FindBy(xpath = "//span[@class='pairRight fieldspan_LBG_HA_CustomerHistoricAlerts_CustomerStatus ']/span")
    public static WebElement textCustomerStatus;

    @FindBy(xpath = "//label[contains(text(),'Customer ID')]")
    public static WebElement textCustomerId;

    @FindBy(xpath = "//label[contains(text(),'Forename')]")
    public static WebElement textForename;

    @FindBy(xpath = "//label[contains(text(),'Last Name')]")
    public static WebElement textLastName;

    @FindBy(xpath = "//label[contains(text(),'Post Code')]")
    public static WebElement textPostCode;

    @FindBy(xpath = "//label[contains(text(),'Company Name')]")
    public static WebElement textCompanyName;

    @FindBy(xpath = "//label[contains(text(),'Proof of Identity')]")
    public static WebElement textProofOfIdentity;

    @FindBy(xpath = "//label[contains(text(),'Date of Birth')]")
    public static WebElement textDateOfBirth;

    @FindBy(xpath = "//label[contains(text(),'Country')]")
    public static WebElement textCountry;

    @FindBy(xpath = "//label[contains(text(),'Occupation')]")
    public static WebElement textOccupation;

    @FindBy(xpath = "//label[contains(text(),'Nationality')]")
    public static WebElement textNationality;

    @FindBy(xpath = "//label[contains(text(),'Association Date')]")
    public static WebElement textAssociationDate;

    @FindBy(xpath = "//span[@class='pairRight fieldspan_LBG_HA_CustomerDetailsID ']/a")
    public static WebElement linkCustomerId;

    @FindBy(xpath = "//a[span='Clear']")
    public static WebElement buttonClear;

    @FindBy(xpath = "//a[span='Search']")
    public static WebElement buttonSearch;

    @FindBy(xpath = "//a[span='Print']")
    public static WebElement buttonPrint;

    @FindBy(xpath = "//*[@id='LBG_HA_AlertDetails_Commentarytab']")
    public static WebElement commentaryTab;

    @FindBy(xpath = "//*[@id='LBG_HA_AlertDetails_Attachmentstab']")
    public static WebElement attachmentsTab;

    @FindBy(xpath = "//*[@id='LBG_HA_AlertDetails_Disclosurestab']")
    public static WebElement disclosuresTab;

    @FindBy(xpath = "//*[@id='LBG_HA_AlertTriggerstab']")
    public static WebElement alertTriggersTab;

    @FindBy(xpath = "//*[@id='LBG_HA_SearchHistoricAlertsCustomer_Searchtab']")
    public static WebElement searchHistoricAlertByCustomerTab;

    @FindBy(xpath = "//*[@id='LBG_HA_SearchHistoricAlerts_Searchtab']")
    public static WebElement searchForHistoricAlert;

    @FindBy(xpath = "//*[@id='LBG_HA_SearchHistoricAlertAccount_Searchtab']")
    public static WebElement searchForHistoricAlertByAccountTab;

    @FindBy(xpath = "//*[@id='LBG_HA_HistoricAccountDetailstab']")
    public static WebElement haDetailsTab;

    @FindBy(xpath = "//*[@id='LBG_HA_AccountHistoricAlertsHeadtab']")
    public static WebElement haTabAccountDetails;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SortCode')]")
    public static WebElement tableAtSortCode;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_AccountNumber')]")
    public static WebElement tableAtAccountNumber;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_Scenario')]")
    public static WebElement tableAtScenario;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_AlertSource')]")
    public static WebElement tableAtAlertSource;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_Date')]")
    public static WebElement tableCommentaryDate;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_Action')]")
    public static WebElement tableCommentaryAction;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_State')]")
    public static WebElement tableCommentaryState;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_PerformedBy')]")
    public static WebElement tableCommentaryPerformedBy;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_Comment')]")
    public static WebElement tableCommentaryComment;

    @FindBy(xpath = "//th[contains(@class,'Filename')]")
    public static WebElement tableAttachmentsFileName;

    @FindBy(xpath = "//td[contains(@class,'Filename')]")
    public static WebElement tableCellAttachmentsFileName;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_AlertDetails_AttachmentFilename')]/a[contains(text(),'.')]")
    public static WebElement linkCellAttachmentsFileName;

    @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'CustomerSourceRefID')]/a/b/span")
    public static WebElement linkCustomerSrcRefId;

    @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'AccSrcID')]/a/b/span")
    public static WebElement linkAccountId;

    @FindBy(xpath = "//td[contains(@class,'AccountNumber')]/a/span")
    public static WebElement linkAccountNumber;

    @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'AccountNumber')]/a/b/span")
    public static WebElement linkAccountNumberHaDetails;

    @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'AccountName')]/span")
    public static WebElement accountNameHaDetails;

    @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'SortCode')]/span")
    public static WebElement sortCodeHaDetails;

    @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'AccountSummary')]/span")
    public static WebElement accountSummaryHaDetails;

    @FindBy(xpath = "//td[@class='cell_LBG_HA_Disc_DisclosureDetails']/a")
    public static WebElement disclosureDetailsView;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_AlertID')]/a")
    public static WebElement tableCellAlertId;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertAlertID')]/a")
    public static WebElement tableCellAlertIdHaDetails;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SortCode')]")
    public static WebElement tableCellSortCode;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_AccountNumber')]")
    public static WebElement tableCellAccountNumber;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_AccountName')]")
    public static WebElement tableCellAccountName;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertAlertID')]")
    public static WebElement tableHeaderAlertId;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertScore')]")
    public static WebElement tableHeaderScore;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertType')]")
    public static WebElement tableHeaderAlertType;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertSubType')]")
    public static WebElement tableHeaderAlertSubType;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertStatus')]")
    public static WebElement tableHeaderAlertStatus;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertPrevStatus')]")
    public static WebElement tableHeaderAlertPreviousStatus;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertDateRaised')]")
    public static WebElement tableHeaderAlertDateRaised;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertLastStatusDate')]")
    public static WebElement tableHeaderAlertStatusDate;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertUCAType')]")
    public static WebElement tableHeaderUcaType;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertDomain')]")
    public static WebElement tableHeaderDomain;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_AlertID')]")
    public static WebElement tableSearchForHaHeaderAlertId;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_OrigScore')]")
    public static WebElement tableSearchForHaHeaderOriginalScore;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_AlertType')]")
    public static WebElement tableSearchForHaHeaderAlertType;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_SubType')]")
    public static WebElement tableSearchForHaHeaderAlertSubType;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_ExtStatus')]")
    public static WebElement tableSearchForHaHeaderAlertStatus;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_ExtPrevStatus')]")
    public static WebElement tableSearchForHaHeaderAlertPreviousStatus;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_DateRaised')]")
    public static WebElement tableSearchForHaHeaderAlertDateRaised;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_ExtStatusDate')]")
    public static WebElement tableSearchForHaHeaderAlertStatusDate;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_UCAType')]")
    public static WebElement tableSearchForHaHeaderUcaType;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_UCASubType')]")
    public static WebElement tableSearchForHaHeaderUcaSubType;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_Domain')]")
    public static WebElement tableSearchForHaHeaderDomain;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_FID')]")
    public static WebElement tableSearchForHaHeaderFid;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_SourceSystem')]")
    public static WebElement tableSearchForHaHeaderSourceReference;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_CustomerName')]")
    public static WebElement tableSearchForHaHeaderCustomerName;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_DOB')]")
    public static WebElement tableSearchForHaHeaderDob;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_CustomerAddress')]")
    public static WebElement tableSearchForHaHeaderAddress;

    @FindBy(xpath = "//table[@id='LBG_HA_SearchHistoricAlert_Results_listTable']//tbody//tr//td[0]")
    public static WebElement tableSearchForHaCellAlertId;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_OrigScore')]")
    public static WebElement tableSearchForHaCellOriginalScore;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_AlertType')]")
    public static WebElement tableSearchForHaCellAlertType;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_SubType')]")
    public static WebElement tableSearchForHaCellAlertSubType;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_ExtStatus')]")
    public static WebElement tableSearchForHaCellAlertStatus;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_ExtPrevStatus')]")
    public static WebElement tableSearchForHaCellAlertPreviousStatus;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_DateRaised')]")
    public static WebElement tableSearchForHaCellAlertDateRaised;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_ExtStatusDate')]")
    public static WebElement tableSearchForHaCellAlertStatusDate;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_UCAType')]")
    public static WebElement tableSearchForHaCellUcaType;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_UCASubType')]")
    public static WebElement tableSearchForHaCellUcaSubType;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_Domain')]")
    public static WebElement tableSearchForHaCellDomain;

    @FindBy(xpath = "//td[contains(@class,'Res_FID')]//span")
    public static WebElement tableSearchForHaCellFid;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_SourceSystem')]")
    public static WebElement tableSearchForHaCellSourceReference;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_CustomerName')]")
    public static WebElement tableSearchForHaCellCustomerName;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_DOB')]")
    public static WebElement tableSearchForHaCellDob;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_CustomerAddress')]")
    public static WebElement tableSearchForHaCellAddress;

    @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'StatusResourceKey_internationalized')]")
    public static WebElement amlTxnStatus;

    @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'Warning_value')]")
    public static WebElement amlTxnWarning;

    // Disclosures table
    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_Disc_DisclosureDate')]")
    public static WebElement tableHeaderDisclosureDate;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_Disc_DisclosureCode')]")
    public static WebElement tableHeaderDisclosureCode;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_Disc_Submission')]")
    public static WebElement tableHeaderSubmission;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_Disc_Submission')]")
    public static WebElement tableCellSubmission;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_Disc_ElmerIntelID')]")
    public static WebElement tableHeaderElmerIntelId;

    @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_Disc_DisclosureDetails')]")
    public static WebElement tableHeaderDisclosureDetails;

    @FindBy(xpath = "//td[@class='cell_LBG_HA_Disc_ElmerIntelID']//span")
    public static WebElement tableCellElmerIntelId;

    @FindBy(xpath = "//td[@class='cell_LBG_HA_Disc_DisclosureCode']//span")
    public static WebElement tableCellDisclosureCode;

    // Labels (Example section)
    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'Identifier')]")
    public static WebElement alertDetailsSummaryAlertId;

    @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'Identifier')]")
    public static WebElement alertDetailsSummaryValueAlertId;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'OriginalScore')]")
    public static WebElement alertDetailsSummaryOriginalScore;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'AlertType')]")
    public static WebElement alertDetailsSummaryAlertType;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'TypeSubType')]")
    public static WebElement alertDetailsSummaryAlertSubType;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'ExternalAlertStatus')]")
    public static WebElement alertDetailsSummaryAlertStatus;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'ExtAlertPrevStatus')]")
    public static WebElement alertDetailsSummaryAlertPreviousStatus;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'LbgUcaType')]")
    public static WebElement alertDetailsSummaryUcaType;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'LbgUcaSubType')]")
    public static WebElement alertDetailsSummaryUcaSubType;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'FID')]")
    public static WebElement alertDetailsSummaryFid;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'Name')]")
    public static WebElement alertDetailsSummaryCustomerName;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'BranchAddress')]")
    public static WebElement alertDetailsSummaryAddress;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'CustomerSourceRefID')]")
    public static WebElement alertDetailsSummaryCustomerId;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'CreatedOn')]")
    public static WebElement alertDetailsSummaryCreatedDate;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'ReportingBranch')]")
    public static WebElement alertDetailsSummaryReportingBranch;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'AccSrcID')]")
    public static WebElement alertDetailsSummaryAccountId;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'AccountOpened')]")
    public static WebElement alertDetailsSummaryAccountOpened;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'EventDate')]")
    public static WebElement alertDetailsSummaryEventDate;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'ExtAlertStatusDate')]")
    public static WebElement alertDetailsSummaryExtStatusDate;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'ProductType')]")
    public static WebElement alertDetailsSummaryProductType;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'RankedScore')]")
    public static WebElement alertDetailsSummaryRankedScore;

    @FindBy(xpath = "(//span[contains(@class,'pairLeft') and contains(@class,'HA_Branch')])[3]")
    public static WebElement alertDetailsSummaryBranch;

    @FindBy(xpath = "(//span[contains(@class,'pairLeft') and contains(@class,'HA_Branch')])[2]")
    public static WebElement alertDetailsSummaryBranchTntCode;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'AccountNumber')]")
    public static WebElement alertDetailsSummaryAccountNumber;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'Domain')]")
    public static WebElement alertDetailsSummaryDomain;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'AlertID')]")
    public static WebElement disclosureDetailsSummaryAlertId;

    @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'AlertID')]")
    public static WebElement disclosureDetailsSummaryValueAlertId;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'InstitutionName')]")
    public static WebElement disclosureDetailsSummaryInstitutionName;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'DisclosureDate')]")
    public static WebElement disclosureDetailsSummaryDisclosureDate;

    @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'ConstructiveTrust')]")
    public static WebElement disclosureDetailsSummaryConstructiveTrust;

    @FindBy(css = "span.pairRight.fieldspan_LBG_HA_CustomerDetailsID a")
    public static WebElement customerId;

    @FindBy(xpath = "//*[text()='X']//parent::a")
    public static WebElement alertIdLink;

    @FindBy(xpath = "//span[contains(@class,'icon-arrow-left')]")
    public static WebElement navigateBack;

    @FindBy(xpath = "//*[@class='cs-heading-navigation']//h1")
    public static WebElement getAlertTitle;

    @FindBy(xpath = "//a[text()='Disclosure Details']")
    public static WebElement disclosureHeader;

    @FindBy(xpath = "//a[text()='Company Name Details']")
    public static WebElement companyNameDetails;

    @FindBy(xpath = "//a[text()='Transactions']")
    public static WebElement transactionsDetailsHeader;

    @FindBy(xpath = "//a[contains(@title,'Customer ID')]")
    public static WebElement customerIdLink;

    @FindBy(xpath = "//a[text()='Historic Customer Details']")
    public static WebElement historicCustomerDetails;

    @FindBy(xpath = "//a[contains(@title,'FID')]")
    public static WebElement fidLink;

    @FindBy(xpath = "//a[contains(@title,'Account Number')]")
    public static WebElement accountIdLink;

    @FindBy(xpath = "//a[text()='Historic Account Details']")
    public static WebElement historicAccountDetails;

    @FindBy(xpath = "//a[text()='Historic Alert']")
    public static WebElement historicAlert;

    @FindBy(xpath = "//input[contains(@id,'CompanyName')]")
    public static WebElement companyName;

    @FindBy(xpath = "//input[contains(@id,'Forename')]")
    public static WebElement forename;

    @FindBy(xpath = "//input[contains(@id,'Lastname')]")
    public static WebElement lastName;

    @FindBy(xpath = "//table[@id='LBG_HA_HistoricAlertAccount_list']")
    public static WebElement historicAlertList;

}