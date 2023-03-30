@all
@common
@P2
@SearchScreenDetailsBAU
Feature: [BAU][P2] Search Screen Details

  Background:
    Given I open environment

  @DNBES-226
  Scenario: Search Screen Details - Change standard date for My Active Alerts
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I select View with name: "Generic"
    And I select value: "DATE_TIME_12" from "SELECT_CURRENT_DATE_MINUS_ONE_YEAR" where "1=1"
    And I see value: "[DATE_TIME_12]" in text field: "CREATION_TIMESTAMP_FROM"
    And I logout from application

  @DNBES-226
  Scenario: Search Screen Details - Change standard date for My Active Cases
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "My Work->My Cases->My Active Cases" to call screen
    And I select value: "DATE_TIME_12" from "SELECT_CURRENT_DATE_MINUS_ONE_YEAR" where "1=1"
    And I see value: "[DATE_TIME_12]" in text field: "CREATION_TIMESTAMP_FROM"
    And I logout from application


  @DNBES-226
  Scenario: Search Screen Details - Change standard date for All Alerts search screen
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I select value: "DATE_TIME_1" from "SELECT_CURRENT_DATE_MINUS_ONE_MONTH" where "1=1"
    And I see value: "[DATE_TIME_1]" in text field: "CREATION_TIMESTAMP_FROM"
    And I logout from application


  @DNBES-226
  Scenario: Search Screen Details - Change standard date for Alerts Dashboard search screen
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Dashboards->Alerts dashboards->Alerts Dashboard" to call screen
    And I select value: "DATE_TIME_1" from "SELECT_CURRENT_DATE_MINUS_ONE_MONTH" where "1=1"
    And I see value: "[DATE_TIME_1]" in text field: "WW_CREATION_TIMESTAMP_FROM"
    And I logout from application


  @DNBES-252
  Scenario: Search Screen Details - Add new domain in searching screen for My Active Alerts
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I see value: "AML - External Employee" in dropdown list with name: "DOMAIN_ID"
    And I logout from application

  @DNBES-252
  Scenario: Search Screen Details - Add new domain in searching screen for My Active Cases
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "My Work->My Cases->My Active Cases" to call screen
    And I see value: "AML - External Employee" in dropdown list with name: "DOMAIN_ID"
    And I logout from application


  @DNBES-252
  Scenario: Search Screen Details - Add new domain in searching screen for All Alerts search screen
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I see value: "AML - External Employee" in dropdown list with name: "DOMAIN_ID"
    And I logout from application

  @DNBES-252
  Scenario: Search Screen Details - Add new domain in searching screen for All Cases search screen
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Cases" to call screen
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I see value: "AML - External Employee" in dropdown list with name: "DOMAIN_ID"
    And I logout from application

  @DNBES-252
  Scenario: Search Screen Details - Add new domain in searching screen for Alerts Dashboard search screen
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Dashboards->Alerts dashboards->Alerts Dashboard" to call screen
    And I open section with text: "Alert Attributes" if it is not opened
    And I select value: "AML - External Employee" from tokenized list with name: "EIM__AlertsDashboardTypeSubType_tokenised_dropdown_EIM_AlertsDashboardSearch_select_tokenised_chosen"
    And I logout from application

  @DNBES-252
  Scenario: Search Screen Details - Add new domain in searching screen for Cases Dashboard search screen
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I select value: "AML - External Employee" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_select_tokenised_chosen"
    And I see value: "AML - External Employee" in dropdown list with name: "DOMAIN_ID"
    And I logout from application

