#mvn clean verify -Dtags="@CWorkflow_09" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@CReopen
Feature: Re-open Action in Any Inactive Status

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_09
  Scenario Outline: Re-open Action in Any Closed Non-Suspicious - KA
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I clear all fields at All Cases
    And I am providing and submitting a search criteria on All Cases:
    | field                | value         |
    | Created Between From | 01/01/2010    |
    | Active/Inactive      | Inactive      |
    | Status               | <fromStatus>  |
    And I open first not locked case on All Cases Page
    And I chose key action "<keyAction>" from the Case Details Page
    And I verify the list of Case reasons in Case Details:
      |   Additional alert                                  |
      |   Additional Intelligence                           |
      |   Additional information received from business     |
      |   Additional information received from other source |
      |   Other                                             |
    And I choose option "<reason>" from Reason dropdown on Case Action Screen
    And I add default comment to Case Reason key action
    And I perform key action after verification on Case Reason Page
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
      | fromStatus       | toStatus              | keyAction  | reason           |
      | Closed Not Fraud | Under Investigation   | Re-Open    | Other            |

  @CWorkflow_10
  Scenario Outline: Re-open Action in Suspicion Validated - KA
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I clear all fields at All Cases
    And I am providing and submitting a search criteria on All Cases:
      | field                | value         |
      | Created Between From | 01/01/2010    |
      | Active/Inactive      | Inactive      |
      | Status               | <fromStatus>  |
    And I open first not locked case on All Cases Page
    And I chose key action "<keyAction>" from the Case Details Page
    And I verify the list of Case reasons in Case Details:
      |   Additional alert                                  |
      |   Additional Intelligence                           |
      |   Additional information received from business     |
      |   Additional information received from other source |
      |   Other                                             |
    And I choose option "<reason>" from Reason dropdown on Case Action Screen
    And I add default comment to Case Reason key action
    And I perform key action after verification on Case Reason Page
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
      | fromStatus   | toStatus              | keyAction  | reason           |
      | Closed Fraud | Under Investigation   | Re-Open    | Additional alert |
