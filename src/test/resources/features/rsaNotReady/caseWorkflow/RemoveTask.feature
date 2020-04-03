#mvn clean verify -Dtags="@CWorkflow_16" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@Task
@RemoveTask
Feature: Add and edit new task to an alert

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_16
  Scenario Outline: Investigator add and remove task to an existing alert
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I open first not locked case on All Cases Page
    #Create New Task On Alert
    And I click on Tasks icon Case Page
    And I click on Add New Task icon Case Page
    And I am providing and submitting a search criteria on New Task Case Page:
      | field           | value             |
      | Description     | Nice description  |
      | Due Date Time   | 02/08/2020        |
    And I click on Save on New Task Alert
    Then Success prompt is displayed on Any Page
    #Remove task
    And I click on Unlink icon on first listed task
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    #Check Audit log
    And I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Case" Audit Log
    And I assert field performed by "<performedBy>" saved in "Case" Audit Log
    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I assert field comment "<comment>" saved in "Case" Audit Log
    #    Date not working time difference between users
    And I assert date from Audit Log with date saved to temporary container
    #
    And I am on Main Menu
    And I am logging out

    Examples:
      | keyAction   | reason                  | performedBy              | comment      |
      | Remove Task | Task no longer required | Motor Claim Investigator | Unlink Task  |
















