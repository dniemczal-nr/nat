@all
@screen
@P2
@SearchAlerts_Screen
Feature: [BASE][P2] Screen Common - Search Alerts

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to

  @DNBPLATMIG-2957
  @DNBPLATMIG-2712
  Scenario: [DNBPLATMIG-2957][DNBPLATMIG-2712] Check all alerts search criteria
    When I enter value: "%admin%" to text field: "AllAlerts.ASSIGNED_TO"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I click button with label: "Search"
    And I wait for end of the processing
    And I see at least: "1" rows in section name: "Matching Alerts"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I enter value: "01/09/2011" to text field: "CLOSED_ON_TIMESTAMP_FROM"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I see at least: "1" rows in section name: "Matching Alerts"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select current date for field: "Alert Closed Between To Calendar Control"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I see at least: "1" rows in section name: "Matching Alerts"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "* " to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I see at least: "1" rows in section name: "Matching Alerts"
    And I logout from application

  @DNBPLATMIG-3025
  Scenario Outline: [AC S1][DNBPLATMIG-3025] Check all alerts search criteria
    When I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<priority>" from dropdown list with name: "PRIORITY"
    And I click button with label: "Search"
    Then I see at least: "1" rows in section name: "Matching Alerts"
    And I see value: "<priority>" in field: "PRIORITY" in row: "1" in section name: "Matching Alerts"
    And I logout from application

    Examples:
      | priority |
      | 1_High   |
      | 2_Medium |
      | 3_Low    |