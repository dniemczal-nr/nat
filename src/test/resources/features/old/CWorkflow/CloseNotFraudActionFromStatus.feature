#mvn clean verify -Dtags="@CWorkflow_04" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Old
Feature: Close Case Not Fraud Action From Status

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_101
  Scenario Outline: Close Case Not Fraud Action From Under Investigation
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I clear all fields at All Cases
    And I am providing and submitting a search criteria on All Cases:
    | field                | value        |
    | Created Between From | 01/01/2010   |
    | Active/Inactive      | Active       |
    | Status               | <fromStatus> |
    And I click on search at All Cases
    And I open first not locked case on All Cases Page
    And I chose key action "<keyAction>" from the Case Details Page
    And I verify the list of Case reasons in Case Details:
     | Data/Indicator       |
     | Low Priority         |
     | No Interest          |
     | Not Actionable       |
     | Withdraw/Denied Claim|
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
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "<type>" Audit Log
    And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
    And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | type  | fromStatus           | toStatus              | keyAction | reason        | comment             |
      | Case  | Under Investigation  | Closed Non-Suspicious | Close     | Low Priority  | Automatic Test      |