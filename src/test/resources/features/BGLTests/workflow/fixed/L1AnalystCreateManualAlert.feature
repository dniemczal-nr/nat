#mvn clean verify -Dtags="@L1CreateManualAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L1CreateManualAlert
@BGL
@BGLN
@workflow
@EBE000407-172

Feature: L1, Create a manual alert (L1)
  Description: L1, Create a manual alert (L1).

  Background:
    Given I open NetReveal Environment

  Scenario: L1, Create a manual alert (L1) - assert domain options
    When I log into NetReveal as "demo l1 analyst commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    Then I assert that domain dropdown contains only options:
      | CA - Non Sensitive |
    And I am on Main Menu
    And I am logging out

  Scenario: L1, Create a manual alert (L1)
    When I log into NetReveal as "demo l1 analyst commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                     |
      | Description   | AutoTest - L1, Create a manual alert (L1) |
      | Type/Sub-Type | CA - Non Sensitive                        |
      | Score         | 8888                                      |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create Alert                         |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    #The next step will fail, because alert is assigned to L1 Analyst CB, not RPB
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
      | New Alerts L1    | Visible     |
    And I am on Main Menu
    And I am logging out