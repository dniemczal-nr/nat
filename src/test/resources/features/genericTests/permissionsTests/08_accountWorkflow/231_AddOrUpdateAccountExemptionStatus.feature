#mvn clean verify -Dcucumber.filter.tags="@GEN_231_AddOrUpdateAccountExemptionStatus" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAccount
@GEN_231_AddOrUpdateAccountExemptionStatus

Feature: Permissions - 231 - Account - Add or Update Account Exemption Status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Add or Update Account Exemption Status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    And I search all account on Accounts Page
    And I select the first available account on Accounts Page
    And I navigate to "Exemptions" tab on Account Details Page
    And I overwrite the exemptions data
    Then I assert that Exemptions tab is updated with correct data

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |