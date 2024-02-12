#mvn clean verify -Dcucumber.filter.tags="@PRO_180_AddPropertyID_RemoveAccountID_AMLAlertDetailsscreen"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@Smoke
@NetRevealGenericPermissionsCdd
@PRO_180_AddPropertyID_RemoveAccountID_AMLAlertDetailsscreen
@BHFSGEP-5642
@screenshot

Feature: Project Specific - 180 - Add Property ID, remove Account ID in AML Alert Details screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Add Property ID, remove Account ID in AML Alert Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I am searching for all alerts on All Alerts Page
    Then I see values: "<type>" in field: " DOMAIN_CODE"
    When I select the first not locked alert on All Alerts Page
    Then I see link with text: "Detections"
    And I see value: "Property ID" in field: "DataTables_sort_wrapper"

    Examples:
      | user  | type                      |
      | admin | AML - Suspicious Activity |