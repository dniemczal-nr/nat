package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class MinorGroupPage extends CommonNetRevealPage<HomePage> {

    @FindBy(name = "NAME")
    public static WebElement inputName;

    // button
    @FindBy(xpath = "//span[text()='Save']")
    public static WebElement buttonSave;

    @FindBy(xpath = "//a[contains(@class,'disabled')]/span[text()='Save']")
    public static WebElement buttonSaveDisabled;

    @FindBy(xpath = "//*[text()='Assign (Single Action)']")
    public static WebElement buttonAssign;

    @FindBy(xpath = "//*[text()='Close']")
    public static WebElement buttonClose;

    @FindBy(xpath = "//input[contains(@name,'check')]")
    public static WebElement tableColumnCheckbox;

    @FindBy(xpath = "//td[contains(@class,'Name')]/a")
    public static WebElement tableCellMinorGroupName;

    @FindBy(xpath = "//img[@alt='Assign Minor Group']")
    public static WebElement buttonMassAssign;

    @FindBy(xpath = "//a[contains(@class,'disabled')]/span[text()='Assign']")
    public static WebElement buttonMassAssignDisabled;

}
