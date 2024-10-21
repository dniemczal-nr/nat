#mvn clean verify -Dcucumber.filter.tags="@GEN_154_AddTask" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
#@All
#@OOTB_EIM
@GEN_154_AddTask

Feature: Permissions - 154 - Case - Add Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can add task
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value                     |
      | Date From       | 01/01/2000                |
    And I select the first not locked Case on All Cases Page
    And I navigate to "Task" tab on Case Details Page
    And I create a new Task on Case Details Page
    Then I assert that remembered Task is present on Case Details Page

    Examples:
      | user  |
      | admin |