#mvn clean verify -Dcucumber.filter.tags="@19_LinkToCurrentCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Allianz_AML
@Allianz_AmlInsuranceAlerts
@19_Insurance_LinkToCurrentCase

Feature: AML - 019 - Alert - Link an Alert to current Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can link an Alert to current Case (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field            | value               |
      | Date From        | 01/01/2000          |
      | Status           | Under Investigation |
      | Main Customer Id | AT-*                |
    And I select the first not locked Case on All Cases Page
    And I get Case Name on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Insurance" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Date From       | 01/01/2000      |
      | Active/Inactive | Active          |
      | Type/Sub-Type   | AML - Insurance |
      | Status          | <status>        |
    And I select the first not locked alert on All Alerts Page
    And I get Alert ID from main content on Alert Details Page
    And I select key action "Link to Current Case" on AML Alert Details Page
    And I continue linking to current Case action with action on save "Go to case details" on Alert Details Page
    And I navigate to "Entities" tab on Case Details Page
    And I search remembered Alert ID using subsearcher on Case Details Page
    And I wait for end of the processing
    Then I assert that Alert with remembered id is present on Case Details Page
    When I select remembered Alert on Case Details Page
    Then I assert that Alert status is "Linked" on Alert Details Page
    And I make sure that Alert Details information are visible on Alert Details Page

    Examples:
      | user  | status |
      | admin | Triage |