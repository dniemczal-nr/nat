#mvn clean verify -Dcucumber.filter.tags="@SNBV8-2176_SNB_V8_RelevantUserGroupDisplayedWhilePerformAssignAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBv8_1607_AdditionalDeliverables
@SNBV8-2176_SNB_V8_RelevantUserGroupDisplayedWhilePerformAssignAction

Feature: SNBV8-2172 - During manual assignment, only relevant group should be displayed from the dropdown

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Assign action group dropdown list display- check on Sanction Investigator user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2025 |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "Sanctions WLM" value
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Assign"
    And I see value: "Sanctions Investigation Group" in dropdown field: "GROUP_ID"
    And I do not see value: "Sanctions Supervisory Group" in dropdown field: "GROUP_ID"

    Examples:
      | user              |
      | sanctinvestigator |

  Scenario Outline: Assign action group dropdown list display - check on Sanction Supervisor user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2025 |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "Sanctions WLM" value
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Assign"
    And I see value: "Sanctions Investigation Group" in dropdown field: "GROUP_ID"
    And I see value: "Sanctions Supervisory Group" in dropdown field: "GROUP_ID"

    Examples:
      | user            |
      | sanctsupervisor |