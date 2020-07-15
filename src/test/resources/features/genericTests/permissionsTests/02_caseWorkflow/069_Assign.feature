#mvn clean verify -Dtags="@GEN_069_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@GEN_069_Assign
@ignore

Feature:  Permissions - 069 - Case - Assign (Mass Action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can assign case (mass action)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select first available Case checkbox on all Cases Page
    And I assign case to user "<user>" (mass action) on All Cases Page
    Then I assert that first Case is assigned to "<user>" on All Cases Page

    Examples:
      | user  |
      | admin |