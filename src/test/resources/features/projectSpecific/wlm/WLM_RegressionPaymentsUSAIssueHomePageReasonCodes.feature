@all
@wlm
@P1
@WLM_RegressionPaymentsHomePageReasonCodes

Feature: [WLM][P1][DNBPLATMIG-5057] WLM - Regression Payments USA issue Home Page reason codes

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-5057_1
  Scenario: Blocking alerts from WLM Payments tab
    When I click on tab with label: "WLM Payments"
    And I enter value: "New" to filter field: "Status"
    And I enter value: "WDR%" to filter field: "Alert Identifier"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "WLM Payments"
    And I select value: "Release" from dropdown list with name: "ACTION_CODE"
    Then I see following values in dropdown field
      | VALUE                          | DROPDOWN FIELD NAME |
      | Irrelevant alert, bad hit      | REASON_CODE         |
      | False match, but potential hit | REASON_CODE         |
      | Real hit                       | REASON_CODE         |
    When I select value: "Request Block" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    And I select value: "Block" from dropdown list with name: "ACTION_CODE"
    Then I see following values in dropdown field
      | VALUE                                                            | DROPDOWN FIELD NAME |
      | Positive/true sanction or embargo hit - transaction frozen       | REASON_CODE         |
      | No reply on request (from bank or customer)                      | REASON_CODE         |
      | Positive/true sanction or embargo hit                            | REASON_CODE         |
      | Not ruled out sanction or embargo hit                            | REASON_CODE         |
      | Manually inserted due to internal policy/compliance (other bank) | REASON_CODE         |
      | Manually inserted due to blocked payment (other bank)            | REASON_CODE         |
      | Other                                                            | REASON_CODE         |
  And I logout from application

  @DNBPLATMIG-5057_2
  Scenario Outline: Blocking alerts from All Alerts Page
    When I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I enter value: "WDR%" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I enter value: "<status>" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching"
    And I select value: "<action>" from dropdown list with name: "ACTION_CODE"
    Then I see following values in dropdown field
      | VALUE    | DROPDOWN FIELD NAME |
      | <value1> | REASON_CODE         |
      | <value2> | REASON_CODE         |
      | <value3> | REASON_CODE         |
    And I logout from application

    Examples:
      | status          | action  | value1                                                     | value2                                                           | value3                                                |
      | Block Requested | Block   | Positive/true sanction or embargo hit - transaction frozen | No reply on request (from bank or customer)                      | Positive/true sanction or embargo hit                 |
      | Block Requested | Block   | Not ruled out sanction or embargo hit                      | Manually inserted due to internal policy/compliance (other bank) | Manually inserted due to blocked payment (other bank) |
      | Block Requested | Block   | Other                                                      | Manually inserted due to internal policy/compliance (other bank) | Manually inserted due to blocked payment (other bank) |
      | New             | Release | Irrelevant alert, bad hit                                  | False match, but potential hit                                   | Real hit                                              |