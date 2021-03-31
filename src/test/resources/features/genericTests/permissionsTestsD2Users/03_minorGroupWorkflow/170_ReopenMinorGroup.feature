#mvn clean verify -Dcucumber.filter.tags="@GEN_170_ReopenMinorGroup_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsMinorGroup
@NetRevealGenericPermissionsOther
@GEN_170_ReopenMinorGroup
@NetRevealGenericPermissionsMinorGroup_D2
@NetRevealGenericPermissionsOther_D2
@GEN_170_ReopenMinorGroup_D2

Feature: Permissions - 170 - Minor Groups - Reopen Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can execute reopen key action on minor group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "Closed" on All Minor Groups Page
    And I select first not locked Minor Group on All Minor Groups Page
    And I select key action type: "Reopen" on Minor Groups Details Page
    Then I assert that Minor Group status is "New"

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |