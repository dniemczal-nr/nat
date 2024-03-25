@all
@wlm
@P1
@Wlm_CommandAndControlGroups

Feature: [BASE][P1] WLM Command and Control groups

  Background:
    Given I open environment

  @DNBPLATMIG-2369
  @DNBPLATMIG-2403
  @DNBPLATMIG-2672
  @DNBPLATMIG-2768
  @DNBPLATMIG-2769
  @DNBPLATMIG-2770
  Scenario: Validation for Command and Control for WLM
    When I log into application by login: "test_user_ccb_wlm" and password: "Password1"
    Then I see warning containing message: "Your privileges do not allow you to view this screen."
    Then I see menu option: "Command And Control->Report Builder"
    And I select menu option: "Command And Control->Report Builder" to call screen
    Then I select value: "WLM" from dropdown list with name: "CHANNEL_ID"
    And I select value: "Alerts" from dropdown list with name: "DATASOURCE_ID"
    And I select value: "Count of Alerts" from dropdown list with name: "METRIC_ID"
    And I click button with label: "Plot"
    And I click on tab with label: "Detailed View"
    Then I see value: "WLM - Sanctions & PEP" in field: "cell_field" in the table
    And I logout from application