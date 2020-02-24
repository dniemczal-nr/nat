#mvn clean verify -Dtags="@AWorkflow_106" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true



@Old
Feature: Alert Workflow - Close(Fraud) Action from status

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

    @AWorkflow_106
  Scenario Outline: Close(Fraud) Action from In Progress status
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I open first not locked alert on All Alerts Page
    And I save Alert ID from alert details page
    And I click on "<keyAction>" key action on Alert Details
    And I verify the list of Alert reasons in Alerts Details:
      | Claim Denied            |
      | Claim Withdraw          |
      | Investigation Completed |
    And I fill the rest of fraud options:
      | field        | value             |
      | Reason       | <reason>          |
      | Comment      | <comment>         |
      | Category     | Exaggerated Injury|
#      | Sub-Category | Falsified loss    |
      | Risk         | High              |
      | Action Taken | Yes               |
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
    And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
    And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    And I am on Main Menu
    And I am logging out

    Examples:
      | type  | fromStatus    | toStatus            | keyAction               |  reason           | comment   | path                    |
      | Alert | In Progress   | Closed Suspicious   | Suspicion Validated     |  Claim Denied     | default   | Group Work->All Alerts  |