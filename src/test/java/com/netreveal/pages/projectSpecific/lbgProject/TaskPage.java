package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class TaskPage extends CommonNetRevealPage<HomePage> {



    //text area
    @FindBy(name = "DESCRIPTION")
    public static WebElement textarea_Description;

    // input
    @FindBy(xpath = "//input[contains(@id,'DueDate')]")
    public static WebElement input_Due_Date;

    @FindBy(xpath = "//input[contains(@id,'dueDate')]")
    public static WebElement input_TaskFor;

    // button
    @FindBy(xpath = "//span[text()='Save']")
    public static WebElement button_Save;

    @FindBy(xpath = "//span[text()='Delete']")
    public static WebElement button_Delete;

    @FindBy(xpath = "//span[text()='Delegate To']")
    public static WebElement button_Delegate;

    @FindBy(xpath = "//span[contains(@id,'ShowSelectedDay')]")
    public static WebElement button_Show_Selected_Day;

    // img button
    @FindBy(xpath = "//img[@alt='Delete']")
    public static WebElement imgbutton_Delete;

    @FindBy(xpath = "//img[@alt='Link another Alert to the Task']")
    public static WebElement imgbutton_Link_Alert;

    @FindBy(xpath = "//img[@alt='My Tasks']")
    public static WebElement imgbutton_My_Task;

    // table
    @FindBy(xpath = "//td[contains(@class,'Description') or contains(@class,'urlLink')]/a")
    public static WebElement table_cell_Description;

    public static By table_cell_Description1 = By.xpath("//td[contains(@class,'Description') or contains(@class,'urlLink')]/a");

    @FindBy(xpath = "//img[@alt='Remove the task link from the Alert']")
    public static WebElement table_cell_Unlink;

    @FindBy(xpath = "//img[@alt='Remove the task link from the Alert' and contains(@class,'disabled')]")
    public static WebElement table_cell_Unlink_disabled;

    @FindBy(xpath = "//td[contains(@class,'Task_SOURCE')]")
    public static WebElement table_cell_Source;

    // checkbox
    @FindBy(xpath = "//td/input[@type='checkbox']")
    public static WebElement checkbox_tasks;

    // link
    @FindBy(xpath = "//a[text()='Linked To Alert(s)']")
    public static WebElement link_Link_To_Alerts;

    @FindBy(xpath = "//span[text()='Mark as Done']")
    public static WebElement link_MarkAs_Done;

    @FindBy(xpath = "//span[text()='Mark as To Do']")
    public static WebElement link_Mark_As_ToDo;

    @FindBy(xpath = "//span[contains(@id,'TaskReturn')]")
    public static WebElement link_Task_Return_To_Previous_Screen;

    // dropdown
    @FindBy(name = "STATUS_ID")
    public static WebElement dropdown_Status;

    @FindBy(name = "REMINDER")
    public static WebElement dropdown_Reminder;

    // label
    @FindBy(xpath = "//div[@class='nodata']")
    public static WebElement label_no_row;


}
