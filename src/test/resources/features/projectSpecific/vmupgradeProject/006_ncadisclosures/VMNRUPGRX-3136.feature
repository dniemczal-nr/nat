#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-3136" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3136
@aml_regression
@full_regression
@tz_testing

Feature: [VMNRUPGRX-3136] When performing the disclosure after Update DAML Response, alert status is also updated but the alert audit log is not updating with the comment entered

  Background:
    Given I open NetReveal Environment

  Scenario Outline: performing the disclosure after Update DAML Response - DAML Granted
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
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "202" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "400" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "Fail" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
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
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve Disclosure"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "80" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I wait here for: "3" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "VMDISC_ReviewNCAErrorsVMDISC_ReSendDisclosureManually2"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click element with label: "Save"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Granted" from dropdown list with name: "DAML_RESPONSE"
    And I click element with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value        |
      | Disclosure Status | DAML Granted |
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                |
      | Action    | Update DAML Response |
      | Comment   | DAML Granted.        |
      | To Status | DAML Granted         |
      | Reason    | DAML Granted         |
    When I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_CurrentAlertsEIM_btnEntities10"
    And I select the first available alert on Case Details Page
    And I click button with label: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60"
    And I enter current date value to text field with id: "EIM_AlertAuditLogs__EIM_AlertAuditLogs__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                |
      | Action    | Update DAML Response |
      | Comment   | DAML Granted.        |
      | To Status | Linked-DAML Granted  |
      | Reason    | DAML Granted         |
    And I logout
    And I wait here for: "3" seconds

    Examples:
      | user  |
      | admin |
#2
  Scenario Outline: performing the disclosure after Update DAML Response - DAML Assumed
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
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "202" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "400" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "Fail" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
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
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve Disclosure"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "80" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I wait here for: "3" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "VMDISC_ReviewNCAErrorsVMDISC_ReSendDisclosureManually2"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click element with label: "Save"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Assumed" from dropdown list with name: "DAML_RESPONSE"
    And I click element with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value        |
      | Disclosure Status | DAML Assumed |
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                |
      | Action    | Update DAML Response |
      | Comment   | DAML Assumed.        |
      | To Status | DAML Assumed         |
      | Reason    | DAML Assumed         |
    When I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_CurrentAlertsEIM_btnEntities10"
    And I select the first available alert on Case Details Page
    And I click button with label: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60"
    And I enter current date value to text field with id: "EIM_AlertAuditLogs__EIM_AlertAuditLogs__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                |
      | Action    | Update DAML Response |
      | Comment   | DAML Assumed.        |
      | To Status | Linked-DAML Assumed  |
      | Reason    | DAML Assumed         |
    And I logout
    And I wait here for: "3" seconds

    Examples:
      | user  |
      | admin |
#3
  Scenario Outline: performing the disclosure after Update DAML Response - DAML Declined > Update Moratorium Response > DAML Granted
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
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "202" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "400" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "Fail" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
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
    When I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve Disclosure"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "80" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I wait here for: "3" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "VMDISC_ReviewNCAErrorsVMDISC_ReSendDisclosureManually2"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click element with label: "Save"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I click element with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value         |
      | Disclosure Status | DAML Declined |
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                |
      | Action    | Update DAML Response |
      | Comment   | DAML Declined.       |
      | To Status | DAML Declined        |
      | Reason    | DAML Declined        |
    When I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_CurrentAlertsEIM_btnEntities10"
    And I select the first available alert on Case Details Page
    And I click button with label: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60"
    And I enter current date value to text field with id: "EIM_AlertAuditLogs__EIM_AlertAuditLogs__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                |
      | Action    | Update DAML Response |
      | Comment   | DAML Declined.       |
      | To Status | Linked-DAML Declined |
      | Reason    | DAML Declined        |
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "disclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I select the first available case on All Disclosures Page
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "DISC_EnteringMoratoriumDISC_EnterMoratoriumResponseSave1"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value      |
      | Disclosure Status | Moratorium |
    When I click button with label: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Granted" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I click element with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value        |
      | Disclosure Status | DAML Granted |
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                      |
      | Action    | Update Moratorium Response |
      | Comment   | DAML Granted.              |
      | To Status | DAML Granted               |
      | Reason    | DAML Granted               |
    And I assert that Case status is "DAML Granted" on Case Details Page
    When I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_CurrentAlertsEIM_btnEntities10"
    And I select the first available alert on Case Details Page
    And I click button with label: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60"
    And I enter current date value to text field with id: "EIM_AlertAuditLogs__EIM_AlertAuditLogs__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                      |
      | Action    | Update Moratorium Response |
      | Comment   | DAML Granted.              |
      | To Status | Linked-DAML Granted        |
      | Reason    | DAML Granted               |
    And I assert that Alert status is "Linked-DAML Granted"
    And I logout
    And I wait here for: "3" seconds

    Examples:
      | user  |
      | admin |

    #4
  Scenario Outline: performing the disclosure after Update DAML Response - DAML Declined > Update Moratorium Response > DAML Assumed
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
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "202" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "400" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "Fail" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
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
    When I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve Disclosure"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "80" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I wait here for: "3" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "VMDISC_ReviewNCAErrorsVMDISC_ReSendDisclosureManually2"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click element with label: "Save"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I click element with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value         |
      | Disclosure Status | DAML Declined |
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                |
      | Action    | Update DAML Response |
      | Comment   | DAML Declined.       |
      | To Status | DAML Declined        |
      | Reason    | DAML Declined        |
    When I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_CurrentAlertsEIM_btnEntities10"
    And I select the first available alert on Case Details Page
    And I click button with label: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60"
    And I enter current date value to text field with id: "EIM_AlertAuditLogs__EIM_AlertAuditLogs__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                |
      | Action    | Update DAML Response |
      | Comment   | DAML Declined.       |
      | To Status | Linked-DAML Declined |
      | Reason    | DAML Declined        |
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "disclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I select the first available case on All Disclosures Page
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "DISC_EnteringMoratoriumDISC_EnterMoratoriumResponseSave1"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value      |
      | Disclosure Status | Moratorium |
    When I click button with label: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Assumed" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I click element with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value        |
      | Disclosure Status | DAML Assumed |
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                      |
      | Action    | Update Moratorium Response |
      | Comment   | DAML Assumed.              |
      | To Status | DAML Assumed               |
      | Reason    | DAML Assumed               |
    And I assert that Case status is "DAML Assumed" on Case Details Page
    When I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_CurrentAlertsEIM_btnEntities10"
    And I select the first available alert on Case Details Page
    And I click button with label: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60"
    And I enter current date value to text field with id: "EIM_AlertAuditLogs__EIM_AlertAuditLogs__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                      |
      | Action    | Update Moratorium Response |
      | Comment   | DAML Assumed.              |
      | To Status | Linked-DAML Assumed        |
      | Reason    | DAML Assumed               |
    And I assert that Alert status is "Linked-DAML Assumed"
    And I logout
    And I wait here for: "3" seconds

    Examples:
      | user  |
      | admin |

    #5
  Scenario Outline: performing the disclosure after Update DAML Response - DAML Declined > Update Moratorium Response > DAML Declined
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
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "202" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "400" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "Fail" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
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
    When I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve Disclosure"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "80" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I wait here for: "3" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "VMDISC_ReviewNCAErrorsVMDISC_ReSendDisclosureManually2"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click element with label: "Save"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I click element with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value         |
      | Disclosure Status | DAML Declined |
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                |
      | Action    | Update DAML Response |
      | Comment   | DAML Declined.       |
      | To Status | DAML Declined        |
      | Reason    | DAML Declined        |
    When I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_CurrentAlertsEIM_btnEntities10"
    And I select the first available alert on Case Details Page
    And I click button with label: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60"
    And I enter current date value to text field with id: "EIM_AlertAuditLogs__EIM_AlertAuditLogs__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                |
      | Action    | Update DAML Response |
      | Comment   | DAML Declined.       |
      | To Status | Linked-DAML Declined |
      | Reason    | DAML Declined        |
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "disclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I select the first available case on All Disclosures Page
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "DISC_EnteringMoratoriumDISC_EnterMoratoriumResponseSave1"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value      |
      | Disclosure Status | Moratorium |
    When I click button with label: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I click element with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                             |
      | Disclosure Status | DAML Declined - Asset Restriction |
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                             |
      | Action    | Update Moratorium Response        |
      | Comment   | DAML Declined.                    |
      | To Status | DAML Declined - Asset Restriction |
      | Reason    | DAML Declined - Asset Restriction |
    And I assert that Case status is "DAML Declined - Asset Restriction" on Case Details Page
    When I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_CurrentAlertsEIM_btnEntities10"
    And I select the first available alert on Case Details Page
    And I click button with label: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60"
    And I enter current date value to text field with id: "EIM_AlertAuditLogs__EIM_AlertAuditLogs__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                                    |
      | Action    | Update Moratorium Response               |
      | Comment   | DAML Declined.                           |
      | To Status | Linked-DAML Declined - Asset Restriction |
      | Reason    | DAML Declined - Asset Restriction        |
    And I assert that Alert status is "Linked-DAML Declined - Asset Restriction"
    And I logout
    And I wait here for: "3" seconds

    Examples:
      | user  |
      | admin |