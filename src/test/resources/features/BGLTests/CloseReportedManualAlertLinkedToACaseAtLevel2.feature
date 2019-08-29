#mvn clean verify -Dtags="@CloseReportedManualAlertLinkedToACaseAtLevel2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CloseReportedManualAlertLinkedToACaseAtLevel2
@BGL
@P0

Feature: Close reported manual alert (UAR External Trigger) linked to a case @ level 2
  Description: Smoke Tests P0

  Background:
    Given I open NetReveal Environment

  @D1a
  Scenario: D.1  Manual Alert Creation - Assert Alert Category Options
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

  @D1b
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
    Then I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert      |
      | Comment     | Creating Alert       |
      | PerformedBy | Demo L2 Investigator |
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts        | Not Visible |
      | New Escalated Alerts L2 | Visible     |
  Then I am on Main Menu
  And I am logging out

  @D2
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
      | Action      | Link to New Case          |
      | PerformedBy | Demo L2 Investigator      |
      | ToStatus    | Linked                    |
      | Reason      | Linked to New Case (auto) |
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

  @D3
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
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                                                               |
      | Name              | Test                                                                |
      | Description       | AutoTest - Link Manual Alert to New Case (UAR External Trigger) D.3 |
      | Type/Sub-Type     | AML - SA Compliance                                                 |
      | Organization Unit | BNPP Fortis                                                         |
    Then The case is created and I am on alert details page
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    Then I search for and select the case on My Active Cases tab
    Then I am on case details page and I complete "Investigation" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action | Update Case Investigation  |
      # | Comment | Investigation-->test narrative|
    And I am on case details page and I complete "SAR" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR narrative |
      | Comment | SAR-->test narrative |
    And I am on case details page and select "SAR Sign Off" button
    Then I assert that New Case properties are correct:
      | Assigned To   | Tech L3 Investigator |
      | Status        | SAR Review           |
      | Type/Sub-Type | AML - SA Compliance  |
    Then I select the alert from current alerts section on case details page
    Then I assert that the alert properties are correct:
      | Status        | Linked               |
      | Assigned To   | Tech L3 Investigator |
      | Type/sub-type | External Triggers    |
    Then I assert that action is visible in audit log and has correct data:
      | Action      | SAR Sign Off    |
      | PerformedBy | Demo L2 Investigator |
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases  | Not Visible |
      | SAR Review Cases | Visible     |
    Then I am on Main Menu
    And I am logging out


