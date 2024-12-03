package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class MinorGroupPage {
	
	//input
	public static By input_Name		=By.name("NAME");


	
	//button
	public static By button_Save      =By.xpath("//span[text()='Save']");
	public static By button_Save_Disabled=By.xpath("//a[contains(@class,'disabled')]/span[text()='Save']");
	public static By button_Assign    =By.xpath("//*[text()='Assign (Single Action)']");
    public static By button_Close     =By.xpath("//*[text()='Close']");
    
    public static By table_column_checkBox = By.xpath("//input[contains(@name,'check')]");
    public static By tablecell_MinorGroupName=By.xpath("//td[contains(@class,'Name')]/a");
    public static By button_Mass_Assign=By.xpath("//img[@alt='Assign Minor Group']");
    public static By button_Mass_Assign_disabled=By.xpath("//a[contains(@class,'disabled')]/span[text()='Assign']");


	
}
