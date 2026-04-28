#mvn clean verify -Dcucumber.filter.tags="@09_CloseAsNonSuspiciousDpa" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Dpa_alerts
@Dpa_closing
@09_CloseAsNonSuspiciousDpa

Feature: AML - 009 - Alert - Close an Alert as non suspicious using Key Action on Alert Details Page

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can close an Alert as non suspicious (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Type/Sub-Type   | AML - Suspicious Activity |
      | Status          | Triage                    |
    And I select the first not locked alert on All Alerts Page
    And I get Alert ID from main content on Alert Details Page
    And I select key action "Close as Non Suspicious" on AML Alert Details Page
    And I continue closing as non suspicious action with action on save "Stay on this alert" on Alert Details Page
    Then I assert that Alert status is "Closed Non Suspicious" on Alert Details Page
    When I change ww_latest_action_timestamp for closed alert for dpa purposes and set year <year>

    Examples:
      | user  | year |
      | admin | 2010 |