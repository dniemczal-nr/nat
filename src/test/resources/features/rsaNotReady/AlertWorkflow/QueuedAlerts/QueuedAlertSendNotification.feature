#mvn clean verify -Dtags="@AWorkflow20" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true



@PnC
@AWorkflow
@Queued
@SendNotification
Feature: Send Notification

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @AWorkflow_20
  Scenario Outline: Send Notification - MA
    When I click on Queued Claim Alerts tab
#    And I check more then one not lock alert on all alerts page
    And I check more then one not lock alert on Queued Alert Home page
    And I perform mass action "send notification" on All Alerts Page
    And I search for user "admin lastname" on Assign Alert Screen
    And I fill text field with default text on Notification Page
    And I send notification for selected user on selected alerts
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
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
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
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    When I am on Main Menu
    Then I am logging out

    Examples:
      | type  | keyAction         | reason                  | path                   | comment    | performedBy              |
      | Alert | Send Notification | Communication required  | Group Work->All Alerts | -          | Motor Claim Investigator |
