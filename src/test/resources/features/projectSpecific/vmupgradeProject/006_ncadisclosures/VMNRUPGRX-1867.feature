#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-1867 -Dheadless=false

@VMNRUPGRX-1867
@ncadisclosures_regression2
@ncadisclosures_regression_set_04
@full_regression

Feature: [VMNRUPGRX-1867] Disclosure account details validation error

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create Disclosure on DAML Case without Account details validation error
    When I log into NetReveal as "<user>"
    And I hove over element with title: "Create New Case"
    And I click element by id: "EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_AccountsEIM_btnEntities50"
    And I click button with label: "EIM_CaseEntitiesAccountsEIM_CaseEntitiesAccounts_LinkToCase2"
    And I enter value: "%a%" to text field with Id: "VMEIM__SearchAccount_Search__VMEIM__SearchAccount_AccountName"
    And I click button with label: "Search"
    And I click on select link in row: "1" in table id: "EIM__SearchAccount_SearchResult_interactiveListTable"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_TransactionsEIM_btnEntities70"
    And I click button with label: "EIM_EntityCaseTransactionsEIM_LinkTransactionToCase2"
    And I enter value: "%t%" to text field with Id: "VMEIM_TransactionsSearch__VMEIM_TxnID_search"
    And I enter value: "01/01/2015" to text field with Id: "VMEIM_TransactionsSearch__EIM_TransactionsSearchDateBetween__FROM"
    And I click button with label: "Search"
    And I click on select checkbox in row: "1" in table id: "VMEIM_TransactionsSearchResults_interactiveListTable"
    And I click button with label: "VMEIM_TransactionsSearchResultsEIM_MatchTxnCases2"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I hove over Key Actions button
    And I click button with label: "DISC__uCreateDisclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__DISC_TYPE_DESCRIPTION"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click button with label: "DISC_VM_AccTransDISC_Add_Account_12"
    And I click on select checkbox on disclosure page in row: "1" in table id: "DISC_AddAdditionalAccount_listTable"
    And I wait here for: "3" seconds
    And I click button with label: "DISC_AddAdditionalAccountDISC_AddAcc_ValidateAndSave2"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Account') and contains(text(),'VALIDATE')]"
    And I enter value: "-922,337,203,685,477.59" to text field with Id: "DISC_Disc_EditAccount__DISC_Disc_EditAccBalance"
    And I enter value: "15/07/2025 00:00:00" to text field with Id: "DISC_Disc_EditAccount__DISC_Disc_EditAccBalanceDate"
    And I click button with label: "DISC_Disc_EditAccountDISC_Disc_EditAcc_Validate2"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Account')]"
    And I enter value: "922,337,203,685,477.59" to text field with Id: "DISC_Disc_EditAccount__DISC_Disc_EditAccBalance"
    And I click button with label: "DISC_Disc_EditAccountDISC_Disc_EditAcc_Validate2"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |
