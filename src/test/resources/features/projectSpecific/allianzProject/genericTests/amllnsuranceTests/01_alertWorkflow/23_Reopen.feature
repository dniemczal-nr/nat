#mvn clean verify -Dcucumber.filter.tags="@23_Reopen" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Allianz_AML
@Allianz_AmlInsuranceAlerts
@23_Insurance_Reopen

Feature: AML - 023 - Alert - Reopen an Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can reopen an Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Insurance" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field            | value           |
      | Date From        | 01/01/2000      |
      | Active/Inactive  | Inactive        |
      | Type/Sub-Type    | AML - Insurance |
      | Status           | <status>        |
      | Main Customer Id | AT-*            |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Reopen" on AML Alert Details Page
    And I continue reopening action "without" removing from Exclusion List & reason "Other" on Alert Details Page
    Then I assert that Alert status is "Triage" on Alert Details Page

    Examples:
      | user  | status                |
      | admin | Closed Suspicious     |
      | admin | Closed Non Suspicious |