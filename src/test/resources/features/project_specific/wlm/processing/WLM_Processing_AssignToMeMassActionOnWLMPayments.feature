@all
@common
@P2
@WLM_AssignToMeMassActionOnWLMPayments
Feature: [WLM][P2] Processing - Assign To Me mass action on WLM payments (HomePage) doesn't assign Alerts to any User.

  Background:
    Given I open environment

  @DNBPLATMIG-4448
  Scenario Outline: [AC S12] Assign To Me mass action on WLM payments (HomePage) doesn't assign Alerts to any User - Assigning from WLM Payments
    When I log into application by login: "<user>" and password: "<password>"
    Then I see page with title: "Home Page"
    When I click on tab with label: "WLM Payments"
    And I select "<numberOfCheckboxes>" checkboxes not for assigned user "<username>" from section with name "WLM Payments"
    And I remember data from "<numberOfCheckboxes>" rows for section "WLM Payments"
    And I click button with label: "Assign To Me"
    And I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I enter today's date into the field with name "Last Updated Between From" from section with name "Search My Alerts"
    And I click button with label: "Search"
    Then I assert that number of rows is: "<numberOfCheckboxes>" for username "<username>" in section with name: "My Alerts"
    And I assert that "<numberOfCheckboxes>" alerts were assigned successfully in section "My Alerts" and Audit Log
    And I logout from application

    Examples:
      | user  | password | username       | numberOfCheckboxes |
      | admin | password | admin lastname | 2                  |

  Scenario Outline: [AC S12] Assign To Me mass action on WLM payments (HomePage) doesn't assign Alerts to any User - Assigning from All Alerts
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I enter value: "WDR%" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I select "<numberOfCheckboxes>" checkboxes not for assigned user "<username>" from section with name "Matching Alerts"
    And I remember data from "<numberOfCheckboxes>" rows for section "Matching Alerts"
    And I click button with label: "Assign To Me"
    And I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I enter today's date into the field with name "Last Updated Between From" from section with name "Search My Alerts"
    And I click button with label: "Search"
    Then I assert that number of rows is: "<numberOfCheckboxes>" for username "<username>" in section with name: "My Alerts"
    And I assert that "<numberOfCheckboxes>" alerts were assigned successfully in section "My Alerts" and Audit Log
    And I logout from application

    Examples:
      | user            | password  | username    | numberOfCheckboxes |
      | dnb_aml_analyst | Password1 | aml analyst | 2                  |
