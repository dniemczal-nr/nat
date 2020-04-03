#mvn clean verify -Dtags="@AWorkflow_01" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true



@PnC
@AWorkflow
@Assign
Feature: Alert Workflow - Assign Alert in Any active statuses

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @AWorkflow_01
  Scenario Outline: Assign Alert in Any active statuses - KA
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
    | field           | value        |
    | Active/Inactive | Active       |
    | Date From       | 01/01/2005   |
    | Status          | <fromStatus> |
    And I open first not locked alert on All Alerts Page
    And I chose key action "<keyAction>" from the Alert Details Page
    And I search for user "admin lastname" on Assign Alert Screen
    And I verify the list of Alert reasons in Alerts Details:
      |   Alert ready for treatment                    |
      |   Other                                        |
      |   Re-assign in absence                         |
    And I assign user to it with reason "<reason>" on Assign Alert Screen
    And Success prompt is displayed on Any Page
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
      | fromStatus | toStatus | keyAction | reason |
      | New        | Triage   | Assign    | Other  |

  @AWorkflow_02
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
    And I search for user "admin lastname" on Assign Alert Screen
    And I verify the list of Alert reasons in Alerts Details:
      |   Alert ready for treatment                    |
      |   Other                                        |
      |   Re-assign in absence                         |
    And I assign user to it with reason "<reason>" on Assign Alert Screen
    Then Success prompt is displayed on Any Page
    #    first alert
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for alert with ID "alert_1" on all alerts page
    And I open first alert in All Alerts Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field performed by "<performedBy>" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    And I assert default field comment saved in "Alert" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "Alert" Audit Log
    And I assert field status from "<fromStatus>" saved in "Alert" Audit Log
    And I assert field to status "<toStatus>"saved in "Alert" Audit Log
    #    second alert
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for alert with ID "alert_2" on all alerts page
    And I open first alert in All Alerts Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field performed by "<performedBy>" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    And I assert default field comment saved in "Alert" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "Alert" Audit Log
    And I assert field status from "<fromStatus>" saved in "Alert" Audit Log
    And I assert field to status "<toStatus>"saved in "Alert" Audit Log
    Then I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus | toStatus | keyAction | reason | performedBy              | path                   |
      | New        | Triage   | Assign    | Other  | Motor Claim Investigator | Group Work->All Alerts |
