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
    public static WebElement input_Reporting_Sort_Code;

    @FindBy(id = "LBG_AML__ManualAlertDetails_v32_ManSAR_UK__LBG_AML__ReportingSortCode_RO_v32")
    public static WebElement input_Reporting_Sort_Code1;

    @FindBy(name = "LBG_REPORTING_SORT_CODE")
    public static WebElement inputReportingSortCode2;

    @FindBy(name = "FILE_URL")
    public static WebElement input_File_URL;

    @FindBy(name = "REPORTED_BY")
    public static WebElement field_Reported_By;

    //Drop Down objects
    @FindBy(name = "DOMAIN_ID")
    public static WebElement dropdownTypeOrSubType;

    @FindBy(name = "ORGUNIT_ID")
    public static WebElement dropdown_orgnization_unit;

    @FindBy(name = "GROUP_ID")
    public static WebElement dropdownGroupId;

    @FindBy(name = "AL_DOM_REP_REASON_CODE_PARENT")
    public static WebElement dropdownAlertCategory;

    @FindBy(name = "AL_DOM_REP_REASON_CODE")
    public static WebElement dropdownSubCategory;

    @FindBy(name = "REASON_CODE")
    public static WebElement dropdown_Alert_Reason;

    @FindBy(xpath = "//ul[@class='chosen-results']/li")
    public static WebElement dropdown_Reporting_Sort_Code_Results;

    @FindBy(name = "ALERT_TYPE")
    public static WebElement dropdownAlertType;

    @FindBy(xpath = "//select[contains(@id,'CONSENT')]")
    public static WebElement dropdown_Consent;

    @FindBy(xpath = "//select[contains(@id,'BUREAU')]")
    public static WebElement dropdown_Bureau;

    //button
    @FindBy(id = "Continue_spanicon")
    public static WebElement buttonContinue;

    @FindBy(id = "Save_spanicon")
    public static WebElement buttonSave;

    @FindBy(xpath = "//div[contains(@id,'ReportingSortCode')]//span")
    public static WebElement button_Reporting_Sort_Code;

    @FindBy(id = "LBG_AML__ManualAlertDetails_v32_UK__LBG_AML__ReportingSortCode_RO_v32")
    public static WebElement txt_Reporting_Sort_Code;

    @FindBy(id = "LBG_AML__ManualAlertDetails_v32_ManSAR_UK__LBG_AML__ReportingSortCode_RO_v32")
    public static WebElement new_txt_Reporting_Sort_Code;

    @FindBy(xpath = "//img[@alt='Create New Alert']")
    public static WebElement btn_CreateAlertHomePage;

    @FindBy(xpath = "//a[@title='Create New Alert' and @class='menuClickPoint']")
    public static WebElement buttonQuickCreateAlertHomePage;

    @FindBy(xpath = "//span[contains(@id,'CreateAlert') and text()='AML - Manual SAR']")
    public static WebElement btn_QuickCreateManualSARAlert;

    @FindBy(id = "Search_spanicon")
    public static WebElement buttonSearch;

    //Label Related Objects
    @FindBy(className = "pairLeft")
    public static WebElement label_WorkFlow_Step_Count;

    @FindBy(className = "success")
    public static WebElement labelSuccess;

    @FindBy(xpath = "/html/body/header/nav/div[1]/h1")
    public static WebElement label_header;

    //checkbox
    @FindBy(xpath = "//input[contains(@name,'Investigated')]")
    public static WebElement checkbox_To_Be_Investigated;

    @FindBy(xpath = "//input[contains(@id,'account') and @type='checkbox']")
    public static WebElement checkbox_Sortcode_Account_Number;

    @FindBy(xpath = "//input[contains(@id,'DOB') and @type='checkbox']")
    public static WebElement checkbox_DOB;

    @FindBy(xpath = "//input[contains(@id,'Suspicion') and @type='checkbox']")
    public static WebElement checkbox_Reason_For_Suspicion;

    @FindBy(xpath = "//input[contains(@id,'SortCode') and @type='checkbox']")
    public static WebElement checkbox_Reporting_Sort_Code;

    @FindBy(xpath = "//input[contains(@id,'ReporterContactNumber') and @type='checkbox']")
    public static WebElement checkbox_Reporter_Contacter_Number;

    @FindBy(xpath = "//input[contains(@id,'TMUNorth') and @type='checkbox']")
    public static WebElement checkbox_TMU_North_Generated;

    @FindBy(xpath = "//input[contains(@id,'PreEventTMU') and @type='checkbox']")
    public static WebElement checkbox_Pre_Event_TMU;

    @FindBy(xpath = "//input[contains(@id,'CustomerName') and @type='checkbox']")
    public static WebElement checkbox_Customer_Name;

    @FindBy(xpath = "//input[contains(@id,'CustomerInformation') and @type='checkbox']")
    public static WebElement checkbox_Customer_Information;

    @FindBy(xpath = "//input[contains(@id,'TransactionalEvidence') and @type='checkbox']")
    public static WebElement checkbox_Transactional_Evidence;

    @FindBy(xpath = "//input[contains(@id,'ReporterName') and @type='checkbox']")
    public static WebElement checkbox_Reporter_Name;

    @FindBy(xpath = "//input[contains(@id,'SouthGenerated') and @type='checkbox']")
    public static WebElement checkbox_TMU_South_Generated;

    @FindBy(xpath = "//input[contains(@id,'Unable') and @type='checkbox']")
    public static WebElement checkbox_Unable_To_Read_Form;

}
