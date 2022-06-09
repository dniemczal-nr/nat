#mvn clean verify -Dcucumber.filter.tags="@SOG_004_WFClotureeDS" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsWorkflow
@SOG_008_WFOrgUnit
@screenshot

Feature: Sogecap Specific - 008 - Workflow Action Creation Manual Alert Organisation unit field visible

  Background:
    Given I open NetReveal Environment

  Scenario Outline: AML CDD Alert Workflow Search for alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    Then I see value: "VIP" in dropdown field: "ORGUNIT_ID"
    And I see value: "NON VIP" in dropdown field: "ORGUNIT_ID"
    When I fill description: "An alert description" and score: "1"
    Then I see successfully created or assigned Manual Alert with alert ID, status: "Under investigation" and description on Manual Alert Details screen

    Examples:
      | user              |
      | test_analyste_lab |