#mvn clean verify -Dtags="@AWorkflow_10" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@LinkToExistingCaseMA
Feature: Link alerts to an existing case MA

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @AWorkflow_10
  Scenario Outline: User link checked alerts to an existing case by MA
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Date From       | 01/01/2010   |
      | Active/Inactive | Active       |
      | Status          | In Progress  |
    And I check "2" not lock alert on all alerts page
    And I perform mass action "link to existing case" on All Alerts Page
    And I am providing and submitting a search criteria on Select Cases:
      | field                | value               |
      | Created between from | 01/01/2010          |
      | status select        | Under Investigation |
    And I select first not locked case on Select Cases Page
    And I verify the list of Alert reasons
      | Doubt Present |
      | Geographical grouping |
      | Network grouping |
      | Regrouping of Alerts |
      | Similar Modus Operandi |
    And I add default comment to Alert Reason key action
    And I click on save button on Alert Reason key action
    And Success prompt is displayed on Any Page
    #check first linked alert audit log
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alert with ID "alert_1" on all alerts page
    And I click on first alert listed on All Alerts page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field performed by "<performedBy>" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    #check second linked alert audit log
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alert with ID "alert_2" on all alerts page
    And I click on first alert listed on All Alerts page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field performed by "<performedBy>" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    #logout after all
    When I am on Main Menu
    Then I am logging out

    Examples:
      | keyAction             | reason        | comment        | performedBy              | type  |
      | Link to Existing Case | Doubt Present | Automatic Test | Motor Claim Investigator | alert |