@ignore
@REVIEW_ME
@all
@wlm
@P3
@ScreenConfiguration
Feature: [WLM][P3] General alert screen search configuration

  Background:
    Given I open environment

  @DNBPLATMIG-198
  Scenario:  Test for list of the configured columns for the Search Result section in All Alert screen
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I see column: "Currency" in section: "Matching Alerts"
    And I see column: "Amount" in section: "Matching Alerts"
    And I select menu option: "Logout" to call screen
    Then I am on login page

  @DNBPLATMIG-198
  Scenario:  Test for list of the configured columns for the Search Result section in My Alert screen
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I see page with title: "EIM: My Alert"
    And I select View with name: "Watch List Manager"
    And I see column: "Currency" in section: "My Alerts"
    And I see column: "Amount" in section: "My Alerts"
    And I select menu option: "Logout" to call screen
    Then I am on login page
    