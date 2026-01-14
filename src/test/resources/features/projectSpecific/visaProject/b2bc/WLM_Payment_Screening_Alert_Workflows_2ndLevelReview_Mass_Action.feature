#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true
@b2bc @Positive_Scenario @WFA_MASS @WFA_S&P&AM @JIRA-VSAML-39 @JIRA-VSAML-900 @Visa_Regression
Feature: Verify Alert workflow with Mass Actions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Alert workflow mass action from "<From Status>" to "<To Status>"
    Given I log into NetReveal as "<User>"
    When I perform the complete alert creation for "3" alerts using adhoc lookup with the following fields:
      | field            | value                |
      | Processing Group | WLM Processing Group |
      | Data Source      | SWIFT                |
      | 39_text          | Syrien               |
      | organisation     | B2BC                 |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am searching default alerts
    And I navigate and attach document to alerts for mass action if document attach is required "<Is Document Required>"
    And I select multiple Alerts raised by Mass Action on All Alerts
    And I click appropriate Mass Action for "<Organization>" and "<Alert Type>" on All Alerts
    And I enter Mass Action details "<Action>" "<Reason>" and "<Comment>" on All Alerts
    Then I assert that Alert statuses are "<To Status>" on All Alerts Page after Mass Action

    Examples:
      | User                  | From Status      | To Status               | Organization | Alert Type             | Action                  | Reason                   | Comment      | Is Document Required |
      | test_admin_wfa_all_01 | Ready            | 2nd Level Review        | B2BC         | FILTERING TRANSACTIONS | 2nd Level Review        | Potential Match          | Test Comment | false                |
      | test_admin_wfa_all_01 | 2nd Level Review | RFI Raised              | B2BC         | FILTERING TRANSACTIONS | RFI Raised Mass         | Information Required     | Test Comment | false                |
      | test_admin_wfa_all_01 | RFI Raised       | Under Compliance Review | B2BC         | FILTERING TRANSACTIONS | Under Compliance Review | Compliance Review needed | Test Comment | false                |