@D4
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
  And I click Link Alert to New Case button from Key Actions
  And I create a new case with the following data:
    | field             | value                                                               |
    | Name              | Test                                                                |
    | Description       | AutoTest - Link Manual Alert to New Case (UAR External Trigger) D.3 |
    | Type/Sub-Type     | AML - SA Compliance                                                 |
    | Organization Unit | BNPP Fortis                                                         |
  Then The case is created and I am on alert details page
  Then I am on Main Menu
  And I open menu item: "My Work->Home"
  And At Home Page I switch to "My Active Cases" tab
  Then I search for and select the case on My Active Cases tab
  And I am on case details page and select "SAR Sign Off" button
  Then I am on Main Menu
  And I am logging out
  Then I log into NetReveal as "L3_Investigator"
  And At Home Page I switch to "SAR Review Cases" tab
  Then I search for and select the case on SAR Review Cases tab
  And I am on case details page and select "Assign to me" button
  Then I assert that action is visible in case audit log and has correct data:
    | Action | Assign to me |
  Then I assert that New Case properties are correct:
    | Assigned To   | Demo L3 Investigator |
    | Status        | SAR Review           |
  Then I select the alert from current alerts section on case details page
  Then I assert that the alert properties are correct:
    | Status        | Linked               |
    | Assigned To   | Demo L3 Investigator |
  Then I am on Main Menu
  And I open menu item: "My Work->Home"
  Then I assert that the case is correctly displayed on Home Page Sections:
    | My Active Cases  | Visible |
    | SAR Review Cases | Visible |
  Then I am on Main Menu
  And I am logging out

  @D5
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
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                                                               |
      | Name              | Test                                                                |
      | Description       | AutoTest - Link Manual Alert to New Case (UAR External Trigger) D.3 |
      | Type/Sub-Type     | AML - SA Compliance                                                 |
      | Organization Unit | BNPP Fortis                                                         |
    Then The case is created and I am on alert details page
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    Then I search for and select the case on My Active Cases tab
    Then I am on case details page and I complete "Investigation" section
    And I am on case details page and I complete "SAR" section
    And I am on case details page and select "SAR Sign Off" button
    Then I am on Main Menu
    And I am logging out
    Then I log into NetReveal as "L3_Investigator"
    And At Home Page I switch to "SAR Review Cases" tab
    Then I search for and select the case on SAR Review Cases tab
    And I am on case details page and select "Assign to me" button
    Then I am on Main Menu
    And I am logging out
    Then I log into NetReveal as "L3_Investigator"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I assert that content of "Investigation" section is visible
    Then I am on case details page and I complete "Investigation" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action | Update Case Investigation |
    # | Comment | Investigation-->test narrative-->this section has been updated |
    And I assert that content of "SAR" section is visible
    And I am on case details page and I complete "SAR" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR narrative                                 |
     # | Comment | SAR-->test narrative-->updated |
    And I am on case details page and select "File" button
    Then I assert that action is visible in case audit log and has correct data:
      | Action | File |
    Then I assert that New Case properties are correct:
      | Assigned To   | Demo L2 Investigator |
      | Status        | SAR Ready           |
    Then I select the alert from current alerts section on case details page
    Then I assert that the alert properties are correct:
      | Status        | Linked               |
      | Assigned To   | Demo L2 Investigator |
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases  | Not Visible |
      | SAR Review Cases | Not Visible |
    Then I am on Main Menu
    And I am logging out

  @D6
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
      And I click Link Alert to New Case button from Key Actions
      And I create a new case with the following data:
        | field             | value                                                               |
        | Name              | Test                                                                |
        | Description       | AutoTest - Link Manual Alert to New Case (UAR External Trigger) D.3 |
        | Type/Sub-Type     | AML - SA Compliance                                                 |
        | Organization Unit | BNPP Fortis                                                         |
      Then The case is created and I am on alert details page
      Then I am on Main Menu
      And I open menu item: "My Work->Home"
      And At Home Page I switch to "My Active Cases" tab
      Then I search for and select the case on My Active Cases tab
      Then I am on case details page and I complete "Investigation" section
      And I am on case details page and I complete "SAR" section
      And I am on case details page and select "SAR Sign Off" button
      Then I am on Main Menu
      And I am logging out
      Then I log into NetReveal as "L3_Investigator"
      And At Home Page I switch to "SAR Review Cases" tab
      Then I search for and select the case on SAR Review Cases tab
      And I am on case details page and select "Assign to me" button
      Then I am on Main Menu
      And I am logging out
      Then I log into NetReveal as "L3_Investigator"
      And At Home Page I switch to "My Active Cases" tab
      And I search for and select the case on My Active Cases tab
      Then I am on case details page and I complete "Investigation" section
      And I am on case details page and I complete "SAR" section
      And I am on case details page and select "File" button
      Then I am on Main Menu
      And I am logging out
      When I log into NetReveal as "L2_Investigator"
      And At Home Page I switch to "My Active Cases" tab
      And I search for and select the case on My Active Cases tab
      And I assert that content of "Investigation" section is visible
      And I assert that content of "SAR" section is visible
      And I am on case details page and select "Close" button
      Then I assert that action is visible in case audit log and has correct data:
        | Action | Close |
      Then I assert that New Case properties are correct:
        | Assigned To | Demo L2 Investigator |
        | Status      | Closed Reported      |
      Then I select the alert from current alerts section on case details page
      Then I assert that the alert properties are correct:
        | Status      | Linked Closed Reported |
        | Assigned To | Demo L2 Investigator   |
      Then I am on Main Menu
      And I open menu item: "My Work->Home"
      Then I assert that the case is correctly displayed on Home Page Sections:
        | My Active Cases  | Not Visible |
      Then I am on Main Menu
      And I am logging out
















