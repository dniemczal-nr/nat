#mvn clean verify -Dcucumber.filter.tags="@GEN_165_CreateMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsMinorGroup
@All
@GEN_165_CreateMinorGroup
@NetRevealOOTB

Feature: Permissions - 165 - Minor Groups - Create Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can create a minor group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Minor Groups->Create Minor Group"
    And I fill required fields and save to create a Minor Group
    Then I assert that Minor Group is created successfully and is in status: "New"

    Examples:
      | user                 |
      | admin                |
      | test-wlminvestigator |
      | test-wlmsupervisor   |
      | test-cddinvestigator |
      | test-cddsupervisor   |