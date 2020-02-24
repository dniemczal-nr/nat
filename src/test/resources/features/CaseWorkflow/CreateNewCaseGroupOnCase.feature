#mvn clean verify -Dtags="@CWorkflow_03" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@CGWorkflow
@CGCreate
Feature: Create New Case Group on selected Case MA

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_11
  Scenario Outline: Create New Case Group on selected Case MA
    When I am on Main Menu
    And I open menu item: "<path>"
    And I clear all fields at All Cases
    And I am providing and submitting a search criteria on All Cases:
    | field                | value               |
    | Created Between From | 01/01/2010          |
    | Active/Inactive      | Active              |
    | Status               | Under Investigation |
    And I check more then one not lock case on all cases page
    And I perform mass action "create new case group" on All Cases Page
    And I fill all fields in create new case group page:
      | field                | value                   |
      | Name                 | Test_Minor_Group        |
      | Type/Sub-Type        | Personal Motor          |
      | Organization Unit    | Group                   |
      | Description          | New Case Group Add      |
    And I save date to CommonContainer
    And I save and create new Case Group
    Then Success prompt is displayed on Any Page
#first case
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for case with ID "case_1" on all case page
    And I open first Case on All Cases List
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<keyActionAudit>" saved in "Case" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Case" Audit Log
    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I assert that status did not changed
    And I assert field comment "<comment>" saved in "Case" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "Case" Audit Log
#second case
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for case with ID "case_2" on all case page
    And I open first Case on All Cases List
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<keyActionAudit>" saved in "Case" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Case" Audit Log
    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I assert that status did not changed
    And I assert field comment "<comment>" saved in "Case" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "Case" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | keyActionAudit            | reason                              | comment      | path                 |
      | Link to a New Case Group  | Case is part of wider investigation | Linking Case | Group Work->All Cases|
