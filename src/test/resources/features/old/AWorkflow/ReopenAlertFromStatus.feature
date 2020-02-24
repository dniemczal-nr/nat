#mvn clean verify -Dtags="@AWorkflow_08" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true



@Old
Feature: Alert Workflow - Re-open Action from status

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

    @AWorkflow_137
    Scenario Outline: Re-open Action from Closed Not Fraud status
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
      And I am on Main Menu
      And I open menu item: "<path>"
      And I am searching for alert with ID "alertid" on all alerts page
      And I open first alert in All Alerts Page
      And I click on Audit Log on Alert Detail section
      And I sort the results of Audit Log by date
      And I wait for result of Audit Log to be visible
      Then I assert field action "<keyAction>" saved in "<type>" Audit Log
      And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
      And I assert field reason "<reason>" saved in "<type>" Audit Log
      And I assert default field comment saved in "<type>" Audit Log
      And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
      And I assert field to status "<toStatus>"saved in "<type>" Audit Log
      And I am on Main Menu
      And I am logging out

      Examples:
        | type  | fromStatus              | toStatus      | keyAction | reason | path                   |
        | Alert | Closed Not Investigated | In Progress   | Re-Open   | Other  | Group Work->All Alerts |

  @AWorkflow_138
  Scenario Outline: Re-open Action from Closed Not Fraud status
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
    And I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for alert with ID "alertid" on all alerts page
    And I open first alert in All Alerts Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert default field comment saved in "<type>" Audit Log
    And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
    And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | type  | fromStatus            | toStatus      | keyAction | reason | path                   |
      | Alert | Closed Non-Suspicious | In Progress   | Re-Open   | Other  | Group Work->All Alerts |

  @AWorkflow_139
  Scenario Outline: Re-open Action from Closed Fraud status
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
    And I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for alert with ID "alertid" on all alerts page
    And I open first alert in All Alerts Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert default field comment saved in "<type>" Audit Log
    And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
    And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | type   | fromStatus        | toStatus      | keyAction | reason | path                   |
      | Alert  | Closed Suspicious | In Progress   | Re-Open   | Other  | Group Work->All Alerts |


