#mvn clean verify -Dtags="@AWorkflow_39" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@SendNotification
Feature: Send Notification

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @AWorkflow_39
  Scenario Outline: Send Notification - MA
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I am searching default alerts
    And I check more then one not lock alert on all alerts page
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
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field performed by "<performedBy>" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    And I assert field comment "<comment>" saved in "Alert" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    #    second alert
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for alert with ID "alert_2" on all alerts page
    And I open first alert in All Alerts Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field performed by "<performedBy>" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    And I assert field comment "<comment>" saved in "Alert" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    When I am on Main Menu
    Then I am logging out

    Examples:
      | keyAction         | reason                  | path                   | comment    | performedBy              |
      | Send Notification | Communication required  | Group Work->All Alerts | -          | Motor Claim Investigator |
