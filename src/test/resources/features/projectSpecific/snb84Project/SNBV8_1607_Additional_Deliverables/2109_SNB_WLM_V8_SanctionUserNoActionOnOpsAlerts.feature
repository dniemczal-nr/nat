#mvn clean verify -Dcucumber.filter.tags=@SNBv8_2109_SanctionUserNoActionOnOpsAlerts -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=

@SNBv8_1607_AdditionalDeliverables
@SNBv8_2109_SanctionUserNoActionOnOpsAlerts

Feature: SNBV8-2018 - Sanction users should not perform any action on Ops WLM alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: GUI verification of permission to Operation WLM Alerts for Sanction Investigator
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value          |
      | Date From       | 01/01/2000     |
      | Alert Source    | Single Lookup  |
      | Alert Source    | <alert_source> |
      | Active/Inactive | Active         |
      | Status          | New            |
    And I click radio button with label: "Unassigned"
    And I click button with label: "Search"
    And I click on Assign To Me link on the All Alerts Page
    Then I see warning containing message: "SNBMSG004 - Sanctions users are not able to Assign Operations Alerts"
    When I wait here for: "2" seconds
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I select key action type: "Assign"
    Then I see warning containing message: "SNBMSG004 - Sanctions users are not able to Assign Operations Alerts"
    When I select key action type: "Request to Match"
    Then I see warning containing message: "SNBMSG001 - Only current assignee can perform this action."
    When I select key action type: "Request to Close"
    Then I see warning containing message: "SNBMSG001 - Only current assignee can perform this action."
    When I select key action type: "Request Info"
    Then I see warning containing message: "SNBMSG001 - Only current assignee can perform this action."

    Examples:
      | user              | alert_source  |
      | sanctinvestigator | Real Time     |
      | sanctinvestigator | Single Lookup |

  Scenario Outline: GUI verification of permission to Operation WLM Alerts for Sanction Supervisor
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value          |
      | Date From       | 01/01/2000     |
      | Alert Source    | Single Lookup  |
      | Alert Source    | <alert_source> |
      | Active/Inactive | Active         |
      | Status          | New            |
    And I click radio button with label: "Unassigned"
    And I click button with label: "Search"
    And I click on Assign To Me link on the All Alerts Page
    Then I see warning containing message: "SNBMSG004 - Sanctions users are not able to Assign Operations Alerts"
    When I wait here for: "2" seconds
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I select key action type: "Assign"
    Then I see warning containing message: "SNBMSG004 - Sanctions users are not able to Assign Operations Alerts"

    Examples:
      | user            | alert_source  |
      | sanctsupervisor | Real Time     |
      | sanctsupervisor | Single Lookup |