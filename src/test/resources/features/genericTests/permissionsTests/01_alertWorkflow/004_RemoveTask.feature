#mvn clean verify -Dcucumber.filter.tags="@GEN_004_RemoveTask" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@All
@GEN_004_RemoveTask

Feature: Permissions - 004 - Alert - Remove Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can remove task from Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts with status "Active" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Task" tab on Alert Details Page
    And I create a new Task if there is no Task assigned to user "<userName>" added on Alert Details Page
    And I get task description from first available task on Alert Details Page
    And I delete all tasks with source user "<userName>" using trash icon on Alert Details Page
    Then I assert that all tasks with source user "<userName>" are deleted on Alert Details Page

    Examples:
      | user              | userName                              |
      | admin             | System User                           |
      | opssupervisor     | SNB Operations Supervisor Test User   |
      | opsinvestigator   | SNB Ops Investigator Test User        |
      | sanctsupervisor   | SNB Sanctions Supervisor Test User    |
      | sanctinvestigator | SNB Sanctions Investigator Test Users |





