#mvn clean verify -Dtags="@AWorkflow_42" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true



@PnC
@Sanity_PNC
@AWorkflow
@AuditLog
Feature: Alert Workflow - Assign Alert in Any active statuses

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @AWorkflow_42
  Scenario: Assign Alert in Any active statuses - KA
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
    | field           | value        |
    | Active/Inactive | Active       |
    | Date From       | 01/01/2005   |
    And I am searching default alerts
    And I open first not locked alert on All Alerts Page
    And I click on Audit Log on Alert Detail section
    Then I assert that field "date" is displayed in Audit Log
    And I assert that field "action" is displayed in Audit Log
    And I assert that field "comment" is displayed in Audit Log
    And I assert that field "performed by" is displayed in Audit Log
    And I assert that field "from status" is displayed in Audit Log
    And I assert that field "to status" is displayed in Audit Log
    And I assert that field "reason" is displayed in Audit Log
    And I check is export button is displayed on Alert Log
    And I am on Main Menu
    And I am logging out
