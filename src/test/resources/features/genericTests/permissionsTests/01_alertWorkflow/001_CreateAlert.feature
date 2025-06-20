#mvn clean verify -Dcucumber.filter.tags="@GEN_001_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsAlert
@All
@Smoke
@Smoke_Tests
@GEN_001_CreateAlert
@NetRevealOOTB

Feature: Permissions - 001 - Alert - Create Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Create an Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I fill description: "An alert description" and score: "1"
    Then I see successfully created or assigned Manual Alert with alert ID, status: "<status>" and description on Manual Alert Details screen
    Examples:
      | user                 | status              |
      | admin                | Confirmed           |
      | test-cddinvestigator | Under Investigation |
      | test-cddsupervisor   | Under Investigation |