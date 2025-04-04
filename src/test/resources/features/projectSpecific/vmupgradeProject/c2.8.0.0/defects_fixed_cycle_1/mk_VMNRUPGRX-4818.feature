#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@mk_testing

Feature: IETWLMSP - 001 - Shared Lists - Testing specific behaviour

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can create an Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I am providing and submitting a search criteria on Create Alert:
      | field             | value                     |
      | Assignment        | <user>                    |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Description       | BEAST - MK Test           |
      | Organization Unit | Virgin Money UK           |
      | Score             | 55                        |
      | Due Date          | default                   |
    Then I assert that Alert is created on Alert Details Page
    And I assert that Alert status is "Triage" on Alert Details Page

    Examples:
      | user  |
      | admin |