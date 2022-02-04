#mvn clean verify -Dcucumber.filter.tags="@PRO_001_CddInfoListsCountryRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsWorkflow
@SOG_001_WAReaffecter
@screenshot

Feature: Sogecap Specific - 001 - Workflow Action Alert Statuses - Verify if workflow action Alert Statuses is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Alert Workflow Action Alert Statuses
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alert"
    And I see

    Examples:
      | user              |
      | test_analyste_lab |