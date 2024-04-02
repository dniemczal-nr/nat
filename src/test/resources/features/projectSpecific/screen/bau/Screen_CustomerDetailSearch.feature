@all
@screen
@P2
@Screen_CounterpartyBankCountryVisibleInContributingTransactions

Feature: [BAU][P2][DNBES-43] Counterparty bank country visible in Contributing Transactions overview «+/- Columns» and in the
  «Transactions» tab in Subject view

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

    # DNBES-204 Linking Alert/Case to Customer already validated in different scenarios

  @DNBES-43
  Scenario: Validation of Accounts Page
    When I select menu option: "Back Office->Accounts" to call screen
    And I enter value: "REFACCTEST32120090105" to text field: "ACCOUNT_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "Matching Accounts"
    And I click element with label: "Transactions"
    And I click button with label: "Clear"
    And I enter value: "* " to text field: "SOURCE_TXN_NUM"
    And I click button with label: "Search"
    Then I see following columns in section
      | COLUMN NAME               | SECTION NAME |
      | Counterparty Country      | List View    |
      | Counterparty Bank Country | List View    |
    And I logout from application
