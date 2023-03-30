@all
@common
@P2
@CustomerDetailSearchScreenScreenBAU
Feature: [BAU][P2] Customer Detail Search Screen

  Background:
    Given I open environment

  @DNBES-204
  Scenario: Customer Detail Search Screen - Add Org.Unit in the Subject section (Link Case to Customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I click icon button with hint: "Link Customer To Case"
    And I enter value: "* " to text field: "csr.CUSTOMER_NAME"
    And I select value: "Norway PB" from dropdown list with name: "csr.ORGUNIT_ID"
    And I click button with label: "Search"
    And I see value: "Norway PB" in field: " ORG_UNIT" in row: "1" in section name: "Matching Customers"
    And I click on link in row: "1" in field "SELECT_CUSTOMER" in section name: "Matching Customers"
    And I logout from application

  @DNBES-204
  Scenario: Customer Detail Search Screen - Add Org.Unit in the Subject section (Link Alert to Customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom", score: "99"
    And I select Subjects tab in Assemble and View Alert Information menu and go to: "Customers"
    And I click icon button with hint: "Link Customer To Alert"
    And I enter value: "* " to text field: "csr.CUSTOMER_NAME"
    And I select value: "Norway PB" from dropdown list with name: "csr.ORGUNIT_ID"
    And I click button with label: "Search"
    And I see value: "Norway PB" in field: " ORG_UNIT" in row: "1" in section name: "Matching Customers"
    And I click on link in row: "1" in field "SELECT_CUSTOMER" in section name: "Matching Customers"
    And I logout from application

  @DNBES-204
  Scenario: Customer Detail Search Screen - Add Org.Unit in the Correspondence section (Link Alert to Customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "ABDERRAHMANE JABALI"
    And I select Content tab in Assemble and View Case Information menu and go to: "Correspondence"
    And I click on link with text: "Send to Customer"
    And I enter value: "* " to text field: "csr.CUSTOMER_NAME"
    And I select value: "Norway PB" from dropdown list with name: "csr.ORGUNIT_ID"
    And I click button with label: "Search"
    And I see value: "Norway PB" in field: "ORG_UNIT" in row: "1" in section name: "Matching Customers"
    And I click on link in row: "1" in field "SELECT_CUSTOMER" in section name: "Matching Customers"
    And I logout from application

  @DNBES-43
  Scenario: Accounts - Counterparty bank country visible in Contributing Transactions overview «+/- Columns» and in the
  «Transactions» tab in Subject view
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Back Office->Accounts" to call screen
    And I enter value: "REFACCTEST32120090105" to text field: "ACCOUNT_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "Matching Accounts"
    And I click element with label: "Transactions"
    And I click button with label: "Clear"
    And I enter value: "* " to text field: "SOURCE_TXN_NUM"
    And I click button with label: "Search"
    And I see following columns in section
      | COLUMN NAME               | SECTION NAME |
      | Counterparty Country      | List View    |
      | Counterparty Bank Country | List View    |
#    And I see following values in table in section with following name
#      | VALUE  | FIELD NAME                    | ROW NUMBER | SECTION NAME |
#      | India  | COUNTER_PARTY_COUNTRY_CODE    | 1          | List View    |
#      | Jordan | SECOND_PARTY_BANK_COUNTRYCODE | 1          | List View    |
    And I logout from application

#  @DNBES-43
#  Scenario: Transactions - Counterparty bank country visible in Contributing Transactions overview «+/- Columns» and in
#  the «Transactions» tab in Subject view
#    Then I am on login page
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Back Office->Transactions" to call screen
#    And I enter value: "* " to text field: "SOURCE_TXN_NUM"
#    And I open section with text: "OTHER TRANSACTION ATTRIBUTES" if it is not opened
#    And I enter value: "BRANCH 0005" to text field: "ORIGINATING_BANK"
#    And I click button with label: "Search"
#    And I store value in field: "C_CUSTOMER_SOURCE_REF_ID" in row: "1" in section name: "List View"
#    And I go to Customer with id: "[C_CUSTOMER_SOURCE_REF_ID]"
#    And I click element with label: "Transactions"
#    And I click button with label: "Clear"
#    And I enter value: "* " to text field: "SOURCE_TXN_NUM"
#    And I click button with label: "Search"
#    And I see following columns in section
#      | COLUMN NAME               | SECTION NAME |
#      | Counterparty Country      | List View    |
#      | Counterparty Bank Country | List View    |
#    And I see following values in table in section with following name
#      | VALUE  | FIELD NAME                    | ROW NUMBER | SECTION NAME |
#      | France | COUNTER_PARTY_COUNTRY_CODE    | 1          | List View    |
#      | Cuba   | SECOND_PARTY_BANK_COUNTRYCODE | 1          | List View    |
#    And I see icon button with hint: "Export to CSV"
#    And I logout from application
