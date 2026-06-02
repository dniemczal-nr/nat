#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-982 -Dheadless=false

@VMNRUPGRX-982
@ncadisclosures_regression2
@ncadisclosures_regression_set_04
@full_regression

Feature: [VMNRUPGRX-982] - Disclosure-> Subjects-> Addresses-> when selected all the addresses checkbox , unable to see all of them under adresses section

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create Disclosure on DAML Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I enter value: "VMNRUPGRX-982" to text field: "CASE_NAME"
    And I enter value: "VMNRUPGRX-982" to text field with Id: "EIM_CreateCase_VM__EIM_DescriptionCreateCase_VM"
    And I click button with label: "Continue"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_DAML__CASE_RISK"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_DAML__VM_AML_REPORTING_SEGMENT"
    And I enter value: "12/12/2035" to text field with Id: "VMAML__CreateCaseStep2_v32_DAML__AML__DueDate_Edit_v32_DAML"
    And I click button with label: "Save"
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
    And I click element by id: "EIM_EntityCaseTransactionstab"
    And I click button with label: "Link another Transaction to the Case"
    And I enter value: "NB_txn_20170306_DET02011" to text field with Id: "VMEIM_TransactionsSearch__VMEIM_TxnID_search"
    And I enter value: "10/10/2016" to text field with Id: "VMEIM_TransactionsSearch__EIM_TransactionsSearchDateBetween__FROM"
    And I click button with label: "Search"
    #And I click checkbox with name: "allbox_VMEIM_TransactionsSearchResults_interactiveListTable"
    And I click on checkbox with id: "VMEIM_TransactionsSearchResults_interactiveListTable_checkAll"
    And I click button with label: "Link selected Transaction(s) to the current case"
    And I hove over Key Actions button
    Then I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    Then I click button with label: "Add Account"
    And I click on checkbox with name: "allbox"
    And I click button with label: "Select Checked Accounts"
    Then I click button with label: "Add Transactions"
    And I click on checkbox with name: "allbox"
    And I click button with label: "Select Transactions"
    And I click on element with XPath: "//a[normalize-space()='NB_txn_20170306_DET02011 ***VALIDATE***']"
    And I click element by id: "DISC_VM_step3_TxnAddressDetailstab"
    Then I assert that I can see any element with the following texts
      | Building Number or Name |
    And I assert that I can see any element with the following texts
      | Address For Transaction |
    And I assert that I can see any element with the following texts
      | District |
    And I assert that I can see any element with the following texts
      | County |
    And I assert that I can see any element with the following texts
      | Country |
    And I assert that I can see any element with the following texts
      | Street |
    And I assert that I can see any element with the following texts
      | Town or City |
    And I assert that I can see any element with the following texts
      | Post Code |
    And I assert that I can see any element with the following texts
      | Cancel |
    And I assert that I can see any element with the following texts
      | Delete |
    And I assert that I can see any element with the following texts
      | Validate and Save |
    Then I enter value: "12345678901234567890123456789012345678901234567890" to text field: "BUILDINGNUMBERNAME"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu!" to text field: "DISTRICT"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu!" to text field: "COUNTY"
    And I select a random value from the dropdown with id "DISC_VM_step3_TxnAddressDetails__COUNTRY_CODE"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu!" to text field: "STREET"
    And I enter value: "Stolica Wielkiego Księstwa Poznańskiego to Poznań!" to text field: "TOWNCITY"
    And I enter value: "12345678901234567890" to text field: "POSTCODE"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I can see any element with text "NB_txn_20170306_DET02011 ***VALIDATE***"
    And I click element by id: "EIM_buttonSection_14EIM_Toolbar_Item_1687_button100_spanicon"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4_spanicon"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0_spanicon"
    And I remember value at "//table[@id='DISC_VM_CaseDiscContent_listTable']//tr[1]/td[2]" and store it as "disclosureID"
    Then I click on element with XPath: "//a[normalize-space()='Edit']"
    And I click on element with XPath: "//a[normalize-space()='NB_txn_20170306_DET02011 ***VALIDATE***']"
    And I click element by id: "DISC_VM_step3_TxnAddressDetailstab"
    And I remember value at "//input[@name='BUILDINGNUMBERNAME']" and store it as "buildingNB"
    And I execute SQL with variables and store result in "BUILDINGNUMBERNAME"
      | SELECT BUILDINGNUMBERNAME FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "buildingNB" equals "BUILDINGNUMBERNAME"
    And I remember value at "//input[@name='DISTRICT']" and store it as "districtName"
    And I execute SQL with variables and store result in "DISTRICT"
      | SELECT DISTRICT FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "districtName" equals "DISTRICT"
    And I remember value at "//input[@name='COUNTY']" and store it as "countyName"
    And I execute SQL with variables and store result in "COUNTY"
      | SELECT COUNTY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countyName" equals "COUNTY"
    And I remember value at "//select[@name='COUNTRY_CODE']" and store it as "countryName"
    And I execute SQL with variables and store result in "COUNTRY_CODE"
      | SELECT COUNTRY_CODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countryName" equals "COUNTRY_CODE"
    And I remember value at "//input[@name='STREET']" and store it as "streetName"
    And I execute SQL with variables and store result in "STREET"
      | SELECT STREET FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "streetName" equals "STREET"
    And I remember value at "//input[@name='TOWNCITY']" and store it as "towncityName"
    And I execute SQL with variables and store result in "TOWNCITY"
      | SELECT TOWNCITY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "towncityName" equals "TOWNCITY"
    And I remember value at "//input[@name='POSTCODE']" and store it as "postcodeNB"
    And I execute SQL with variables and store result in "POSTCODE"
      | SELECT POSTCODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "postcodeNB" equals "POSTCODE"
    And I enter value: "01234567890123456789012345678901234567890123456789" to text field: "BUILDINGNUMBERNAME"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu*" to text field: "DISTRICT"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu*" to text field: "COUNTY"
    And I select a random value from the dropdown with id "DISC_VM_step3_TxnAddressDetails__COUNTRY_CODE"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu*" to text field: "STREET"
    And I enter value: "Stolica Wielkiego Księstwa Poznańskiego to Poznań*" to text field: "TOWNCITY"
    And I enter value: "01234567890123456789" to text field: "POSTCODE"
    And I click button with label: "Cancel"
    Then I should not see any error message
    And I execute SQL with variables and store result in "BUILDINGNUMBERNAME"
      | SELECT BUILDINGNUMBERNAME FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "buildingNB" equals "BUILDINGNUMBERNAME"
    And I execute SQL with variables and store result in "DISTRICT"
      | SELECT DISTRICT FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "districtName" equals "DISTRICT"
    And I execute SQL with variables and store result in "COUNTY"
      | SELECT COUNTY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countyName" equals "COUNTY"
    And I execute SQL with variables and store result in "COUNTRY_CODE"
      | SELECT COUNTRY_CODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countryName" equals "COUNTRY_CODE"
    And I execute SQL with variables and store result in "STREET"
      | SELECT STREET FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "streetName" equals "STREET"
    And I execute SQL with variables and store result in "TOWNCITY"
      | SELECT TOWNCITY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "towncityName" equals "TOWNCITY"
    And I execute SQL with variables and store result in "POSTCODE"
      | SELECT POSTCODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "postcodeNB" equals "POSTCODE"
    And I assert that I can see any element with text "NB_txn_20170306_DET02011 ***VALIDATE***"
    Then I click on element with XPath: "//a[normalize-space()='NB_txn_20170306_DET02011 ***VALIDATE***']"
    And I enter value: "12345678901234567890123456789012345678901234567800" to text field: "BUILDINGNUMBERNAME"
    And I enter value: "1Wielkie Księstwo Poznańskie ze stolicą w Poznaniu" to text field: "DISTRICT"
    And I enter value: "1Wielkie Księstwo Poznańskie ze stolicą w Poznaniu" to text field: "COUNTY"
    And I select a random value from the dropdown with id "DISC_VM_step3_TxnAddressDetails__COUNTRY_CODE"
    And I enter value: "1Wielkie Księstwo Poznańskie ze stolicą w Poznaniu" to text field: "STREET"
    And I enter value: "1Stolica Wielkiego Księstwa Poznańskiego to Poznań" to text field: "TOWNCITY"
    And I enter value: "12345678901234567800" to text field: "POSTCODE"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I can see any element with text "NB_txn_20170306_DET02011 ***VALIDATE***"
    And I click on element with XPath: "//a[normalize-space()='NB_txn_20170306_DET02011 ***VALIDATE***']"
    And I click element by id: "DISC_VM_step3_TxnAddressDetailstab"
    And I remember value at "//input[@name='BUILDINGNUMBERNAME']" and store it as "buildingNB"
    And I execute SQL with variables and store result in "BUILDINGNUMBERNAME"
      | SELECT BUILDINGNUMBERNAME FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "buildingNB" equals "BUILDINGNUMBERNAME"
    And I remember value at "//input[@name='DISTRICT']" and store it as "districtName"
    And I execute SQL with variables and store result in "DISTRICT"
      | SELECT DISTRICT FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "districtName" equals "DISTRICT"
    And I remember value at "//input[@name='COUNTY']" and store it as "countyName"
    And I execute SQL with variables and store result in "COUNTY"
      | SELECT COUNTY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countyName" equals "COUNTY"
    And I remember value at "//select[@name='COUNTRY_CODE']" and store it as "countryName"
    And I execute SQL with variables and store result in "COUNTRY_CODE"
      | SELECT COUNTRY_CODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countryName" equals "COUNTRY_CODE"
    And I remember value at "//input[@name='STREET']" and store it as "streetName"
    And I execute SQL with variables and store result in "STREET"
      | SELECT STREET FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "streetName" equals "STREET"
    And I remember value at "//input[@name='TOWNCITY']" and store it as "towncityName"
    And I execute SQL with variables and store result in "TOWNCITY"
      | SELECT TOWNCITY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "towncityName" equals "TOWNCITY"
    And I remember value at "//input[@name='POSTCODE']" and store it as "postcodeNB"
    And I execute SQL with variables and store result in "POSTCODE"
      | SELECT POSTCODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "postcodeNB" equals "POSTCODE"
    And I click element by id: "DISC_VM_step3_TxnAddressDetailsDISC_VM_EditAddDet_Delete3"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I can see any element with text "NB_txn_20170306_DET02011 ***VALIDATE***"
    And I assert that I cannot see any element with the following texts
      | 12345678901234567890123456789012345678901234567890 |
    And I assert that I cannot see any element with the following texts
      | Wielkie Księstwo Poznańskie ze stolicą w Poznaniu! |
    And I assert that I cannot see any element with the following texts
      | Stolica Wielkiego Księstwa Poznańskiego to Poznań! |
    And I assert that I cannot see any element with the following texts
      | 12345678901234567890 |
    And I assert that I can see any element with text "NB_txn_20170306_DET02011 ***VALIDATE***"
    And I click on element with XPath: "//a[normalize-space()='NB_txn_20170306_DET02011 ***VALIDATE***']"
    And I click element by id: "DISC_VM_step3_TxnAddressDetailstab"
    And I execute SQL with variables and store result in "RECORDS"
      | SELECT NULLIF(COUNT(*), 0) AS RECORDS FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that '' equals "RECORDS"
    And I logout

    Examples:
      | user           |
      |test_lpe_inv    |
      |test_lpe_mgr    |
      |test_lpe_risksysmgr    |
      | test_live_supr |
      | test_lpe_snrinv |
