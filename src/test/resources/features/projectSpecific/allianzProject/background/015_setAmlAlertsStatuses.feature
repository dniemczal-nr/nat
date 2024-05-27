#mvn clean verify -Dcucumber.filter.tags="@generateNewAlerts" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Allianz_Background
@Allianz_SetAlertsStatuses

Feature: QA Data - Set AML - Insurance Alerts statuses for AutoTests purposes

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Set alert status from Triage to Linked
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Date From       | 01/01/2000      |
      | Active/Inactive | Active          |
      | Type/Sub-Type   | AML - Insurance |
      | Status          | Triage          |
    And I am getting Alert ID from first Alert on All Alerts Page
    And I am linking Alert to new Case Mass Action
    And I continue linking to new Case Mass action on Alert Details Page
    And I navigate to "Entities" tab on Case Details Page
    And I search remembered Alert ID using subsearcher on Case Details Page
    And I wait for end of the processing
    Then I assert that Alert with remembered id is present on Case Details Page
    When I select remembered Alert on Case Details Page
    Then I assert that Alert status is "Linked" on Alert Details Page

    Examples:
      | user  |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |