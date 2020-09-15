#mvn clean verify -Dtags="@GEN_140_UnlinkEmployee" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@GEN_140_UnlinkEmployee
@ignore

Feature: Permissions - 140 - Case - Unlink an Employee

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink an employee
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Case Details Page
    And I link Employee if there is no Employee linked on Case Details Page
    And I get first available Employee Name in Subjects Tab on Case Details Page
    And I unlink first Entity on Case Details Page
    Then I assert that remembered Employee is not present on Case Details Page
    And I log out using browser

    Examples:
      | user                          |
	  | isp l2 supervisor             |
	  | isp l2 analyst                |
	  | isp competence center manager |