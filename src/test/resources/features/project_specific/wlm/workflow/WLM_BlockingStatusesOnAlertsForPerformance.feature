@wlm
@P2
@WLM_BlockingStatusesOnAlertsForPerf
Feature: [WLM][P2] Processing - Single Lookup

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-34
  Scenario Outline: [WLM][P2] Test to create test user for below scenarios
    When I perform block action on alert "<times>" times with reason: "<reason>"

    Examples:
      | times | reason                                                     |
      | 1162  | Positive/true sanction or embargo hit - transaction frozen |
#      | 2495  | Positive/true sanction or embargo hit                      |
#      | 2500  | Not ruled out sanction or embargo hit                      |
#      | 2495  | Manually inserted due to blocked payment (other bank)      |