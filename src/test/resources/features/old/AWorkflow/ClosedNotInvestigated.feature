#mvn clean verify -Dtags="@AWorkflow_107" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true



@Old
Feature: AlertWorkflow - Closed Not Investigated

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorsupervisor"

    @AWorkflow_107
    Scenario Outline: Assign Alert in Any active statuses - MA
      When I am on Main Menu
      And I open menu item: "<path>"
      And I am providing and submitting a search criteria on All Alerts:
        | field           | value        |
        | Active/Inactive | Active       |
        | Date From       | 01/01/2005   |
        | Status          | <fromStatus> |
      And I check more then one not lock alert on all alerts page
      And I perform mass action "<keyAction>" on All Alerts Page
      And I verify the list of Alert reasons in Alerts Details:
        |   No Interest                                  |
        |   SLA breach                                   |
      And I choose option "<reason>" from select in Alert Reason dropdown
      And I add default comment to Alert Reason key action
      And I perform key action after verification
      Then Success prompt is displayed on Any Page
#    first alert
      When I am on Main Menu
      And I open menu item: "<path>"
      And I am searching for alert with ID "alert_1" on all alerts page
      And I open first alert in All Alerts Page
      And I click on Audit Log on Alert Detail section
      And I sort the results of Audit Log by date
      And I wait for result of Audit Log to be visible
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
      And I wait for result of Audit Log to be visible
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
        | type  | fromStatus         | toStatus                  | keyAction                 | reason      | performedBy            | path                   |
        | Alert | New                | Closed Not Investigated   | Close Not Investigated    | SLA breach  | Motor Supervisor | Group Work->All Alerts |
#        | Awaiting Allocation| Closed Not Investigated   | Close Not Investigated    | SLA breach                     | Motor Supervisor | Group Work->All Alerts |