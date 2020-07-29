#mvn clean verify -Dtags="@GEN_001_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@GEN_001_CreateAlert
@ignore

Feature: Permissions - 001 - Alert - Create Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Create an Alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I choose group: "admin", fill description: "An alert description" and score: "1"
    Then I see successfully created or assigned Manual Alert with alert ID, status: "Assigned" and description on Manual Alert Details screen

    Examples:
      | user  |
      | admin |