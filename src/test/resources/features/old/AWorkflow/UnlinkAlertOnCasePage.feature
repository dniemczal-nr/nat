#mvn clean verify -Dtags="@AWorkflow_17" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Old
Feature: Unlink Alert from case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @AWorkflow_117
  Scenario Outline: Investigator unlink alert from case by using case page
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
      | Status          | Linked       |
    And I am searching default alerts
    And I open first not locked alert on All Alerts Page
    And I go to linked case to the alert from Alert Details
    And I click on Entities Icon
    And I click on Current Alerts Tab
    And I save Alert ID that is first listed on Current Alerts Page
    And I click on Unlink icon on first listed alert
    And I add default comment to Alert Reason key action
    And I click on save button on Alert Reason key action
    And I save date to CommonContainer
    And Success prompt is displayed on Any Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field                      | value        |
      | Alert ID                   | saved        |
      | Created Between From       | 01/01/2010   |
      | Active/Inactive            | Active       |
    And I open first alert in All Alerts Page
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
      | type  | fromStatus | toStatus      | keyAction | reason                      |
      | Alert | Linked     | In Progress   | Unlink    | Alert no longer suspicious  |