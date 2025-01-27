package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
//import org.openqa.selenium.By;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class NCADisclosureManagementPage extends CommonNetRevealPage<HomePage> {
    @FindBy(xpath = "//a[text()='Technical Submission Failure']")
    public static WebElement Tab_TechnicalSubmissionFailure;

    @FindBy(xpath = "//a[text()='NCA Rejected']")
    public static WebElement Tab_NCARejected;

    @FindBy(xpath = "//a[text()='Technical Status Request Failure']")
    public static WebElement Tab_TechnicalStatusRequestFailure;

    @FindBy(xpath = "//table//tr//td[@class=' STATUS_NAME']")
    public static WebElement table_StatusName;

    @FindBy(xpath = "//table//th")
    public static WebElement table_Head;

    @FindBy(xpath = "//table//tr//td[@class=' check']//input[@type='checkbox']")
    public static WebElement table_check;

    @FindBy(xpath = "//table//tr//td[contains(@class,'DISC_KEY')]")
    public static WebElement table_DisclosureId;

    @FindBy(xpath = "//table//tr//td[contains(@class,' CASE_IDENTIFIER')]//a")
    public static WebElement table_CaseId;

    @FindBy(xpath = "//table//tr//td[contains(@class,'DATE_CREATED')]")
    public static WebElement table_Date;

    @FindBy(xpath = "//table//tr//td[contains(@class,' ASSIGNED_TO_NAME_RESULT')]")
    public static WebElement table_AssignedTo;

    @FindBy(xpath = "//table//tr//td[contains(@class,'AGE_IN_DAYS')]")
    public static WebElement table_Age;

    @FindBy(xpath = "//table//tr//td[contains(@class,'PREVIOUS_DISCLOSURE_STATUS')]")
    public static WebElement table_PreviousDisclosureStatus;

    @FindBy(xpath = "//table//tr//td[contains(@class,'CONSENT_REQUIRED')]")
    public static WebElement table_Consent;

    @FindBy(xpath = "//table//tr//td[contains(@class,' DISC_UPDATE_SAR_ID')]//a|//td[contains(@class,'ACTION_CODE')]/a")
    public static WebElement table_UpdateSARID;

    @FindBy(xpath = "//table//tr//td[contains(@class,' DISC_AUDIT_VIEW')]//a")
    public static WebElement table_View;

    @FindBy(xpath = "//table//tr//td[contains(@class,' CASE_LAST_UPDATED')]")
    public static WebElement table_CaseLastUpdated;

    @FindBy(xpath = "//table//tr//td[contains(@class,' SUBJECT_NAME')]")
    public static WebElement table_SubjectName;

    @FindBy(xpath = "//table//tr//td[contains(@class,' UPDATE_FAILURE_REASON')]//a")
    public static WebElement table_UpdateFailureReason;

    @FindBy(xpath = "//a[text()='Send for Rework']|//a[text()='Send For Rework']")
    public static WebElement table_SendForRework;

    @FindBy(xpath = "//label[text()='Select All']")
    public static WebElement checkbox_All;

    @FindBy(xpath = "//input[@title='Disclosure ID']")
    public static WebElement input_DisclosureId;

    @FindBy(xpath = "//input[@title='Case ID']")
    public static WebElement input_CaseId;

    @FindBy(xpath = "//input[@title='Date Created From']")
    public static WebElement input_DateFrom;

    @FindBy(xpath = "//input[@title='Date Created To']")
    public static WebElement input_DateTo;

    @FindBy(xpath = "//input[@title='Assigned To']")
    public static WebElement input_AssignedTo;

    @FindBy(xpath = "//input[@title='Age In Days']")
    public static WebElement input_Age;

    @FindBy(xpath = "//input[@title='Disclosure Status']")
    public static WebElement input_DisclosurStatus;

    @FindBy(xpath = "//input[@title='Previous Disclosure Status']")
    public static WebElement input_PreviousDisclosureStatus;

    @FindBy(xpath = "//input[@title='Consents']")
    public static WebElement input_Consent;

    @FindBy(xpath = "//input[@title='Case Last Updated From']")
    public static WebElement input_CaseLastUpdatedFrom;

    @FindBy(xpath = "//input[@title='Case Last Updated To']")
    public static WebElement input_CaseLastUpdatedTo;

    @FindBy(xpath = "//input[@title='Subject Name']")
    public static WebElement input_SubjectName;

    @FindBy(xpath = "//input[@name='templateName']")
    public static WebElement input_NewView;

    @FindBy(xpath = "//input[@name='URN']")
    public static WebElement input_URN;

    @FindBy(xpath = "//textarea[@name='COMMENTS']")
    public static WebElement input_comment;

    @FindBy(xpath = "//textarea[@name='COMMENT']")
    public static WebElement text_comment;

    @FindBy(xpath = "//button[text()='Done']")
    public static WebElement btn_Done;

    @FindBy(xpath = "//a[@title='Resubmit Disclosure']")
    public static WebElement btn_ResubmitDisclosure;

    @FindBy(xpath = "//span[@title='Go To Next Page']")
    public static WebElement btn_NextPage;

    @FindBy(xpath = "//span[@title='Go To Previous Page']")
    public static WebElement btn_PreviousPage;

    @FindBy(xpath = "//span[text()='Cancel']")
    public static WebElement btn_Cancel;

    @FindBy(xpath = "//span[text()='Save']")
    public static WebElement btn_Save;

    @FindBy(xpath = "//span[text()='Resume NCA Status Request']")
    public static WebElement btn_ResumeNCAStatusRequest;

    @FindBy(xpath = "//span[text()='< Previous']//parent::a")
    public static WebElement btn_Previous;

    @FindBy(xpath = "//a[@title='Select to clear or hide/show filters']")
    public static WebElement img_Filter;

    @FindBy(xpath = "//img[@alt='Export CSV']")
    public static WebElement img_ExportToCSV;

    @FindBy(xpath = "//a[@title='Select to save a new view']")
    public static WebElement img_SaveANewView;

    @FindBy(xpath = "//a[@title='Select to hide or show columns']")
    public static WebElement img_ShowOrHideColoumn;

    @FindBy(xpath = "//a[@title='Delete Template']")
    public static WebElement img_Delete;

    @FindBy(xpath = "//a[@title='Select to change a view or reset view to default']")
    public static WebElement img_View;

    @FindBy(xpath = "//div[@title='Change View']")
    public static WebElement img_ChangeView;

    @FindBy(xpath = "//span[text()='Clear Filters']")
    public static WebElement link_clearFilter;

    @FindBy(xpath = "//span[text()='Hide Filters']")
    public static WebElement link_HideFilter;

    @FindBy(xpath = "//a[text()='Show Filters']")
    public static WebElement link_ShowFilter;

    @FindBy(xpath = "//span[text()='Reset to Default View']")
    public static WebElement link_ResetView;

    @FindBy(xpath = "//span[text()='Disclosure ID']")
    public static WebElement filter_DisclosureId;

    @FindBy(xpath = "//span[text()='Age In Days']")
    public static WebElement filter_Age;

    @FindBy(xpath = "//span[text()='Assigned To']")
    public static WebElement filter_AssignedTo;

    @FindBy(xpath = "//span[text()='Case ID']")
    public static WebElement filter_CaseID;

    @FindBy(xpath = "//span[text()='Case Last Updated']")
    public static WebElement filter_CaseLastUpdated;

    @FindBy(xpath = "//span[text()='Consents']")
    public static WebElement filter_Consents;

    @FindBy(xpath = "//span[text()='Date Created']")
    public static WebElement filter_DateCreated;

    @FindBy(xpath = "//span[text()='Disclosure Status']")
    public static WebElement filter_DisclosureStatus;

    @FindBy(xpath = "//span[text()='Previous Disclosure Status']")
    public static WebElement filter_PreviousDisclosureStatus;

    @FindBy(xpath = "//span[text()='Subject Name']")
    public static WebElement filter_SubjectName;

    @FindBy(xpath = "//input[@type='checkbox']//following-sibling::span[text()='Update SAR ID']")
    public static WebElement filter_UpdateSARID;

    @FindBy(xpath = "//input[@type='checkbox']//following-sibling::span[text()='View']")
    public static WebElement filter_View;

    @FindBy(xpath = "//label[text()='Action']//parent::span//following-sibling::span//span")
    public static WebElement label_Action;

    @FindBy(xpath = "//select[@name='REASON_CODE']")
    public static WebElement ddn_Reason;

}

