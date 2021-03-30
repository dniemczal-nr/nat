#mvn clean verify -Dcucumber.filter.tags="@GEN_004_RemoveTask_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert1
@GEN_004_RemoveTask
@NetRevealGenericPermissionsAlert_D2
@NetRevealGenericPermissionsAlert1_D2
@GEN_004_RemoveTask_D2

Feature: Permissions - 004 - Alert - Remove Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can remove task from Alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Task" tab on Alert Details Page
    And I create a new Task on Alert Details Page
    And I get task description from first available task assigned to "<user>" on Alert Details Page
    And I delete remembered task using trash icon on Alert Details Page
    Then I assert that task is deleted on Alert Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |