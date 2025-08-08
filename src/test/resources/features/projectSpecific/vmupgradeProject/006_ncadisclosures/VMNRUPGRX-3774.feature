#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-3774 -Dheadless=false

@VMNRUPGRX-3774
@ncadisclosures_regression
@full_regression
@tz_testing

Feature: [VMNRUPGRX-3774] [NU-2563] 'Assigned To' field behavior is different across various statuses in disclosures screens.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check 'Assigned To' field behavior  across various statuses in disclosures screens
    When I log into NetReveal as "<user1>"
    And I hove over element with title: "Create New Alert"
    And I click button with label: "EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20"
    #And I store value from UI element xpath "//*[@id='sectionContent-section3883']/form/table/tbody/tr[1]/td[1]/span[2]/span" in variable "alertID"
    And I remember value at "//*[@id='sectionContent-section3883']/form/table/tbody/tr[1]/td[1]/span[2]/span" and store it as "alertID"
    And I hove over element with title: "People and businesses related to the alert"
    And I click button with label: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Subjects_AssociatedCustomersEIM_AlertDetailsAssembleViewCaseInformation_Subjects0"
    And I click button with label: "EIM_AlertCustomersEIM_AlertSubjects_LinkCustomer2"
    And I enter value: "%c%" to text field with Id: "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click on select link in row: "1" in table id: "EIM__SearchCustomer_SearchResult_interactiveListTable"
    #Then I should see message: "CFG-20009 - Workflow action completed."
    When I click button with label: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Summary0"
    And I hove over Key Actions button
    And I click button with label: "AML__uAssingAlert(Triage)"
    And I enter value: "VM LPE Investigator Test" to text field with Id: "EIM_searchEIMUser__EIM_searchEIMUser_userName"
    And I click button with label: "Search"
    And I click link with title: "Select User: VM LPE Investigator Test"
    #And I click on select link in row: "1" in table id: "EIM_MatchingUserResults_listTable"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that field "AML__PeopleAndDates_RO_v32" is expanded
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[2]/td[2]/span[2]/span" equals "VM LPE Investigator Test"
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[3]/td[2]/span[2]/span" equals "VM LPE Supervisor Test"
    And I assert that value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[4]/td[2]/span[2]/span" equals "VM LPE Supervisor Test"
    And I logout
      #3
    When I log into NetReveal as "<user2>"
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
    And I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    #6

    


    Examples:
      | user1         | user2        |
      | test_lpe_supr | test_lpe_inv |