#mvn clean verify -Dtags="@CloseAutomatedAlertLinkedToACaseAtLevel2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CloseAutomatedAlertLinkedToACaseAtLevel2
@BGL
@P0

Feature: Close automated alert linked to a case @ level 2
  Description: Smoke Tests P0


  Background:
    Given I open NetReveal Environment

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
      | status     | Escalated            |
      | assignedTo | Tech L2 Investigator |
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

