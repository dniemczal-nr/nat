package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;

import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class CaseDetailsPage extends CommonNetRevealPage<HomePage> {

    @FindBy(name = "ORGANIZATION_UNIT")
    public static WebElement dropdown_Org_Unit;

    @FindBy(xpath = "//select[contains(@name,'ORG')]/option[@selected='selected']")
    public static WebElement dropdownOrgUnitSelected;

    @FindBy(xpath = "//select[@name='ACTION']")
    public static WebElement dropdownAction;

    // Label
    @FindBy(xpath = "//td/span[contains(@class,'TypeSubType') and contains(@class,'Right')]//select//option[@selected='selected'] | //span[contains(@class,'TypeSubType')]//span")
    public static WebElement labelTypeOrSubType;

    @FindBy(xpath = "//a[text()='Customers']")
    public static WebElement Tab_Customer;

    @FindBy(xpath = "//a[text()='Other Associated Parties']")
    public static WebElement tabAssociatecParties;

    @FindBy(xpath = "//a[contains(@id,'CaseManagement')]")
    public static WebElement expandCaseManagement;

    @FindBy(xpath = "//span[contains(@class,'AssignedTo')]/span")
    public static WebElement assignedTo;

}
