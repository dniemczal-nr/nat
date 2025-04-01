package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class HRCMPage extends CommonNetRevealPage<HomePage> {

    //button
    @FindBy(name = "ACCOUNT_SOURCE_REF_ID")
    public static WebElement inputAccountNumber;

    // button
    @FindBy(xpath = "")
    public static WebElement buttonClear;

    // plus button
    @FindBy(xpath = "")
    public static WebElement plusButtonOtherAccountAttributes;

    // label
    @FindBy(xpath = "//a[@id='LBG_AML_HRCMCases_Triagetab']")
    public static WebElement labelHrcmCasesTriage;

    @FindBy(xpath = "//a[@id='LBG_AML_HRCMCases_RiskReviewtab']")
    public static WebElement labelHrcmCasesRiskReview;

    @FindBy(xpath = "//a[@id='LBG_AML_HRCMCases_SignOfftab']")
    public static WebElement labelHrcmCasesSignOff;

    @FindBy(xpath = "//a[@id='LBG_AML_HRCMCases_Terminatetab']")
    public static WebElement labelHrcmCasesTerminate;

    @FindBy(xpath = "//div[normalize-space()='Case Identifier']")
    public static WebElement labelCaseIdentifier;

    @FindBy(xpath = "//div[normalize-space()='Category']")
    public static WebElement labelCategory;

    @FindBy(xpath = "//div[normalize-space()='Created On']")
    public static WebElement labelCreatedOn;

    @FindBy(xpath = "//div[normalize-space()='Assigned To']")
    public static WebElement labelAssignedTo;

    @FindBy(xpath = "//div[normalize-space()='Age in Days']")
    public static WebElement labelAgeInDays;

    @FindBy(xpath = "//div[normalize-space()='Main Subject']")
    public static WebElement labelMainSubject;

    @FindBy(xpath = "//div[normalize-space()='Customer Type']")
    public static WebElement labelCustomerType;

    @FindBy(xpath = "//div[normalize-space()='Status']")
    public static WebElement labelStatus;

    @FindBy(xpath = "//div[normalize-space()='Previous Status']")
    public static WebElement labelPreviousStatus;

    @FindBy(xpath = "//div[normalize-space()='Previous Previous Status']")
    public static WebElement labelPreviousPreviousStatus;

    @FindBy(xpath = "//div[@id='LBG_AML_HRCMCases_Terminate_interactiveListTable_processing']")
    public static WebElement labelLastMovedFromPending;

    @FindBy(xpath = "//div[normalize-space()='Sent to Risk Review?']")
    public static WebElement labelSentToRiskReview;

    @FindBy(xpath = "//div[normalize-space()='Sent for Sign Off?']")
    public static WebElement labelSentForSignOff;

    // link
    @FindBy(xpath = "")
    public static WebElement linkBranchName;

    @FindBy(xpath = "")
    public static WebElement linkRelationshipManager;

    // table
    @FindBy(xpath = "")
    public static WebElement tableCellAccountId;

    // checkbox
    @FindBy(xpath = "")
    public static WebElement checkboxDormantFlag;

    @FindBy(xpath = "//*[contains(@id, 'Audit')]")
    public static WebElement buttonAudit;

    @FindBy(xpath = "//select[contains(@id, '__ACTION')]")
    public static WebElement dropdownAction;

    @FindBy(xpath = "//button[text()=\"Today\"]")
    public static WebElement inputPerformedBetweenToday;

    @FindBy(xpath = "//*[contains(@title,'To')]")
    public static WebElement inputPerformedBetweenTo;

    @FindBy(xpath = "//tr[contains(@id, 'row0')]/td[2]")
    public static WebElement labelAuditLogAction;

}
