#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-880" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-880
@ncadisclosures_regression2
@ncadisclosures_regression_set_01
@full_regression

Feature: [VMNRUPGRX-880]  Disclosures: Move Disclosure into Rejected - Overturned status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Moving Disclosure into Rejected - Overturned status - DAML Case
    When I log into NetReveal as "<user>"
    And I wait here for: "4" seconds
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I link Customer to current Case in Customers tab on Case Details Page
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Main Party') and contains(text(),'VALIDATE')]"
    And I select value: "Overseas" from dropdown list with name: "LEAINTEREST_LOCATION"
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
    And I enter value: "NAT - TZ" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription"
    And I enter value: "123" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Criminal or Terrorist Property') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Location') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_VMDISC_step5_Location__VMDISC_Loc_Description" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Description') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - TZ" to text field with Id: "VMDISC_step5_LocationDescription__VMDISC_LocationDesc"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    When I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    And I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    Then I extract and verify the presence of values in the table
      | field           | value                    |
      | Created By      | VM LPE Investigator Test |
      | Assigned To     | VM LPE Investigator Test |
      | Last Updated By | VM LPE Investigator Test |
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I logout
    And I wait here for: "3" seconds
    #9
    When I log into NetReveal as "<user1>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "disclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I select the first available case on All Disclosures Page
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "DISC_LeftHeaderDISC_RejectDisclosure4"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                    |
      | Created By        | VM LPE Investigator Test |
      | Assigned To       | VM LPE Investigator Test |
      | Last Updated By   | VM LPE Supervisor Test   |
      | Disclosure Status | Rejected - Overturned    |
    And I assert that Case status is "Under Investigation" on Case Details Page
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field        | value                            |
      | Action       | Reject                           |
      | Performed By | VM LPE Supervisor Test           |
      | Reason       | Disclosure Rejected - Overturned |
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "disclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I click on link with text: "Audit Log"
    And I enter current date value to text field with id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field        | value                            |
      | Action       | Reject                           |
      | Performed By | VM LPE Supervisor Test           |
      | Reason       | Disclosure Rejected - Overturned |
    And I logout
    And I wait here for: "4" seconds

    Examples:
      | user         | user1         |
      | test_lpe_inv | test_lpe_supr |

  Scenario Outline: Moving Disclosure into Rejected - Overturned status - SA Case
    When I log into NetReveal as "<user>"
    And I wait here for: "4" seconds
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14AML_SA_CreateCaseOneClickEIM_Toolbar_Item_1684_button20']"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I link Customer to current Case in Customers tab on Case Details Page
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Main Party') and contains(text(),'VALIDATE')]"
    And I select value: "Overseas" from dropdown list with name: "LEAINTEREST_LOCATION"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_ReportingSource']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reporting Source']"
    And I select a random value from the dropdown with id "DISC_VM_Step1_SearchRepSrc_1__BRANCH_ID"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "202" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "200" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "Success" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    When I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    And I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    Then I extract and verify the presence of values in the table
      | field           | value                    |
      | Created By      | VM LPE Investigator Test |
      | Assigned To     | VM LPE Investigator Test |
      | Last Updated By | VM LPE Investigator Test |
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_SA" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_SA__VMAML__CaseDetails_CaseManagement_RO_v32_SA']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_SA__VMAML__CaseDetails_CaseManagement_RO_v32_SA']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I logout
    And I wait here for: "3" seconds
    #9
    When I log into NetReveal as "<user1>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "disclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I select the first available case on All Disclosures Page
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "DISC_LeftHeaderDISC_RejectDisclosure4"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                    |
      | Created By        | VM LPE Investigator Test |
      | Assigned To       | VM LPE Investigator Test |
      | Last Updated By   | VM LPE Supervisor Test   |
      | Disclosure Status | Rejected - Overturned    |
    And I assert that Case status is "Under Investigation" on Case Details Page
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_SA" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_SA__VMAML__CaseDetails_CaseManagement_RO_v32_SA']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_SA__VMAML__CaseDetails_CaseManagement_RO_v32_SA']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field        | value                            |
      | Action       | Reject                           |
      | Performed By | VM LPE Supervisor Test           |
      | Reason       | Disclosure Rejected - Overturned |
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "disclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I click on link with text: "Audit Log"
    And I enter current date value to text field with id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field        | value                            |
      | Action       | Reject                           |
      | Performed By | VM LPE Supervisor Test           |
      | Reason       | Disclosure Rejected - Overturned |
    And I logout

    Examples:
      | user         | user1         |
      | test_lpe_inv | test_lpe_supr |
