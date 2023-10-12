@ignore
@common
@P2
@Test13
@alamakota1

  ##### DRAFT FOR CREATING FEATURE FILES. READY FEATURES ARE MIGRATED FROM HERE ####

Feature: [BASE][P1][DNBPLATMIG-34] Login verification

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-34
    @DNBPLATMIG-test
  Scenario: A test for NetReveal Login
    When I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I maximize Search My Alerts section
    And I see value: "<string>" in field: "<string>"
    And I logout from application

  @DNBPLATMIG-34
  @DNBPLATMIG-test
  Scenario: A test for NetReveal Login
    When I select menu option: "Group Work->All Alerts" to call screen
    And I maximize Search My Alerts section
    And I logout from application

