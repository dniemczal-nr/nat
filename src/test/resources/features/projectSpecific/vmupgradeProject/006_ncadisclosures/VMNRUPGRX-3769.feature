#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-3769 -Dheadless=false

@VMNRUPGRX-3769
@ncadisclosures_regression
@full_regression

Feature: [VMNRUPGRX-3769] [NU-2564][NU-2565] In Disclosure section, ‘Assigned To’ is updated to the user who performed ‘Enter Moratorium period’ for ‘DAML Declined Asset Restriction, DAML Granted, DAML Assumed

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if 'Assigned To' is updated to the user who performed 'Enter Moratorium period' for 'DAML Declined Asset Restriction,DAML Assumed in step 11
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
    And I logout
      #3
    When I log into NetReveal as "<user2>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I put value from "alertID" into field at "//*[@id='VMEIM_AlertsSearch__VMEIM_SearchAlertId']"
    And I click button with label: "Search"
    And I click on select checkbox in row: "1" in table id: "VMEIM_AlertsSearchResults_interactiveListTable"
    And I hove over element with title: "Link alert(s) to a new case"
    And I click button with label: "VMEIM_AlertsSearchResultsVM_AML_DAML_MyAlertCreateNewCaseLinkAlertOneClick_AL368EIM_Nutto_MyAlertCreateNewCaseLinkAlert_321"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
####
    And I hove over Key Actions button
    Then I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    When I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Main Party') and contains(text(),'VALIDATE')]"
    And I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__PEPUKOROVERSEAS"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - MK" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - MK" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "NAT - MK" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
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
    And I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "DisclosureID"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                    |
      | Last Updated By | VM LPE Investigator Test |
      | Assigned To     | VM LPE Investigator Test |
    And I logout
    When I log into NetReveal as "<user3>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I select the first available case on All Disclosures Page
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve Disclosure"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                            |
      | Last Updated By | VM LPE Risk Systems Manager Test |
      | Assigned To     | VM LPE Investigator Test         |
    And I logout
    #7
    When I log into NetReveal as "<user2>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I select the first available case on All Disclosures Page
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                    |
      | Last Updated By | VM LPE Investigator Test |
      | Assigned To     | VM LPE Investigator Test |
    And I wait here for: "120" seconds
    When I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I wait here for: "3" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Re-Send File Manually"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                    |
      | Last Updated By | VM LPE Investigator Test |
      | Assigned To     | VM LPE Investigator Test |
    #9
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                    |
      | Last Updated By | VM LPE Investigator Test |
      | Assigned To     | VM LPE Investigator Test |
    And I logout
    #10
    When I log into NetReveal as "<user3>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I select the first available case on All Disclosures Page
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                            |
      | Last Updated By | VM LPE Risk Systems Manager Test |
      | Assigned To     | VM LPE Investigator Test         |
    #11
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Assumed" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                            |
      | Last Updated By | VM LPE Risk Systems Manager Test |
      | Assigned To     | VM LPE Investigator Test         |
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    When I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_CurrentAlertsEIM_btnEntities10"
    And I select the first available alert on Case Details Page
    Then I assert that field "AML__PeopleAndDates_RO_v32" is expanded
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[2]/td[2]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[3]/td[2]/span[2]/span" equals "VM LPE Risk Systems Manager Test"
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[4]/td[2]/span[2]/span" equals "VM LPE Investigator Test"
    And I logout

    Examples:
      | user2        | user3               |
      | test_lpe_inv | test_lpe_risksysmgr |

  Scenario Outline: Check if 'Assigned To' is updated to the user who performed 'Enter Moratorium period' for 'DAML Declined Asset Restriction,DAML Granted in step 11
    When I log into NetReveal as "<user2>"
    And I wait here for: "3" seconds
    And I hove over element with title: "Create New Alert"
    And I click button with label: "EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20"
    And I remember value at "//*[@id='sectionContent-section3883']/form/table/tbody/tr[1]/td[1]/span[2]/span" and store it as "alertID"
    And I hove over element with title: "People and businesses related to the alert"
    And I click button with label: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Subjects_AssociatedCustomersEIM_AlertDetailsAssembleViewCaseInformation_Subjects0"
    And I click button with label: "EIM_AlertCustomersEIM_AlertSubjects_LinkCustomer2"
    And I enter value: "%CUST-REF-JC-ID-20160412-C1%" to text field with Id: "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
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
    And I logout
      #3
    When I log into NetReveal as "<user2>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I put value from "alertID" into field at "//*[@id='VMEIM_AlertsSearch__VMEIM_SearchAlertId']"
    And I click button with label: "Search"
    And I click on select checkbox in row: "1" in table id: "VMEIM_AlertsSearchResults_interactiveListTable"
    And I hove over element with title: "Link alert(s) to a new case"
    And I click button with label: "VMEIM_AlertsSearchResultsVM_AML_DAML_MyAlertCreateNewCaseLinkAlertOneClick_AL368EIM_Nutto_MyAlertCreateNewCaseLinkAlert_321"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
####
    And I hove over Key Actions button
    Then I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    When I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Main Party') and contains(text(),'VALIDATE')]"
    And I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__PEPUKOROVERSEAS"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - MK" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - MK" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "NAT - MK" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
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
    And I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "DisclosureID"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                    |
      | Last Updated By | VM LPE Investigator Test |
      | Assigned To     | VM LPE Investigator Test |
    And I logout
    When I log into NetReveal as "<user3>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I select the first available case on All Disclosures Page
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve Disclosure"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                            |
      | Last Updated By | VM LPE Risk Systems Manager Test |
      | Assigned To     | VM LPE Investigator Test         |
    And I logout
    #7
    When I log into NetReveal as "<user2>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I select the first available case on All Disclosures Page
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                    |
      | Last Updated By | VM LPE Investigator Test |
      | Assigned To     | VM LPE Investigator Test |
    And I wait here for: "120" seconds
    When I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I wait here for: "3" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Re-Send File Manually"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                    |
      | Last Updated By | VM LPE Investigator Test |
      | Assigned To     | VM LPE Investigator Test |
    #9
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                    |
      | Last Updated By | VM LPE Investigator Test |
      | Assigned To     | VM LPE Investigator Test |
    And I logout
    #10
    When I log into NetReveal as "<user3>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I select the first available case on All Disclosures Page
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                            |
      | Last Updated By | VM LPE Risk Systems Manager Test |
      | Assigned To     | VM LPE Investigator Test         |
    #11
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Granted" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                            |
      | Last Updated By | VM LPE Risk Systems Manager Test |
      | Assigned To     | VM LPE Investigator Test         |
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    When I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_CurrentAlertsEIM_btnEntities10"
    And I select the first available alert on Case Details Page
    Then I assert that field "AML__PeopleAndDates_RO_v32" is expanded
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[2]/td[2]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[3]/td[2]/span[2]/span" equals "VM LPE Risk Systems Manager Test"
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[4]/td[2]/span[2]/span" equals "VM LPE Investigator Test"
    And I logout

    Examples:
      | user2        | user3               |
      | test_lpe_inv | test_lpe_risksysmgr |

  Scenario Outline: Check if 'Assigned To' is updated to the user who performed 'Enter Moratorium period' for 'DAML Declined' in step 11
    When I log into NetReveal as "<user2>"
    And I wait here for: "3" seconds
    And I hove over element with title: "Create New Alert"
    And I click button with label: "EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20"
    And I remember value at "//*[@id='sectionContent-section3883']/form/table/tbody/tr[1]/td[1]/span[2]/span" and store it as "alertID"
    And I hove over element with title: "People and businesses related to the alert"
    And I click button with label: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Subjects_AssociatedCustomersEIM_AlertDetailsAssembleViewCaseInformation_Subjects0"
    And I click button with label: "EIM_AlertCustomersEIM_AlertSubjects_LinkCustomer2"
    And I enter value: "%CUST-REF-JC-ID-20160412-C1%" to text field with Id: "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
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
    And I logout
      #3
    When I log into NetReveal as "<user2>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I put value from "alertID" into field at "//*[@id='VMEIM_AlertsSearch__VMEIM_SearchAlertId']"
    And I click button with label: "Search"
    And I click on select checkbox in row: "1" in table id: "VMEIM_AlertsSearchResults_interactiveListTable"
    And I hove over element with title: "Link alert(s) to a new case"
    And I click button with label: "VMEIM_AlertsSearchResultsVM_AML_DAML_MyAlertCreateNewCaseLinkAlertOneClick_AL368EIM_Nutto_MyAlertCreateNewCaseLinkAlert_321"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
####
    And I hove over Key Actions button
    Then I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    When I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Main Party') and contains(text(),'VALIDATE')]"
    And I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__PEPUKOROVERSEAS"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - MK" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - MK" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "NAT - MK" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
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
    And I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "DisclosureID"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                    |
      | Last Updated By | VM LPE Investigator Test |
      | Assigned To     | VM LPE Investigator Test |
    And I logout
    When I log into NetReveal as "<user3>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I select the first available case on All Disclosures Page
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve Disclosure"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                            |
      | Last Updated By | VM LPE Risk Systems Manager Test |
      | Assigned To     | VM LPE Investigator Test         |
    And I logout
    #7
    When I log into NetReveal as "<user2>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I select the first available case on All Disclosures Page
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                    |
      | Last Updated By | VM LPE Investigator Test |
      | Assigned To     | VM LPE Investigator Test |
    And I wait here for: "120" seconds
    When I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I wait here for: "3" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Re-Send File Manually"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                    |
      | Last Updated By | VM LPE Investigator Test |
      | Assigned To     | VM LPE Investigator Test |
    #9
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                    |
      | Last Updated By | VM LPE Investigator Test |
      | Assigned To     | VM LPE Investigator Test |
    And I logout
    #10
    When I log into NetReveal as "<user3>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "DisclosureID" into field at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I click button with label: "Search"
    And I select the first available case on All Disclosures Page
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                            |
      | Last Updated By | VM LPE Risk Systems Manager Test |
      | Assigned To     | VM LPE Investigator Test         |
    #11
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Granted" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                            |
      | Last Updated By | VM LPE Risk Systems Manager Test |
      | Assigned To     | VM LPE Investigator Test         |
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" equals "VM LPE Investigator Test"
    When I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_CurrentAlertsEIM_btnEntities10"
    And I select the first available alert on Case Details Page
    Then I assert that field "AML__PeopleAndDates_RO_v32" is expanded
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[2]/td[2]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[3]/td[2]/span[2]/span" equals "VM LPE Risk Systems Manager Test"
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[4]/td[2]/span[2]/span" equals "VM LPE Investigator Test"
    And I logout

    Examples:
      | user2        | user3               |
      | test_lpe_inv | test_lpe_risksysmgr |