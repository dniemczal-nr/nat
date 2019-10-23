#mvn clean verify -Dtags="@CreateManualAlertCaNonSensitive" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CreateManualAlertCaNonSensitive
@BGL
@P0

Feature: Create Manual Alert (CA Non Sensitive)
  Description: Smoke Tests P0

  Scenario: D.1 - Manual Alert Creation
    Given I open NetReveal Environment
    When I log into NetReveal as "l1_analyst_rpb"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                                 |
      | Description   | AutoTest - Create Manual Alert (CA Non Sensitive) D.1 |
      | Type/Sub-Type | CA - Non Sensitive                                    |
      | Score         | 8888                                                  |
    And I click save button to create new alert
    Then I am on Alert Details Page and I see success label
    And I assert that new alert properties are correct:
      | status     | Old               |
      | assignedTo | Tech L1 Analyst CB |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create Alert        |
      | PerformedBy | Demo L1 Analyst RPB |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
      | New Alerts L1    | Visible     |
    And I am on Main Menu
    And I am logging out