@all
@common
@P2
@TransactionTypeBAU
Feature: [BAU][P2] Transaction Type

  Background:
    Given I open environment

#  @DNBES-37
#  @DNBES-187
#  Scenario: Transaction Type Screen - AML Migration 7.7 Phase2: Transaction Type value in the drop down is in English language but in the list view Transaction type in the column is in Norwegian.
#    Then I am on login page
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Back Office->Transactions" to call screen
#    And I click button with label: "Clear"
#    And I enter value: "* " to text field: "SOURCE_TXN_NUM"
#    And I open section with text: "OTHER TRANSACTION ATTRIBUTES" if it is not opened
#    And I enter value: "BRANCH 0005" to text field: "ORIGINATING_BANK"
#    And I click button with label: "Search"
#    And I store value in field: "C_CUSTOMER_SOURCE_REF_ID" in row: "1" in section name: "List View"
#    And I go to Customer with id: "[C_CUSTOMER_SOURCE_REF_ID]"
#    And I click element with label: "Transactions"
#    And I click button with label: "Clear"
#    And I click icon button with hint: "Transaction Date Between To Calendar Control"
#    And I click button with label: "Today"
#    And I select value: "SAMPLE_TYPE" from tokenized list with name: "DNB_EIM_CustTransSearch_txType"
#    And I click button with label: "Search"
##    And I see value: "SAMPLE_TYPE" in field: " TXN_TYPE_NAME" in row: "1" in section name: "List View"
#    And I logout from application

  @DNBES-187
  Scenario: Transaction Type Screen - not filtering
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Back Office->Transactions" to call screen
    And I click button with label: "Clear"
    And I enter value: "* " to text field: "SOURCE_TXN_NUM"
    And I open section with text: "OTHER TRANSACTION ATTRIBUTES" if it is not opened
    And I enter value: "BRANCH 0012" to text field: "BENEFICIARY_BANK"
    And I enter value: "BANCO DE PONCE" to text field: "ORIGINATING_BANK"
    And I click button with label: "Search"
    And I see value: "CREDIT TRANSFER" in field: " TXN_TYPE_NAME" in row: "1" in section name: "List View"
    And I select menu option: "Back Office->Accounts" to call screen
    And I enter value: "* " to text field: "ACCOUNT_NAME"
    And I enter value: "YE KYAW SWAR SWE" to text field: "CUSTOMER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ACCOUNT_SOURCE_REF_ID" in section name: "Matching Accounts"
    And I click element with label: "Transactions"
    And I click button with label: "Clear"
    And I click icon button with hint: "Transaction Date Between To Calendar Control"
    And I click button with label: "Today"
    And I select value: "SAMPLE_TYPE" from tokenized list with name: "DNB_EIM_CustTransSearch_txType"
    And I click button with label: "Search"
#    And I see value: "SAMPLE_TYPE" in field: "TXN_TYPE_NAME" in row: "1" in section name: "List View - Export"
    And I logout from application

  @DNBES-192
  Scenario: Customer Screen - Failure in Customers Interface of Tab Transactions
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
#    And I select value: "CUSTOMER_ID" from "SELECT_FIRST_CUSTOMER_ID_WITH_TRA" having "COUNT(TXN_ID) > 1"
    And I go to Customer with id: "12401050000"
    And I click element with label: "Transactions"
    And I click button with label: "Clear"
    And I click icon button with hint: "Transaction Date Between To Calendar Control"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I store value in field: "SOURCE_TXN_NUM" in row: "1" in section name: "List View"
    And I enter value: "[SOURCE_TXN_NUM]" to text field: "SOURCE_TXN_NUM"
    And I click button with label: "Search"
    And I see part of value: "[SOURCE_TXN_NUM]" in field: "SOURCE_TXN_NUM" in row: "1" in section: "List View"
    And I see value: "Showing 1 to 1 records" in field: "dataTables_info"
    And I logout from application

  @DNBPLATMIG-2942
  Scenario: [AC S1] Check Filtering for 'Instrument' field in the Transaction tab in Customer Screen
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
#    And I select value: "CUSTOMER_ID" from "SELECT_FIRST_CUSTOMER_ID_WITH_TRA" having "COUNT(TXN_ID) > 3"
    And I go to Customer with id: "20601050000"
    And I click element with label: "Transactions"
    And I click button with label: "Clear"
    When I select value: "CASH" from tokenized list with name: "EIM_TxnSearchInstrument_tokenised_dropdown_EIM_CustTransSearchPersonal"
    And I click button with label: "Search"
    And I enter value: "CASH" to filter field: "Instrument"
    Then I see at least: "1" rows in section name: "List View"
    And I clear filters on interactive section
    And I enter value: "OTHER" to filter field: "Instrument"
    Then I see no rows in section name: "List View"
    And I clear filters on interactive section
    And I enter value: "CASH" to filter field: "Instrument"
    Then I see at least: "1" rows in section name: "List View"
    And I click button with label: "Clear"
    And I select value: "OTHER" from tokenized list with name: "EIM_TxnSearchInstrument_tokenised_dropdown_EIM_CustTransSearchPersonal"
    And I click button with label: "Search"
    And I enter value: "OTHER" to filter field: "Instrument"
    And I see at least: "1" rows in section name: "List View"
    And I clear filters on interactive section
    And I enter value: "CASH" to filter field: "Instrument"
    And I see no rows in section name: "List View"
    And I logout from application

  @DNBES-274
  Scenario: Customer Screen - Show account list before account summary on the customer details page
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
#    And I select value: "CUSTOMER_ID" from "SELECT_FIRST_CUSTOMER_ID_WITH_ACCOUNTS" having "COUNT(account_id) > 1"
    And I go to Customer with id: "10801050000"
    And I click element with label: "Accounts List"
    And I click element with label: "Accounts Summary"
    And I logout from application

