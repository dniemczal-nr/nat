#mvn clean verify -Dtags="@AWorkflow_25" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true



@PnC
@AWorkflow
@AddNote
Feature: Add Note - Adding note to alert

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"


  @AWorkflow_25
  Scenario Outline: Add Note - Adding note to alert - MA
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I am searching default alerts
    And I check more then one not lock alert on all alerts page
    And I perform mass action "<action>" on All Alerts Page
    And I wait for Add Note dialog to be visible
    And I enter note less then max chars to alert
    And I click on Save button on Note dialog box
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    And I check more then one not lock alert on all alerts page
    And I perform mass action "<action>" on All Alerts Page
    And I wait for Add Note dialog to be visible
    And I add note more then max chars to alert
    And I click on Save button on Note dialog box
    Then Error validation prompt is displayed on All Alert Page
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
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field performed by "<performedBy>" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    And I assert field comment "<comment>" saved in "Alert" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    When I am on Main Menu
    Then I am logging out

    Examples:
      | keyAction   | reason      | path                   | comment    | performedBy              | action |
      | Add Note    | Other       | Group Work->All Alerts | Added note | Motor Claim Investigator | note   |
