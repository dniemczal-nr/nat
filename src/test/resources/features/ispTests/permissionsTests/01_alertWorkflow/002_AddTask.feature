#mvn clean verify -Dtags="@AddTaskToAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@AddTaskToAlert

Feature: Permissions - 002 - Alert - Add Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Add task to Alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value           |
      | Assigned to   | <assignment> |
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Task" tab on Alert Details Page
    And I create a new Task on Alert Details Page
    Then I assert that new Task is created on Alert Details Page

    Examples:
      | user        | assignment      |
      | admin       |                 |
      | aml_analyst | ISP AML Analyst |
      | aml_officer |                 |