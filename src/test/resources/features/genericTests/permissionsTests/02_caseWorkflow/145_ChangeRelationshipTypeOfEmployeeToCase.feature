#mvn clean verify -Dcucumber.filter.tags="@GEN_145_ChangeRelationshipTypeOfEmployeeToCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

# No employee

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@All
@OOTB_EIM
@GEN_145_ChangeRelationshipTypeOfEmployeeToCase
@ignore

Feature: Permissions - 145 - Case - Change relationship type of Employee to Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can change relationship type of employee to case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field     | value               |
      | Date From | 01/01/2000          |
      | Status    | Under Investigation |
    And I select the first not locked Case on All Cases Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Employees" Tab in Subjects Tab on Case Details Page
    And I link Employee if there is no Employee linked on Case Details Page
    And I get first available Employee Name in Subjects Tab on Case Details Page
    And I change relationship type on Case Details Page
    Then I assert that remembered relationship type is present on Case Details Page

    Examples:
      | user  |
      | admin |