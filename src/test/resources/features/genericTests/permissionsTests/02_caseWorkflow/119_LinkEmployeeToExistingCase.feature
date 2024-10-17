#mvn clean verify -Dcucumber.filter.tags="@GEN_119_LinkAnEmployeeToExistingCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#No employee

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
#@All
#@OOTB_EIM
@GEN_119_LinkAnEmployeeToExistingCase
@ignore

Feature:  Permissions - 119 - Case - Link An Employee to Existing Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link an employee to existing case (from main employee details page)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value                     |
      | Date From       | 01/01/2000                |
    And I select the first not locked Case on All Cases Page
    And I am getting Case Name on Case Details Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Case Details Page
    And I get first available Employee Name in Subjects Tab on Case Details Page
    And I select first available Employee on Case Details Page
    And I link Employee to existing Case on Employee Details Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Case Details Page
    Then I assert that Employee is linked to Case in Employee Tab on Case Details Page

    Examples:
      | user  |
      | admin |