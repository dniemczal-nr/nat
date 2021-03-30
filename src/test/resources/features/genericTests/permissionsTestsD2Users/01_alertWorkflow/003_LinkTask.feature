#mvn clean verify -Dcucumber.filter.tags="@GEN_003_LinkTask_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert1
@GEN_003_LinkTask
@NetRevealGenericPermissionsAlert_D2
@NetRevealGenericPermissionsAlert1_D2
@GEN_003_LinkTask_D2

Feature: Permissions - 003 - Alert - Link Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link Alert to Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Task" tab on Alert Details Page
    And I create a new Task is there is no Task added on Alert Details Page
    And I access first not locked Task by clicking Task description on Alert Details Page
    And I navigate to "Linked To Alert(s)" Tab in Task Tab on Alert Details Page
    And I link another Alert to Task on Alert Details Page
    Then I assert that selected Alert is linked to Task on Alert Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |