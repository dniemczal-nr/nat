#mvn clean verify -Dcucumber.filter.tags="@04_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_WLM_Screens_Regression
@prepareWlmAlerts

Feature: WLM workflow - 0 - Alert - Prepare initial alerts statuses

  Background:
    Given I open NetReveal Environment

  Scenario Outline: "<user>" perform <action> action to get "<toStatus>" Alert
    When I log into NetReveal as "<user>"
    And I search in DB and store not locked AlertCheckEntry Id that meets the following conditions:
      | field                       | value      |
      | Status                      | New        |
      | Assigned To (full username) | null       |
      | Created after date          | 01/12/2025 |
      | Source System               | BATCH      |
      | Type/Sub-Type               | WLM        |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Alert ID        | remembered |
      | Date From       | 01/12/2025 |
      | Active/Inactive | Active     |
      | Type/Sub-Type   | WLM        |
      | Status          | New        |
    And I remember and log in console First Not Locked Alert Id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    When I select key action "<action>" on Alert Details Page
    Then I assert that Alert status is "<toStatus>" on Alert Details Page

    Examples:
      | user  | action | toStatus  |
      | admin | Match  | Suspected |
      | admin | Match  | Suspected |
      | admin | Match  | Suspected |
      | admin | Match  | Suspected |
      | admin | Match  | Suspected |
      | admin | Match  | Suspected |
      | admin | Match  | Suspected |
      | admin | Match  | Suspected |
      | admin | Match  | Suspected |
      | admin | Match  | Suspected |
      | admin | Match  | Suspected |