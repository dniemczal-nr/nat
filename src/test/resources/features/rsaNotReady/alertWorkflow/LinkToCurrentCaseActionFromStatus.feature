#mvn clean verify -Dtags="@AWorkflow_12" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@LinkToCase
Feature: AlertWorkflow - Link to Current Case Action from status

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

    @AWorkflow_09
    Scenario Outline: Link to Current Case Action from status - KA
      When I am on Main Menu
      And I open menu item: "Group Work->All Cases"
      And I am providing and submitting a search criteria on All Cases:
        | field           | value                 |
        | Date From       | 01/01/2010            |
        | Active/Inactive | Active                |
        | Status          | Under Investigation   |
      And I open first not locked case on All Cases Page
      And I am on Main Menu
      And I open menu item: "Group Work->All Alerts"
      And I am providing and submitting a search criteria on All Alerts:
        | field           | value        |
        | Active/Inactive | Active       |
        | Status          | <fromStatus> |
        | Date From       | 01/01/2005   |
      And I open first not locked alert on All Alerts Page
      And I save Alert ID from alert details page
      And I chose key action "<keyAction>" from the Alert Details Page
      And I verify the list of Alert reasons in Alerts Details:
        |   Doubt present                                |
        |   Geographical grouping                        |
        |   Network grouping                             |
        |   Regrouping of Alerts                         |
        |   Similar Modus Operandi                       |
      And I choose option "<reason>" from Reason dropdown on Alert Action Screen
      And I add default comment to Alert Reason key action
      And I perform key action after verification
      Then Success prompt is displayed on Any Page
#      does not assign the user that performed the action
#      And I assert assigned to field in Case Page "Motor Claim Investigator"
      And I am on Main Menu
      And I open menu item: "Group Work->All Alerts"
      And I am searching for alert with ID "alertid" on all alerts page
      And I open first alert in All Alerts Page
      And I click on Audit Log on Alert Detail section
      And I sort the results of Audit Log by date
      And I wait for result of Audit Log to be visible
      Then I assert field action "<keyAction>" saved in "<type>" Audit Log
      And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
      And I assert field reason "<reason>" saved in "<type>" Audit Log
      And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
      And I assert field to status "<toStatus>"saved in "<type>" Audit Log
      And I assert default field comment saved in "<type>" Audit Log
      And I assert date from Audit Log with date saved to temporary container
      And I am on Main Menu
      And I am logging out

      Examples:
        | type  | fromStatus | toStatus | keyAction            | reason        | fromStatusAudit   |
        | Alert | In Progress| Linked   | Link to Current Case | Doubt present | Link to New Case  |

    @AWorkflow_11
    Scenario Outline: Link to Current Case Action from in progress - MA
      When I am on Main Menu
      And I open menu item: "Group Work->All Cases"
      And I am providing and submitting a search criteria on All Cases:
        | field           | value                 |
        | Date From       | 01/01/2010            |
        | Active/Inactive | Active                |
        | Status          | Under Investigation   |
      And I open first not locked case on All Cases Page
      And I am on Main Menu
      And I open menu item: "<path>"
      And I am providing and submitting a search criteria on All Alerts:
        | field           | value        |
        | Active/Inactive | Active       |
        | Status          | In Progress  |
        | Date From       | 01/01/2005   |
      And I check more then one not lock alert on all alerts page
      And I perform mass action "<keyAction>" on All Alerts Page
      And I verify the list of Alert reasons in Alerts Details:
        |   Doubt Present                                |
        |   Geographical grouping                        |
        |   Network grouping                             |
        |   Regrouping of Alerts                         |
        |   Similar Modus Operandi                       |
      And I choose option "<reason>" from select in Alert Reason dropdown
      And I add default comment to Alert Reason key action
      And I perform key action after verification
      Then Success prompt is displayed on Any Page
#      And I assert assigned to field in Case Page "Motor Claim Investigator"
#    first alert
      When I am on Main Menu
      And I open menu item: "<path>"
      And I am searching for alert with ID "alert_1" on all alerts page
      And I open first alert in All Alerts Page
      And I click on Audit Log on Alert Detail section
      And I sort the results of Audit Log by date
      Then I assert field action "<keyAction>" saved in "<type>" Audit Log
      And I assert field performed by "<performedBy>" saved in "<type>" Audit Log
      And I assert field reason "<reason>" saved in "<type>" Audit Log
      And I assert default field comment saved in "<type>" Audit Log
      And I assert field date with dated added to comment at moment of action saved in "<type>" Audit Log
      And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
      And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    #    second alert
      When I am on Main Menu
      And I open menu item: "<path>"
      And I am searching for alert with ID "alert_2" on all alerts page
      And I open first alert in All Alerts Page
      And I click on Audit Log on Alert Detail section
      And I sort the results of Audit Log by date
      Then I assert field action "<keyAction>" saved in "<type>" Audit Log
      And I assert field performed by "<performedBy>" saved in "<type>" Audit Log
      And I assert field reason "<reason>" saved in "<type>" Audit Log
      And I assert default field comment saved in "<type>" Audit Log
      And I assert field date with dated added to comment at moment of action saved in "<type>" Audit Log
      And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
      And I assert field to status "<toStatus>"saved in "<type>" Audit Log
      Then I am on Main Menu
      And I am logging out

      Examples:
        | type  | fromStatus   | toStatus | keyAction            | reason        | performedBy              | path                   |
        | Alert | In Progress  | Linked   | Link to current Case | Doubt Present | Motor Claim Investigator | Group Work->All Alerts |
