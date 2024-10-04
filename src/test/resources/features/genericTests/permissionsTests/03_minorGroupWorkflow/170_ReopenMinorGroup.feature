#mvn clean verify -Dcucumber.filter.tags="@GEN_170_ReopenMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsMinorGroup
@All
@OOTB_EIM
@GEN_170_ReopenMinorGroup

Feature: Permissions - 170 - Minor Groups - Reopen Minor Group

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "Closed" on All Minor Groups Page
    And I select first Minor Group

  Scenario: Prerequirement - Unlocking needed Minor Group if it's locked
    When I am getting Minor Group locked entity id if it is locked on Minor Group Details Page
    And I am on Main Menu
    And I open menu item: "Administration->Operations->Lock Manager"
    And I search for locked Minor Group and unlock it if it is needed on Lock Manager Page

  Scenario: Checking if user with permissions can execute reopen key action on minor group
    When I select key action type: "Reopen" on Minor Groups Details Page
    Then I assert that Minor Group status is "New"
