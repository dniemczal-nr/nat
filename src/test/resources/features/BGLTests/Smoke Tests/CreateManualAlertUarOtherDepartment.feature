#mvn clean verify -Dtags="@CreateManualAlertUAROtherDepartment" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CreateManualAlertUAROtherDepartment
@BGL
@WORKFLOWS
@todo
  #todo: lw0: spradzić czy działa i poprawić - ocenićczy ma sens bo to smoke test


Feature: Create Manual Alert (UAR – Other Department)
  Description: Smoke Tests P0

  Background:
    Given I open NetReveal Environment

  Scenario: C.1 - Manual Alert Creation - Assert Alert Category Options
    When I log into NetReveal as "demo l2 investigator commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                  |
      | Type/Sub-Type | UAR - Other Department |
    Then I assert that there are 11 options on the Alert Category drop down list BGL Create Alert Page
    And I am on Main Menu
    And I am logging out

  Scenario: C.1 - Manual Alert Creation
    When I log into NetReveal as "demo l2 investigator commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                                     |
      | Description   | AutoTest - Create Manual Alert (UAR Other Department) C.1 |
      | Type/Sub-Type | UAR - Other Department                                    |
      | Score         | 8888                                                      |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I assert that new alert properties are correct:
      | status     | Escalated            |
      | assignedTo | Tech L2 Investigator |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert                           |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts        | Not Visible |
      | New Escalated Alerts L2 | Visible     |
    And I am on Main Menu
    And I am logging out