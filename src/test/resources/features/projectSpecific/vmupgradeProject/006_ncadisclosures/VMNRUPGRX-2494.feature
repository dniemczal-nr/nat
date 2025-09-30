#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-975 -Dheadless=false

@VMNRUPGRX-2494
@ncadisclosures_regression
@full_regression

Feature: [VMNRUPGRX-2494] - Group Work -> All Disclosure -> Enter the Subject I'd of the customer -> Click on search button -> Error message is displayed

  Background:
    Given I open NetReveal Environment
  Scenario Outline: Create Disclosure on DAML Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I enter value: "VMNRUPGRX-2494" to text field: "CASE_NAME"
    And I enter value: "VMNRUPGRX-2494" to text field with Id: "EIM_CreateCase_VM__EIM_DescriptionCreateCase_VM"
    And I click button with label: "Continue"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_DAML__CASE_RISK"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_DAML__VM_AML_REPORTING_SEGMENT"
    And I enter value: "12/12/2035" to text field with Id: "VMAML__CreateCaseStep2_v32_DAML__AML__DueDate_Edit_v32_DAML"
    And I click button with label: "Save"
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click button with label: "Link Customer To Case"
    And I enter value: "CDMCUST-REF-JC-ID-20160412-C1" to text field with Id: "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click button with label: "Select Customer: Select:ARMED ISLAMIC GROUP"
    And I click element by id: "VMEIM_OtherAssociatedPartiestab"
    And I click button with label: "Link another Associated Party"
    And I enter value: "AP%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click element by text: "Search"
    And I click button with label: "Select Associated Party: Select:AP personal"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3"
    And I click element by id: "EIM_CaseEntitiesAccountstab"
    And I click button with label: "Link an account to the Case"
    And I enter value: "ACC_20170306_001_NAME" to text field with Id: "VMEIM__SearchAccount_Search__VMEIM__SearchAccount_AccountName"
    And I click button with label: "Search"
    And I click button with label: "Select Account: Select:ACC_20170306_001_REF"
    And I click element by id: "EIM_EntityCaseTransactionstab"
    And I click button with label: "Link another Transaction to the Case"
    And I enter value: "NB_txn_20170306_DET02011" to text field with Id: "VMEIM_TransactionsSearch__VMEIM_TxnID_search"
    And I enter value: "10/10/2016" to text field with Id: "VMEIM_TransactionsSearch__EIM_TransactionsSearchDateBetween__FROM"
    And I click button with label: "Search"
    And I click on checkbox with id: "VMEIM_TransactionsSearchResults_interactiveListTable_checkAll"
    And I click button with label: "Link selected Transaction(s) to the current case"
    And I hove over Key Actions button
    Then I select key action type: "Create NCA Disclosure"
    And I select value: "Trey Persone" from dropdown list with name: "MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click button with label: "Add Additional Subjects"
    And I click on checkbox with name: "allbox"
    And I click button with label: "Select Checked Subjects"
    Then I click button with label: "Add Account"
    And I click on checkbox with name: "allbox"
    And I click button with label: "Select Checked Accounts"
    Then I click button with label: "Add Transactions"
    And I click on checkbox with name: "allbox"
    And I click button with label: "Select Transactions"
    And I assert that I can see any element with text "NB_txn_20170306_DET02011 ***VALIDATE***"
    And I click on element with XPath: "//a[normalize-space()='NB_txn_20170306_DET02011 ***VALIDATE***']"
    And I select a random value from the dropdown with id "DISC_VM_EditTxnDetails__COUNTERPARTYID"
    And I enter value: "-922,337,203,685,477.59" to text field with Id: "DISC_VM_EditTxnDetails__DISC_VM_EditTxnAmount"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I enter value: "922,337,203,685,477.59" to text field with Id: "DISC_VM_EditTxnDetails__DISC_VM_EditTxnAmount"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I enter value: "922,337,203,685,477.599" to text field with Id: "DISC_VM_EditTxnDetails__DISC_VM_EditTxnAmount"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below. WRN5704 - Monetary values must be between -922,337,203,685,477.59 and +922,337,203,685,477.59"
    And I enter value: "-922,337,203,685,477.599" to text field with Id: "DISC_VM_EditTxnDetails__DISC_VM_EditTxnAmount"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below. WRN5704 - Monetary values must be between -922,337,203,685,477.59 and +922,337,203,685,477.59"
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |
      | test_lpe_mgr    |
      | test_lpe_risksysmgr    |
      | test_lpe_supr |
      | test_lpe_snrinv |