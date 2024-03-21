#mvn clean verify -Dcucumber.filter.tags="@GEN_069_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@All
@OOTB_EIM
@GEN_069_Assign

Feature:  Permissions - 069 - Case - Assign (Mass Action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can assign case (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Status          | Under Investigation       |
    And I select first available Case checkbox on all Cases Page
    And I assign case to user "<massActionUser>" (mass action) with reason "Case Officer Absent" on All Cases Page
    Then I assert that first Case is assigned to "<massActionUser>" on All Cases Page

    Examples:
      | user  | massActionUser |
      | admin | System User    |