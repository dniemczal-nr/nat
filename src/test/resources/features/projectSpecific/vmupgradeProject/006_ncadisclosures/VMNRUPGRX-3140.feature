#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-3140 -Dheadless=false

@VMNRUPGRX-3140
@ncadisclosures_regression
@ncadisclosures_regression_set_06
@full_regression

Feature: [VMNRUPGRX-3140] - When user trying to validate additional Corporate subject in disclosure then getting DB error message

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if user can validate additional Corporate subject in disclosure without getting DB error message
    #Creating case and linking customer
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21_spanicon']"
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click element by id: "EIM_AssociatedCustomersEIM_AssociatedCustomers_btnLink13"
    And I execute the following query and get a customer id
      | SELECT c.CUSTOMER_source_ref_ID FROM CUSTOMERS c WHERE c.customer_type_code = 'C' FETCH FIRST 1 ROWS ONLY |
    And I enter remembered customer id value into field with id "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click on element with XPath: "//a[starts-with(@title, 'Select Customer')]"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click element by id: "EIM_AssociatedCustomersEIM_AssociatedCustomers_btnLink13"
    And I execute the following query and get a customer id
      | SELECT c.CUSTOMER_source_ref_ID FROM CUSTOMERS c WHERE c.customer_type_code = 'C' OFFSET 1 ROW FETCH NEXT 1 ROW ONLY |
    And I enter remembered customer id value into field with id "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click on element with XPath: "//a[starts-with(@title, 'Select Customer')]"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I hove over Key Actions button
    #Creating disclosure
    And I select key action type: "Create NCA Disclosure"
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
    And I click button with label: "DISC_Disc_RepSubjectsDISC_Disc_AddAdditionalSubject1"
    Then I ensure checkbox id "allboxId_DISC_AddAdditionalSubjects_1" is selected
    When I click button with label: "DISC_AddAdditionalSubjects_1DISC_AddSuspectsSelectSubjects_11"
    And I click on element with XPath: "//a[@class='node' and contains(.,'Other Party')]"
    And I enter value: "test" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_CompanyName"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."

    Examples:
      | user  |
      | admin |
