@all
@screen
@P2
@CustomerDetailsScreen
Feature: [BASE][P2] Screen Common - Customer Details Screen

  Background:
    Given I open environment

  @DNBPLATMIG-3008
  Scenario: [AC S1][DNBPLATMIG-3008] For AML Controller and Investigator users, 'Open WLM Alert' tab is missing in Customers
  Screen in Alerts section (AML)
    When I log into application by login: "aml_dnb" and password: "Password1"
    And I go to Customer with name: "%A%"
    And I click on tab with label: "Alerts"
    And I click element with label: "All Alerts"
    And I click element with label: "Open AML Alerts"
    Then I do not see tab with label: "Open CDD/KYC Alerts"
    And I do not see tab with label: "Open WLM Alerts"
    When I click element with label: "Alerts - All Orgs"
    And I click element with label: "AML - All Orgs"
    And I click element with label: "Open AML Alerts"
    Then I do not see tab with label: "Open CDD/KYC Alerts"
    And I do not see tab with label: "Open WLM Alerts"
    And I logout from application

  @DNBPLATMIG-3008
  Scenario Outline: [AC S1][DNBPLATMIG-3008] For AML Controller and Investigator users, 'Open WLM Alert' tab is missing in Customers Screen in Alerts
  section (CDD and ODD)
    When I log into application by login: "<user>" and password: "<password>"
    And I go to Customer with name: "%A%"
    And I click on tab with label: "Alerts"
    And I click element with label: "All Alerts"
    Then I do not see tab with label: "Open AML Alerts"
    When I click element with label: "Open CDD/KYC Alerts"
    Then I do not see tab with label: "Open WLM Alerts"
    When I click on tab with label: "Alerts - All Orgs"
    Then I do not see tab with label: "Open AML Alerts"
    When I click element with label: "Open CDD/KYC Alerts"
    And I click element with label: "<label>"
    Then I do not see tab with label: "Open WLM Alerts"
    And I logout from application

    Examples:
      | user    | password  | label          |
      | cdd_dnb | Password1 | CDD - All Orgs |
      | odd_dnb | Password1 | ODD - All Orgs |

  @DNBPLATMIG-3008
  Scenario: [AC S1][DNBPLATMIG-3008] For AML Controller and Investigator users, 'Open WLM Alert' tab is missing in Customers
  Screen in Alerts section (WLM Batch)
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I go to Customer with name: "%A%"
    And I click on tab with label: "Alerts"
    And I click element with label: "All Alerts"
    Then I do not see tab with label: "Open AML Alerts"
    And I do not see tab with label: "Open CDD/KYC Alerts"
    When I click element with label: "Open WLM Alerts"
    And I click on tab with label: "Alerts - All Orgs"
    Then I do not see tab with label: "Open AML Alerts"
    And I do not see tab with label: "Open CDD/KYC Alerts"
    When I click element with label: "WLM - All Orgs"
    And I click element with label: "Open WLM Alerts"
    And I logout from application

  @DNBPLATMIG-3008
  Scenario: [AC S1][DNBPLATMIG-3008] For AML Controller and Investigator users, 'Open WLM Alert' tab is missing in Customers Screen in Alerts
  section (Cases)
    When I log into application by login: "testuser_casereadonly" and password: "Password1"
    And I go to Customer with name: "%A%"
    Then I do not see tab with label: "Alerts"
    And I do not see tab with label: "Alerts - All Orgs"
    And I logout from application

  @DNBPLATMIG-2689
    # Requirements changed by DNBPLATMIG-4828
  Scenario Outline: [AC S2][DNBPLATMIG-2689] Changes to default view in screens (Alert details screen, Summary page, CDD risk history screen, Risk Score Analysis view) - Alert validation
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "CDD Alerts"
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
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<custID>"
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


