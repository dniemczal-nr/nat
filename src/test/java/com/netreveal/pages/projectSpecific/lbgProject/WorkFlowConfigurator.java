package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;


import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class WorkflowConfigurator extends CommonNetRevealPage<HomePage> {

    // textField
    @FindBy(xpath = "//input[@name='ELEMENT_CODE']")
    public static WebElement inputElementCode;

    // Button
    @FindBy(id = "clear")
    public static WebElement buttonClear;

    @FindBy(id = "Filter")
    public static WebElement buttonFilter;

    // Tab
    @FindBy(xpath = "//a[text()=\"Status Codes\"]")
    public static WebElement tabStatusCode;

    // Table
    @FindBy(xpath = "//td[@class='cell_sys_workflow_status_code_field']//span")
    public static WebElement tableStatusCodesCode;

    // Label
    @FindBy(xpath = "//label[text()='Application']/../following-sibling::*/span")
    public static WebElement labelApplication;

    @FindBy(xpath = "//a[text()=\"Filter Elements\"]")
    public static WebElement labelFilter;

    // Dropdown (ddn)
    @FindBy(xpath = "//select[@name='APPLICATION_ID']")
    public static WebElement dropdownApplication;

    // Input
    @FindBy(xpath = "//input[@name='STATUS_CODE']")
    public static WebElement inputCode;

    @FindBy(xpath = "//input[@name='STATUS_NAME']")
    public static WebElement inputName;

    @FindBy(xpath = "//input[@name='ELEMENT_NAME']")
    public static WebElement inputElementName;

    @FindBy(xpath = "//input[@name='STATUS_RESOURCE_KEY']")
    public static WebElement inputResourceKey;

}
