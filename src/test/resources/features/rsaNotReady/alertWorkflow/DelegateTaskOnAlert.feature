#mvn clean verify -Dtags="@AWorkflow_30" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@Task
@DelegateTask
Feature: Delegate task on an alert to selected user

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorsupervisor"

  @AWorkflow_31
  Scenario: Investigator add and edit task to an existing alert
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
      | Description     | Nice description  |
      | Due Date Time   | 02/08/2020        |
    And I click on Save on New Task Alert
    And Success prompt is displayed on Any Page
    #Edit task
    And I click on first listed task
#    can not edit description
#    And I clear and provide new description for Task:
#      | field           | value            |
#      | Description     | New description  |
    And I click on Save on New Task Alert
    And Success prompt is displayed on Any Page
#    delegate task
    And I click on delegate task on Edit Task Page
#    pick user
    And I search for user "admin lastname" on Assign Alert Screen
    And I save date to CommonContainer
    And Success prompt is displayed on Any Page
#    And I click Return To Previous Page button ?
    And I am on Main Menu
    And I am logging out

















