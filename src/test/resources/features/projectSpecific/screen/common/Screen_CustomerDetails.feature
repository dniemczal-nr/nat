@all
@screen
@P2
@CustomerDetailsScreen
Feature: [BASE][P2] Screen Common - Customer Details Screen

  Background:
    Given I open environment
    When I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-2689
    # Requirements changed by DNBPLATMIG-4828
  Scenario Outline: [AC S2][DNBPLATMIG-2689] Changes to default view in screens (Alert details screen, Summary page, CDD risk history screen, Risk Score Analysis view) - Alert validation
    When I click on tab with label: "CDD Alerts"
    And I enter value: "<custName>" to filter field: "Customer Name"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    Then I see value: "System" in field: "cell_CDD_RiskSource" in row: "1" in section name: "CDD Score History"
    And I see value: "200" in field: "cell_DNB_CRR_WeightedScore" in section name: "Score Contributions"
    And I logout from application

    Examples:
      | custName                |
      | Hanna GRONKIEWICZ WALTZ |

  @DNBPLATMIG-3239
  Scenario Outline: [AC S3][DNBPLATMIG-3239] Filtering option “Value (>0)” in Transactions-tab is not working as expected.
    When I go to Customer with id: "<custID>"
    And I click element with label: "Transactions"
    And I click button with label: "Clear"
    And I select transaction current date to
    And I click button with label: "Search"
    Then I see at least: "1" rows in section name: "List View"
    And I see column with name: "Account Balance"
    When I store value in field: "ACCOUNT_BALANCE" in row: "1" in section name: "List View"
    And I click button with label: "Clear"
    And I select transaction current date to
    And I enter value: "[ACCOUNT_BALANCE]" to text field: "AMOUNT_FROM"
    And I enter value: "[ACCOUNT_BALANCE]" to text field: "AMOUNT_TO"
    And I click button with label: "Search"
    Then I see at least: "1" rows in section name: "List View"
    And I logout from application

    Examples:
      | custID      |
      | 26901050000 |


