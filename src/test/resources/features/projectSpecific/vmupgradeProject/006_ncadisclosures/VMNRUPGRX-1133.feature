#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-1133 -Dheadless=false

@VMNRUPGRX-1133
@ncadisclosures_regression2
@ncadisclosures_regression_set_04
@full_regression

Feature: [VMNRUPGRX-1133] - Null value appear at Alert Audit Log - when automatically status has been updated

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create Disclosure until Enter Moratorium Period status
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I link Customer to current Case in Customers tab on Case Details Page
    And I hove over Key Actions button
    Then I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    When I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - MK" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - MK" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(.,'Defence') and contains(.,'VALIDATE')]"
    And I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_Conceal" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - MK" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription"
    And I enter value: "123" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Criminal or Terrorist Property') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - MK" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Location') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_VMDISC_step5_Location__VMDISC_Loc_Description" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Description') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - MK" to text field with Id: "VMDISC_step5_LocationDescription__VMDISC_LocationDesc"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve"
    #Send file
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "60" seconds
    And I click on element with XPath: "/html/body/header/nav/div[3]/div/a[1]/span"
    #Review NCA Errors
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Re-Send File Manually"
    #Update SAR ID
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I enter value: "20/12/2025" to text field with Id: "DISC_VM_UpdateSARID_DAML__DISC_DAMLExpectedDate"
    And I click button with label: "Save"
    #Update DAML Response
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I click button with label: "Save"

    And I logout

    Examples:
      | user          |
      | test_lpe_supr |
      | test_lpe_supr |
      | test_lpe_supr |
      | test_lpe_supr |
      | test_lpe_supr |
      | test_lpe_supr |

  Scenario Outline: Check audit log for null value
    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value         |
      | Created Date From | 01/01/2015    |
      | Disclosure Status | DAML Declined |
    And I remember first case on All Disclosures Page
    And I select the first available case to enter moratorium on All Disclosures Page
    And I enter value: "20/12/2025" to text field with Id: "DISC_EnteringMoratorium__DISC_Moratorium_Due_Date"
    And I enter value: "NAT MK test" to text field with Id: "DISC_EnteringMoratorium__DISC_Moratorium_Comments"
    And I click button with label: "Save"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value from variable: "caseID" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I select the first available case on All Cases Page
    And I select the first available alert on Case Details Page
    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                      |
      | Action      | Enter Moratorium Period    |
      | From Status | Linked-DAML Declined       |
      | To Status   | Linked-Moratorium          |
      | Reason      | Entering Moratorium Period |
    And I logout

    Examples:
      | user2              |
      | test_lpe_inv       |
      | test_lpe_mgr       |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech |
      | test_lpe_supr      |
      | test_lpe_snrinv    |
