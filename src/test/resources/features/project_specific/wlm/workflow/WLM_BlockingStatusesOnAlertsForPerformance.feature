@wlm
@P2
@SingleLookupWLMAlerts
Feature: [WLM][P2] Processing - Single Lookup

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario Outline: [WLM][P2] Test to create test user for below scenarios
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "WLM Payments"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "WLM Payments"
    And I select value: "Request Block" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    And I select value: "Block" from dropdown list with name: "workflowActionId"
    And I select value: "<reason>" from dropdown list with name: "workflowReasonCode"
    And I click button with label: "Perform"
    And I click button with label: "Save"
    And I logout from application

    Examples:
      | reason                                                     |
      | Positive/true sanction or embargo hit - transaction frozen |
      | Positive/true sanction or embargo hit                      |
      | Not ruled out sanction or embargo hit                      |
      | Manually inserted due to blocked payment (other bank)      |


  @DNBPLATMIG-34
  Scenario: [WLM][P2] Test to create test user for below scenarios
    When I log into application by login: "admin" and password: "password"
    And I click on tab: "WLM Payments"
    And I click on value in row 1 in status:"New"
    And I select value: "Request Block" from dropdown list with name: "workflowActionId"
    And I click button with name:"Perform"
    And I select value: "Block" from dropdown list with name: "workflowActionId"
    And I select value: "" from dropdown list with name: "workflowReasonCode"
    And I click button with name:"Perform"
    And I click button with name: "Save"
    And I logout from application


  @DNBPLATMIG-34
  Scenario: [WLM][P2] Test to create test user for below scenarios
    When I log into application by login: "admin" and password: "password"
    And I click on tab: "WLM Payments"
    And I click on value in row 1 in status:"New"
    And I select value: "Request Block" from dropdown list with name: "workflowActionId"
    And I click button with name:"Perform"
    And I select value: "Block" from dropdown list with name: "workflowActionId"
    And I select value: "" from dropdown list with name: "workflowReasonCode"
    And I click button with name:"Perform"
    And I click button with name: "Save"
    And I logout from application


  @DNBPLATMIG-34
  Scenario: [WLM][P2] Test to create test user for below scenarios
    When I log into application by login: "admin" and password: "password"
    And I click on tab: "WLM Payments"
    And I click on value in row 1 in status:"New"
    And I select value: "Request Block" from dropdown list with name: "workflowActionId"
    And I click button with name:"Perform"
    And I select value: "Block" from dropdown list with name: "workflowActionId"
    And I select value: "" from dropdown list with name: "workflowReasonCode"
    And I click button with name:"Perform"
    And I click button with name: "Save"
    And I logout from application