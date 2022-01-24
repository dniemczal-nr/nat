#mvn clean verify -Dcucumber.filter.tags="@GEN_069_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@GEN_069_Assign

Feature:  Permissions - 069 - Case - Assign (Mass Action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can assign case (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select first available Case checkbox on all Cases Page
    And I assign case to user "<massActionUser>" (mass action) on All Cases Page
    Then I assert that first Case is assigned to "<massActionUser>" on All Cases Page

    Examples:
      | user                       | massActionUser |
      | admin                      | System User    |
      | test_analyste_lab          | System User    |
      | test_auditeur              | System User    |
      | test_administrateur_metier | System User    |
      | test_administrateur_it     | System User    |