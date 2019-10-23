#mvn clean verify -Dtags="@CloseReportedManualAlertLinkedToACaseAtLevel2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CloseReportedManualAlertLinkedToACaseAtLevel2
@BGL
@P0

Feature: Close reported manual alert (UAR External Trigger) linked to a case @ level 2
  Description: Smoke Tests P0

  Background:
    Given I open NetReveal Environment

  Scenario: D.1  Manual Alert Creation - Assert Alert Category Options
    When I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    Then I assert that there are 2 options on the Alert Category drop down list BGL Create Alert Page
    And I assert that following options are visible on the Alert Category drop down list BGL Create Alert Page:
    | Questions CFI |
    | Other         |
    And I am on Main Menu
    And I am logging out

  Scenario: D.1  Manual Alert Creation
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
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert      |
      | Comment     | Creating Alert       |
      | PerformedBy | Demo L2 Investigator |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts        | Not Visible |
      | New Escalated Alerts L2 | Visible     |
    And I am on Main Menu
    And I am logging out

  Scenario: D.2 Link to new case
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
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                                                               |
      | Name              | Test                                                                |
      | Description       | AutoTest - Link Manual Alert to New Case (UAR External Trigger) D.3 |
      | Type/Sub-Type     | AML - SA Compliance                                                 |
      | Organization Unit | BNPP Fortis                                                         |
    Then The case is created and I am on alert details page
    And I assert that action is visible in audit log and has correct data:
      | Action      | Link to New Case          |
      | PerformedBy | Demo L2 Investigator      |
      | ToStatus    | Linked                    |
      | Reason      | Linked to New Case (auto) |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Alerts L2 | Not Visible |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    Then I assert that new case is displayed on My Active Cases tab
    When I search for and select the case on My Active Cases tab
    Then I am on case details page and  assert that linked alerts properties are correct:
      | Status | Linked |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Assigned to | Demo L2 Investigator |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Type/sub-type | External Triggers  |
    And I am on Main Menu
    And I am logging out

  Scenario: D.3 SAR Sign Off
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
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                                                               |
      | Name              | Test                                                                |
      | Description       | AutoTest - Link Manual Alert to New Case (UAR External Trigger) D.3 |
      | Type/Sub-Type     | AML - SA Compliance                                                 |
      | Organization Unit | BNPP Fortis                                                        |
    Then The case is created and I am on alert details page
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and I complete "Investigation" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update Case Narrative        |
      | Comment | Investigation test narrative |
    When I am on case details page and I complete "SAR" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR narrative |
      | Comment | SAR test narrative |
    When I am on case details page and select "SAR Sign Off" button
    Then I assert that New Case properties are correct:
      | Assigned To   | Tech L3 Investigator |
      | Status        | SAR Review           |
      | Type/Sub-Type | AML - SA Compliance  |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Status | Linked |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Assigned to | Tech L3 Investigator |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Type/sub-type | External Triggers  |
    When I select the alert from current alerts section on case details page
    And I assert that action is visible in audit log and has correct data:
      | Action      | SAR Sign Off    |
      | PerformedBy | Demo L2 Investigator |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases  | Not Visible |
      | SAR Review Cases | Visible     |
    And I am on Main Menu
    And I am logging out

Scenario: D.4 Assign to me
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
  When I click Link Alert to New Case button from Key Actions
  And I create a new case with the following data:
    | field             | value                                                               |
    | Name              | Test                                                                |
    | Description       | AutoTest - Link Manual Alert to New Case (UAR External Trigger) D.3 |
    | Type/Sub-Type     | AML - SA Compliance                                                 |
    | Organization Unit | BNPP Fortis                                                         |
  Then The case is created and I am on alert details page
  When I am on Main Menu
  And I open menu item: "My Work->Home"
  And At Home Page I switch to "My Active Cases" tab
  And I search for and select the case on My Active Cases tab
  And I am on case details page and select "SAR Sign Off" button
  And I am on Main Menu
  And I am logging out
  And I log into NetReveal as "L3_Investigator"
  And At Home Page I switch to "SAR Review Cases" tab
  And I search for and select the case on SAR Review Cases tab
  And I am on case details page and select "Assign to me" button
  Then I assert that action is visible in case audit log and has correct data:
    | Action | Assign to me |
  And I assert that New Case properties are correct:
    | Assigned To   | Demo L3 Investigator |
    | Status        | SAR Review           |
  And I am on case details page and  assert that linked alerts properties are correct:
    | Status | Linked |
  And I am on case details page and  assert that linked alerts properties are correct:
    | Assigned to | Demo L3 Investigator |
  And I am on case details page and  assert that linked alerts properties are correct:
    | Type/sub-type | External Triggers  |
  When I am on Main Menu
  And I open menu item: "My Work->Home"
  Then I assert that the case is correctly displayed on Home Page Sections:
    | My Active Cases  | Visible |
    | SAR Review Cases | Visible |
  And I am on Main Menu
  And I am logging out

  Scenario: D.5 File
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
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                                                               |
      | Name              | Test                                                                |
      | Description       | AutoTest - Link Manual Alert to New Case (UAR External Trigger) D.3 |
      | Type/Sub-Type     | AML - SA Compliance                                                 |
      | Organization Unit | BNPP Fortis                                                        |
    Then The case is created and I am on alert details page
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and I complete "Investigation" section
    And I am on case details page and I complete "SAR" section
    And I am on case details page and select "SAR Sign Off" button
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "L3_Investigator"
    And At Home Page I switch to "SAR Review Cases" tab
    And I search for and select the case on SAR Review Cases tab
    And I am on case details page and select "Assign to me" button
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "L3_Investigator"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    Then I assert that content of "Investigation" section is visible
    And I assert that content of "SAR" section is visible
    When I am on case details page and I complete "Investigation" section
    And I am on case details page and I complete "SAR" section
    And I am on case details page and select "File" button
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update Case Narrative                 |
      | Comment | Investigation test narrative updated |
    And I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR narrative       |
      | Comment | SAR test narrative updated |
    And I assert that action is visible in case audit log and has correct data:
      | Action | File |
    And I assert that New Case properties are correct:
      | Assigned To   | Demo L2 Investigator |
      | Status        | SAR Ready           |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Status | Linked |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Assigned to | Demo L2 Investigator  |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Type/sub-type | External Triggers  |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases  | Not Visible |
      | SAR Review Cases | Not Visible |
    And I am on Main Menu
    And I am logging out

  Scenario: D.6 Close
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
      When I click Link Alert to New Case button from Key Actions
      And I create a new case with the following data:
        | field             | value                                                               |
        | Name              | Test                                                                |
        | Description       | AutoTest - Link Manual Alert to New Case (UAR External Trigger) D.3 |
        | Type/Sub-Type     | AML - SA Compliance                                                 |
        | Organization Unit | BNPP Fortis                                                         |
      Then The case is created and I am on alert details page
      When I am on Main Menu
      And I open menu item: "My Work->Home"
      And At Home Page I switch to "My Active Cases" tab
      And I search for and select the case on My Active Cases tab
      And I am on case details page and I complete "Investigation" section
      And I am on case details page and I complete "SAR" section
      And I am on case details page and select "SAR Sign Off" button
      And I am on Main Menu
      And I am logging out
      And I log into NetReveal as "L3_Investigator"
      And At Home Page I switch to "SAR Review Cases" tab
      And I search for and select the case on SAR Review Cases tab
      And I am on case details page and select "Assign to me" button
      And I am on Main Menu
      And I am logging out
      And I log into NetReveal as "L3_Investigator"
      And At Home Page I switch to "My Active Cases" tab
      And I search for and select the case on My Active Cases tab
      And I am on case details page and I complete "Investigation" section
      And I am on case details page and I complete "SAR" section
      And I am on case details page and select "File" button
      And I am on Main Menu
      And I am logging out
      And I log into NetReveal as "L2_Investigator"
      And At Home Page I switch to "My Active Cases" tab
      And I search for and select the case on My Active Cases tab
      Then I assert that content of "Investigation" section is visible
      Then I assert that content of "SAR" section is visible
      When I am on case details page and select "Close" button
      Then I assert that action is visible in case audit log and has correct data:
        | Action | Close |
      And I assert that New Case properties are correct:
        | Assigned To | Demo L2 Investigator |
        | Status      | Closed Reported      |
       And I am on case details page and  assert that linked alerts properties are correct:
        | Status | Linked Closed Reported |
      And I am on case details page and  assert that linked alerts properties are correct:
        | Assigned to | Demo L2 Investigator |
       And I am on case details page and  assert that linked alerts properties are correct:
        | Type/sub-type | External Triggers |
      When I am on Main Menu
      And I open menu item: "My Work->Home"
      Then I assert that the case is correctly displayed on Home Page Sections:
        | My Active Cases  | Not Visible |
      And I am on Main Menu
      And I am logging out