@all
@common
@P1
@Command_and_Control_Builder
Feature: [CDD][P1] Command and Control groups

  Background:
    Given I open environment

  @DNBPLATMIG-2369
  @DNBPLATMIG-2403
  @DNBPLATMIG-2672
  @DNBPLATMIG-2768
  @DNBPLATMIG-2769
  @DNBPLATMIG-2770
  Scenario: CDD Command and Control groups
    When I log into application by login: "test_user_ccb_cdd" and password: "Password1"
    Then I see warning containing message: "Your privileges do not allow you to view this screen."
    Then I see menu option: "Command And Control->Report Builder"
    And I select menu option: "Command And Control->Report Builder" to call screen
    Then I select value: "CDD - Customer Acceptance" from dropdown list with name: "CHANNEL_ID" in popup section
    And I select value: "Alerts" from dropdown list with name: "DATASOURCE_ID" in popup section
    And I select value: "Count of Alerts" from dropdown list with name: "METRIC_ID" in popup section
    And I click button with label: "Plot"
    And I click on tab with label: "Detailed View"
    Then I see value: "CDD - Customer Acceptance" in row: "1" in field with header: "cell_field_1270" in section name: "Detailed View"
    And I logout from application
    Then I am on login page


  @DNBPLATMIG-2369
  @DNBPLATMIG-2403
  @DNBPLATMIG-2672
  @DNBPLATMIG-2768
  @DNBPLATMIG-2769
  @DNBPLATMIG-2770
  Scenario: ODD Command and Control groups
    When I log into application by login: "test_user_ccb_odd" and password: "Password1"
    Then I see warning containing message: "Your privileges do not allow you to view this screen."
    Then I see menu option: "Command And Control->Report Builder"
    And I select menu option: "Command And Control->Report Builder" to call screen
    Then I select value: "CDD - ODD" from dropdown list with name: "CHANNEL_ID" in popup section
    And I select value: "Alerts" from dropdown list with name: "DATASOURCE_ID" in popup section
    And I select value: "Count of Alerts" from dropdown list with name: "METRIC_ID" in popup section
    And I click button with label: "Plot"
    And I click on tab with label: "Detailed View"
    Then I see value: "CDD - ODD" in row: "1" in field with header: "cell_field_1270" in section name: "Detailed View"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2369
  @DNBPLATMIG-2403
  @DNBPLATMIG-2672
  @DNBPLATMIG-2768
  @DNBPLATMIG-2769
  @DNBPLATMIG-2770
  Scenario: WLM Command and Control groups
    When I log into application by login: "test_user_ccb_wdd" and password: "Password1"
    Then I see warning containing message: "Your privileges do not allow you to view this screen."
    Then I see menu option: "Command And Control->Report Builder"
    And I select menu option: "Command And Control->Report Builder" to call screen
    Then I select value: "WLM" from dropdown list with name: "CHANNEL_ID" in popup section
    And I select value: "Alerts" from dropdown list with name: "DATASOURCE_ID" in popup section
    And I select value: "Count of Alerts" from dropdown list with name: "METRIC_ID" in popup section
    And I click button with label: "Plot"
    And I click on tab with label: "Detailed View"
    Then I see value: "WLM - Sanctions & PEP" in row: "1" in field with header: "cell_field_1270" in section name: "Detailed View"
    And I logout from application
    Then I am on login page
