@all
@common
@P2
@WLMScreenHistoricalAlerts
Feature: [WLM][P2] WLM Screen

  Background:
    Given I open environment

  @DNBPLATMIG-3084
  Scenario: WLM Screen - Controller with WLMBatch permission is not able to view WLM Historical alerts
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->WLM Historical Alerts" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM Norway " from dropdown list with name: "ORGUNIT_ID"
    And I click button with label: "Search"
    And I see value: "WLM Norway " in field: " ORGUNIT_ID" in row: "1" in section: "Matching WLM Alerts"
    And I logout from application
