package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.By;

import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class AdminstrationPage extends CommonNetRevealPage<HomePage> {

    @FindBy(xpath = "//select[@name='DISCLOSURE_FILING_TYPE']")
    public static WebElement dropdownParameterFillingValue;

    @FindBy(xpath = "//select[@name='USER_GROUP']")
    public static WebElement dropdownInGroup;

    @FindBy(xpath = "//select[@name='CM_ENTITY_ID']")
    public static WebElement ddn_Entity;

    @FindBy(xpath = "//select[@name='CM_ENTITY_ID']//option[@selected]")
    public static WebElement Selected_ddn_Entity;

    @FindBy(xpath = "//select[@name='DOMAIN_ID']//option[@selected]")
    public static WebElement Selected_ddn_Type;

    @FindBy(xpath = "//span[text()='Save']")
    public static WebElement buttonSave;

    @FindBy(xpath = "//span[text()='Submit']")
    public static WebElement buttonSubmit;

    @FindBy(xpath = "//a[@title='Close Popup']")
    public static WebElement buttonClose;

    @FindBy(xpath = "//img[@alt='Delete']")
    public static WebElement buttonDelete;

    @FindBy(xpath = "//span[text()='OK']")
    public static WebElement buttonOk;

    @FindBy(xpath = "//*[text()='Subscribe']")
    public static WebElement buttonSubscribe;

    @FindBy(xpath = "//*[text()='Unsubscribe']")
    public static WebElement buttonUnsubscribe;

    @FindBy(xpath = "//input[@name='USER_NAME']")
    public static WebElement inputUserName;

    @FindBy(xpath = "//input[@name='PARAMETER_KEY']")
    public static WebElement inputParameter;

    @FindBy(xpath = "//input[@name='VALUE']")
    public static WebElement inputValue;

    @FindBy(xpath = "//input[@id='wqr_queue_details_section__wqr_queue_name_field']")
    public static WebElement input_QueueName;

    @FindBy(xpath = "//textarea[@id='wqr_queue_details_section__wqr_queue_description_field']")
    public static WebElement input_Description;

    @FindBy(xpath = "//img[@alt='Edit']")
    public static WebElement imgEdit;

    @FindBy(xpath = "//a[text()='Reports']")
    public static WebElement tabReports;

    @FindBy(xpath = "//td[contains(@class,'ID')]")
    public static WebElement tableReportId;

    public static By tableReportId1 = By.xpath("//td[contains(@class,'ID')]");

    @FindBy(xpath = "//table//tr[@id='wqr_matching_users_sectionrow0']//td[@class='cell_wqr_list_user_name_field']//a")
    public static WebElement tableName;

    @FindBy(xpath = "//table[@id='wqr_candidate_queues_section_listTable']//td[@class='cell_wqr_list_queue_name_field']")
    public static WebElement table_name_Subscriber;

    @FindBy(xpath = "//table[@id='wqr_user_is_subscribed_section_listTable']//td[@class='cell_wqr_list_queue_name_field']")
    public static WebElement table_name_UnSubscriber;

    @FindBy(xpath = "//td[@class='cell_wqr_list_queue_name_field']//a//span")
    public static WebElement table_QueueName;

    public static By tableNameUnsubscriber1 = By.xpath(
            "//table[@id='wqr_user_is_subscribed_section_listTable']//td[@class='cell_wqr_list_queue_name_field']");

    public static By tableNameSubscriber1 = By.xpath(
            "//table[@id='wqr_candidate_queues_section_listTable']//td[@class='cell_wqr_list_queue_name_field']");

    @FindBy(xpath = "//tr[contains(@id,'wqr_candidate_queues')]//label[contains(@for,'checkedRow')]")
    public static WebElement checkBox_TableSubscriber;

    public static By checkboxTableSubscriber1 = By
            .xpath("//tr[contains(@id,'wqr_candidate_queues')]//label[contains(@for,'checkedRow')]");

    @FindBy(xpath = "//tr[contains(@id,'wqr_user_is_subscribed_sectionrow')]//label[contains(@for,'checkedRow')]")
    public static WebElement checkBox_TableUnSubscriber;

    public static By checkboxTableUnsubscriber1 = By
            .xpath("//tr[contains(@id,'wqr_user_is_subscribed_sectionrow')]//label[contains(@for,'checkedRow')]");

}
