#mvn clean verify -Dcucumber.filter.tags="@GEN_037_LinkEmployeeToNewAlert_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert2
@GEN_037_LinkEmployeeToNewAlert
@NetRevealGenericPermissionsAlert_D1
@NetRevealGenericPermissionsAlert2_D1
@GEN_037_LinkEmployeeToNewAlert_D1

Feature: Permissions - 037 - Alert - Link Employee To New Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link employee to new alert (from main employee details page)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Alert Details Page
    And I link Employee to Alert in Employee Section on Alert Details Page
    And I search remembered Employee Name using subsearcher on Alert Details Page
    And I wait for end of the processing
    And I select first available Employee on Alert Details Page
    And I link Employee to new Alert on Employee Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Alert Details Page
    Then I assert that remembered Employee is present on Alert Details Page

    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |