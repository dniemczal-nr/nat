#mvn clean verify -Dtags="@AWorkflow_16" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@Queued
@CloseNotInvestigated
Feature: Investigator close queued alert without investigation

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorsupervisor"

  @AWorkflow_16
  Scenario Outline: Investigator close queued alert without investigation
    When I click on Queued Claim Alerts tab
    And I check more then one not lock alert on Queued Alert Home page
    And I perform mass action "Close Not Investigated" on All Alerts Page
#    And I verify the list of Alert reasons in Alerts Details:
#      | Closed not fully investigated |
#      | SLA breach                    |
    And I am providing and submitting criteria on Close Not Investigated action:
      | field        | value                   |
      | Reason       | SLA breach              |
      | Comment      | Just some nice comment  |
    And I click on save button on Close Not Investigated action
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    #first
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alert with ID "alert_1" on all alerts page
    And I open first alert in All Alerts Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field performed by "<performedBy>" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    #second
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alert with ID "alert_2" on all alerts page
    And I open first alert in All Alerts Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field performed by "<performedBy>" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    And I am on Main Menu
    And I am logging out

    Examples:
      | type  | keyAction              | reason     | performedBy              |
      | Alert | Close Not Investigated | SLA breach | Motor Supervisor         |
