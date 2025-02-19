@all
@aml
@P2
@AMLClosureDateColumn
Feature: [EIM SCREENS] Add more information to column status closed

  Background:
    Given I open environment

  @DNBPLATMIG-6023
  Scenario: Send messages
    When I log into application by login: "admin" and password: "password"
    And I send "1" number of messages with name: "DNBPLATMIG-6023_message1.xml"
    And I send "1" number of messages with name: "DNBPLATMIG-6023_message2.xml"
    And I logout from application

  @DNBPLATMIG-6023
  Scenario: Workflow execution and display verification
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I open section with text: "Linked To" if it is not opened
    And I wait here for: "3" seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I enter value: "25701050000" to text field: "Alerts.CUSTOMER_SOURCE_REF_ID"
    And I select value: "EXTERNAL" from dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign To Me"
    And I select key action type: "Close"
    And I select first value from dropdown list with name: "REASON_CODE"
    And I enter value: "Autotest comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I assert that Alert status is "Closed"
    When I click on tab with label: "Alert Management"
    And I select value: "TO_CHAR(SYSDATE, 'DD/MM/YYYY')" from "DUAL" where "1=1"
    Then I see value: "[TO_CHAR(SYSDATE, 'DD/MM/YYYY')]" in text field: "CLOSED_ON"
    When I store value in field: "CLOSED_ON" under variable with name: "CLOSED_ON"
    And I type a value: "AML - External" to filter field with id: "Type/Sub-Type"
    Then I see value: "[CLOSED_ON]" in field: "CLOSURE_DATE" in the table