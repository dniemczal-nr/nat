#mvn clean verify -Dcucumber.filter.tags="@GEN_140_UnlinkEmployee_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@NetRevealGenericPermissionsCase2
@GEN_140_UnlinkEmployee
@NetRevealGenericPermissionsCase_D2
@NetRevealGenericPermissionsCase1_D2
@GEN_140_UnlinkEmployee_D2

Feature: Permissions - 140 - Case - Unlink an Employee

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink an employee
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Case Details Page
    And I link Employee if there is no Employee linked on Case Details Page
    And I get first available Employee Name in Subjects Tab on Case Details Page
    And I unlink first Entity on Case Details Page
    Then I assert that remembered Employee is not present on Case Details Page

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |