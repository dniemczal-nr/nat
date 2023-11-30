@all
@cdd_odd
@P1
@CDD_ReplacementContainer
Feature: [CDD][P1][DNBPLATMIG-2463] CDD ODD - Replacement Container

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-2463
  Scenario: Alternative Identifier: should not be pre filled from last created case by Alert to Link to new case - CDD Alerts tab
    When I click on tab with label: "CDD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I enter value: "123456789" to text field: "ALTERNATE_CASE_ID"
    And I select value: "Wolfgang Edmund Lillemork, AB Number: BA86764" from tokenized list with name: "DNB_AML_CreateCase_ReportingEmployeeAB"
    And I click button with label: "Save"
    And I logout from application

  @DNBPLATMIG-2463
  Scenario: Alternative Identifier: should not be pre filled from last created case by Alert to Link to new case - ODD Alerts tab
    When I click on tab with label: "ODD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    Then I do not see value: "Alternative identifier" in field: "ALTERNATE_CASE_ID"
    And I click button with label: "Cancel"
    And I logout from application
