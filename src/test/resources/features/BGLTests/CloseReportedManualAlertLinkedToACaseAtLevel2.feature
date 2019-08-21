#mvn clean verify -Dtags="@CloseReportedManualAlertLinkedToACaseAtLevel2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CloseReportedManualAlertLinkedToACaseAtLevel2
@BGL
@P0

Feature: Close reported manual alert (UAR External Trigger) linked to a case @ level 2
  Description: Smoke Tests P0

  Background:
    Given I open NetReveal Environment
@D1
  Scenario: D.1 - Manual Alert Creation - Assert Alert Category Options
    When I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    Then I assert that there are 2 options on the Alert Category drop down list BGL Create Alert Page
    Then I assert that following options are visible on the Alert Category drop down list BGL Create Alert Page:
      | Questions CFI |
      | Other         |
    Then I am on Main Menu
    And I am logging out
  @D23
  Scenario: D.2 - Manual Alert Creation
    When I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field       | value                                                     |
      | Description | AutoTest - Create Manual Alert (UAR External Trigger) D.2 |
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
    Then I am on Main Menu
    And I am logging out

  @D23
  Scenario: D.3  Link to New Case
    When I log into NetReveal as "L2_Investigator"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                                                               |
      | Name              | Test                                                                |
      | Description       | AutoTest - Link Manual Alert to New Case (UAR External Trigger) D.3 |
      | Type/Sub-Type     | AML - SA Compliance                                                 |
      | Organization Unit | BNPP Fortis                                                         |
    Then The case is created and I am on alert details page
    Then I assert that the alert properties are correct:
      | Status        | Linked               |
      | Assigned To   | Demo L2 Investigator |
      | Type/sub-type | External Triggers    |
    Then I assert that action is visible in audit log and has correct data:
      | Action      | Link to New Case     |
      | PerformedBy | Demo L2 Investigator |
    Then I am on Main Menu
    Then I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Alerts L2 | Not Visible |
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    Then I assert that new case is displayed on My Active Cases tab
    Then I search for and select the case on My Active Cases tab
    Then I assert that New Case properties are correct:
      | Reason        | Further Investigation on Case |
      | Status        | Under Investigation           |
      | Type/Sub-Type | AML - SA Compliance           |


    Then I am on Main Menu
    And I am logging out

  #@D4
  #Scenario: D.4 - SAR Sign-off
   # When I log into NetReveal as "L2_Investigator"
    #And At Home Page I switch to "My Active Cases" tab
    #we take first not blocked (active) case from my active cases list
  # And I select first active case from My Active Cases tab










