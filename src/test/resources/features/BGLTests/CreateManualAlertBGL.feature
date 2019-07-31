#mvn clean verify -Dtags="@BGL" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@BGL
@P0

Feature: BGL Create Manual Alert
  Description: Smoke Tests
  Create Manual Alert (UAR External Trigger) B.1
  Create Manual Alert (UAR – Other Department) C.1
  Create Manual Alert (CA Non Sensitive) D.1

  Background:
    Given I open NetReveal Environment

  Scenario: Create Manual Alert (UAR External Trigger) B.1 - Assert Alert Category Options
    When I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    Then I assert that there are 2 options on the Alert Category drop down list BGL Create Alert Page
    Then I assert that following options are visible on the Alert Category drop down list BGL Create Alert Page:
      | Questions CFI |
      | Other         |

  Scenario: Create Manual Alert (UAR External Trigger) B.1
    When I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field       | value                                                     |
      | Description | AutoTest - Create Manual Alert (UAR External Trigger) B.1 |
      | Score       | 8888                                                      |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I assert that new alert properties are correct:
      | status     | Escalated            |
      | assignedTo | Tech L2 Investigator |
    Then I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert      |
      | PerformedBy | Demo L2 Investigator |
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts        | Not Visible |
      | New Escalated Alerts L2 | Visible     |

  Scenario: Create Manual Alert (UAR – Other Department) C.1 - Assert Alert Category Options
    When I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                  |
      | Type/Sub-Type | UAR - Other Department |
    Then I assert that there are 12 options on the Alert Category drop down list BGL Create Alert Page

  Scenario: Create Manual Alert (UAR – Other Department) C.1
    When I log into NetReveal as "L2_Investigator"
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
    Then I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert      |
      | PerformedBy | Demo L2 Investigator |
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts        | Not Visible |
      | New Escalated Alerts L2 | Visible     |

  Scenario: Create Manual Alert (CA Non Sensitive) D.1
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