#mvn clean verify -Dcucumber.filter.tags="@SOG_004_WFClotureeDS" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsWorkflow
@SOG_015_WFAlertDashboardSearch
@screenshot

Feature: Sogecap Specific - 015 - Workflow Alert Dashboard Search for alerts - Search criteria are not compliant

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Alert Dashboard Search for alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->All Alerts Dashboard"
    When I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I click element by id: "Search"
    When I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    And I click element by id: "Search"

    Examples:
      | user              |
      | test_analyste_lab |