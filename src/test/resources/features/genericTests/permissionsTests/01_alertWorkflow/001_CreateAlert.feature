#mvn clean verify -Dcucumber.filter.tags="@GEN_001_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@GEN_001_CreateAlert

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
      | user                       | status    |
      | admin                      | Confirmed |
      | test_analyste_lab          | Confirmed |
      | test_auditeur              | Confirmed |
      | test_administrateur_metier | Confirmed |
      | test_administrateur_it     | Confirmed |