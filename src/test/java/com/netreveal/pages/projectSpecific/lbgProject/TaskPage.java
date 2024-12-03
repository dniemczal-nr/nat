package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class TaskPage {
	
	//text area
	public static By textarea_Description=By.name("DESCRIPTION");
	//input
	public static By input_Due_Date	=By.xpath("//input[contains(@id,'DueDate')]");
	public static By input_TaskFor=By.xpath("//input[contains(@id,'dueDate')]");
	//button
	public static By button_Save=By.xpath("//span[text()='Save']");
	public static By button_Delete=By.xpath("//span[text()='Delete']");
	public static By button_Delegate=By.xpath("//span[text()='Delegate To']"); 
	public static By button_Show_Selected_Day=By.xpath("//span[contains(@id,'ShowSelectedDay')]"); 
	//img button
	public static By imgbutton_Delete=By.xpath("//img[@alt='Delete']");
	public static By imgbutton_Link_Alert=By.xpath("//img[@alt='Link another Alert to the Task']");
	public static By imgbutton_My_Task	=By.xpath("//img[@alt='My Tasks']");
	//table
	public static By table_cell_Description=By.xpath("//td[contains(@class,'Description') or contains(@class,'urlLink')]/a");
	public static By table_cell_Unlink=By.xpath("//img[@alt='Remove the task link from the Alert']");
	public static By table_cell_Unlink_disabled=By.xpath("//img[@alt='Remove the task link from the Alert' and contains(@class,'disabled')]");
	public static By table_cell_Source=By.xpath("//td[contains(@class,'Task_SOURCE')]");
	//checkbox
	public static By checkbox_tasks=By.xpath("//td/input[@type='checkbox']");
	//link
	public static By link_Link_To_Alerts=By.xpath("//a[text()='Linked To Alert(s)']");
	public static By link_MarkAs_Done	=By.xpath("//span[text()='Mark as Done']");
	public static By link_Mark_As_ToDo	=By.xpath("//span[text()='Mark as To Do']");
	public static By link_Task_Return_To_Previous_Screen		=By.xpath("//span[contains(@id,'TaskReturn')]");
	//dropdown
	public static By dropdown_Status=By.name("STATUS_ID");
	public static By dropdown_Reminder=By.name("REMINDER");
	//label
	public static By label_no_row=By.xpath("//div[@class='nodata']");

}
