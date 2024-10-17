#mvn clean verify -Dcucumber.filter.tags="@GEN_116_LinkEmployeeToCurrentCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#No employee

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
#@All
#@OOTB_EIM
@GEN_116_LinkEmployeeToCurrentCase
@ignore

Feature:  Permissions - 116 - Case - Link Employee(s) to Current Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link employee(s) to current case (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Status          | Under Investigation       |
      | Type/Sub-Type   | AML - Suspicious Activity |
    And I select the first not locked Case on All Cases Page
    And I am getting Case Name on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | <status>                  |
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Alert Details Page
    And I link Employee to Alert in Employee Section on Alert Details Page
    And I get first available Employee Name on Alert Details Page
    And I select first available Employee checkbox on Alert Details Page
    And I link Employee to current Case on Alert Details Page (Mass Action)
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Case Details Page
    Then I assert that Employee is linked to Case in Employee Tab on Case Details Page

    Examples:
      | user  | status       |
      | admin | Active       |