#mvn clean verify -Dcucumber.filter.tags="@GEN_167_AssignMinorGroup_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsMinorGroup
@NetRevealGenericPermissionsOther
@GEN_167_AssignMinorGroup
@NetRevealGenericPermissionsMinorGroup_D2
@NetRevealGenericPermissionsOther_D2
@GEN_167_AssignMinorGroup_D2

Feature: Permissions - 167 - Minor Groups - Assign Minor Group Single Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can execute assign key action on minor group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first not locked Minor Group on All Minor Groups Page
    And I select key action type: "Assign" on Minor Groups Details Page
    And I select group "<user>" to whom the Minor Group will be assigned
    Then I assert that Minor Group is assigned to "<user>" on Minor Group Details Page

    Examples:
      | user                          |
      | ISP L2 Supervisor             |
      | ISP L2 Analyst                |
      | ISP Competence Center Manager |