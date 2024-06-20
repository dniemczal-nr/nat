#mvn clean verify -Dcucumber.filter.tags="@09_CloseAsNonSuspicious" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Allianz_AML
@Allianz_AmlInsuranceAlerts
@09_Insurance_CloseAsNonSuspicious

Feature: AML - 009 - Alert - Close an Alert as non suspicious using Key Action on Alert Details Page

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can close an Alert as non suspicious (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Insurance" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field            | value           |
      | Date From        | 01/01/2000      |
      | Active/Inactive  | Active          |
      | Type/Sub-Type    | AML - Insurance |
      | Status           | New             |
      | Main Customer Id | AT-*            |
    And I select the first not locked alert on All Alerts Page
    And I get Alert ID from main content on Alert Details Page
    And I select key action "Close as Non Suspicious" on AML Alert Details Page
    And I continue closing as non suspicious action with action on save "Stay on this alert" on Alert Details Page
    Then I assert that Alert status is "Closed Non Suspicious" on Alert Details Page

    Examples:
      | user  |
      | admin |