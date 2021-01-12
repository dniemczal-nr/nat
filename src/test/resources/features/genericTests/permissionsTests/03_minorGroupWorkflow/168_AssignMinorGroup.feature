#mvn clean verify -Dcucumber.filter.tags="@GEN_168_AssignMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver87.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsMinorGroup
@NetRevealGenericPermissionsOther
@GEN_168_AssignMinorGroup

Feature: Permissions - 168 - Minor Groups - Assign Minor Group (Mass Action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can execute assign on minor group (mass action)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first Minor Group checkbox and choose Assign icon (Mass Action)
    And I select group "<user>" to whom the Minor Group will be assigned
    And I select first available Minor Group
    Then I assert that Minor Group is assigned to "<user>" on Minor Group Details Page

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |