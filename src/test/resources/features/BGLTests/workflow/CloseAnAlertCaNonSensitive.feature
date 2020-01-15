#mvn clean verify -Dtags="@CloseAlertCaNonSensitive" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CloseAlertCaNonSensitive
@BGL
@WORKFLOWS
@todo

Feature: Close an alert (CA - Non sensitive)
  Description: Smoke Tests P0


  Background:
    Given I open NetReveal Environment

  Scenario: A.2 - Assign to me
    When I log into NetReveal as "demo l1 analyst commercial"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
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

  Scenario: A.3 - Close - Assert Options on Reason Dropdown
    When I log into NetReveal as "demo l1 analyst commercial"
    And At Home Page I switch to "My Active Alerts" tab
    #todo: guarantee alert in status that have Close action
    And I select the first alert from My Active Alerts
    And I am on Alert Details Page and I complete Analysis section
    And I am on Alert Details Page and I click close button from Key Actions
    Then I assert that there are following options available on Reason Dropdown:
      | Duplicate        |
      | Error            |
      | Irrelevant Alert |
      | Other            |
    And I am on Main Menu
    And I am logging out

  Scenario: A.3 - Close
    When I log into NetReveal as "demo l1 analyst commercial"
    And At Home Page I switch to "My Active Alerts" tab
    #todo: guarantee alert in status that have Close action
    And I select the first alert from My Active Alerts
    And I am on Alert Details Page and I complete Analysis section
    And I am on Alert Details Page and I click close button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Other    |
      | Comment | AutoTest |
    Then I assert that the alert properties are correct:
      | Status      | Closed                               |
      | Assigned To | Demo BGL group L1 Analyst Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Analysis                             |
      | Comment     | AutoTest                             |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Close                                |
      | Comment     | AutoTest                             |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
      | Reason      | Other                                |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
    And I am on Main Menu
    And I am logging out