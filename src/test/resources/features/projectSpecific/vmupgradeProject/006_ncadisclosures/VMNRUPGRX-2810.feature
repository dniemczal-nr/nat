#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-2810 -Dheadless=false

@VMNRUPGRX-2810
@ncadisclosures_regression
@ncadisclosures_regression_set_05
@full_regression

Feature: [VMNRUPGRX-2810] Getting System Error when searched with Subject Tax Number in Supplementary attributes section of Search for Disclosures

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if System Error no longer occurs when searching with Subject Tax Number in Supplementary Attributes for UK VAT Number
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID FROM CUSTOMERS WHERE VAT_NUMBER IS NOT NULL AND CUSTOMER_TYPE_CODE='C' |
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click icon button with hint: "Link Customer To Case"
    And I enter remembered customer id value into field with id "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I select first available Customer on Customer Details Page
    And I hove over Key Actions button
    And I click button with label: "DISC__uCreateDisclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click the customer node for role "Main Party"
    And I remember value at "//input[@id='DISC_Disc_EditMainSubjectCorporate__DISC_Disc_EditSubjectDetails_UKVATNumber']" and store it as "UKVATNUMBER"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I click on element with XPath: "//*[@id='DISC_SearchDiscSupplementaryRegion_1']"
    And I enter value from variable: "UKVATNUMBER" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchTIN_1"
    And I click button with label: "Search"
    Then I should not see any error message
    When I enter value: "%" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchTIN_1"
    And I click button with label: "Search"
    Then I should not see any error message
    When I enter value: "_" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchTIN_1"
    And I click button with label: "Search"
    Then I should not see any error message

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify if System Error no longer occurs when searching with Subject Tax Number in Supplementary Attributes for Non UK VAT Number
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID FROM CUSTOMERS WHERE VAT_NUMBER IS NOT NULL AND CUSTOMER_TYPE_CODE='C' |
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click icon button with hint: "Link Customer To Case"
    And I enter remembered customer id value into field with id "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I select first available Customer on Customer Details Page
    And I hove over Key Actions button
    And I click button with label: "DISC__uCreateDisclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click the customer node for role "Main Party"
    And I enter value: " " to text field with Id: "DISC_Disc_EditMainSubjectCorporate__DISC_Disc_EditSubjectDetails_UKVATNumber"
    And I enter value: "555631" to text field with Id: "DISC_Disc_EditMainSubjectCorporate__DISC_Disc_EditSubjectDetails_NonUKVATNumber"
    And I click button with label: "Validate and Save"
    And I remember value at "//input[@id='DISC_Disc_EditMainSubjectCorporate__DISC_Disc_EditSubjectDetails_NonUKVATNumber']" and store it as "NONUKVATNUMBER"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I click on element with XPath: "//*[@id='DISC_SearchDiscSupplementaryRegion_1']"
    And I enter value from variable: "NONUKVATNUMBER" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchTIN_1"
    And I click button with label: "Search"
    Then I should not see any error message
    When I enter value: "%" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchTIN_1"
    And I click button with label: "Search"
    Then I should not see any error message
    When I enter value: "_" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchTIN_1"
    And I click button with label: "Search"
    Then I should not see any error message

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
