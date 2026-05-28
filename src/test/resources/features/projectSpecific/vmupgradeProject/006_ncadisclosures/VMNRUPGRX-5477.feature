#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-5477 -Dheadless=false

@VMNRUPGRX-5477
@ncadisclosures_regression
@ncadisclosures_regression_set_07
@full_regression

Feature: [VMNRUPGRX-5477] Disclosures: Move Disclosure into DAML Assumed status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Move Disclosure into DAML Assumed status - DAML Assumed
    When I log into NetReveal as "<user2>"
    And I wait here for: "3" seconds
    And I hove over element with title: "Create New Alert"
    And I click button with label: "EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20"
    And I remember value at "//*[@id='sectionContent-section3883']/form/table/tbody/tr[1]/td[1]/span[2]/span" and store it as "alertID"
    And I hove over element with title: "People and businesses related to the alert"
    And I click button with label: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Subjects_AssociatedCustomersEIM_AlertDetailsAssembleViewCaseInformation_Subjects0"
    And I click button with label: "EIM_AlertCustomersEIM_AlertSubjects_LinkCustomer2"
    And I enter value: "%c%" to text field with Id: "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click on select link in row: "1" in table id: "EIM__SearchCustomer_SearchResult_interactiveListTable"
    And I click button with label: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Summary0"
    And I hove over Key Actions button
    And I click button with label: "AML__uAssingAlert(Triage)"
    And I enter value: "VM LPE Investigator Test" to text field with Id: "EIM_searchEIMUser__EIM_searchEIMUser_userName"
    And I click button with label: "Search"
    And I click link with title: "Select User: VM LPE Investigator Test"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that field "AML__PeopleAndDates_RO_v32" is expanded
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[2]/td[2]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[3]/td[2]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[4]/td[2]/span[2]/span" equals "VM LPE Investigator Test"
    And I wait here for: "2" seconds
    And I logout
    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Generic" screen on All Alerts Page
    When I put value from "alertID" into field at "//*[@id='VMEIM_AlertsSearch__VMEIM_SearchAlertId']"
    And I click button with label: "Search"
    And I click on select checkbox in row: "1" in table id: "VMEIM_AlertsSearchResults_interactiveListTable"
    And I hove over element with title: "Link alert(s) to a new case"
    #AML Case creation
    And I click button with label: "VMEIM_AlertsSearchResultsVM_AML_DAML_MyAlertCreateNewCaseLinkAlertOneClick_AL368EIM_Nutto_MyAlertCreateNewCaseLinkAlert_321"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    #Creating NCA Disclosure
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
    And I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    Then I assert that Case status is "Disclosure in progress" on Case Details Page
    When I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                    |
      | Created By        | VM LPE Investigator Test |
      | Last Updated By   | VM LPE Investigator Test |
      | Assigned To       | VM LPE Investigator Test |
      | Disclosure Status | Pending Approval         |
    When I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "DisclosureID"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I wait here for: "2" seconds
    And I logout
    When I log into NetReveal as "<user1>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I click element by id: "hrefDISC_VM_SearchDisclosuresSearchDisclosuresMatching_1__DISC_Search_Matching_ActionCode_1_1__0"
    And I click button with label: "Approve Disclosure"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                    |
      | Disclosure Status | Approved                 |
      | Created By        | VM LPE Investigator Test |
      | Last Updated By   | VM LPE Supervisor Test   |
      | Assigned To       | VM LPE Investigator Test |
    And I assert that Case status is "Disclosure in progress" on Case Details Page
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I wait here for: "2" seconds
    And I logout
    When I log into NetReveal as "<user2>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    #8
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I click link with title: "Case Name: New Case"
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                    |
      | Disclosure Status | Submitted                |
      | Last Updated By   | VM LPE Investigator Test |
        #9
    And I wait here for: "70" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I wait here for: "4" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    Then I assert that Case status is "Disclosure in progress" on Case Details Page
    When I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                    |
      | Disclosure Status | Awaiting DAML            |
      | Created By        | VM LPE Investigator Test |
      | Last Updated By   | System User              |
      | Assigned To       | VM LPE Investigator Test |
    #10
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    #11
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I click link with title: "Case Name: New Case"
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Assumed" from dropdown list with name: "DAML_RESPONSE"
    And I enter value: "test" to text field with Id: "DISC_UpdateDAML__DISC_DAML_Comments"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                    |
      | Disclosure Status | DAML Assumed             |
      | Created By        | VM LPE Investigator Test |
      | Last Updated By   | VM LPE Investigator Test |
      | Assigned To       | VM LPE Investigator Test |
    And I assert that Case status is "DAML Assumed" on Case Details Page
    #12
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    #13
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field        | value                    |
      | Action       | Update DAML Response     |
      | Reason       | DAML Assumed             |
      | Performed By | VM LPE Investigator Test |
      | Comment      | DAML Assumed. test       |
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I click on link with text: "Audit Log"
    And I enter current date value to text field with id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field        | value                    |
      | Action       | Update DAML Response     |
      | Reason       | DAML Assumed             |
      | Performed By | VM LPE Investigator Test |
      | Comment      | DAML Assumed. test       |
    And I logout
    And I wait here for: "3" seconds

    Examples:
      | user1         | user2        |
      | test_lpe_supr | test_lpe_inv |

  Scenario Outline: Move Disclosure into DAML Assumed status - DAML Declined
    When I log into NetReveal as "<user2>"
    And I wait here for: "3" seconds
    And I hove over element with title: "Create New Alert"
    And I click button with label: "EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20"
    And I remember value at "//*[@id='sectionContent-section3883']/form/table/tbody/tr[1]/td[1]/span[2]/span" and store it as "alertID"
    And I hove over element with title: "People and businesses related to the alert"
    And I click button with label: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Subjects_AssociatedCustomersEIM_AlertDetailsAssembleViewCaseInformation_Subjects0"
    And I click button with label: "EIM_AlertCustomersEIM_AlertSubjects_LinkCustomer2"
    And I enter value: "%c%" to text field with Id: "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click on select link in row: "1" in table id: "EIM__SearchCustomer_SearchResult_interactiveListTable"
    And I click button with label: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Summary0"
    And I hove over Key Actions button
    And I click button with label: "AML__uAssingAlert(Triage)"
    And I enter value: "VM LPE Investigator Test" to text field with Id: "EIM_searchEIMUser__EIM_searchEIMUser_userName"
    And I click button with label: "Search"
    And I click link with title: "Select User: VM LPE Investigator Test"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that field "AML__PeopleAndDates_RO_v32" is expanded
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[2]/td[2]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[3]/td[2]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[4]/td[2]/span[2]/span" equals "VM LPE Investigator Test"
    And I wait here for: "2" seconds
    And I logout
    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Generic" screen on All Alerts Page
    When I put value from "alertID" into field at "//*[@id='VMEIM_AlertsSearch__VMEIM_SearchAlertId']"
    And I click button with label: "Search"
    And I click on select checkbox in row: "1" in table id: "VMEIM_AlertsSearchResults_interactiveListTable"
    And I hove over element with title: "Link alert(s) to a new case"
    #AML Case creation
    And I click button with label: "VMEIM_AlertsSearchResultsVM_AML_DAML_MyAlertCreateNewCaseLinkAlertOneClick_AL368EIM_Nutto_MyAlertCreateNewCaseLinkAlert_321"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    #Creating NCA Disclosure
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
    And I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    Then I assert that Case status is "Disclosure in progress" on Case Details Page
    When I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                    |
      | Created By        | VM LPE Investigator Test |
      | Last Updated By   | VM LPE Investigator Test |
      | Assigned To       | VM LPE Investigator Test |
      | Disclosure Status | Pending Approval         |
    When I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "DisclosureID"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I wait here for: "2" seconds
    And I logout
    When I log into NetReveal as "<user1>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I click element by id: "hrefDISC_VM_SearchDisclosuresSearchDisclosuresMatching_1__DISC_Search_Matching_ActionCode_1_1__0"
    And I click button with label: "Approve Disclosure"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                    |
      | Disclosure Status | Approved                 |
      | Created By        | VM LPE Investigator Test |
      | Last Updated By   | VM LPE Supervisor Test   |
      | Assigned To       | VM LPE Investigator Test |
    And I assert that Case status is "Disclosure in progress" on Case Details Page
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I wait here for: "2" seconds
    And I logout
    When I log into NetReveal as "<user2>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    #8
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I click link with title: "Case Name: New Case"
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                    |
      | Disclosure Status | Submitted                |
      | Last Updated By   | VM LPE Investigator Test |
        #9
    And I wait here for: "70" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I wait here for: "4" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    Then I assert that Case status is "Disclosure in progress" on Case Details Page
    When I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                    |
      | Disclosure Status | Awaiting DAML            |
      | Created By        | VM LPE Investigator Test |
      | Last Updated By   | System User              |
      | Assigned To       | VM LPE Investigator Test |
    #10
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    #11
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I click link with title: "Case Name: New Case"
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    #16
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I enter value: "test" to text field with Id: "DISC_UpdateDAML__DISC_DAML_Comments"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                    |
      | Disclosure Status | DAML Declined            |
      | Created By        | VM LPE Investigator Test |
      | Last Updated By   | VM LPE Investigator Test |
      | Assigned To       | VM LPE Investigator Test |
    And I assert that Case status is "DAML Declined" on Case Details Page
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    #18
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field        | value                    |
      | Action       | Update DAML Response     |
      | Reason       | DAML Declined            |
      | Performed By | VM LPE Investigator Test |
      | Comment      | DAML Declined. test      |
    #19
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I click on link with text: "Audit Log"
    And I enter current date value to text field with id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field        | value                    |
      | Action       | Update DAML Response     |
      | Reason       | DAML Declined            |
      | Performed By | VM LPE Investigator Test |
      | Comment      | DAML Declined. test      |
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I click link with title: "Case Name: New Case"
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter current date value to text field with id: "DISC_EnteringMoratorium__DISC_Moratorium_Due_Date"
    And I enter value: "test" to text field with Id: "DISC_EnteringMoratorium__DISC_Moratorium_Comments"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                    |
      | Disclosure Status | Moratorium               |
      | Created By        | VM LPE Investigator Test |
      | Last Updated By   | VM LPE Investigator Test |
      | Assigned To       | VM LPE Investigator Test |
    And I assert that Case status is "Moratorium" on Case Details Page
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Assumed" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I click element with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                    |
      | Disclosure Status | DAML Assumed             |
      | Created By        | VM LPE Investigator Test |
      | Last Updated By   | VM LPE Investigator Test |
      | Assigned To       | VM LPE Investigator Test |
    And I assert that Case status is "DAML Assumed" on Case Details Page
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field        | value                      |
      | Action       | Update Moratorium Response |
      | Reason       | DAML Assumed               |
      | Performed By | VM LPE Investigator Test   |
      | Comment      | DAML Assumed.              |
    #24
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I click on link with text: "Audit Log"
    And I enter current date value to text field with id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field        | value                      |
      | Action       | Update Moratorium Response |
      | Reason       | DAML Assumed               |
      | Performed By | VM LPE Investigator Test   |
      | Comment      | DAML Assumed.              |
    And I logout

    Examples:
      | user1         | user2        |
      | test_lpe_supr | test_lpe_inv |
