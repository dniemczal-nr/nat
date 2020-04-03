#mvn clean verify -Dtags="@AWorkflow_29" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@Task
@AddTask
Feature: Add new task to an alert using MA

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @AWorkflow_29
  Scenario Outline: Investigator add task to an existing alert using MA
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    #Create New Task On Alerts
    And I check more then one not lock alert on all alerts page
    And I perform mass action "<action>" on All Alerts Page
    #Create new task for chosen alerts
    And I am providing and submitting a search criteria on New Task:
      | field           | value             |
      | Description     | Quick description |
      | Due Date Time   | 01/01/2020        |
    And I click on Save on New Task Alert
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    #first
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for alert with ID "alert_1" on all alerts page
    And I open first alert in All Alerts Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field performed by "<performedBy>" saved in "Alert" Audit Log
    #And I assert field reason "<reason>" saved in Audit Log
    #And I assert date from Audit Log with date saved to temporary container
    #second
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for alert with ID "alert_2" on all alerts page
    And I open first alert in All Alerts Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field performed by "<performedBy>" saved in "Alert" Audit Log
    #And I assert field reason "<reason>" saved in Audit Log
    #And I assert date from Audit Log with date saved to temporary container
    #
    And I am on Main Menu
    And I am logging out

    Examples:
      | keyAction   | reason         | action       | path                   | performedBy              |
      | Add Task    | Task Required  | Create Task  | Group Work->All Alerts | Motor Claim Investigator |
















