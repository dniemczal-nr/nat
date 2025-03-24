package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class NCADisclosureManagementPage extends CommonNetRevealPage<HomePage> {

    @FindBy(xpath = "//a[text()='Technical Submission Failure']")
    public static WebElement tabTechnicalSubmissionFailure;

    @FindBy(xpath = "//a[text()='NCA Rejected']")
    public static WebElement tabNcaRejected;

    @FindBy(xpath = "//a[text()='Technical Status Request Failure']")
    public static WebElement tabTechnicalStatusRequestFailure;

    @FindBy(xpath = "//table//tr//td[@class=' STATUS_NAME']")
    public static WebElement tableStatusName;

    @FindBy(xpath = "//table//th")
    public static WebElement tableHead;

    @FindBy(xpath = "//table//tr//td[@class=' check']//input[@type='checkbox']")
    public static WebElement tableCheck;

    @FindBy(xpath = "//table//tr//td[contains(@class,'DISC_KEY')]")
    public static WebElement tableDisclosureId;

    @FindBy(xpath = "//table//tr//td[contains(@class,' CASE_IDENTIFIER')]//a")
    public static WebElement tableCaseId;

    @FindBy(xpath = "//table//tr//td[contains(@class,'DATE_CREATED')]")
    public static WebElement tableDate;

    @FindBy(xpath = "//table//tr//td[contains(@class,' ASSIGNED_TO_NAME_RESULT')]")
    public static WebElement tableAssignedTo;

    @FindBy(xpath = "//table//tr//td[contains(@class,'AGE_IN_DAYS')]")
    public static WebElement tableAgeInDays;

    @FindBy(xpath = "//table//tr//td[contains(@class,'PREVIOUS_DISCLOSURE_STATUS')]")
    public static WebElement tablePreviousDisclosureStatus;

    @FindBy(xpath = "//table//tr//td[contains(@class,'CONSENT_REQUIRED')]")
    public static WebElement tableConsent;

    @FindBy(xpath = "//table//tr//td[contains(@class,' DISC_UPDATE_SAR_ID')]//a|//td[contains(@class,'ACTION_CODE')]/a")
    public static WebElement tableUpdateSarId;

    @FindBy(xpath = "//table//tr//td[contains(@class,' DISC_AUDIT_VIEW')]//a")
    public static WebElement tableView;

    @FindBy(xpath = "//table//tr//td[contains(@class,' CASE_LAST_UPDATED')]")
    public static WebElement tableCaseLastUpdated;

    @FindBy(xpath = "//table//tr//td[contains(@class,' SUBJECT_NAME')]")
    public static WebElement tableSubjectName;

    @FindBy(xpath = "//table//tr//td[contains(@class,' UPDATE_FAILURE_REASON')]//a")
    public static WebElement tableUpdateFailureReason;

    @FindBy(xpath = "//a[text()='Send for Rework']|//a[text()='Send For Rework']")
    public static WebElement tableSendForRework;

    @FindBy(xpath = "//label[text()='Select All']")
    public static WebElement checkboxAll;

    @FindBy(xpath = "//input[@title='Disclosure ID']")
    public static WebElement inputDisclosureId;

    @FindBy(xpath = "//input[@title='Case ID']")
    public static WebElement inputCaseId;

    @FindBy(xpath = "//input[@title='Date Created From']")
    public static WebElement inputDateFrom;

    @FindBy(xpath = "//input[@title='Date Created To']")
    public static WebElement inputDateTo;

    @FindBy(xpath = "//input[@title='Assigned To']")
    public static WebElement inputAssignedTo;

    @FindBy(xpath = "//input[@title='Age In Days']")
    public static WebElement inputAgeInDays;

    @FindBy(xpath = "//input[@title='Disclosure Status']")
    public static WebElement inputDisclosureStatus;

    @FindBy(xpath = "//input[@title='Previous Disclosure Status']")
    public static WebElement inputPreviousDisclosureStatus;

    @FindBy(xpath = "//input[@title='Consents']")
    public static WebElement inputConsent;

    @FindBy(xpath = "//input[@title='Case Last Updated From']")
    public static WebElement inputCaseLastUpdatedFrom;

    @FindBy(xpath = "//input[@title='Case Last Updated To']")
    public static WebElement inputCaseLastUpdatedTo;

    @FindBy(xpath = "//input[@title='Subject Name']")
    public static WebElement inputSubjectName;

    @FindBy(xpath = "//input[@name='templateName']")
    public static WebElement inputNewView;

    @FindBy(xpath = "//input[@name='URN']")
    public static WebElement inputUrn;

    @FindBy(xpath = "//textarea[@name='COMMENTS']")
    public static WebElement inputComment;

    @FindBy(xpath = "//textarea[@name='COMMENT']")
    public static WebElement textComment;

    @FindBy(xpath = "//button[text()='Done']")
    public static WebElement buttonDone;

    @FindBy(xpath = "//a[@title='Resubmit Disclosure']")
    public static WebElement buttonResubmitDisclosure;

    @FindBy(xpath = "//span[@title='Go To Next Page']")
    public static WebElement buttonNextPage;

    @FindBy(xpath = "//span[@title='Go To Previous Page']")
    public static WebElement buttonPreviousPage;

    @FindBy(xpath = "//span[text()='Cancel']")
    public static WebElement buttonCancel;

    @FindBy(xpath = "//span[text()='Save']")
    public static WebElement buttonSave;

    @FindBy(xpath = "//span[text()='Resume NCA Status Request']")
    public static WebElement buttonResumeNcaStatusRequest;

    @FindBy(xpath = "//span[text()='< Previous']//parent::a")
    public static WebElement buttonPrevious;

    @FindBy(xpath = "//a[@title='Select to clear or hide/show filters']")
    public static WebElement imgFilters;

    @FindBy(xpath = "//img[@alt='Export CSV']")
    public static WebElement imgExportToCsv;

    @FindBy(xpath = "//a[@title='Select to save a new view']")
    public static WebElement imgSaveANewView;

    @FindBy(xpath = "//a[@title='Select to hide or show columns']")
    public static WebElement imgShowOrHideColumns;

    @FindBy(xpath = "//a[@title='Delete Template']")
    public static WebElement imgDelete;

    @FindBy(xpath = "//a[@title='Select to change a view or reset view to default']")
    public static WebElement imgView;

    @FindBy(xpath = "//div[@title='Change View']")
    public static WebElement imgChangeView;

    @FindBy(xpath = "//span[text()='Clear Filters']")
    public static WebElement linkClearFilters;

    @FindBy(xpath = "//span[text()='Hide Filters']")
    public static WebElement linkHideFilters;

    @FindBy(xpath = "//a[text()='Show Filters']")
    public static WebElement linkShowFilters;

    @FindBy(xpath = "//span[text()='Reset to Default View']")
    public static WebElement linkResetView;

    @FindBy(xpath = "//span[text()='Disclosure ID']")
    public static WebElement filterDisclosureId;

    @FindBy(xpath = "//span[text()='Age In Days']")
    public static WebElement filterAgeInDays;

    @FindBy(xpath = "//span[text()='Assigned To']")
    public static WebElement filterAssignedTo;

    @FindBy(xpath = "//span[text()='Case ID']")
    public static WebElement filterCaseId;

    @FindBy(xpath = "//span[text()='Case Last Updated']")
    public static WebElement filterCaseLastUpdated;

    @FindBy(xpath = "//span[text()='Consents']")
    public static WebElement filterConsents;

    @FindBy(xpath = "//span[text()='Date Created']")
    public static WebElement filterDateCreated;

    @FindBy(xpath = "//span[text()='Disclosure Status']")
    public static WebElement filterDisclosureStatus;

    @FindBy(xpath = "//span[text()='Previous Disclosure Status']")
    public static WebElement filterPreviousDisclosureStatus;

    @FindBy(xpath = "//span[text()='Subject Name']")
    public static WebElement filterSubjectName;

    @FindBy(xpath = "//input[@type='checkbox']//following-sibling::span[text()='Update SAR ID']")
    public static WebElement filterUpdateSarId;

    @FindBy(xpath = "//input[@type='checkbox']//following-sibling::span[text()='View']")
    public static WebElement filterView;

    @FindBy(xpath = "//label[text()='Action']//parent::span//following-sibling::span//span")
    public static WebElement labelAction;

    @FindBy(xpath = "//select[@name='REASON_CODE']")
    public static WebElement dropdownReason;

}

