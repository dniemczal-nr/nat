@ignore
@common
@P2
@Test13

  ##### DRAFT FOR CREATING FEATURE FILES. READY FEATURES ARE MIGRATED FROM HERE ####

Feature: [BASE][P1][DNBPLATMIG-34] Login verification

  Background:
    Given I open environment

  @DNBPLATMIG-34
  @DNBPLATMIG-test
  Scenario: A test for NetReveal Login
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I maximize Search My Alerts section
    And I logout from application
    Then I am on login page

#  @DNBPLATMIG-34
#  Scenario: A test for NetReveal Login failed - For test creation usage only
#    When I am on login page
#    When I log into application by login: "admin" and password: "test"
#    And I logout from application
#    Then I am on login page

  @DNBPLATMIG-34
  Scenario: A test for NetReveal Login failed
    When I log into application by login: "admin" and password: "test"
    Then I see warning containing message: "CBP-10012 - Login authentication failed."
    
    @alamakota
    Scenario Outline: X
      When I log into application by login: "admin" and password: "password" 
      And I select menu option: "Administration->Queuing and Routing->Manage Queues" to call screen
      Then I see page with title: "Manage Queues"
      When I select value: "WL_Trx_Alert" from dropdown list with name: "CM_ENTITY_ID"
      And I click button with label: "Search"
      And I click on link with text: "<text>"
      Then I see page with title: "Queue Definition : <text>"
      Examples:
        | text            |
        | DNBPLATMIG-4625 |
