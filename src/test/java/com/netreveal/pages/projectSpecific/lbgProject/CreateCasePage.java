package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateCasePage extends CommonNetRevealPage<HomePage> {

    @FindBy(xpath = "/html/body/header/nav/div[1]/h1")
    public static WebElement headerText;

    @FindBy(className = "pairLeft")
    public static WebElement one_of_two_step;

    // input
    @FindBy(name = "ALTERNATE_CASE_ID")
    public static WebElement input_Alternative_Identifier;

    @FindBy(xpath = "//*[@name='CASE_NAME']")
    public static WebElement inputCaseName;

    @FindBy(xpath = "//*[@id='LBG_AML_CaseDetails_v32_ManSAR_UK__LBG_AML__CaseName_Edit_v32']")
    public static WebElement input_case_name1;

    @FindBy(xpath = "//*[@id='LBG_EIM_CreateCase_2__LBG_EIM_NameCreateCase_1']")
    public static WebElement input_case_name2;

    @FindBy(name = "DUE_DATE")
    public static WebElement inputDueDate;

    // text area
    @FindBy(xpath = "//*[@id='LBG_EIM_CreateCase_1__LBG_EIM_DescriptionCreateCase']")
    public static WebElement text_area_case_description;

    @FindBy(xpath = "//*[@name='CASE_DESCRIPTION']")
    public static WebElement textAreaCaseDescription1;

    @FindBy(xpath = "//span[contains(@class,'pairRight fieldspan_LBG_AML_CaseAge_RO_v32 ')]")
    public static WebElement text_area_case_age;

    // dropdown
    @FindBy(name = "DOMAIN_ID")
    public static WebElement dropdownTypeSubType;

    @FindBy(name = "ORGANIZATION_UNIT")
    public static WebElement dropdown_orgnization_unit;

    @FindBy(name = "CASE_RISK")
    public static WebElement dropdown_CASE_RISK;

    @FindBy(name = "DOM_REP_REASON_CODE_PARENT")
    public static WebElement dropdown_Category;

    @FindBy(name = "DOM_REP_REASON_CODE")
    public static WebElement dropdown_Sub_Category;

    @FindBy(name = "BUREAU")
    public static WebElement dropdown_Bureau;

    @FindBy(name = "CONSENT")
    public static WebElement dropdown_Consent;

    // button
    @FindBy(xpath = "//a[@title='Create New Case' and @class='menuClickPoint']")
    public static WebElement btn_QuickCreateCaseHomePage;

    @FindBy(xpath = "//span[contains(@id,'CreateCaseOneClick') and text()='AML - Manual SAR']")
    public static WebElement btn_QuickCreateManualSARCase;

    @FindBy(xpath = "//img[@alt='Create New Case']")
    public static WebElement btn_CreateCaseHomePage;

    @FindBy(id = "Continue_spanicon")
    public static WebElement buttonContinue;

    @FindBy(id = "Save_spanicon")
    public static WebElement buttonSave;

    @FindBy(xpath = "//span[text()='Update Case Details']")
    public static WebElement buttonUpdateCaseDetails;

    // label
    @FindBy(className = "success")
    public static WebElement labelSuccessMessage;

    @FindBy(xpath = "//span[contains(@class,'TypeSubType') and contains(@class,'Right')]")
    public static WebElement labelTypeSubType;

    @FindBy(className = "pairLeft")
    public static WebElement label_WorkFlow_Step_Count;

    // NCA changes
    @FindBy(xpath = "//select[@name='CONSENT']")
    public static WebElement dropdownConsent;

    @FindBy(xpath = "//img[@alt='Create case on selected customer(s)']")
    public static WebElement img_CreateCaseOnCustomer;

    @FindBy(name = "CASE_TYPE")
    public static WebElement updatedCaseType;

    @FindBy(xpath = "//img[@alt='Create New Case']")
    public static WebElement img_CreateCase_icon;

    @FindBy(xpath = "(//*[text()='Select Row'])[1]")
    public static WebElement selectAlertCheckBox;

    @FindBy(xpath = "//*[@alt='Link alert(s) to a new case']")
    public static WebElement createCaseFromSelCus;

    @FindBy(xpath = "//a[text()='Open AML Alerts']")
    public static WebElement openAMLAlertTab;

    @FindBy(xpath = "//*[contains(text(),'WRN5720')]")
    public static WebElement warningMessage;

}
