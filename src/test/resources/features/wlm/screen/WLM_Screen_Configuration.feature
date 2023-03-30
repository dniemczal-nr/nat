@all
@wlm
@P3
@ScreenConfiguration
Feature: [WLM][P3] General alert screen search configuration

  Background:
    Given I open environment

  @DNBPLATMIG-198
  Scenario: Test for list of the configured columns for the Search Result section in All Alert screen
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I see column: "Currency" in section: "Matching WLM Alerts"
    And I see column: "Amount" in section: "Matching WLM Alerts"
    When I run test for following jira stories: "DNBPLATMIG-2900"
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select current date to
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
#    And I see part of value: "WLM" in field: " DOMAIN_NAME" in row: "1" in section: "Matching Alerts"
    And I clear step specific jiras
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-198
  Scenario:  Test for list of the configured columns for the Search Result section in My Alert screen
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I see page with title: "EIM: My Alert"
    And I select View with name: "Watch List Manager"
    And I see column: "Currency" in section: "My WLM Alerts"
    And I see column: "Amount" in section: "My WLM Alerts"
    And I open section with text: "Supplementary Attributes" if it is not opened
    Then I run test for following jira stories: "DNBPLATMIG-2906"
    And I see following values in dropdown field
      | VALUE                        | DROPDOWN FIELD NAME |
      | WLM                          | DOMAIN_ID           |
      | WLM – Employees              | DOMAIN_ID           |
      | WLM - Filtering Transactions | DOMAIN_ID           |
      | WLM - Sanctions & PEP        | DOMAIN_ID           |
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-2900"
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I clear step specific jiras
    And I logout from application
    Then I am on login page
