package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.By;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;


public class AccountsPage extends CommonNetRevealPage<HomePage> {

    // Inputs
    @FindBy(name = "ACCOUNT_SOURCE_REF_ID")
    public static WebElement inputAccountNumber;

    @FindBy(name = "ACCOUNT_NAME")
    public static WebElement inputAccountName;

    @FindBy(name = "CUSTOMER_NAME")
    public static WebElement inputCustomerName;

    @FindBy(name = "CUSTOMER_SOURCE_REF_ID")
    public static WebElement inputCustomerId;

    @FindBy(name = "BRANCH_NAME")
    public static WebElement inputBranchName;

    @FindBy(name = "SORT_CODE")
    public static WebElement inputSortCode;

    @FindBy(name = "RELATIONSHIP_MANAGER")
    public static WebElement input_Relationship_Manager;

    // Buttons
    @FindBy(xpath = "//a[span='Clear']")
    public static WebElement buttonClear;

    @FindBy(xpath = "//a[span='Search']")
    public static WebElement buttonSearch;

    @FindBy(name = "RELATIONSHIP_MANAGER")
    public static WebElement inputRelationshipManager;

    @FindBy(xpath = "//div[@id='topButtons-EIM_EntityDetails_Toolbar']//div[contains(@class,'group-right')]//span[contains(@class,'iconbutton iconbuttonTopLevel')]")
    public static WebElement mouseoverLinkingSingleCaseOrAlert;

    // Disabled Links
    @FindBy(xpath = "//*[@title='Link entity to new case']")
    public static WebElement disableLinkToNewCase;

    @FindBy(xpath = "//*[@title='Link entity to current case']")
    public static WebElement Disable_LinkToCurrentCase;

    @FindBy(xpath = "//*[@title='Link entity to existing case']")
    public static WebElement Disable_LinkToExistingCase;

    @FindBy(xpath = "//*[@title='Link entity to new alert']")
    public static WebElement disableLinkToNewAlert;

    @FindBy(xpath = "//*[@title='Link entity to current alert']")
    public static WebElement disableLinkToCurrentAlert;

    // Image Buttons
    @FindBy(xpath = "//span/img[contains(@alt,'Link selected account(s) to')]")
    public static WebElement imgButtonLinkSelectedAccountsToCurrentCase;

    @FindBy(xpath = "//*[@id=\"LBG_EIM_SearchAccountResultsEIM_AlertEntitiesAccounts_LinkToExistingCase_13_spanicon\"]/img")
    public static WebElement imgbuttoon_LinkSelectedAccountsToCurrentCase1;

    @FindBy(xpath = "//span/img[@alt='Link selected account(s) to the current alert']")
    public static WebElement imgButtonLinkSelectedAccountsToCurrentAlert;

    @FindBy(xpath = "//img[@alt='View Full Details']")
    public static WebElement imgButtonViewFullDetails;

    @FindBy(xpath = "//*[@id='LBG_EIM_SearchAccountResultsEIM_AlertEntities_CreateCaseLinkAccounts1_spanicon']/img")
    public static WebElement imgButtonCreateCaseForSelectedAccounts;

    @FindBy(xpath = "//a[@class='menuClickPoint']/img[@alt='Create new alert on selected account(s)']|//a[@title='Create an Alert on this Account']")
    public static WebElement imgButtonCreateAlertForSelectedAccounts;

    @FindBy(xpath = "//span/img[@alt='Link selected account(s) to an existing case']")
    public static WebElement imgButtonLinkSelectedAccountsToExistingCase;

    // Options
    @FindBy(xpath = "//*[@id='LBG_EIM_SearchAccountResultsAML_SA_AlertEntities_CreateCaseLinkAccountsOneClickEIM_AlertEntities_CreateCaseLinkAccounts20_spanicon']")
    public static WebElement optionCreateCaseAmlSuspiciousAccounts;

    @FindBy(xpath = "//a[span='AML - Manual SAR' and contains(@id,'CreateAlertLinkAcc')]")
    public static WebElement optionCreateAlertAmlManualSAR;

