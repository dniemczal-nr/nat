#mvn clean verify -Dtags="@AWorkflow_08" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true



@PnC
@AWorkflow
@Reopen
Feature: Alert Workflow - Re-open Action from status

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @AWorkflow_08
  Scenario Outline: Re-open Action from <fromStatus> status
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Inactive     |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I am searching default alerts
    And I open first not locked alert on All Alerts Page
    And I save Alert ID from alert details page
    And I chose key action "<keyAction>" from the Alert Details Page
    And I verify the list of Alert reasons in Alerts Details:
      |   More investigation required    |
      |   Other                          |
      |   Tipoff                         |
    And I choose option "<reason>" from select in Alert Reason dropdown
    And I add default comment to Alert Reason key action
    And I perform key action after verification
    And Success prompt is displayed on Any Page
    And I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for alert with ID "alertid" on all alerts page
    And I open first alert in All Alerts Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    And I assert default field comment saved in "Alert" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "Alert" Audit Log
    And I assert field status from "<fromStatus>" saved in "Alert" Audit Log
    And I assert field to status "<toStatus>"saved in "Alert" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus              | toStatus      | keyAction | reason | path                   |
      | Closed Fraud            | In Progress   | Re-Open   | Other  | Group Work->All Alerts |
      | Closed Not Fraud        | In Progress   | Re-Open   | Other  | Group Work->All Alerts |
      | Closed Not Investigated | In Progress   | Re-Open   | Other  | Group Work->All Alerts |
      #| Linked Closed Fraud     | In Progress   | Re-Open   | Other  | Group Work->All Alerts |
      #| Linked Closed Not Fraud | In Progress   | Re-Open   | Other  | Group Work->All Alerts |