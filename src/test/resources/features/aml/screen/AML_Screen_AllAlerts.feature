@all
@screen
@P2
@AllAlerts
Feature: [AML][P3][DNBPLATMIG-988][DNBPLATMIG-2718] Screen - Check All Alerts screen

  Background:
    Given I open environment

  @DNBPLATMIG-988
  @DNBPLATMIG-2718
  Scenario: Check All Alerts screen
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I search for dropdown called: "DOMAIN_ID"
    And I see value: "CDD" in dropdown list with name: "DOMAIN_ID"
    And I see value: "CDD - Customer Acceptance" in dropdown list with name: "DOMAIN_ID"
    And I logout from application
    Then I am on login page

