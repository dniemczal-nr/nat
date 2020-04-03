#mvn clean verify -Dtags="@CWorkflow_04" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@CloseNotFraud
Feature: Close Case From Under Investigation Status

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_04
  Scenario Outline: Close Case From Under Investigation Status
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I clear all fields at All Cases
    And I am providing and submitting a search criteria on All Cases:
    | field                | value        |
    | Created Between From | 01/01/2010   |
    | Active/Inactive      | Active       |
    | Status               | <fromStatus> |
    And I open first not locked case on All Cases Page
    And I chose key action "<keyAction>" from the Case Details Page
    And I verify the list of Case reasons in Case Details:
     | Investigation complete (fraud cannot be confirmed)  |
     | Other                                               |
    And I choose option "<reason>" from Reason dropdown on Case Action Screen
    And I add default comment to Case Reason key action
    And I perform key action after verification on Case Reason Page
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I clear all fields at All Cases
    And I am searching for case with ID "caseid" on all case page
    And I open first not locked case on All Cases Page
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<action>" saved in "Case" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Case" Audit Log
    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I assert field comment "<comment>" saved in "Case" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "Case" Audit Log
    And I assert field status from "<fromStatus>" saved in "Case" Audit Log
    And I assert field to status "<toStatus>"saved in "Case" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus           | toStatus         | keyAction       | reason | comment             | action            |  
      | Under Investigation  | Closed Not Fraud | Close Not Fraud | Other  | Automatic Test      | Close (Not Fraud) |