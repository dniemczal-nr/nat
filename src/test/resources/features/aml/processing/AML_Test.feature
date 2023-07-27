@ignore
@common
@P2
@Test13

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

