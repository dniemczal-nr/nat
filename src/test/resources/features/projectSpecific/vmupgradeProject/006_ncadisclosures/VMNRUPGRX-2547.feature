#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-2547 -Dheadless=false

@VMNRUPGRX-2547
@ncadisclosures_regression
@ncadisclosures_regression_set_05
@full_regression

Feature: Disclosure - cannot remove phone number

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if in Disclosure user can remove phone number
    When I log into NetReveal as "<user>"
    And I hove over element with title: "Create New Case"
    And I click element by id: "EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseFraudSubjects2"
    And I click button with label: "EIM_AssociatedCustomersEIM_AssociatedCustomers_btnLink13"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID  FROM customers WHERE email IS NOT NULL AND OCCUPATION  IS NOT NULL AND PHONE_NUMBER IS NOT NULL |
    And I enter remembered customer id value into field with id "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click on element with XPath: "//table[@id='EIM__SearchCustomer_SearchResult_interactiveListTable']//a[starts-with(@title, 'Select Customer')]"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I hove over Key Actions button
    And I click button with label: "DISC__uCreateDisclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__DISC_TYPE_DESCRIPTION"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//a[normalize-space()='Add Telephone Number']"
    Then I ensure checkbox id "allboxId_DISC_VM_Step2_InfoList_Phone" is selected
    When I click button with label: "DISC_VM_Step2_InfoList_PhoneDISC_VM_SelectCheckedRecordsPhone10"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Telephone Number') and contains(text(),'VALIDATE')]"
    And I click on element with XPath: "//a[normalize-space()='Add Email Address']"
    Then I ensure checkbox id "allboxId_DISC_VM_Step2_partyinfo" is selected
    When I click button with label: "DISC_VM_Step2_partyinfoDISC_VM_SelectCheckedRecords_11"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Email Address') and contains(text(),'VALIDATE')]"
    And I click on element with XPath: "//a[normalize-space()='Add Telephone Number']"
    And I ensure the checkbox with id "checkedRow3817_listrow0" is deselected
    And I click button with label: "DISC_VM_Step2_InfoList_PhoneDISC_VM_SelectCheckedRecordsPhone10"
    Then I ensure that element with Xpath: "//a[contains(@class,'node') and contains(text(),'Telephone Number') and contains(text(),'VALIDATE')]" is not present
    When I click on element with XPath: "//a[normalize-space()='Add Email Address']"
    And I ensure the checkbox with id "checkedRow3834_listrow0" is deselected
    And I click button with label: "DISC_VM_Step2_partyinfoDISC_VM_SelectCheckedRecords_11"
    Then I ensure that element with Xpath: "//a[contains(@class,'node') and contains(text(),'Email Address') and contains(text(),'VALIDATE')]" is not present
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |
