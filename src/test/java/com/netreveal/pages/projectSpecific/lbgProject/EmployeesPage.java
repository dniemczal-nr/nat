package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class EmployeesPage {

	//inputs
	public static By input_Employee_Id=By.name("EMPLOYEE_ID");
	//button
	public static By button_search=By.id("Search_spanicon");
	public static By button_Clear=By.id("clear_spanicon");
	//table 
	public static By table_Select_Employee=By.xpath("//td[contains(@class,'SELECT_EMPLOYEE')]/a");
}
