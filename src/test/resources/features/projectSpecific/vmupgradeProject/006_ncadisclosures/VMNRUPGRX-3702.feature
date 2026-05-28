#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-3702 -Dheadless=false

@VMNRUPGRX-3702
@ncadisclosures_regression
@ncadisclosures_regression_set_07
@full_regression

Feature: [VMNRUPGRX-3702] - When disclosure was sent to NCA, 'Assigned to and Assigned By' fields were updating as 'System User' for Reported and closed case status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create NCA Disclosures
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    Then I assert that field "AML__PeopleAndDates_RO_v32" is expanded
    And I remember value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[2]/td[2]/span[2]/span" and store it as "assignedToAlert1"
    And I remember value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[4]/td[2]/span[2]/span" and store it as "assignedByAlert1"
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    When I remember value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" and store it as "assignedToCase1"
    And I remember value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" and store it as "assignedByCase1"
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
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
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
    And I select date "2" days from now for field: "DISC_VM_UpdateSARID_DAML__DISC_DAMLExpectedDate"
    And I click button with label: "Save"
    And I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am searching for remembered disclosure on All Disclosures Page
    And I select the first available case on All Disclosures Page
    #Case Details Page
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    When I remember value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" and store it as "assignedToCase2"
    And I remember value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" and store it as "assignedByCase2"
    And I select the first available alert on Case Details Page
    Then I assert that field "AML__PeopleAndDates_RO_v32" is expanded
    When I remember value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[2]/td[2]/span[2]/span" and store it as "assignedToAlert2"
    And I remember value at "//*[@id='VMAML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32']/table/tbody/tr[4]/td[2]/span[2]/span" and store it as "assignedByAlert2"
    Then I assert that "assignedToAlert1" equals "assignedToAlert2"
    And I assert that "assignedByAlert1" equals "assignedByAlert2"
    And I assert that "assignedToCase1" equals "assignedToCase2"
    And I assert that "assignedByCase1" equals "assignedByCase2"
    And I logout

    Examples:
      | user                |
      | test_lpe_supr       |
