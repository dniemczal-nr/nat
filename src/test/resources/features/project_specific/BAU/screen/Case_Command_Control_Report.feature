@all
@common
@P2
@CaseCommandControlBAU
Feature: [BAU][P2] Case Command and Control

  Background:
    Given I open environment

  @DNBES-8
  Scenario: Case Screen - Additional columns in Command and Control report for Cases
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Command And Control->Report Builder" to call screen
    And I select value: "AML" from dropdown list with name: "CHANNEL_ID"
    And I select value: "Cases" from dropdown list with name: "DATASOURCE_ID"
    And I select value: "Count of Cases" from dropdown list with name: "METRIC_ID"
    And I click button with label: "Plot"
    And I click on tab with label: "Detailed View"
    And I see following headers in table in section
      | HEADER NAME                                 | SECTION NAME  |
      | Case ID                                     | Detailed View |
      | Sub Type                                    | Detailed View |
      | Creation Date                               | Detailed View |
      | Case Status                                 | Detailed View |
      | Case Name                                   | Detailed View |
      | Closed Date                                 | Detailed View |
      | Case Status                                 | Detailed View |
      | Assigned To                                 | Detailed View |
      | Business Area                               | Detailed View |
      | Altinn Timestamp                            | Detailed View |
      | Implicated                                  | Detailed View |
      | The sender of MT/alert to AML Investigation | Detailed View |
    And I logout from application

  @DNBES-8
  Scenario: Case Screen - Additional columns in Command and Control Configuration report for Cases

    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Command And Control->Configuration" to call screen
    And I click on link with text: "AML"
    And I click on tab with label: "Data Sources"
    And I click on link with text: "Cases"
    And I click on tab with label: "Fields"
    And I see following headers in table in section
      | HEADER NAME      | SECTION NAME |
      | Altinn Timestamp | Fields       |
      | Assigned To      | Fields       |
      | Business Area    | Fields       |
      | Case ID          | Fields       |
      | Case Name        | Fields       |
    And I go to next page
    And I see following headers in table in section
      | HEADER NAME   | SECTION NAME |
      | Case Status   | Fields       |
      | Closed Date   | Fields       |
      | Creation Date | Fields       |
      | Implicated    | Fields       |
    And I go to next page
    And I see following headers in table in section
      | HEADER NAME                                 | SECTION NAME |
      | Sub Type                                    | Fields       |
      | The sender of MT/alert to AML Investigation | Fields       |
    And I logout from application
