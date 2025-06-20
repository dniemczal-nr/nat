#mvn clean verify -Dcucumber.filter.tags="@GEN_004_RemoveTask" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsAlert
@All
@GEN_004_RemoveTask
@NetRevealOOTB

Feature: Permissions - 004 - Alert - Remove Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can remove task from Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts in status "Active", and type "<type>" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Task" tab on Alert Details Page
    And I create a new Task is there is no Task added on Alert Details Page
    And I get task description from first available task on Alert Details Page
    And I click on link with text: "Due Date"
    And I delete first task using trash icon on Alert Details Page
    Then I assert that task is deleted on Alert Details Page

    Examples:
      | user                 | type |
#      | admin                |      |
      | test-cddinvestigator | CDD  |
      | test-cddsupervisor   | CDD  |