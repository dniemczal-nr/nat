#mvn clean verify -Dtags="@GEN_ReopenMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@GEN_ReopenMinorGroup
@Ignore

Feature: Permissions - 170 - Minor Groups - Reopen Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can execute Reopen Key Action on Minor Group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "Closed" on All Minor Groups Page
    And I select first available Minor Group
    And I select key action type: "Reopen" on Minor Groups Details Page
    Then I assert that Minor Group status is "New"

    Examples:
      | user  |
      | admin |