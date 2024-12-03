package com.netreveal.pages.projectSpecific.lbgProject;
import org.openqa.selenium.By;

public class NCADisclosureManagementPage {
//Tab	
public static By Tab_TechnicalSubmissionFailure                  =   By.xpath("//a[text()='Technical Submission Failure']");
public static By Tab_NCARejected                                 =By.xpath("//a[text()='NCA Rejected']");
public static By Tab_TechnicalStatusRequestFailure               =By.xpath("//a[text()='Technical Status Request Failure']");


public static By table_StatusName                               =   By.xpath("//table//tr//td[@class=' STATUS_NAME']");
public static By table_Head                                     =   By.xpath("//table//th");
public static By table_check                                    =   By.xpath("//table//tr//td[@class=' check']//input[@type='checkbox']");
public static By table_DisclosureId                             =By.xpath("//table//tr//td[contains(@class,'DISC_KEY')]");
public static By table_CaseId                                   =By.xpath("//table//tr//td[contains(@class,' CASE_IDENTIFIER')]//a");
public static By table_Date                                     =By.xpath("//table//tr//td[contains(@class,'DATE_CREATED')]");
public static By table_AssignedTo                               =By.xpath("//table//tr//td[contains(@class,' ASSIGNED_TO_NAME_RESULT')]");
public static By table_Age                                      =By.xpath("//table//tr//td[contains(@class,'AGE_IN_DAYS')]");
public static By table_PreviousDisclosureStatus                 =By.xpath("//table//tr//td[contains(@class,'PREVIOUS_DISCLOSURE_STATUS')]");
public static By table_Consent                                  =By.xpath("//table//tr//td[contains(@class,'CONSENT_REQUIRED')]");
public static By table_UpdateSARID                              =By.xpath("//table//tr//td[contains(@class,' DISC_UPDATE_SAR_ID')]//a|//td[contains(@class,'ACTION_CODE')]/a");
public static By table_View                                     =By.xpath("//table//tr//td[contains(@class,' DISC_AUDIT_VIEW')]//a");
public static By table_CaseLastUpdated                          =By.xpath("//table//tr//td[contains(@class,' CASE_LAST_UPDATED')]");
public static By table_SubjectName                              =By.xpath("//table//tr//td[contains(@class,' SUBJECT_NAME')]");
public static By table_UpdateFailureReason                      =By.xpath("//table//tr//td[contains(@class,' UPDATE_FAILURE_REASON')]//a");
public static By table_SendForRework                            =By.xpath("//a[text()='Send for Rework']|//a[text()='Send For Rework']");

public static By checkbox_All                                   =By.xpath("//label[text()='Select All']");

public static By input_DisclosureId                             =By.xpath("//input[@title='Disclosure ID']");
public static By input_CaseId                                   =By.xpath("//input[@title='Case ID']");
public static By input_DateFrom                                 =By.xpath("//input[@title='Date Created From']");
public static By input_DateTo                                   =By.xpath("//input[@title='Date Created To']");
public static By input_AssignedTo                               =By.xpath("//input[@title='Assigned To']");
public static By input_Age                                      =By.xpath("//input[@title='Age In Days']");
public static By input_DisclosurStatus                          =By.xpath("//input[@title='Disclosure Status']");
public static By input_PreviousDisclosureStatus                 =By.xpath("//input[@title='Previous Disclosure Status']");
public static By input_Consent                                  =By.xpath("//input[@title='Consents']");
public static By input_CaseLastUpdatedFrom                      =By.xpath("//input[@title='Case Last Updated From']");
public static By input_CaseLastUpdatedTo                        =By.xpath("//input[@title='Case Last Updated To']");
public static By input_SubjectName                              =By.xpath("//input[@title='Subject Name']");
public static By input_NewView                                  =By.xpath("//input[@name='templateName']");
public static By input_URN                                      =By.xpath("//input[@name='URN']");
public static By input_comment                                  =By.xpath("//textarea[@name='COMMENTS']");
public static By text_comment                                   =By.xpath("//textarea[@name='COMMENT']");

public static By btn_Done                                       =By.xpath("//button[text()='Done']");  
public static By btn_ResubmitDisclosure                         =By.xpath("//a[@title='Resubmit Disclosure']");
public static By btn_NextPage                                   =By.xpath("//span[@title='Go To Next Page']");
public static By btn_PreviousPage                               =By.xpath("//span[@title='Go To Previous Page']");
public static By btn_Cancel                                     =By.xpath("//span[text()='Cancel']");
public static By btn_Save                                       =By.xpath("//span[text()='Save']");
public static By btn_ResumeNCAStatusRequest                     =By.xpath("//span[text()='Resume NCA Status Request']");
public static By btn_Previous                                   =By.xpath("//span[text()='< Previous']//parent::a");



public static By img_Filter                                     =By.xpath("//a[@title='Select to clear or hide/show filters']");
public static By img_ExportToCSV                                =By.xpath("//img[@alt='Export CSV']");
public static By img_SaveANewView                               =By.xpath("//a[@title='Select to save a new view']");
public static By img_ShowOrHideColoumn                          =By.xpath("//a[@title='Select to hide or show columns']");
public static By img_Delete                                     =By.xpath("//a[@title='Delete Template']");
public static By img_View                                       =By.xpath("//a[@title='Select to change a view or reset view to default']");
public static By img_ChangeView                                 =By.xpath("//div[@title='Change View']");
public static By link_clearFilter                               =By.xpath("//span[text()='Clear Filters']");
public static By link_HideFilter                                =By.xpath("//span[text()='Hide Filters']");
public static By link_ShowFilter                                =By.xpath("//a[text()='Show Filters']");
public static By link_ResetView                                 =By.xpath("//span[text()='Reset to Default View']");                                      

public static By filter_DisclosureId                            =By.xpath("//span[text()='Disclosure ID']");
public static By filter_Age                                     =By.xpath("//span[text()='Age In Days']");
public static By filter_AssignedTo                              =By.xpath("//span[text()='Assigned To']");
public static By filter_CaseID                                  =By.xpath("//span[text()='Case ID']");
public static By filter_CaseLastUpdated                         =By.xpath("//span[text()='Case Last Updated']");
public static By filter_Consents                                =By.xpath("//span[text()='Consents']");
public static By filter_DateCreated                             =By.xpath("//span[text()='Date Created']");
public static By filter_DisclosureStatus                        =By.xpath("//span[text()='Disclosure Status']");
public static By filter_PreviousDisclosureStatus                =By.xpath("//span[text()='Previous Disclosure Status']");
public static By filter_SubjectName                             =By.xpath("//span[text()='Subject Name']");
public static By filter_UpdateSARID                             =By.xpath("//input[@type='checkbox']//following-sibling::span[text()='Update SAR ID']");
public static By filter_View                                    =By.xpath("//input[@type='checkbox']//following-sibling::span[text()='View']");


public static By label_Action                                  =By.xpath("//label[text()='Action']//parent::span//following-sibling::span//span");

public static By ddn_Reason                                    =By.xpath("//select[@name='REASON_CODE']");
}

