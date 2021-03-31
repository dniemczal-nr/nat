#mvn clean verify -Dcucumber.filter.tags="@GEN_062_MakeMainEmployee_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
#@NetRevealGenericPermissionsAlert2
@GEN_062_MakeMainEmployee
@NetRevealGenericPermissionsAlert_D2
#@NetRevealGenericPermissionsAlert2_D2
@GEN_062_MakeMainEmployee_D2

Feature: Permissions - 062 - Alert - Make Main Employee

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can make main employee
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value  |
      | Type/Sub-Type | AML    |
      | Alert Source  | MANUAL |
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Alert Details Page
    And I link Employee if there is less than two Employee linked in Entities Tab on Alert Details Page
    And I make the first not main "Employee" the main one on Alert Details Page
    Then I assert that standard "Employee" became main on Alert Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |