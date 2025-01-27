#mvn clean verify -Dcucumber.filter.tags="@SNBv8_GeneratingAlertsWithStatusClosed" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_GeneratingAlertsWithStatusReopened

Feature: Generating alerts with status Reopened

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Reopen action from Confirmed status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value          |
      | Type/Sub-Type   | SSU WLM |
      | Date From       | 01/01/2000     |
      | Active/Inactive | Inactive       |
      | Status          | Closed         |
    And I select the first not locked alert on All Alerts Page
    Then I assert that Alert status is "Closed" on Alert Details Page
    When I hove over Key Actions button
    And I select key action "Reopen" on Alert Details Page
    And I continue reopening action "without" removing from Exclusion List & reason "<reason>" on Alert Details Page
    Then I assert that Alert status is "Reopened" on Alert Details Page

    Examples:
      | user            | reason | type           |
      | samasupervisor  | Other  | SAMA WLM       |
      | ssusupervisor   | Other  | SSU WLM        |
      | sanctsupervisor | Other  | Sanctions WLM  |
      #| admin | Additional Investigation Required |
