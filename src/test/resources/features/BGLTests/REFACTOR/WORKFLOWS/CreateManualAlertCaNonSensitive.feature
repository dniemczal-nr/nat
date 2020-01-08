#mvn clean verify -Dtags="@CreateManualAlertCaNonSensitive" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CreateManualAlertCaNonSensitive
@BGL
@WORKFLOWS

Feature: Create Manual Alert (CA Non Sensitive)
  Description: Smoke Tests P0

  Background:
    Given I open NetReveal Environment

  Scenario: D.1 - Manual Alert Creation
    When I log into NetReveal as "demo l1 analyst commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                                 |
      | Description   | AutoTest - Create Manual Alert (CA Non Sensitive) D.1 |
      | Type/Sub-Type | CA - Non Sensitive                                    |
      | Score         | 8888                                                  |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I assert that new alert properties are correct:
      | status     | New             |
      | assignedTo | Tech L1 Analyst |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create Alert                         |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
    And I assert that the alert is correctly displayed on Home Page Sections:
      | New Alerts L1    | Visible     |
    And I am on Main Menu
    And I am logging out