package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class CreateCasePage {

	public static By header_text		=By.xpath("/html/body/header/nav/div[1]/h1");
	public static By one_of_two_step	=By.className("pairLeft");
	//input
	public static By input_Alternative_Identifier	=By.name("ALTERNATE_CASE_ID");
	public static By input_case_name				=By.xpath("//*[@name='CASE_NAME']");
	public static By input_case_name1				=By.xpath("//*[@id='LBG_AML_CaseDetails_v32_ManSAR_UK__LBG_AML__CaseName_Edit_v32']");
	public static By input_case_name2				=By.xpath("//*[@id='LBG_EIM_CreateCase_2__LBG_EIM_NameCreateCase_1']");


	public static By input_Due_Date					=By.name("DUE_DATE");
	
	//text area
	public static By text_area_case_description		=By.xpath("//*[@id='LBG_EIM_CreateCase_1__LBG_EIM_DescriptionCreateCase']");
	public static By text_area_case_description1		=By.xpath("//*[@name='CASE_DESCRIPTION']");

	public static By text_area_case_age             =By.xpath("//span[contains(@class,'pairRight fieldspan_LBG_AML_CaseAge_RO_v32 ')]");
	//dropdown
	public static By dropdown_type_subType			=By.name("DOMAIN_ID");
	public static By dropdown_orgnization_unit		=By.name("ORGANIZATION_UNIT");
	public static By dropdown_CASE_RISK				=By.name("CASE_RISK");
	public static By dropdown_Category				=By.name("DOM_REP_REASON_CODE_PARENT");
	public static By dropdown_Sub_Category			=By.name("DOM_REP_REASON_CODE");
	public static By dropdown_Bureau                       =By.name("BUREAU");
    public static By dropdown_Consent                      =By.name("CONSENT");

	//button
	public static By btn_QuickCreateCaseHomePage    = By.xpath("//a[@title='Create New Case' and @class='menuClickPoint']");
    public static By btn_QuickCreateManualSARCase   = By.xpath("//span[contains(@id,'CreateCaseOneClick') and text()='AML - Manual SAR']");
	public static By btn_CreateCaseHomePage         = By.xpath("//img[@alt='Create New Case']");
	public static By button_Continue 				=By.id("Continue_spanicon");
	public static By button_Save					=By.id("Save_spanicon");
	public static By button_Update_Case_Details		=By.xpath("//span[text()='Update Case Details']");
	//label
	public static By label_sucess_message			=By.className("success");
	public static By label_type_subType				=By.xpath("//span[contains(@class,'TypeSubType') and contains(@class,'Right')]");
	
public static By label_WorkFlow_Step_Count=By.className("pairLeft"); //new xpath added by BAE

//--------------->NCA changes       updated by BAE

   public static By ddn_consent=By.xpath("//select[@name='CONSENT']");
   public static By img_CreateCaseOnCustomer         =By.xpath("//img[@alt='Create case on selected customer(s)']");
   public static By updatedCaseType = By.name("CASE_TYPE");
   public static By img_CreateCase_icon = By.xpath("//img[@alt='Create New Case']");
   public static By selectAlertCheckBox = By.xpath("(//*[text()='Select Row'])[1]");
   public static By createCaseFromSelCus = By.xpath("//*[@alt='Link alert(s) to a new case']");	
   public static By openAMLAlertTab = By.xpath("//a[text()='Open AML Alerts']");
   public static By warningMessage = By.xpath("//*[contains(text(),'WRN5720')]");

}
