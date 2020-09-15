#mvn clean verify -Dtags="@GEN_038_LinkEmployeeToCurrentAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@GEN_038_LinkEmployeeToCurrentAlert
@ignore

Feature: Permissions - 038 - Alert - Link Employee To Current Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link employee to current alert (from main employee details page)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Alert Details Page
    And I link Employee to Alert in Employee Section on Alert Details Page
    And I get first available Employee Name on Alert Details Page
    And I select first available Employee on Alert Details Page
    And I link Employee to current Alert on Employee Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Alert Details Page
    Then I assert that remembered Employee is present on Alert Details Page
    And I log out using browser

    Examples:
      | user                          |
	  | isp l1 analyst                |
	  | l1 analyst - external cc      |
	  | isp l1 supervisor             |
	  | l1 supervisor - external cc   |
	  | isp competence center manager |