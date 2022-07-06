#mvn clean verify -Dcucumber.filter.tags="@SOG_004_WFClotureeDS" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsWorkflow
@SOG_007_WFAmlCddClosingAlert
@screenshot

Feature: Sogecap Specific - 007 - Workflow Action Aml closing an alert - following the closure of an alert, no date of closure of the alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: AML CDD Alert Workflow Search for alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I fill description: "An alert description" and score: "1"
    Then I see successfully created or assigned Manual Alert with alert ID, status: "Under investigation" and description on Manual Alert Details screen
    When I click element by id: "AML__PeopleAndDates_RO_v32"
    And I do not see any value in element: "Closed On" in section name: "Manual Alert Details"
    When I run action: "Close declared" with reason: "Enhanced due dilligence"
    Then I see current date value in field: "Closed On"


    Examples:
      | user              |
      | test_analyste_lab |