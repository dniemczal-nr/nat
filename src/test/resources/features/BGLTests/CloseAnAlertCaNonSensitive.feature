#mvn clean verify -Dtags="@CloseAlertCaNonSensitive" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CloseAlertCaNonSensitive
@BGL
@P0

Feature: Close an alert (CA - Non sensitive)
  Description: Smoke Tests P0


  Background:
    Given I open NetReveal Environment

  Scenario: Close an alert (CA - Non sensitive) A.2
    When I log into NetReveal as "l1_analyst_rpb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the newest alert from the list
    Then I am on Alert Details Page and I assign the alert to myself
    Then I assert that the alert properties are correct:
    #  | status     | In progress         |
      | status     | Assigned            |
      | assignedTo | Demo L1 Analyst RPB |
    Then I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me        |
      | PerformedBy | Demo L1 Analyst RPB |
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Visible     |
      | New Alerts L1    | Not Visible |

  Scenario: Close an alert (CA - Non sensitive) A.3 - Assert Options on Reason Dropdown
    When I log into NetReveal as "l1_analyst_rpb"
    And At Home Page I switch to "My Active Alerts" tab
    And I select the first alert from My Active Alerts
    Then I am on Alert Details Page and I complete Analysis section
    And I click close button from Key Actions
    Then I assert that there are following options available on Reason Dropdown:
      | Duplicate        |
      | Error            |
      | Irrelevant Alert |
      | Other            |
    Then I am on Main Menu
    And I am logging out

  Scenario: Close an alert (CA - Non sensitive) A.3
    When I log into NetReveal as "l1_analyst_rpb"
    And At Home Page I switch to "My Active Alerts" tab
    And I select the first alert from My Active Alerts
    Then I am on Alert Details Page and I complete Analysis section
    And I click close button from Key Actions
    Then I provide reason and comment and click save button to close the alert
    Then I assert that the alert properties are correct:
      | status     | Closed              |
      | assignedTo | Demo L1 Analyst RPB |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Analysis            |
      | Comment     | AutoTest            |
      | PerformedBy | Demo L1 Analyst RPB |
    Then I assert that action is visible in audit log and has correct data:
      | Action      | Close               |
      | Comment     | AutoTest            |
      | PerformedBy | Demo L1 Analyst RPB |
      | Reason      | Other               |