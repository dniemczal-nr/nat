#mvn clean verify -Dcucumber.filter.tags="@09_CloseAsNonSuspicious" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Allianz_AML
@Allianz_AmlInsuranceAlerts
@10_Insurance_CloseAsNonSuspicious

Feature: AML - 010 - Alert - Close an Alert as non suspicious in Open AML Alerts tab on Alert Details page

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if user can close an Alert as non suspicious in Open AML Alerts tab on Alert Details page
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
    And I open AML Alerts Tab on Alert Details Page
    And I select first alert checkbox in Open AML Alerts on Alert Details Page
    And I use Key Action "Close as Non-Suspicious" in Open AML Alerts tab on Alert Details Page
    Then I assert that Alert status is "Closed Non Suspicious" on Alert Details Page

    Examples:
      | user  |
      | admin |