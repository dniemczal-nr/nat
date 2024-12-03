package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class WorkFlowConfigurator {
	
    //textField
	public static By input_ElementCode    =By.xpath("//input[@name='ELEMENT_CODE']");
	
	//Button
	
	public static By button_Clear        = By.id("clear");
	public static By button_Filter       = By.id("Filter");
	
	//Tab
	public static By tab_statusCode      =By.xpath("//a[text()=\"Status Codes\"]");
	
	//Table
	public static By table_statusCodes_code =By.xpath("//td[@class='cell_sys_workflow_status_code_field']//span");
	
	
	
	//label
	public static By label_Application     =By.xpath("//label[text()='Application']/../following-sibling::*/span");
	public static By label_Filter          = By.xpath("//a[text()=\"Filter Elements\"]");

	
	
	//ddn
	public static By ddn_Application        =By.xpath("//select[@name='APPLICATION_ID']");
	
	
	//input
	
	public static By input_code              =By.xpath("//input[@name='STATUS_CODE']");
	public static By input_name              =By.xpath("//input[@name='STATUS_NAME']");
	public static By input_ElementName        =By.xpath("//input[@name='ELEMENT_NAME']");
	public static By input_resource_key      =By.xpath("//input[@name='STATUS_RESOURCE_KEY']");
}
