#mvn clean verify -Dtags="@GEN_062_MakeMainEmployee" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@GEN_062_MakeMainEmployee
@ignore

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
    And I log out using browser

    Examples:
      | user                          |
	  | isp l1 analyst                |
	  | l1 analyst - external cc      |
	  | isp l1 supervisor             |
	  | l1 supervisor - external cc   |
	  | isp competence center manager |