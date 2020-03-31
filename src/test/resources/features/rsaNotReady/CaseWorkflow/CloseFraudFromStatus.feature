#mvn clean verify -Dtags="@CWorkflow_08" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@CloseFraud
Feature: Suspicious Validated Action From Status

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"

  @CWorkflow_08
  Scenario Outline: Suspicious Validated Action From Under Investigation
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
      | Investigation complete (fraud confirmed) |
      | Other                                    |
    And I fill the rest of fraud options for Cases:
      | field                     | value               |
      | Reason                    | <reason>            |
      | Comment                   | <comment>           |
      | Category                  | Opportunistic       |
#      | Scenario Of Interest      | Exaggerated Injury  |
      | Subcategory               | Exaggerated claim   |
    And I perform key action after verification on Case Reason Page
    Then Success prompt is displayed on Any Page
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I clear all fields at All Cases
    And I am searching for case with ID "caseid" on all case page
    And I open first not locked case on All Cases Page
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<action>" saved in "Case" Audit Log
    And I assert field performed by "admin lastname" saved in "Case" Audit Log
    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I assert field status from "<fromStatus>" saved in "Case" Audit Log
    And I assert field to status "<toStatus>"saved in "Case" Audit Log
    And I assert field comment "<comment>" saved in "Case" Audit Log
#    Date difference need to add time fix or take date from somewhere ?! or just date
#    And I assert field date with dated added to comment at moment of action performed saved in "Case" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus           | toStatus     | keyAction   | reason  | comment             | action        |
      | Under Investigation  | Closed Fraud | Close Fraud | Other   | Automatic Test      | Close (Fraud) |