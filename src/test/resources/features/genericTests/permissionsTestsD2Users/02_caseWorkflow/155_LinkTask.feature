#mvn clean verify -Dcucumber.filter.tags="@GEN_155_LinkTask_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@NetRevealGenericPermissionsCase2
@GEN_155_LinkTask
@NetRevealGenericPermissionsCase_D2
@NetRevealGenericPermissionsCase1_D2
@GEN_155_LinkTask_D2

Feature: Permissions - 155 - Case - Link Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I navigate to "Task" tab on Case Details Page
    And I add a Task if there is no Task added on Case Details Page
    And I access first Task by clicking Task description on Case Details Page
    And I navigate to "Linked to Case(s)" Tab in Task Tab on Case Details Page
    And I link another Case to Task on Case Details Page
    Then I assert that selected Case is linked to Task on Case Details Page

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |