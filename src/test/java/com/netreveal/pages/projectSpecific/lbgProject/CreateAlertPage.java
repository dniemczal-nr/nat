package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class CreateAlertPage {
	//Text Area objects
	public static By textarea_Alert_Description=By.name("ALERT_TEXT");
	
	//input box objects
	public static By input_Alert_Score=By.name("ALERT_SCORE");
	public static By input_Reporting_Sort_Code=By.id("LBG_AML__CreateAlertStep2_v32_ManSAR_UK__LBG_AML__CreateAlert_ReportingSortCode");
	public static By input_Reporting_Sort_Code1=By.id("LBG_AML__ManualAlertDetails_v32_ManSAR_UK__LBG_AML__ReportingSortCode_RO_v32");
	public static By input_Reporting_Sort_Code2=By.name("LBG_REPORTING_SORT_CODE");
    public static By input_File_URL	=By.name("FILE_URL");
	public static By field_Reported_By=By.name("REPORTED_BY");
	//Drop Down objects
	public static By dropdown_TypeORSubType=By.name("DOMAIN_ID");
	public static By dropdown_orgnization_unit=By.name("ORGUNIT_ID");
	public static By dropdown_group_ID=By.name("GROUP_ID");
	public static By dropdown_Alert_category=By.name("AL_DOM_REP_REASON_CODE_PARENT");
	public static By dropdown_Sub_Category=By.name("AL_DOM_REP_REASON_CODE");
	public static By dropdown_Alert_Reason=By.name("REASON_CODE");
	public static By dropdown_Reporting_Sort_Code_Results=By.xpath("//ul[@class='chosen-results']/li");
    public static By dropdown_Alert_Type=By.name("ALERT_TYPE");
    public static By dropdown_Consent=By.xpath("//select[contains(@id,'CONSENT')]");
    public static By dropdown_Bureau=By.xpath("//select[contains(@id,'BUREAU')]");

	//button
	public static By btn_continue			=By.id("Continue_spanicon");
	//public static By btn_continue1			=By.xpath("//*[@id='Continue']");
	public static By btn_Save				=By.id("Save_spanicon");
	
	public static By button_Reporting_Sort_Code=By.xpath("//div[contains(@id,'ReportingSortCode')]//span");
	public static By txt_Reporting_Sort_Code = By.id("LBG_AML__ManualAlertDetails_v32_UK__LBG_AML__ReportingSortCode_RO_v32");
	public static By new_txt_Reporting_Sort_Code = By.id("LBG_AML__ManualAlertDetails_v32_ManSAR_UK__LBG_AML__ReportingSortCode_RO_v32");
	
	public static By btn_CreateAlertHomePage          = By.xpath("//img[@alt='Create New Alert']");
	public static By btn_QuickCreateAlertHomePage              = By.xpath("//a[@title='Create New Alert' and @class='menuClickPoint']");
	public static By btn_QuickCreateManualSARAlert             = By.xpath("//span[contains(@id,'CreateAlert') and text()='AML - Manual SAR']");

	public static By button_Search			=By.id("Search_spanicon");
	//Label Related Objects
	public static By label_WorkFlow_Step_Count=By.className("pairLeft");
	public static By label_success=By.className("success");
	public static By label_header=By.xpath("/html/body/header/nav/div[1]/h1");
	//checkbox
    public static By checkbox_To_Be_Investigated = By.xpath("//input[contains(@name,'Investigated')]");
    public static By checkbox_Sortcode_Account_Number = By.xpath("//input[contains(@id,'account') and @type='checkbox']");
    public static By checkbox_DOB = By.xpath("//input[contains(@id,'DOB') and @type='checkbox']");
    public static By checkbox_Reason_For_Suspicion = By.xpath("//input[contains(@id,'Suspicion') and @type='checkbox']");
    public static By checkbox_Reporting_Sort_Code = By.xpath("//input[contains(@id,'SortCode') and @type='checkbox']");
    public static By checkbox_Reporter_Contacter_Number = By.xpath("//input[contains(@id,'ReporterContactNumber') and @type='checkbox']");
    public static By checkbox_TMU_North_Generated = By.xpath("//input[contains(@id,'TMUNorth') and @type='checkbox']");
    public static By checkbox_Pre_Event_TMU = By.xpath("//input[contains(@id,'PreEventTMU') and @type='checkbox']");
    public static By checkbox_Customer_Name = By.xpath("//input[contains(@id,'CustomerName') and @type='checkbox']");
    public static By checkbox_Customer_Information = By.xpath("//input[contains(@id,'CustomerInformation') and @type='checkbox']");
    public static By checkbox_Transactional_Evidence = By.xpath("//input[contains(@id,'TransactionalEvidence') and @type='checkbox']");
    public static By checkbox_Reporter_Name = By.xpath("//input[contains(@id,'ReporterName') and @type='checkbox']");
    public static By checkbox_TMU_South_Generated = By.xpath("//input[contains(@id,'SouthGenerated') and @type='checkbox']");
    public static By checkbox_Unable_To_Read_Form = By.xpath("//input[contains(@id,'Unable') and @type='checkbox']");

  
	
	
	
	
}
