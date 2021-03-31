#mvn clean verify -Dcucumber.filter.tags="@GEN_169_EditMinorGroup_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsMinorGroup
@NetRevealGenericPermissionsOther
@GEN_169_EditMinorGroup
@NetRevealGenericPermissionsMinorGroup_D2
@NetRevealGenericPermissionsOther_D2
@GEN_169_EditMinorGroup_D2

Feature: Permissions - 169 - Minor Groups - Edit Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can edit minor group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first not locked Minor Group on All Minor Groups Page
    And I am updating description area with text on Minor Group Details Page
    Then I assert that description area contains text entered during the edition on Minor Group Details Page

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |