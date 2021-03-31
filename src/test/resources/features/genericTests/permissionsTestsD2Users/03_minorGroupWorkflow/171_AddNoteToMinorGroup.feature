#mvn clean verify -Dcucumber.filter.tags="@GEN_171_AddNote_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsMinorGroup
@NetRevealGenericPermissionsOther
@GEN_171_AddNote
@NetRevealGenericPermissionsMinorGroup_D2
@NetRevealGenericPermissionsOther_D2
@GEN_171_AddNote_D2

Feature: Permissions - 171 - Minor Groups - Add Note to Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can add note to minor group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first not locked Minor Group on All Minor Groups Page
    And I select Notes button from Assemble and View Information section on Minor Groups Details Page
    And I am adding a note to Minor Group on Minor Groups Details Page
    Then I assert that Minor Group has added note with the specific text

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |