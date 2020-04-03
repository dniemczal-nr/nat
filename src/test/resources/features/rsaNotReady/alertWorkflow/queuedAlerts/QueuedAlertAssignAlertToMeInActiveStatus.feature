#mvn clean verify -Dtags="@AWorkflow_19" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@Queued
@AssignToMe
Feature: Investigator assign queued alert to him

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @AWorkflow_19
  Scenario Outline: Assign Alert to Me in Any active statuses on Alert Details Page from Queued Alerts - KA
    When I click on Queued Claim Alerts tab
    And I open first not locked alert in status "<fromStatus>" on Queued Alerts
    And I chose key action "<keyAction>" from the Alert Details Page
    And Success prompt is displayed on Any Page
    And I save date to CommonContainer
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
    And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
    And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    And I am on Main Menu
    And I am logging out

    Examples:
      | type  | fromStatus | toStatus | keyAction       | comment               | reason          |
      | Alert | New        | Triage   | Assign to Me    | from Queue for Triage | Triage required |

  @AWorkflow_19_1
  Scenario Outline: Assign Alert to Me in Any active statuses on Alert Details Page from Queued Alerts - KA
    When I click on Queued Claim Alerts tab
    And I Assign alert in status "<fromStatus>" to me on Queued Alert Page
    And Success prompt is displayed on Any Page
    And I save date to CommonContainer
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
    And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
    And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    And I am on Main Menu
    And I am logging out

    Examples:
      | type  | fromStatus | toStatus | keyAction       | comment               | reason          |
      | Alert | New        | Triage   | Assign to Me    | from Queue for Triage | Triage required |

