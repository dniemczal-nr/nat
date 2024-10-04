#mvn clean verify -Dcucumber.filter.tags="@GEN_036_LinkEmployeesToNewAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@All
#@OOTB_EIM - no employees
@GEN_036_LinkEmployeesToNewAlert
@ignore

Feature: Permissions - 036 - Alert - Link Employee(s) To New Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link employee(s) to new alert (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Type/Sub-Type   | AML - Suspicious Activity |
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Alert Details Page
    And I link Employee to Alert in Employee Section on Alert Details Page
    And I select first available Employee checkbox on Alert Details Page
    And I get first available Employee Name on Alert Details Page
    And I link Employee to new Alert on Alert Details Page (mass action)
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Alert Details Page
    Then I assert that remembered Employee is present on Alert Details Page

    Examples:
      | user  |
      | admin |