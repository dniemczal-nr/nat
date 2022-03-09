#mvn clean verify -Dcucumber.filter.tags="@SOG_002_WAAlertStatuses" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsWorkflow
@SOG_002_WFAlertStatuses
@screenshot

Feature: Sogecap Specific - 002 - Workflow Action Alert Statuses - Verify if workflow action Alert Statuses is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Alert Workflow Action Alert Statuses
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alert"
    Then I assert that status selection contain status "New" on All Alerts Page
    And I assert that status selection contain status "Under Investigation" on All Alerts Page
    And I assert that status selection contain status "Closed - Accepted" on All Alerts Page
    And I assert that status selection contain status "Closed - Rejected" on All Alerts Page
    And I assert that status selection contain status "Closed Non Suspicious" on All Alerts Page
    And I assert that status selection contain status "Closed Suspicious" on All Alerts Page
    And I assert that status selection contain status "Closed" on All Alerts Page


    Examples:
      | user              |
      | test_analyste_lab |