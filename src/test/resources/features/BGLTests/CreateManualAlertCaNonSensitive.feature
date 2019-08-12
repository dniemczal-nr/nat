#mvn clean verify -Dtags="@CreateManualAlertCaNonSensitive" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CreateManualAlertCaNonSensitive
@BGL
@P0

Feature: Create Manual Alert (CA Non Sensitive)
  Description: Smoke Tests P0

  Background:
    Given I open NetReveal Environment

  Scenario: D.1 - Manual Alert Creation
    When I log into NetReveal as "l1_analyst_rpb"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 1 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                                 |
      | Description   | AutoTest - Create Manual Alert (CA Non Sensitive) D.1 |
      | Type/Sub-Type | CA - Non Sensitive                                    |
      | Score         | 8888                                                  |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I assert that new alert properties are correct:
      | status     | New                |
      | assignedTo | Tech L1 Analyst CB |
    Then I assert that action is visible in audit log and has correct data:
      | Action      | Create Alert        |
      | PerformedBy | Demo L1 Analyst RPB |
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
    #The next step will fail, because alert is assigned to L1 Analyst CB, not RPB
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
      | New Alerts L1    | Visible     |
    Then I am on Main Menu
    And I am logging out