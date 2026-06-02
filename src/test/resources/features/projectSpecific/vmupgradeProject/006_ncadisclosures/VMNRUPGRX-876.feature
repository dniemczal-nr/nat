#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-876 -Dheadless=false

@VMNRUPGRX-876
@ncadisclosures_regression2
@ncadisclosures_regression_set_01
@full_regression

Feature: [VMNRUPGRX-876] - Move Disclosure into DAML Granted status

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
    And I enter value: "202" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "200" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "Success" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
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
    And I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I logout
    When I log into NetReveal as "test_lpe_supr"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am searching for remembered disclosure on All Disclosures Page
    And I select the first available case to edit on All Disclosures Page
    #Step 6
    And I click button with label: "Approve"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0_spanicon"
    Then I assert that Case status is assigned to "VM LPE Investigator Test" on Case Details Page
    And I assert that Case status is assigned by "VM LPE Investigator Test" on Case Details Page
    #Step 7
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "60" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0_spanicon"
    Then I assert that Case status is assigned to "VM LPE Investigator Test" on Case Details Page
    And I assert that Case status is assigned by "VM LPE Investigator Test" on Case Details Page
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Status      | Awaiting DAML            |
      | Assigned By | VM LPE Investigator Test |
      | Assigned To | VM LPE Investigator Test |
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Granted" from dropdown list with name: "DAML_RESPONSE"
    And I enter value: "test-mk-comment-Granted" to text field with Id: "DISC_UpdateDAML__DISC_DAML_Comments"
    And I click button with label: "Save"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0_spanicon"
    Then I assert that Case status is assigned to "VM LPE Investigator Test" on Case Details Page
    And I assert that Case status is assigned by "VM LPE Investigator Test" on Case Details Page
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field  | value                |
      | Action | Update DAML Response |
      | Reason | DAML Granted         |
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am searching for remembered disclosure on All Disclosures Page
    And I select the first available case to see audit log on All Disclosures Page
    And I click element by id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__TO"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field        | value                  |
      | Action       | Update DAML Response   |
      | Performed By | VM LPE Supervisor Test |
      | To Status    | DAML Granted           |
    And I logout
    # Full second run of previous scenario but now to get DAML Declined status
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
    And I enter value: "202" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "200" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "Success" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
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
    And I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I logout
    When I log into NetReveal as "test_lpe_supr"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am searching for remembered disclosure on All Disclosures Page
    And I select the first available case to edit on All Disclosures Page
    #Step 6
    And I click button with label: "Approve"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0_spanicon"
    Then I assert that Case status is assigned to "VM LPE Investigator Test" on Case Details Page
    And I assert that Case status is assigned by "VM LPE Investigator Test" on Case Details Page
    #Step 7
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "60" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0_spanicon"
    Then I assert that Case status is assigned to "VM LPE Investigator Test" on Case Details Page
    And I assert that Case status is assigned by "VM LPE Investigator Test" on Case Details Page
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Status      | Awaiting DAML            |
      | Assigned By | VM LPE Investigator Test |
      | Assigned To | VM LPE Investigator Test |
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I enter value: "test-mk-comment-Declined" to text field with Id: "DISC_UpdateDAML__DISC_DAML_Comments"
    And I click button with label: "Save"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0_spanicon"
    Then I assert that Case status is assigned to "VM LPE Investigator Test" on Case Details Page
    And I assert that Case status is assigned by "VM LPE Investigator Test" on Case Details Page
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field  | value                |
      | Action | Update DAML Response |
      | Reason | DAML Declined        |
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am searching for remembered disclosure on All Disclosures Page
    And I select the first available case to see audit log on All Disclosures Page
    And I click element by id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__TO"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field        | value                  |
      | Action       | Update DAML Response   |
      | Performed By | VM LPE Supervisor Test |
      | To Status    | DAML Declined          |

    Examples:
      | user         |
      | test_lpe_inv |
