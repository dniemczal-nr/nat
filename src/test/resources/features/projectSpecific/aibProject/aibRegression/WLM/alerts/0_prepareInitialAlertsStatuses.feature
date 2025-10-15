#mvn clean verify -Dcucumber.filter.tags="@04_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_WLM_Screens_Regression
@prepareWlmAlerts

Feature: WLM - 0 - Alert - Prepare initial alerts statuses

  Background:
    Given I open NetReveal Environment

  Scenario Outline: "<user>" perform "Match" action to get "New" Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 22/08/2025 |
      | Active/Inactive | Active     |
      | Type/Sub-Type   | WLM        |
      | Status          | New        |
    And I select the first not locked alert on All Alerts Page
    When I select key action "Match" on Alert Details Page
    Then I assert that Alert status is "Suspected" on Alert Details Page

    Examples:
      | user  | action |
      | admin | Match  |
      | admin | Match  |