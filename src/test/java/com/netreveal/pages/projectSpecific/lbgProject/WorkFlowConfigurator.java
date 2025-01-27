package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
//import org.openqa.selenium.By;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class WorkFlowConfigurator extends CommonNetRevealPage<HomePage> {


    // textField
    @FindBy(xpath = "//input[@name='ELEMENT_CODE']")
    public static WebElement input_ElementCode;

    // Button
    @FindBy(id = "clear")
    public static WebElement button_Clear;

    @FindBy(id = "Filter")
    public static WebElement button_Filter;

    // Tab
    @FindBy(xpath = "//a[text()=\"Status Codes\"]")
    public static WebElement tab_statusCode;

    // Table
    @FindBy(xpath = "//td[@class='cell_sys_workflow_status_code_field']//span")
    public static WebElement table_statusCodes_code;

    // Label
    @FindBy(xpath = "//label[text()='Application']/../following-sibling::*/span")
    public static WebElement label_Application;

    @FindBy(xpath = "//a[text()=\"Filter Elements\"]")
    public static WebElement label_Filter;

    // Dropdown (ddn)
    @FindBy(xpath = "//select[@name='APPLICATION_ID']")
    public static WebElement ddn_Application;

    // Input
    @FindBy(xpath = "//input[@name='STATUS_CODE']")
    public static WebElement input_code;

    @FindBy(xpath = "//input[@name='STATUS_NAME']")
    public static WebElement input_name;

    @FindBy(xpath = "//input[@name='ELEMENT_NAME']")
    public static WebElement input_ElementName;

    @FindBy(xpath = "//input[@name='STATUS_RESOURCE_KEY']")
    public static WebElement input_resource_key;
}
