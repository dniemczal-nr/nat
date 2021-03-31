#mvn clean verify -Dcucumber.filter.tags="@GEN_165_CreateMinorGroup_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsMinorGroup
@NetRevealGenericPermissionsOther
@GEN_165_CreateMinorGroup
@NetRevealGenericPermissionsMinorGroup_D2
@NetRevealGenericPermissionsOther_D2
@GEN_165_CreateMinorGroup_D2

Feature: Permissions - 165 - Minor Groups - Create Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can create a minor group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Minor Groups->Create Minor Group"
    And I fill required fields and save to create a Minor Group
    Then I assert that Minor Group is created successfully and is in status: "New"

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |