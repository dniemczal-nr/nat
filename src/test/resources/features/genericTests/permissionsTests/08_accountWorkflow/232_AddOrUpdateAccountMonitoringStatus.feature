#mvn clean verify -Dcucumber.filter.tags="@GEN_232_AddOrUpdateAccountMonitoringStatus" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAccount
@GEN_232_AddOrUpdateAccountMonitoringStatus

Feature: Permissions - 232 - Account - Add or Update Account Monitoring Status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Add or Update Account Monitoring Status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    And I search all account on Accounts Page
    And I select the first available account on Accounts Page
    And I navigate to "Monitors" tab on Account Details Page
    And I overwrite the monitors data
    Then I assert that Monitors tab is updated with correct data

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |