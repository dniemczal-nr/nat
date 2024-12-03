package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class AdminstrationPage {

	public static By ddn_ParameterFillingValue = By.xpath("//select[@name='DISCLOSURE_FILING_TYPE']");
	public static By ddn_InGroup = By.xpath("//select[@name='USER_GROUP']");
	public static By ddn_Entity = By.xpath("//select[@name='CM_ENTITY_ID']");
	public static By Selected_ddn_Entity = By.xpath("//select[@name='CM_ENTITY_ID']//option[@selected]");
	public static By Selected_ddn_Type = By.xpath("//select[@name='DOMAIN_ID']//option[@selected]");
	
	public static By btn_Save = By.xpath("//span[text()='Save']");
	public static By btn_Submit = By.xpath("//span[text()='Submit']");
	public static By btn_Close = By.xpath("//a[@title='Close Popup']");
	public static By btn_delete = By.xpath("//img[@alt='Delete']");
	public static By btn_ok = By.xpath("//span[text()='OK']");
	public static By btn_subscribe = By.xpath("//*[text()='Subscribe']");
	public static By btn_Unsubscribe = By.xpath("//*[text()='Unsubscribe']");

	public static By input_UserName = By.xpath("//input[@name='USER_NAME']");
	public static By input_Parameter = By.xpath("//input[@name='PARAMETER_KEY']");
	public static By input_value = By.xpath("//input[@name='VALUE']");
	public static By input_QueueName = By.xpath("//input[@id='wqr_queue_details_section__wqr_queue_name_field']");
	public static By input_Description = By.xpath("//textarea[@id='wqr_queue_details_section__wqr_queue_description_field']");
	public static By img_Edit = By.xpath("//img[@alt='Edit']");

	public static By tab_Reports = By.xpath("//a[text()='Reports']");
	public static By table_ReportId = By.xpath("//td[contains(@class,'ID')]");
	public static By table_name = By
			.xpath("//table//tr[@id='wqr_matching_users_sectionrow0']//td[@class='cell_wqr_list_user_name_field']//a");
	public static By table_name_Subscriber = By.xpath(
			"//table[@id='wqr_candidate_queues_section_listTable']//td[@class='cell_wqr_list_queue_name_field']");
	public static By table_name_UnSubscriber = By.xpath(
			"//table[@id='wqr_user_is_subscribed_section_listTable']//td[@class='cell_wqr_list_queue_name_field']");
	public static By table_QueueName = By.xpath("//td[@class='cell_wqr_list_queue_name_field']//a//span");

	public static By checkBox_TableSubscriber = By
			.xpath("//tr[contains(@id,'wqr_candidate_queues')]//label[contains(@for,'checkedRow')]");
	public static By checkBox_TableUnSubscriber = By
			.xpath("//tr[contains(@id,'wqr_user_is_subscribed_sectionrow')]//label[contains(@for,'checkedRow')]");
	public static By CompletedExpression = By.xpath("//div[@class='logicalExpression']//span");
}
