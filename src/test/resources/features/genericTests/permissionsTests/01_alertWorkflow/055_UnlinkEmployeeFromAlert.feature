#mvn clean verify -Dcucumber.filter.tags="@GEN_055_UnlinkEmployeeFromAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#No employee

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@All
@OOTB_EIM
@GEN_055_UnlinkEmployeeFromAlert
@ignore

Feature: Permissions - 055 - Alert - Unlink Employee from Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions unlink employee from alert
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
    And I link Employee if there is no Employee linked in Entities Tab on Alert Details Page
    And I get first available Employee Name in Employees Tab on Alert Details Page
    And I unlink first available record on Alert Details Page
    Then I assert that remembered Employee is not present in Employees Tab on Alert Details Page

    Examples:
      | user  |
      | admin |