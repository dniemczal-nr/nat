#mvn clean verify -Dtags="@CWorkflow_14" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@Task
@AddTask
Feature: Add new task to a case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_14
  Scenario Outline: Investigator add task to an existing case using KA
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I open first not locked case on All Cases Page
    And I click on Tasks icon Case Page
    And I click on Add New Task icon Case Page
    And I am providing and submitting a search criteria on New Task Case Page:
      | field           | value             |
      | Description     | Quick description |
      | Due Date Time   | 01/01/2020        |
    And I click on Save on New Task Alert
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    And I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<keyAction>" saved in "Case" Audit Log
    And I assert field performed by "<performedBy>" saved in "Case" Audit Log
    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I assert that status did not changed
    #And I assert date from Audit Log with date saved to temporary container
    And I am on Main Menu
    And I am logging out

    Examples:
      | keyAction   | reason         | performedBy              |
      | Add Task    | Task Required  | Motor Claim Investigator |

  @CWorkflow_15
  Scenario Outline: Investigator add task to an existing case using MA
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I check more then one not lock case on all cases page
    And I perform mass action "<action>" on All Cases Page
    And I am providing and submitting a search criteria on New Task Case Page:
      | field           | value             |
      | Description     | Quick description |
      | Due Date Time   | 01/01/2020        |
    And I click on Save on New Task Alert
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    #first
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for case with ID "case_1" on all case page
    And I open first Case on All Cases List
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<keyAction>" saved in "Case" Audit Log
    And I assert field performed by "<performedBy>" saved in "Case" Audit Log
#    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I assert that status did not changed
#    And I assert default field comment saved in "Case" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "Case" Audit Log
    #second
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for case with ID "case_2" on all case page
    And I open first Case on All Cases List
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<keyAction>" saved in "Case" Audit Log
    And I assert field performed by "<performedBy>" saved in "Case" Audit Log
#    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I assert that status did not changed
#    And I assert default field comment saved in "Case" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "Case" Audit Log
    #
    And I am on Main Menu
    And I am logging out

    Examples:
      | keyAction   | reason         | action       | path                   | performedBy              |
      | Add Task    | Task Required  | Create Task  | Group Work->All Cases  | Motor Claim Investigator |
















