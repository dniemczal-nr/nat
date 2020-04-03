#mvn clean verify -Dtags="@CWorkflow_26" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@UpdateCase
Feature: Update Case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_26
  Scenario Outline: Motor investigator updates case details

    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
#    Click on the key action link to minor group is it necessary
    And I clear all fields at All Cases
    And I am providing and submitting a search criteria on All Cases:
    | field                | value        |
    | Created Between From | 01/01/2010   |
    | Active/Inactive      | Active       |
    | Status               | <fromStatus> |
    And I open first not locked case on All Cases Page
    And I fill all fields in Case Details Page
      | field                                        | value                      |
      | name                                         | test00001                  |
      | description                                  | test for update test case  |
      | alternate identifier                         | 00001                      |
      | due date                                     | 02/02/2030                 |
    And I click on Update Case Details button
    Then Success prompt is displayed on Any Page
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<keyAction>" saved in "Case" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Case" Audit Log
    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I assert that status did not changed
    And I assert field comment "<comment>" saved in "Case" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "Case" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus           | keyAction      | reason          | comment             |
      | Under Investigation  | Edit Case      | Update Required | Update Case Details |