#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-2809 -Dheadless=false

@VMNRUPGRX-2809
@ncadisclosures_regression
@ncadisclosures_regression_set_05
@full_regression

Feature: [VMNRUPGRX-2809] - Transaction Date Value is not visible completely under Transactions section of Disclosure.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Transaction Date under Transactions section of Disclosure
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I hover over element using xpath: "//*[@id='EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3']" and click element using xpath: "//*[@id='EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_TransactionsEIM_btnEntities70']"
    And I execute the following query and get a Transaction ID
      | SELECT SOURCE_TXN_NUM FROM TRANSACTIONS WHERE COUNTER_PARTY_ACCOUNT_NUM IS NOT NULL AND POSTING_DATE IS NOT NULL AND SOURCE_TXN_UNIQUE_ID IN (SELECT SOURCE_TXN_UNIQUE_ID FROM V_SM_TRANSACTIONS) AND PRIMARY_CUSTOMER_ID IN (SELECT CUSTOMER_ID FROM CUSTOMERS WHERE length(NCA_NATIONALITY_CODE3)<3 OR NCA_NATIONALITY_CODE3 IS NULL) |
    And I click icon button with hint: "Link another Transaction to the Case"
    And I enter the remembered transactionId into the field with xpath "//*[@id='VMEIM_TransactionsSearch__VMEIM_TxnID_search']"
    And I enter value: " " to text field with Id: "VMEIM_TransactionsSearch__EIM_TransactionsSearchDateBetween__FROM"
    And I click button with label: "Search"
    And I select first available Transactions checkbox on Transactions Page
    And I click icon button with hint: "Link selected Transaction(s) to the current case"
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click icon button with hint: "Add Account"
    And I ensure checkbox id "checkedRow3787_listrow0" is selected
    And I click button with label: "Select Checked Accounts"
    And I click icon button with hint: "Add Transactions"
    And I ensure checkbox id "checkedRow3798_listrow0" is selected
    And I click button with label: "Select Checked Transactions"
    And I click the node for remembered transactionId in the tree
    And I click element by id: "DISC_VM_EditTxnDetails__DISC_VM_EditTxnDetailsIPDatetime"
    And I select date "-2" days from now for field: "DISC_VM_EditTxnDetails__DISC_VM_EditTxnDetailsIPDatetime"
    And I click button with label: "Done"
    And I click button with label: "Validate and Save"
    Then I assert that field "DISC_VM_EditTxnDetails__DISC_VM_EditTxnDetailsIPDatetime" has valid date time format
    And I assert that field "DISC_VM_EditTxnDetails__DISC_VM_EditTxnDetailsTxnDate" has valid date time format

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
