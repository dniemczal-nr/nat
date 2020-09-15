#mvn clean verify -Dtags="@GEN_168_AssignMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsMinorGroup
@GEN_168_AssignMinorGroup
@ignore

Feature: Permissions - 168 - Minor Groups - Assign Minor Group (Mass Action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can execute assign on minor group (mass action)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first Minor Group checkbox and choose Assign icon (Mass Action)
    And I select group "ISP L2 Analyst" to whom the Minor Group will be assigned
    And I select first available Minor Group
    Then I assert that Minor Group is assigned to "ISP L2 Analyst" on Minor Group Details Page
    And I log out using browser

    Examples:
      | user                          |
	  | isp l2 supervisor             |
	  | isp l2 analyst                |
	  | isp competence center manager |