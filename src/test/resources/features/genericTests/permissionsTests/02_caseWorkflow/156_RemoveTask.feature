#mvn clean verify -Dcucumber.filter.tags="@GEN_156_RemoveTask" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
#@All
#@OOTB_EIM
@GEN_156_RemoveTask
@ignore

Feature: Permissions - 156 - Case - Remove Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can remove task
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value                     |
      | Date From       | 01/01/2000                |
    And I select the first not locked Case on All Cases Page
    And I navigate to "Task" tab on Case Details Page
    And I add a Task if there is no Task added on Case Details Page
    And I get task description from first available task on Case Details Page
    And I delete first task using trash icon on Case Details Page
    Then I assert that remembered task is not present on Case Details Page

    Examples:
      | user  |
      | admin |