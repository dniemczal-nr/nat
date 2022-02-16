#mvn clean verify -Dcucumber.filter.tags="@SOG_001_WFReaffecter" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsWorkflow
@SOG_001_WFReaffecter
@screenshot

Feature: Sogecap Specific - 001 - Workflow Action Reaffecter - Verify if workflow action Reaffecter is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Alert Workflow Action Reaffecter
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alert"
    And I am searching for all alerts in status "Under Investigation" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Réaffecter"
    Then I assert that Alert status is "Réaffecter"

    Examples:
      | user              |
      | admin             |
      | test_analyste_lab |