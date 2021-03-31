#mvn clean verify -Dcucumber.filter.tags="@GEN_074_LinkCaseToNewMinorGroup_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@NetRevealGenericPermissionsCase1
@GEN_074_LinkCaseToNewMinorGroup
@NetRevealGenericPermissionsCase_D2
@NetRevealGenericPermissionsCase1_D2
@GEN_074_LinkCaseToNewMinorGroup_D2

Feature:  Permissions - 074 - Case - Link to a New Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link case to a new minor group (single action)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Link to a New Minor Group" on Case Details Page
    And I link Case to new Minor Group (single action) on Case Details Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Minor Group" Tab in Entities Tab on Case Details Page
    Then I assert that new Minor Group is linked to Case in Entities Tab on Case Details Page

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |