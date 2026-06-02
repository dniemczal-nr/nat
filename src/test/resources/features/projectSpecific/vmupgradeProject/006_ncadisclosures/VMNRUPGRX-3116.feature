#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-3116 -Dheadless=false

@VMNRUPGRX-3116
@ncadisclosures_regression
@ncadisclosures_regression_set_06
@full_regression

Feature: [VMNRUPGRX-3116] Group Work >> All Disclosures / Disclosure Home -Pending Approval - Case name is not updating in Case Name column

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if Case name is updating in Case Name column on All Disclosures / Disclosure Home -Pending Approval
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
    And I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    And I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am searching for remembered disclosure on All Disclosures Page
    And I select the first available case on All Disclosures Page
    And I enter value: "tz-case-update" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseName_Edit_v32_DAML"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_REPORTING_SEGMENT"
    And I click button with label: "VMAML_CaseDetails_DAMLAML__CaseSummary_Update_v32_110"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am searching for remembered disclosure on All Disclosures Page
    And I select the first available case on All Disclosures Page
    Then I assert that value in the element with id "VMAML_CaseDetails_DAML__VMAML__CaseName_Edit_v32_DAML" equals: "tz-case-update"
    When I am on Main Menu
    And I open menu item: "Group Work->Disclosures Home: Pending Approval"
    And I get table with name "DISC_VM_DisclosuresMyPendingApproval_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field         | value          |
      | Disclosure ID | {disclosureID} |
      | Case Name     | tz-case-update |
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am searching for remembered disclosure on All Disclosures Page
    And I select the first available case on All Disclosures Page
    And I enter random text with size 13 to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseName_Edit_v32_DAML"
    And I click button with label: "VMAML_CaseDetails_DAMLAML__CaseSummary_Update_v32_110"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |
