#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_WFA_MASS @Visa_WFA_TF @Visa_Regression @Visa_B2BC @Visa_WLM_PS_Alert_MassAction @Visa_Regression_Small
Feature: Verify WLM Payment Screening Alert workflow with Mass Actions

  Background:
    Given I open NetReveal Environment

  @Outline_WlmPsMass1
  Scenario Outline: <Jira Id> Verify Alert workflow mass action from "<From Status>" to "<To Status>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    When I perform the complete alert creation for "2" alerts using adhoc lookup with the following fields:
      | field                 | value                |
      | Processing Group      | WLM Processing Group |
      | Data Source           | PaymentB2BC          |
      | sanctionscheckenabled | Y                    |
      | screeningchannel      | RT                   |
      | messageinstructions   | Anthony George CENCI |
    And I am logging out
    And I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Organization Unit | <Organization>        |
    And I am searching for all alerts created today
    And I navigate and attach document to alerts for mass action on WLM Payment Screening if document attach is required "<Is Document Required>"
    And I select multiple Alerts raised by Mass Action on All Alerts
    And I click appropriate Mass Action for "<Organization>" and "<Alert Type>" on All Alerts
    And I enter Mass Action details "<Action>" "<Reason>" and "<Comment>" on All Alerts
    Then I assert that Alert statuses are "<To Status>" on All Alerts Page after Mass Action

    Examples:
      | Jira Id    | User            | From Status      | To Status               | Organization | Alert Type             | Action                       | Reason                   | Comment      | Is Document Required |
      | VSAML-1663 | test_b2bc_sm_01 | Ready            | 2nd Level Review        | B2BC         | FILTERING TRANSACTIONS | 2nd Level Review Mass        | Potential Match          | Test Comment | false                |
      | VSAML-1668 | test_b2bc_sm_01 | 2nd Level Review | RFI Raised              | B2BC         | FILTERING TRANSACTIONS | RFI Raised Mass              | Information Required     | Test Comment | false                |
      | VSAML-1666 | test_b2bc_sm_01 | RFI Raised       | Under Compliance Review | B2BC         | FILTERING TRANSACTIONS | Under Compliance Review Mass | Compliance Review needed | Test Comment | true                 |


  @Outline_WlmPsMass2
  Scenario Outline: <Jira Id> Verify Alert workflow mass action from "<From Status>" to "<To Status>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    When I perform the complete alert creation for "2" alerts using adhoc lookup with the following fields:
      | field                 | value                |
      | Processing Group      | WLM Processing Group |
      | Data Source           | PaymentB2BC          |
      | sanctionscheckenabled | Y                    |
      | screeningchannel      | RT                   |
      | messageinstructions   | Anthony George CENCI |
    And I am logging out
    And I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Organization Unit | <Organization>        |
    And I am searching for all alerts created today
    And I navigate and attach document to alerts for mass action on WLM Payment Screening if document attach is required "<Is Document Required>"
    And I select multiple Alerts raised by Mass Action on All Alerts
    And I click appropriate Mass Action for "<Organization>" and "<Alert Type>" on All Alerts
    And I enter Mass Action details "<Action>" "<Reason>" and "<Comment>" on All Alerts
    Then I assert that Alert statuses are "<To Status>" on All Alerts Page after Mass Action

    Examples:
      | Jira Id    | User            | From Status      | To Status               | Organization | Alert Type             | Action                       | Reason                   | Comment      | Is Document Required |
      | VSAML-1662 | test_b2bc_sm_01 | Ready            | RFI Raised              | B2BC         | FILTERING TRANSACTIONS | RFI Raised Mass              | Information Required     | Test Comment | false                |
      | VSAML-1665 | test_b2bc_sm_01 | RFI Raised       | 2nd Level Review        | B2BC         | FILTERING TRANSACTIONS | 2nd Level Review Mass        | Potential Match          | Test Comment | true                 |
      | VSAML-1669 | test_b2bc_sm_01 | 2nd Level Review | Under Compliance Review | B2BC         | FILTERING TRANSACTIONS | Under Compliance Review Mass | Compliance Review needed | Test Comment | false                |
