#mvn clean verify -Dtags="@AWorkflow_03" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true



@PnC
@AWorkflow
@AssignToMe
Feature: Alert Workflow - Assign To Me alert in status

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

    @AWorkflow_03
  Scenario Outline: Assign To Me alert in New status
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I open first not locked alert on All Alerts Page
    And I click on "<keyAction>" key action on Alert Details
    And I save date to CommonContainer
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Alert" Audit Log
    And I assert field status from "<fromStatus>" saved in "Alert" Audit Log
    And I assert field to status "<toStatus>"saved in "Alert" Audit Log
    And I assert field comment "<comment>" saved in "Alert" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus | toStatus | keyAction       | comment               | reason          |
      | New        | Triage   | Assign to Me    | from Queue for Triage | Triage required |


  @AWorkflow_04
  Scenario Outline: Assign To Me alert in Awaiting Allocation
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I open first not locked alert on All Alerts Page
    And I click on "<keyAction>" key action on Alert Details
    And I save date to CommonContainer
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Alert" Audit Log
    And I assert field status from "<fromStatus>" saved in "Alert" Audit Log
    And I assert field to status "<toStatus>"saved in "Alert" Audit Log
    And I assert field comment "<comment>" saved in "Alert" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus          | toStatus      | keyAction       | comment                            | reason                 |
      | Awaiting Allocation | In Progress   | Assign to Me    | from Queue for Investigation       | Investigation required |


