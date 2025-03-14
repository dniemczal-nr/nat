package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;

import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class CreateAlertPage extends CommonNetRevealPage<HomePage> {
    //Text Area objects


        @FindBy(name = "ALERT_TEXT")
        public static WebElement textAreaAlertDescription;

        //input box objects
        @FindBy(name = "ALERT_SCORE")
        public static WebElement input_Alert_Score;

        @FindBy(id = "LBG_AML__CreateAlertStep2_v32_ManSAR_UK__LBG_AML__CreateAlert_ReportingSortCode")
        public static WebElement inputReportingSortCode;

        @FindBy(id = "LBG_AML__ManualAlertDetails_v32_ManSAR_UK__LBG_AML__ReportingSortCode_RO_v32")
        public static WebElement input_Reporting_Sort_Code1;

        @FindBy(name = "LBG_REPORTING_SORT_CODE")
        public static WebElement inputReportingSortCode2;

        @FindBy(name = "FILE_URL")
        public static WebElement inputFileUrl;

        @FindBy(name = "REPORTED_BY")
        public static WebElement fieldReportedBy;

        //Drop Down objects
        @FindBy(name = "DOMAIN_ID")
        public static WebElement dropdownTypeOrSubType;

        @FindBy(name = "ORGUNIT_ID")
        public static WebElement dropdownOrgnizationUnit;

        @FindBy(name = "GROUP_ID")
        public static WebElement dropdownGroupId;

        @FindBy(name = "AL_DOM_REP_REASON_CODE_PARENT")
        public static WebElement dropdownAlertCategory;

        @FindBy(name = "AL_DOM_REP_REASON_CODE")
        public static WebElement dropdownSubCategory;

        @FindBy(name = "REASON_CODE")
        public static WebElement dropdownAlertReason;

        @FindBy(xpath = "//ul[@class='chosen-results']/li")
        public static WebElement dropdown_Reporting_Sort_Code_Results;

        @FindBy(name = "ALERT_TYPE")
        public static WebElement dropdownAlertType;

        @FindBy(xpath = "//select[contains(@id,'CONSENT')]")
        public static WebElement dropdownConsent;

        @FindBy(xpath = "//select[contains(@id,'BUREAU')]")
        public static WebElement dropdownBureau;

        //button
        @FindBy(id = "Continue_spanicon")
        public static WebElement buttonContinue;

        @FindBy(id = "Save_spanicon")
        public static WebElement buttonSave;

        @FindBy(xpath = "//div[contains(@id,'ReportingSortCode')]//span")
        public static WebElement buttonReportingSortCode;

        @FindBy(id = "LBG_AML__ManualAlertDetails_v32_UK__LBG_AML__ReportingSortCode_RO_v32")
        public static WebElement txt_Reporting_Sort_Code;

        @FindBy(id = "LBG_AML__ManualAlertDetails_v32_ManSAR_UK__LBG_AML__ReportingSortCode_RO_v32")
        public static WebElement newTextReportingSortCode;

        @FindBy(xpath = "//img[@alt='Create New Alert']")
        public static WebElement buttonCreateAlertHomePage;

        @FindBy(xpath = "//a[@title='Create New Alert' and @class='menuClickPoint']")
        public static WebElement buttonQuickCreateAlertHomePage;

        @FindBy(xpath = "//span[contains(@id,'CreateAlert') and text()='AML - Manual SAR']")
        public static WebElement buttonQuickCreateManualSarAlert;

        @FindBy(id = "Search_spanicon")
        public static WebElement buttonSearch;

        //Label Related Objects
        @FindBy(className = "pairLeft")
        public static WebElement labelWorkflowStepCount;

        @FindBy(className = "success")
        public static WebElement labelSuccess;

        @FindBy(xpath = "/html/body/header/nav/div[1]/h1")
        public static WebElement labelHeader;

        //checkbox
        @FindBy(xpath = "//input[contains(@name,'Investigated')]")
        public static WebElement checkboxToBeInvestigated;

        @FindBy(xpath = "//input[contains(@id,'account') and @type='checkbox']")
        public static WebElement checkboxSortCodeAccountNumber;

        @FindBy(xpath = "//input[contains(@id,'DOB') and @type='checkbox']")
        public static WebElement checkboxDob;

        @FindBy(xpath = "//input[contains(@id,'Suspicion') and @type='checkbox']")
        public static WebElement checkboxReasonForSuspicion;

        @FindBy(xpath = "//input[contains(@id,'SortCode') and @type='checkbox']")
        public static WebElement checkboxReportingSortCode;

        @FindBy(xpath = "//input[contains(@id,'ReporterContactNumber') and @type='checkbox']")
        public static WebElement checkboxReporterContactNumber;

        @FindBy(xpath = "//input[contains(@id,'TMUNorth') and @type='checkbox']")
        public static WebElement checkboxTmuNorthGenerated;

        @FindBy(xpath = "//input[contains(@id,'PreEventTMU') and @type='checkbox']")
        public static WebElement checkboxPreEventTmu;

        @FindBy(xpath = "//input[contains(@id,'CustomerName') and @type='checkbox']")
        public static WebElement checkboxCustomerName;

        @FindBy(xpath = "//input[contains(@id,'CustomerInformation') and @type='checkbox']")
        public static WebElement checkboxCustomerInformation;

        @FindBy(xpath = "//input[contains(@id,'TransactionalEvidence') and @type='checkbox']")
        public static WebElement checkboxTransactionalEvidence;

        @FindBy(xpath = "//input[contains(@id,'ReporterName') and @type='checkbox']")
        public static WebElement checkboxReporterName;

        @FindBy(xpath = "//input[contains(@id,'SouthGenerated') and @type='checkbox']")
        public static WebElement checkboxTmuSouthGenerated;

        @FindBy(xpath = "//input[contains(@id,'Unable') and @type='checkbox']")
        public static WebElement checkboxUnableToReadForm;

}
