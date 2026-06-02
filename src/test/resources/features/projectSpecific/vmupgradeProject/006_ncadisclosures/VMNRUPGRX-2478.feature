#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-2478 -Dheadless=false

@VMNRUPGRX-2478
@ncadisclosures_regression2
@ncadisclosures_regression_set_04
@full_regression

Feature: [VMNRUPGRX-2478] - NCA Disclosures: Multiple Transactions with same Counterparty can cause issues with adding/deleting from Disclosure

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify adding/deleting multiple Transactions under Transactions section of Disclosure
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I hover over element using xpath: "//*[@id='EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3']" and click element using xpath: "//*[@id='EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_TransactionsEIM_btnEntities70']"
    And I execute the following query and get a account id
      | SELECT ACCOUNT_SOURCE_REF_ID FROM (SELECT PRIMARY_CUSTOMER_ID,ACCOUNT_ID,COUNTER_PARTY_ACCOUNT_NUM, COUNT(txn_id) AS txn_count FROM transactions WHERE COUNTER_PARTY_ACCOUNT_NUM IS NOT NULL GROUP BY PRIMARY_CUSTOMER_ID,ACCOUNT_ID,COUNTER_PARTY_ACCOUNT_NUM ORDER BY 4 DESC) t_max JOIN accounts acc ON acc.PRIMARY_CUSTOMER_ID = t_max.PRIMARY_CUSTOMER_ID |
    And I click icon button with hint: "Link another Transaction to the Case"
    And I enter the remembered accountId into the field with xpath "//*[@id='VMEIM_TransactionsSearch__VMEIM_SearchIncludeAC1']"
    And I enter value: " " to text field with Id: "VMEIM_TransactionsSearch__EIM_TransactionsSearchDateBetween__FROM"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I click on element with XPath: "//label[@for='VMEIM_TransactionsSearchResults_interactiveListTable_checkAll']"
    And I click icon button with hint: "Link selected Transaction(s) to the current case"
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click icon button with hint: "Add Account"
    And I ensure checkbox id "checkedRow3787_listrow0" is selected
    And I click button with label: "Select Checked Accounts"
    And I click icon button with hint: "Add Transactions"
    And I wait for end of the processing
    And I click on element with XPath: "//label[@for='allboxId_DISC_Add_Transaction']"
    And I click button with label: "Select Checked Transactions"
    And I click icon button with hint: "Add Transactions"
    And I wait for end of the processing
    And I click on element with XPath: "//label[@for='allboxId_DISC_Add_Transaction']"
    Then I click button with label: "Select Checked Transactions"
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
