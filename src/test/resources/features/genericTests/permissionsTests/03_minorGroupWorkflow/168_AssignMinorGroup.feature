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
    And I select first not locked Minor Group checkbox on All Minor Groups Page
    And I click Assign icon (Mass Action) on All Minor Groups Page
    And I select group "<user>" to whom the Minor Group will be assigned
    And I select remembered Minor Group on All Minor Groups Page
    Then I assert that Minor Group is assigned to "<user>" on Minor Group Details Page

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |