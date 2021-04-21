#mvn clean verify -Dcucumber.filter.tags="@GEN_168_AssignMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsMinorGroup
@GEN_168_AssignMinorGroup

Feature: Permissions - 168 - Minor Groups - Assign Minor Group (Mass Action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can execute assign on minor group (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first Minor Group checkbox and choose Assign icon (Mass Action)
    And I select group "<actionUser>" to whom the Minor Group will be assigned
    And I select first available Minor Group
    Then I assert that Minor Group is assigned to "<actionUser>" on Minor Group Details Page

    Examples:
      | user               | actionUser     |
      | groupsupervisor    | admin password |
      | superuser          | admin password |
      | ccinvestigator     | admin password |
      | cddwlminvestigator | admin password |
      | investigator       | admin password |
      | supervisor         | admin password |