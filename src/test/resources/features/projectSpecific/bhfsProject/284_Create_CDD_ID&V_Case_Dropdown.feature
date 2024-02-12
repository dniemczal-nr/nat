#mvn clean verify -Dcucumber.filter.tags="@PRO_284_Create_CDD_ID&V_Case_Dropdown"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@Smoke_Tests
@PRO_284_Create_CDD_ID&V_Case_Dropdown
@BHFSGEP-7352
@screenshot

Feature: Project Specific - 284 - Create CDD - ID&V Case dropdown (on All/My Alerts and All/My Case screen)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create CDD - ID&V Case dropdown (on All/My Alerts and All/My Case screen)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "<menu item>"
    And I hove over element with title: "Create New Case"
    And I click element with label: "CDD - IDV"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"

    Examples:
      | user  | menu item                                 |
      | admin | Group Work->All Alerts                    |
      | admin | My Work->My Alerts->My Active Alerts      |
      | admin | Group Work->All Cases                     |
      | admin | My Work->My Cases->My Active Cases        |
      | admin | My Work->My Minor Groups->My Minor Groups |
      | admin | Group Work->All Minor Groups              |