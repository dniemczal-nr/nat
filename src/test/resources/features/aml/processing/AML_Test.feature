@ignore
@common
@P2
@Test13

  ##### DRAFT FOR CREATING FEATURE FILES. READY FEATURES ARE MIGRATED FROM HERE ####

Feature: [BASE][P1][DNBPLATMIG-34] Login verification

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-34
  @DNBPLATMIG-test
  #Scenario: A test for NetReveal Login
    #When I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    #And I maximize Search My Alerts section

  @alamakota
    #DNBPLATMIG-5057
  Scenario: Home Page
    When I click on tab with label: "WLM Payments"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "WLM Payments"
    And I select value: "Release" from dropdown list with name: "workflowActionId"
    Then I see following values in dropdown field
      | VALUE                          | DROPDOWN FIELD NAME |
      | Irrelevant alert, bad hit      | workflowReasonCode  |
      | False match, but potential hit | workflowReasonCode  |
      | Real hit                       | workflowReasonCode  |
    When I select value: "Request Block" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    And I select value: "Block" from dropdown list with name: "workflowActionId"
    Then I see following values in dropdown field
      | VALUE                                                            | DROPDOWN FIELD NAME |
      | Positive/true sanction or embargo hit - transaction frozen       | workflowReasonCode  |
      | No reply on request (from bank or customer)                      | workflowReasonCode  |
      | Positive/true sanction or embargo hit                            | workflowReasonCode  |
      | Not ruled out sanction or embargo hit                            | workflowReasonCode  |
      | Manually inserted due to internal policy/compliance (other bank) | workflowReasonCode  |
      | Manually inserted due to blocked payment (other bank)            | workflowReasonCode  |
      | Other                                                            | workflowReasonCode  |

  Scenario Outline: Group Work
    When I select menu option: "Group Work->All Alerts" to call screen
    And I enter value: "WDR%" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I enter value: "<status>" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I select value: "<action>" from dropdown list with name: "workflowActionId"
    Then I see following values in dropdown field
      | VALUE    | DROPDOWN FIELD NAME |
      | <value1> | workflowReasonCode  |
      | <value2> | workflowReasonCode  |
      | <value3> | workflowReasonCode  |

    Examples:
      | status          | action  | value1                                                     | value2                                                           | value3                                                |
      | Block Requested | Block   | Positive/true sanction or embargo hit - transaction frozen | No reply on request (from bank or customer)                      | Positive/true sanction or embargo hit                 |
      | Block Requested | Block   | Not ruled out sanction or embargo hit                      | Manually inserted due to internal policy/compliance (other bank) | Manually inserted due to blocked payment (other bank) |
      | Block Requested | Block   | Other                                                      | Manually inserted due to internal policy/compliance (other bank) | Manually inserted due to blocked payment (other bank) |
      | New             | Release | Irrelevant alert, bad hit                                  | False match, but potential hit                                   | Real hit                                              |