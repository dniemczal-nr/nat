#mvn clean verify -Dcucumber.filter.tags="@GEN_167_AssignMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsMinorGroup
@GEN_167_AssignMinorGroup

Feature: Permissions - 167 - Minor Groups - Assign Minor Group Single Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can execute assign key action on minor group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first available Minor Group
    And I select key action type: "Assign" on Minor Groups Details Page
    And I select group "<actionUser>" to whom the Minor Group will be assigned
    Then I assert that Minor Group is assigned to "<actionUser>" on Minor Group Details Page

    Examples:
      | user               | actionUser     |
      | groupsupervisor    | admin password |
      | superuser          | admin password |
      | ccinvestigator     | admin password |
      | cddwlminvestigator | admin password |
      | investigator       | admin password |
      | supervisor         | admin password |