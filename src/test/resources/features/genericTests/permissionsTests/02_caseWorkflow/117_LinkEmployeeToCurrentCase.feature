#mvn clean verify -Dcucumber.filter.tags="@GEN_117_LinkAnEmployeeToCurrentCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#No employee

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@All
#@OOTB_EIM
@GEN_117_LinkAnEmployeeToCurrentCase
@ignore

Feature:  Permissions - 117 - Case - Link An Employee to Current Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link an employee to current case (from main employee details page)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field     | value               |
      | Date From | 01/01/2000          |
      | Status    | Under Investigation |
    And I select the first not locked Case on All Cases Page
    And I am getting Case Name on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Type/Sub-Type   | AML - Suspicious Activity |
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Alert Details Page
    And I link Employee to Alert in Employee Section on Alert Details Page
    And I get first available Employee Name on Alert Details Page
    And I select first available Employee on Alert Details Page
    And I link Employee to current Case on Employee Details Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Case Details Page
    Then I assert that Employee is linked to Case in Employee Tab on Case Details Page

    Examples:
      | user  |
      | admin |