@CreateAlert_MS
Feature: Permissions - 001 - Alert - Create Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Create an Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    When I filter results by "Status" column with "Triage" value
    And I select the first available alert on My Alerts Page
    And I click on assign link on Alert details page
    And I fill the comment, reason and hit save on "Alert Ready For Treatment" and Comment screen
    Then I assert that the title of the page contains: "Search EIM User"
    When I search and select for "" user in "AML Investigation Group" group on the Search EIM User Page
    And I select key action "Close as Non Suspicious" on AML Alert Details Page
    And I see selected radio button with id: "EIM_ReasonAndCommentEdit_GetNextAlert__EIM__GetNextAlert__1"
    And I fill the comment, reason and hit save on "Already Investigated" and Comment screen
    When I click on Audit button on Alert Details Page
    And I assert that following reason: "Already Investigated" is present on Alert Audit Log page

    Examples:
      | user  |
      | admin |
