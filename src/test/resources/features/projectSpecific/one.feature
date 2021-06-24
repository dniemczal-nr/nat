Feature: Permissions - 001 - Alert - Create Alert And Validate Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Create an Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I fill description: "An alert description" and score: "1"
    And I copy the alert_ID
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I compare the alert_ID
    Then I see successfully created or assigned Manual Alert with alert ID, status: "Confirmed" and description on Manual Alert Details screen

    Examples:
      | user  |
      | admin |