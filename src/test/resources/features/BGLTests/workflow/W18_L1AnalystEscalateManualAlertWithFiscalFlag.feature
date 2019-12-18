#mvn clean verify -Dtags="@L1AnalystEscalateManualAlertWithFiscalFlag" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L1AnalystEscalateManualAlertWithFiscalFlag
@EBE000407-206
@EBE000407-181
@BGL
@workflow
@todo
  #todo: wkow: sprawdzić, poprawić, zweryfikować

Feature: L1 Analyst, escalate manual alert (L1) with fiscal flag
  Description: L1 Analyst, escalate manual alert (L1) with fiscal flag

  Background:
    Given I open NetReveal Environment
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
    Then I am on Alert Details Page and I see success label
    And I am on Alert Details Page and I  save alert ID in data container

  Scenario: L1 Analyst,  'assign to me' alert
    When I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I select searched alert on All Alerts Page
    And I am on Alert Details Page and I assign the alert to myself
    Then I assert that the alert properties are correct:
      | Status      | Assigned                             |
      | Assigned To | Demo BGL group L1 Analyst Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me                         |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Visible     |
      | New Alerts L1    | Not Visible |
    And I am on Main Menu
    And I am logging out

  Scenario: L1 Analyst, escalate manual alert (L1) to L2 user
    When I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I select searched alert on All Alerts Page
    And I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete Analysis section
    And I am on Alert Detail Page and I click Escalate button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    Then I assert that the alert properties are correct:
      | Status      | Escalated            |
      | Assigned To | Tech L2 Investigator |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Escalate                             |
      | Comment     | AutoTest                             |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
      | Reason      | Deemed suspicious by Level 1         |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
    And I am on Main Menu
    And I am logging out