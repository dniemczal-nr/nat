#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-3285 -Dheadless=false

@VMNRUPGRX-3285
@ncadisclosures_regression
@full_regression

Feature: [VMNRUPGRX-3285] - When added More accounts(More than 1) to a disclosure, then those number of disclosures were repeated in All Disclosures screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create Disclosure on DAML Case
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21_spanicon']"
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click button with label: "Link Customer To Case"
    And I enter value: "CUST_20170306_001_REF" to text field with Id: "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click button with label: "Select Customer: Select:Trey Persone"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3"
    And I click element by id: "EIM_CaseEntitiesAccountstab"
    And I click button with label: "Link an account to the Case"
    And I enter value: "CUST_20170306_001_REF" to text field with Id: "VMEIM__SearchAccount_Search__VMEIM__SearchAccount_CustomerId"
    And I click button with label: "Search"
    And I click button with label: "Select Account: Select:ACC_20170306_001_REF"
    And I click button with label: "Link an account to the Case"
    And I enter value: "CUST_20170306_001_REF" to text field with Id: "VMEIM__SearchAccount_Search__VMEIM__SearchAccount_CustomerId"
    And I click button with label: "Search"
    And I click button with label: "Select Account: Select:ACC_20170306_002_REF"
    And I click button with label: "Link an account to the Case"
    And I enter value: "CUST_20170306_001_REF" to text field with Id: "VMEIM__SearchAccount_Search__VMEIM__SearchAccount_CustomerId"
    And I click button with label: "Search"
    And I click button with label: "Select Account: Select:ACC_20170306_003_REF"
    And I click button with label: "Link an account to the Case"
    And I enter value: "CUST_20170306_001_REF" to text field with Id: "VMEIM__SearchAccount_Search__VMEIM__SearchAccount_CustomerId"
    And I click button with label: "Search"
    And I click button with label: "Select Account: Select:ACC_20170306_004_REF"
    And I hove over Key Actions button
    Then I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click button with label: "Add Account"
    And I click on checkbox with name: "allbox"
    And I click button with label: "Select Checked Accounts"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I click element by id: "EIM_buttonSection_14EIM_Toolbar_Item_1687_button100_spanicon"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4_spanicon"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0_spanicon"
    And I remember value at "//table[@id='DISC_VM_CaseDiscContent_listTable']//tr[1]/td[2]" and store it as "disclosureID"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter remembered disclosureID value into field with id "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1"
    And I click button with label: "Search"
    Then I see at most one data row in section name: "Matching Disclosures"
    And I logout

    Examples:
      | user           |
      | test_live_supr |