    // Plus Buttons
    @FindBy(xpath = "//a[contains(@id,'SearchAccountAttributesPartition')]")
    public static WebElement plusButtonOtherAccountAttributes;

    // Labels
    @FindBy(xpath = "//span[contains(@class,'Right') and contains(@class,'SortCode')]")
    public static WebElement labelSortCode;

    @FindBy(xpath = "//span[contains(@class,'Right') and contains(@class,'OrgUnit')]")
    public static WebElement labelOrgUnit;

    @FindBy(xpath = "//span[contains(@class,'Right') and contains(@class,'OpenFor')]")
    public static WebElement labelOpenFor;

    // Links
    @FindBy(xpath = "//span[contains(@class,'Right') and contains(@class,'BranchName')]/a/b")
    public static WebElement linkBranchName;

    @FindBy(xpath = "//span[contains(@class,'Right') and contains(@class,'RelationshipManager')]/a/b")
    public static WebElement linkRelationshipManager;

    // Dropdowns
    @FindBy(name = "ACCOUNT_TYPE_CODE")
    public static WebElement dropdownAccountType;

    @FindBy(name = "ORGUNIT_ID")
    public static WebElement dropdownOrganizationUnit;

    @FindBy(name = "OPEN_FOR_RANGE")
    public static WebElement dropdownOpenFor;

    // Table Cells
    @FindBy(xpath = "//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a")
    public static WebElement tableCellAccountId1;

    public static By tableCellAccountId = By.xpath("//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a");

    @FindBy(xpath = "//td[contains(@class,'ACCOUNT_TYPE')]")
    public static WebElement tableCellAccountType;

    @FindBy(xpath = "//td[contains(@class,'ACCOUNT_NAME')]")
    public static WebElement tableCellAccountName;

    @FindBy(xpath = "//td[contains(@class,'CUSTOMER_NAME')]/a")
    public static WebElement table_cell_CustomerName;

    @FindBy(xpath = "//td[contains(@class,'DORMANT_STATUS_FLAG')]")
    public static WebElement tableCellDormantAccount;

    // Checkboxes
    @FindBy(xpath = "//input[contains(@id,'DORMANT_STATUS_FLAG') and @type='checkbox']")
    public static WebElement checkboxDormantFlag;

    @FindBy(xpath = "//span/img[@alt='Create new case on Account']")
    public static WebElement accountDetailsCreateCase;

    @FindBy(xpath = "//span/img[@alt='Create an Alert on this Account']")
    public static WebElement accountDetailsCreateAlert;

    @FindBy(xpath = "//*[@id='LBG_AML_SubjectAccountCasesEIM_SubjectAccountCasesCreateCaseAndLink_12_dd_icon']")
    public static WebElement account_details_Create_Case_dropdown;

    @FindBy(xpath = "//*[@id='LBG_AML_SubjectAccountCasesLBG_AML_SubjectAccountCasesCreateCaseAndLinkOneClick_ManualSAR_1EIM_SubjectAccountCasesCreateCaseAndLink_140']")
    public static WebElement account_details_Create_Case_ManualSAR;

    // Dropdowns Link to Current Case
    @FindBy(id = "EIM_EntityDetails_ToolbarEIM_Toolbar_LinkEntityToCurrentCase_1LBG_EIM_Toolbar_MainActionButton20")
    public static WebElement dropdownLinkAccToCurrentCase;

    // Image Buttons Link to Case
    @FindBy(xpath = "//img[@alt='MainActionButton']")
    public static WebElement imgButtonLinkToCase;

    // Alert Description
    @FindBy(xpath = "//th[contains(@class,'DESCRIPTION')]")
    public static WebElement AlertDescription;

    // Select Account Checkbox
    @FindBy(xpath = "(//label[contains(@for,'checkedRow')])[1]")
    public static WebElement selectAccountCheckbox;

    // Create Alert/Case on Selected Account
    @FindBy(xpath = "//img[@alt='Create new alert on selected account(s)']")
    public static WebElement createAlertOnSelectedAccount;

    @FindBy(xpath = "//img[@alt='Create cases on selected account(s)']")
    public static WebElement createCaseOnSelectedAccount;

}

