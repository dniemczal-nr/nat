#mvn clean verify -Dtags="@L1AnalystCreateManualAlertWithFiscalFlag" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L1AnalystCreateManualAlertWithFiscalFlag
@EBE000407-181
@BGL
@workflow
@todo
  #todo: wkow: sprawdzić, poprawić, zweryfikować

Feature: L1 Analyst, Create a manual alert (L1) with fiscal flag
  Description: L1, Create a manual alert (L1) with fiscal flag

  Background:
    Given I open NetReveal Environment

  Scenario: L1, Create a manual alert (L1) - assert domain options
    When I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    Then I assert that domain dropdown contains only options:
      | CA - Non Sensitive |
    And I am on Main Menu
    And I am logging out

  Scenario: L1, Create a manual alert (L1) with fiscal flag
    When I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                     |
      | Description   | AutoTest - L1, Create a manual alert (L1) |
      | Type/Sub-Type | CA - Non Sensitive                        |
      | Score         | 8888                                      |
      | Fiscal Flag   | Yes                                       |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I assert that the alert properties are correct:
      | Status        | New                |
      | Assigned To   | Tech L1 Analyst    |
      | Type/Sub-Type | CA - Non Sensitive |
      | Fiscal Flag   | Yes                |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create Alert                         |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
      | New Alerts L1    | Visible     |
    And I am on Main Menu
    And I am logging out

     #TODO fiscal flag