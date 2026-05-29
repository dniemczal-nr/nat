#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-2499 -Dheadless=false

@VMNRUPGRX-2499
@ncadisclosures_regression
@ncadisclosures_regression_set_05
@full_regression

Feature: [VMNRUPGRX-2499] Disclosure - When trying to add email address / add Occupation, then its redirecting to Disclosure report home page

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if disclosure - When trying to add email address / add Occupation, then its not redirecting to Disclosure report home page
    When I log into NetReveal as "<user>"
    And I hove over element with title: "Create New Case"
    And I click element by id: "EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I hove over element with title: "People and businesses related to the case"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseFraudSubjects_AssociatedCustomersEIM_CaseFraudSubjects0"
    And I click button with label: "EIM_AssociatedCustomersEIM_AssociatedCustomers_btnLink13"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID FROM customers WHERE ADDRESS IS NOT NULL AND PHONE_NUMBER IS NOT NULL FETCH FIRST 1 ROWS ONLY |
    And I enter remembered customer id value into field with id "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click on select link in row: "1" in table id: "EIM__SearchCustomer_SearchResult_interactiveListTable"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I hove over Key Actions button
    And I click button with label: "DISC__uCreateDisclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__DISC_TYPE_DESCRIPTION"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Addresses')]"
    And I click on select checkbox on disclosure page in row: "1" in table id: "DISC_step2_AddressList_listTable"
    And I click button with label: "DISC_step2_AddressListDISC_AddSelectedCheckedAddress1"
    Then I assert that I can see any element with the following texts
      | Hint                                                                                              |
      | Each category of the report is represented as separate step on the left hand side of this screen. |
    When I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Add Telephone Number')]"
    And I click on select checkbox on disclosure page in row: "1" in table id: "DISC_VM_Step2_InfoList_Phone_listTable"
    And I click button with label: "DISC_VM_Step2_InfoList_PhoneDISC_VM_SelectCheckedRecordsPhone10"
    Then I assert that I can see any element with the following texts
      | Hint                                                                                              |
      | Each category of the report is represented as separate step on the left hand side of this screen. |
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |
