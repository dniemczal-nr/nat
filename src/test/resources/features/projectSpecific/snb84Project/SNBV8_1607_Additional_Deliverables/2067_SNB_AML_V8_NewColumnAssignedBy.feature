#mvn clean verify -Dcucumber.filter.tags="@SNBv8_AddAssignedByColumn" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBv8_AddAssignedByColumn

Feature: SNBV8-2067 - Add Assigned By to Matching Alert results screen for all business users

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Column Assigned By visibility verification on All Alerts screen for user "<user>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field       | value       |
      | Assigned By | System User |
    And I add the "Assigned By" column to the result section on all alerts if not visible
    Then I see column: "Assigned By" in section: "Matching Alerts"

    Examples:
      | user              |
      | admin             |
      | opsinvestigator   |
      | opssupervisor     |
      | ssuinvestigator   |
      | ssusupervisor     |
      | samainvestigator  |
      | samasupervisor    |
      | sanctinvestigator |
      | sanctsupervisor   |

  Scenario Outline: Column Assigned By visibility verification on My Alerts screen for user "<user>
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I enter value: "System User" to text field: "ASSIGNED_BY"
    And I click button with label: "Search"
    And I add the "Assigned By" column to the result section on My Alerts if not visible
    Then I see column: "Assigned By" in section: "My Alerts"

    Examples:
      | user              |
      | admin             |
      | opsinvestigator   |
      | opssupervisor     |
      | ssuinvestigator   |
      | ssusupervisor     |
      | samainvestigator  |
      | samasupervisor    |
      | sanctinvestigator |
      | sanctsupervisor   |
