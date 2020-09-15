#mvn clean verify -Dtags="@GEN_166_CloseMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsMinorGroup
@GEN_166_CloseMinorGroup
@ignore

Feature: Permissions - 166 - Minor Groups - Close Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can execute close key action on minor group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first available Minor Group
    And I select key action type: "Close" on Minor Groups Details Page
    Then I assert that Minor Group status is "Closed"
    And I log out using browser

    Examples:
      | user                          |
	  | isp l2 supervisor             |
	  | isp l2 analyst                |
	  | isp competence center manager |