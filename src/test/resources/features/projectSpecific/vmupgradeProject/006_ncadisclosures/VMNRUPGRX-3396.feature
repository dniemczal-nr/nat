#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-3396 -Dheadless=false

@VMNRUPGRX-3396
@ncadisclosures_regression
@ncadisclosures_regression_set_07
@full_regression

Feature: [VMNRUPGRX-3396] - Account Balance varies in two different screens and are displaying as expected in Disclosure screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements are displayed
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14AML_SA_CreateCaseOneClickEIM_Toolbar_Item_1684_button20']"
    #Adding Account
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3"
    And I click element by id: "EIM_CaseEntitiesAccountstab"
    And I click element by id: "EIM_CaseEntitiesAccountsEIM_CaseEntitiesAccounts_LinkToCase2"
    And I execute the following query and get a account id
    |select account_source_ref_id from v_accounts_search_results where credit_debit = 'D'|
    And I enter remembered account id value into field with id "VMEIM__SearchAccount_Search__VMEIM__SearchAccount_AccountNumber"
    And I click button with label: "Search"
    And I get balance value from "(//td[@class=' BALANCE']/span)[1]" and store it as "accBalance1"
    And I select the first available account on Accounts Page
    #Creating disclosure
    And I hove over Key Actions button
    Then I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    #Step 1
    When I click element by id: "DISC_VM_AccTransDISC_Add_Account_12"
    And I click on checkbox with id: "checkedRow3787_listrow0"
    And I click button with label: "Select Checked Accounts"
    And I click on element with XPath: "//a[starts-with(text(),'Account : ') and contains(text(),'VALIDATE')]"
    And I remember value at "//input[@id='DISC_Disc_EditAccount__DISC_Disc_EditAccBalance']" and store it as "accBalance2"
    Then I assert that "accBalance1" equals "accBalance2"
    And I logout

    Examples:
      | user                |
      | test_lpe_risksysmgr |
