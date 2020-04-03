#mvn clean verify -Dtags="@AWorkflow_17" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@Queued
@Assign
Feature: Investigator assign queued alert to user

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @AWorkflow_17
  Scenario Outline: Assign Alert in Any active statuses on Alert Details Page from Queued Alerts - KA
    When I click on Queued Claim Alerts tab
    And I open first not locked alert in status "<fromStatus>" on Queued Alerts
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
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert default field comment saved in "<type>" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "<type>" Audit Log
    And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
    And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | type  | fromStatus | toStatus | keyAction | reason |
      | Alert | New        | Triage   | Assign    | Other  |

  @AWorkflow_18
  Scenario Outline: Investigator assign alert to user - MA
    When I click on Queued Claim Alerts tab
    And I check more then one not lock alert in status "<fromStatus>" on Queued Alert Home page
    And I perform mass action "<keyAction>" on All Alerts Page
#    And I verify the list of Alert reasons in Alerts Details:
#      | Data/Indicator Issue |
#      | Low Priority         |
#      | No Interest          |
#      | Not Actionable       |
#      | Withdraw/Denied Claim|
#    steps for assign alert !!
    And I search for user "admin lastname" on Assign Alert Screen
    And I verify the list of Alert reasons in Alerts Details:
      |   Alert ready for treatment                    |
      |   Other                                        |
      |   Re-assign in absence                         |
    And I assign user to it with reason "<reason>" on Assign Alert Screen
#
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    #first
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
    And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
    And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    And I assert default field comment saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    #second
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
    And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
    And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    And I assert default field comment saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    And I am on Main Menu
    And I am logging out

    Examples:
      | type  | fromStatus | toStatus | keyAction | reason | performedBy              | path                   |
      | Alert | New        | Triage   | Assign    | Other  | Motor Claim Investigator | Group Work->All Alerts |
