#mvn clean verify -Dcucumber.filter.tags="@GEN_113_LinkAnEmployee" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
#@All
#@OOTB_EIM
@GEN_113_LinkAnEmployee

Feature:  Permissions - 113 - Case - Link An Employee

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link an employee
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
    And I link Employee to Case in Subjects tab on Case Details Page
    Then I assert that Employee is linked to Case in Employee Tab on Case Details Page
    When I link Employee to current Case by clicking person icon in All Subject section on Case Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Case Details Page
    Then I assert that Employee is linked to Case in Employee Tab on Case Details Page

    Examples:
      | user  |
      | admin |