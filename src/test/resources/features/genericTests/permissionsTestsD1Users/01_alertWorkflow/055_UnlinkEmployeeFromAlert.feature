#mvn clean verify -Dcucumber.filter.tags="@GEN_055_UnlinkEmployeeFromAlert_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert2
@GEN_055_UnlinkEmployeeFromAlert
@NetRevealGenericPermissionsAlert_D1
@NetRevealGenericPermissionsAlert2_D1
@GEN_055_UnlinkEmployeeFromAlert_D1

Feature: Permissions - 055 - Alert - Unlink Employee from Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions unlink employee from alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Alert Details Page
    And I link Employee to Alert in Employee Section on Alert Details Page
    And I count how many "Employee" records are displaying on Alert Details Page
    And I unlink first available record on Alert Details Page
    And I wait for end of the processing
    Then I assert that remembered Employee is not present in Employees Tab on Alert Details Page

    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |