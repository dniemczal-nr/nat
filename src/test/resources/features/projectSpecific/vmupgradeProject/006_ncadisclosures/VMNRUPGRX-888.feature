#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-888 -Dheadless=false

@VMNRUPGRX-888
@ncadisclosures_regression
@full_regression

@mk_testing
Feature: [VMNRUPGRX-888] - In Disclosure section, For Pending Approval and Rework Required under ‘Assigned To’ column, is updated based on user who sent the disclosure for approval

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create NCA Disclosures
    #Create disclosure as test_lpe_inv user and check if Assigned To column is updated with the user who sent the disclosure for approval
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
    Then I assert that button with label "Validate All" is present on Common NetReveal screen
    Then I assert that button with label "Delete" is present on Common NetReveal screen
    Then I assert that button with label "Send for Approval" is present on Common NetReveal screen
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
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field  | value            |
      | Status | Pending Approval |
    And I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am searching for remembered disclosure on All Disclosures Page
    And I select the first available case to see audit log on All Disclosures Page
    And I enter value: "01/01/2015" to text field with Id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value             |
      | Action      | Send for Approval |
      | From Status | New               |
      | To Status   | Pending Approval  |
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am searching for remembered disclosure on All Disclosures Page
    And I select the first available case on All Disclosures Page
    Then I assert that Case status is "Disclosure in progress" on Case Details Page
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                        |
      | Action      | Send for Approval            |
      | From Status | Disclosure in progress       |
      | To Status   | Disclosure in progress       |
      | Reason      | Disclosure Send for Approval |
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    And I select the first available alert on Case Details Page
    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60"
    And I enter current date value to text field with id: "EIM_AlertAuditLogs__EIM_AlertAuditLogs__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field  | value                  |
      | Status | Disclosure in progress |
    And I am on Main Menu
    And I open menu item: "My Work->Home"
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
    Then I assert that button with label "Validate All" is present on Common NetReveal screen
    Then I assert that button with label "Delete" is present on Common NetReveal screen
    Then I assert that button with label "Send for Approval" is present on Common NetReveal screen
    And I click button with label: "Delete"
    And I click button with label: "Confirm"
    And I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am searching for remembered disclosure on All Disclosures Page
    And I select the first available case to see audit log on All Disclosures Page
    And I enter value: "01/01/2015" to text field with Id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value              |
      | Action      | Delete Disclosure  |
      | From Status | New                |
      | To Status   | Disclosure Deleted |
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
#      | test_lpe_mgr        |
#      | test_lpe_risksysmgr |
#      | test_lpe_supr       |
#      | test_lpe_snrinv     |