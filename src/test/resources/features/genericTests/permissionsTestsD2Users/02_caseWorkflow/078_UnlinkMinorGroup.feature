#mvn clean verify -Dcucumber.filter.tags="@GEN_078_UnlinkMinorGroup_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@NetRevealGenericPermissionsCase1
@GEN_078_UnlinkMinorGroup
@NetRevealGenericPermissionsCase_D2
@NetRevealGenericPermissionsCase1_D2
@GEN_078_UnlinkMinorGroup_D2

Feature:  Permissions - 078 - Case - Unlink Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink case from a minor group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first available Minor Group
    And I navigate to "Cases" tab on Minor Group Details Page
    And I link Case if there is no Case linked on Minor Group Details Page
    And I get first available Case Id on Minor Group Details Page
    And I unlink first available Case from Minor Group on Minor Group Details Page
    Then I assert that Case is unliked from Minor Group in Cases Tab on Minor Group Details Page

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |