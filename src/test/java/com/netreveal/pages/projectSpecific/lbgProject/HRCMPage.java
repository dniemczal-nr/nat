package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
//import org.openqa.selenium.By;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class HRCMPage extends CommonNetRevealPage<HomePage> {


    //button
    @FindBy(name = "ACCOUNT_SOURCE_REF_ID")
    public static WebElement input_Account_Number;

    // button
    @FindBy(xpath = "")
    public static WebElement button_Clear;

    // plus button
    @FindBy(xpath = "")
    public static WebElement plusbutton_OtherAccountAttributes;

    // label
    @FindBy(xpath = "//a[@id='LBG_AML_HRCMCases_Triagetab']")
    public static WebElement label_HRCMCases_Triage;

    @FindBy(xpath = "//a[@id='LBG_AML_HRCMCases_RiskReviewtab']")
    public static WebElement label_HRCMCases_RiskReview;

    @FindBy(xpath = "//a[@id='LBG_AML_HRCMCases_SignOfftab']")
    public static WebElement label_HRCMCases_SignOff;

    @FindBy(xpath = "//a[@id='LBG_AML_HRCMCases_Terminatetab']")
    public static WebElement label_HRCMCases_Terminate;

    @FindBy(xpath = "//div[normalize-space()='Case Identifier']")
    public static WebElement label_CaseIdentifier;

    @FindBy(xpath = "//div[normalize-space()='Category']")
    public static WebElement label_Category;

    @FindBy(xpath = "//div[normalize-space()='Created On']")
    public static WebElement label_CreatedOn;

    @FindBy(xpath = "//div[normalize-space()='Assigned To']")
    public static WebElement label_AssignedTo;

    @FindBy(xpath = "//div[normalize-space()='Age in Days']")
    public static WebElement label_AgeInDays;

    @FindBy(xpath = "//div[normalize-space()='Main Subject']")
    public static WebElement label_MainSubject;

    @FindBy(xpath = "//div[normalize-space()='Customer Type']")
    public static WebElement label_CustomerType;

    @FindBy(xpath = "//div[normalize-space()='Status']")
    public static WebElement label_Status;

    @FindBy(xpath = "//div[normalize-space()='Previous Status']")
    public static WebElement label_PreviousStatus;

    @FindBy(xpath = "//div[normalize-space()='Previous Previous Status']")
    public static WebElement label_PreviousPreviousStatus;

    @FindBy(xpath = "//div[@id='LBG_AML_HRCMCases_Terminate_interactiveListTable_processing']")
    public static WebElement label_LastMovedFromPending;

    @FindBy(xpath = "//div[normalize-space()='Sent to Risk Review?']")
    public static WebElement label_SentToRiskReview;

    @FindBy(xpath = "//div[normalize-space()='Sent for Sign Off?']")
    public static WebElement label_SentForSignOff;

    // link
    @FindBy(xpath = "")
    public static WebElement link_BranchName;

    @FindBy(xpath = "")
    public static WebElement link_Relationship_Manager;

    // table
    @FindBy(xpath = "")
    public static WebElement table_cell_AccountID;

    // checkbox
    @FindBy(xpath = "")
    public static WebElement checkbox_Dormant_Flag;

    // --->17thMay 2022 BAE
    @FindBy(xpath = "//*[contains(@id, 'Audit')]")
    public static WebElement button_Audit;

    @FindBy(xpath = "//select[contains(@id, '__ACTION')]")
    public static WebElement dropdown_Action;

    @FindBy(xpath = "//button[text()=\"Today\"]")
    public static WebElement input_Performed_Between_Today;

    @FindBy(xpath = "//*[contains(@title,'To')]")
    public static WebElement input_Performed_Between_To;

    @FindBy(xpath = "//tr[contains(@id, 'row0')]/td[2]")
    public static WebElement label_AuditLog_Action;
}

