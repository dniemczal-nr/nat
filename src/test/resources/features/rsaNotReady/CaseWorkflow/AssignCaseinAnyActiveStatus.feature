#mvn clean verify -Dtags="@CWorkflow_02" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@Assign
Feature: Assign Case in Any Active Status

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_02
  Scenario Outline: Assign Case in Any Active Status - KA
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I clear all fields at All Cases
    And I am providing and submitting a search criteria on All Cases:
    | field                | value        |
    | Created Between From | 01/01/2010   |
    | Active/Inactive      | Active       |
    And I open first not locked case on All Cases Page
    And I chose key action "<keyAction>" from the Case Details Page
    And I search for user "admin lastname" on Assign Case Screen
    And I verify the list of Case reasons in Case Details:
      |   Case Officer Absent                          |
      |   Case Officer Left                            |
      |   Case Officer return from absence             |
      |   Change in responsibility                     |
    And I assign user to it with reason "<reason>" on Assign Alert Screen
    And I save date to CommonContainer
    And Success prompt is displayed on Any Page
    And I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<keyAction>" saved in "Case" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Case" Audit Log
    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I assert field status from "<fromStatus>" saved in "Case" Audit Log
    And I assert field to status "<toStatus>"saved in "Case" Audit Log
    And I assert default field comment saved in "Case" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "Case" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus           | toStatus              | keyAction             | reason                   |
      | Under Investigation  | Under Investigation   | Assign                | Change in responsibility |
#      | Under Investigation  | Triage                | Assign                | Change in responsibility |

  @CWorkflow_03
  Scenario Outline: Assign Case in Any Active Status - MA
    When I am on Main Menu
    And I open menu item: "<path>"
    And I clear all fields at All Cases
    And I am providing and submitting a search criteria on All Cases:
      | field                | value        |
      | Created Between From | 01/01/2010   |
      | Active/Inactive      | Active       |
    And I check more then one not lock case on all cases page
    And I perform mass action "Assign" on All Cases Page
    And I search for user "admin lastname" on Assign Case Screen
    And I verify the list of Case reasons in Case Details:
      |   Case Officer Absent                          |
      |   Case Officer Left                            |
      |   Case Officer return from absence             |
      |   Change in responsibility                     |
    And I assign user to it with reason "<reason>" on Assign Alert Screen
    And I save date to CommonContainer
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
    And I assert field status from "<fromStatus>" saved in "Case" Audit Log
    And I assert field to status "<toStatus>"saved in "Case" Audit Log
    And I assert default field comment saved in "Case" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "Case" Audit Log
#second case
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for case with ID "case_2" on all case page
    And I open first Case on All Cases List
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<keyActionAudit>" saved in "<type>" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
    And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    And I assert default field comment saved in "<type>" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "<type>" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | type | fromStatus           | toStatus              | keyActionAudit| reason                   | path                 |
      | Case | Under Investigation  | Under Investigation   | Assign        | Change in responsibility | Group Work->All Cases|