@all
@screen
@P2
@TransactionScreen
Feature: [BAU][P2][DNBPLATMIG-1078] Screen Common - Transaction

  Background:
    Given I open environment

  @DNBPLATMIG-1078
  Scenario: [AC S3] Need to have the default view of Transactions setup on the rows and columns in 7.7 same as 6.5
    When I log into application by login: "admin" and password: "password"
#  Back Office -> Transactions
    And I select menu option: "Back Office->Transactions" to call screen
    And I click button with label: "Clear"
    And I enter value: "* " to text field: "SOURCE_TXN_NUM"
    And I click button with label: "Search"
#    And I reset to default view on interactive section
#    And I click button with label: "Load View"
#    And I click button with label: "Reset to Default View" in popup section
    Then I see following columns in section
      | COLUMN NAME            | SECTION NAME |
      | Transaction ID         | List View    |
      | Origination Date       | List View    |
      | Posting Date           | List View    |
      | Account ID             | List View    |
      | Customer Id            | List View    |
      | Base Currency          | List View    |
      | Base Amount            | List View    |
      | Transaction Type       | List View    |
      | Other Party Account No | List View    |
      | Counterparty Name      | List View    |
      | Description            | List View    |
      | Account Balance        | List View    |
#  Account Details -> Transactions -> List View - Export
    When I select menu option: "Back Office->Accounts" to call screen
    And I click button with label: "Clear"
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I click button with label: "Search"
    And I click on first link in field "ACCOUNT_SOURCE_REF_ID" in section name: "Matching Accounts"
    And I click element with label: "Transactions"
    And I enter value: "* " to text field: "SOURCE_TXN_NUM"
    And I maximise section: "Search for Transactions"
    And I click button with label: "Search"
    Then I see following columns in section
      | COLUMN NAME            | SECTION NAME       |
      | Transaction ID         | List View - Export |
      | Origination Date       | List View - Export |
      | Posting Date           | List View - Export |
      | Account Ref ID         | List View - Export |
      | Customer Id            | List View - Export |
      | Currency               | List View - Export |
      | Base Amount            | List View - Export |
      | Transaction Type       | List View - Export |
      | Other Party Account No | List View - Export |
      | Counterparty Country   | List View - Export |
      | Description            | List View - Export |
      | Account Balance        | List View - Export |
#  Account Details -> Transactions -> List View
#    And I click element with label: "List View"
#    Then I see following columns in section
#      | COLUMN NAME            | SECTION NAME |
#      | Transaction ID         | List View    |
#      | Origination Date       | List View    |
#      | Posting Date           | List View    |
#      | Account Ref ID         | List View    |
#      | Customer Id            | List View    |
#      | Currency               | List View    |
#      | Base Amount            | List View    |
#      | Transaction Type       | List View    |
#      | Other Party Account No | List View    |
#      | Counterparty Country   | List View    |
#      | Description            | List View    |
#      | Account Balance        | List View    |
#  Customer Details -> Transactions -> List View
#    And I select value: "CUSTOMER_ID" from "SELECT_FIRST_CUSTOMER_ID_WITH_TRA" where "1=1"
    When I go to Customer with id: "* "
    And I click element with label: "Transactions"
    Then I see following columns in section
      | COLUMN NAME            | SECTION NAME |
      | Transaction ID         | List View    |
      | Origination Date       | List View    |
      | Posting Date           | List View    |
      | Account ID             | List View    |
      | Customer Id            | List View    |
      | Base Currency          | List View    |
      | Base Amount            | List View    |
      | Transaction Type       | List View    |
      | Other Party Account No | List View    |
      | Counterparty Name      | List View    |
      | Description            | List View    |
      | Account Balance        | List View    |
    And I logout from application