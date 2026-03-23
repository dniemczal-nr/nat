#mvn clean verify -Dcucumber.filter.tags="@PRO_263_Refund_Charge_Present_In_Transaction_Type_Field" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_263_Refund_Charge_Present_In_Transaction_Type_Field
@BHFSGEP-6774
@screenshot

Feature: Project Specific - 263 - Refund/Charge present in the transaction type field

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Refund/Charge present in the transaction type field
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I enter value: "1000" to text field with ValueName: "AMOUNT_FROM"
    And I enter value: "<id>" to text field with ValueName: "SOURCE_TXN_NUM"
    And I click element by id: "EIMBHFS_SearchTxnAttributesPartition"
    And I select value: "Charge" from dropdown list with name: "TXN_TYPE"
    And I click element by id: "Search"
    Then I see value: "Transaction Type" in field: "DataTables_sort_wrapper"
    And I see value: "Charge" in cell: "9" in row: "1" in section id: "EIMBHFS_TransactionsSearchResult_interactiveListTable_wrapper"
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "BAE_CUST_3736_QA_005" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I click on link with text: "Transaction"
    And I enter value: "" to text field with ValueName: "SOURCE_TXN_NUM"
    And I click element by id: "EIMBHFS_CustTransSearch_txType_tokenised_dropdown_EIMBHFS_CustTransSearchPersonal_select_tokenised_chosen"
    And I enter value: "Charge" to transaction type: "EIMBHFS_CustTransSearch_txType_tokenised_dropdown_EIMBHFS_CustTransSearchPersonal_select_tokenised_chosen"
    And I press ENTER in field: "TXN_TYPE"
    And I enter value: "01/09/2012" to text field with ValueName: "TRANSACTION_DATE_FROM"
    And I click element by id: "Search"
    And I click on link with text: "List View"
    Then I see value: "Transaction Type" in field: "DataTables_sort_wrapper"
    When I click on link with text: "Txn Type Summary"
    Then I see link with text: "Transaction Type"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "A20230112496292" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I clear field with title: "Scenario Name"
    And I click on link with text: "Contributing Transactions"
    And I see header with name: "Transaction Type" in field: "TXN_TYPE_DESC ui-state-default sorting_disabled"
    And I click on link with text: "Trx4 of BAE_CUST_6557_QA_010"
    Then I see text: "Transaction Type" in: "pairLeft captionspan_EIMBHFS_TransactionType"

    Examples:
      | user                 | id |
      | test-amlinvestigator | T% |