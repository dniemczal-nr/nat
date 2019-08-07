#mvn clean verify -Dtags="@CloseAutomatedAlertLinkedToACaseAtLevel2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CloseAutomatedAlertLinkedToACaseAtLevel2
@BGL
@P0

Feature: Close automated alert linked to a case @ level 2
  Description: Smoke Tests P0

  # To jest cały workflow dla alertu, zaczynjąc od B.1 - utworzenie przez automat
  # Tutaj trzeba przekazywać ten alert między scenariuszami


  Background:
    Given I open NetReveal Environment

  Scenario: B.2 - Assign to me
    When I log into NetReveal as "l1_analyst_rpb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the newest alert from New Alerts L1
    Then I am on Alert Details Page and I assign the alert to myself
    Then I assert that the alert properties are correct:
      | Status      | Assigned            |
      | Assigned To | Demo L1 Analyst RPB |
    Then I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me        |
      | PerformedBy | Demo L1 Analyst RPB |
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Visible     |
      | New Alerts L1    | Not Visible |
    Then I am on Main Menu
    And I am logging out

  Scenario: B.3 - Escalate - Assert Reason Dropdown
    When I log into NetReveal as "l1_analyst_rpb"
    And At Home Page I switch to "My Active Alerts" tab
    And I select the first alert from My Active Alerts
    Then I am on Alert Details Page and I complete Analysis section
    And I click Escalate button from Key Actions
    Then I assert that there are following options available on Reason Dropdown:
      | Deemed suspicious by Level 1 |
    Then I am on Main Menu
    And I am logging out

  Scenario: B.3 - Escalate
    When I log into NetReveal as "l1_analyst_rpb"
    And At Home Page I switch to "My Active Alerts" tab
    And I select the first alert from My Active Alerts
    Then I am on Alert Details Page and I complete Analysis section
    And I click Escalate button from Key Actions
    Then I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    Then I assert that the alert properties are correct:
      | Status      | Escalated            |
      | Assigned To | Tech L2 Investigator |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Analysis            |
      | Comment     | AutoTest            |
      | PerformedBy | Demo L1 Analyst RPB |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Escalate                     |
      | Comment     | AutoTest                     |
      | PerformedBy | Demo L1 Analyst RPB          |
      | Reason      | Deemed suspicious by Level 1 |
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
    Then I am on Main Menu
    And I am logging out

