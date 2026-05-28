#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-2477 -Dheadless=false

@VMNRUPGRX-2477
@ncadisclosures_regression2
@ncadisclosures_regression_set_04
@full_regression

Feature: [VMNRUPGRX-2477] - Disclosure-> Subjects-> Addresses-> when selected all the addresses checkbox , unable to see all of them under adresses section

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create Disclosure on DAML Case
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21_spanicon']"
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click button with label: "Link Customer To Case"
    And I enter value: "CUST-REF-JC-ID-20160412-C1" to text field with Id: "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click button with label: "Select Customer: Select:ARMED ISLAMIC GROUP"
    And I hove over Key Actions button
    Then I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//a[normalize-space()='Addresses']"
    And I click on checkbox with name: "allbox"
    And I click element by text: "Select Checked Address"
    Then I should see message: "WRN5592 - Maximum of 10 addresses can be selected"
    And I logout

    Examples:
      | user           |
      | test_live_supr |
