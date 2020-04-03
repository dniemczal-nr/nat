#mvn clean verify -Dtags="@AWorkflow_28" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@Task
@AddTask
Feature: Add new task to an alert using KA

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @AWorkflow_28
  Scenario Outline: Investigator add task to an existing alert using KA
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I open first not locked alert on All Alerts Page
    #Create New Task On Alert
    And I click on Tasks icon
    And I click on Add New Task icon
    And I am providing and submitting a search criteria on New Task:
      | field           | value             |
      | Description     | Quick description |
      | Due Date Time   | 01/01/2020        |
    And I click on Save on New Task Alert
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    #Check Audit log
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field performed by "<performedBy>" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    #And I assert date from Audit Log with date saved to temporary container
    #
    And I am on Main Menu
    And I am logging out

    Examples:
      | keyAction   | reason         | performedBy              |
      | Add Task    | Task Required  | Motor Claim Investigator |
















