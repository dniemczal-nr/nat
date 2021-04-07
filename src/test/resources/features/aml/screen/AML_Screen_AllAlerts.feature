@ignore
@REVIEW_ME
@all
@screen
@P2
@AllAlerts
Feature: [AML][P3] Screen - Check All Alerts screen

  Background:
    Given I open environment

  @DNBPLATMIG-988
  Scenario: Check All Alerts screen
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click section with label: "Supplementary Attributes"
    And I search for dropdown called: "DOMAIN_ID"
    And I select menu option: "Logout" to call screen
    Then I am on login page