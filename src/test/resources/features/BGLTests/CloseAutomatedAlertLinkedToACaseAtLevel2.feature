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
    And I select the first alert from New Alerts L1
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

  Scenario: B.3 - Escalate (B.2)
    When I log into NetReveal as "l1_analyst_rpb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    Then I am on Alert Details Page and I assign the alert to myself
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
@B4
  Scenario: B.4 - Link to New Case (B.2, B.3)
    When I log into NetReveal as "l1_analyst_rpb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    Then I am on Alert Details Page and I assign the alert to myself
    Then I am on Alert Details Page and I complete Analysis section
    And I click Escalate button from Key Actions
    Then I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    Then I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I click Link Alert to New Case button from Key Actions
    Then I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTest            |
      | Description       | AutoTest            |
      | Type/Sub-Type     | AML - SA Compliance |
      | Organization Unit | BNPP Fortis         |
    Then The case is created and I am on alert details page
    Then I assert that the alert properties are correct:
      | Status      | Linked               |
      | Assigned To | Demo L2 Investigator |
      | Type/Sub-Type | CA - Non Sensitive   |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Link to New Case          |
      | PerformedBy | Demo L2 Investigator      |
      | ToStatus    | Linked                    |
      | Reason      | Linked to New Case (auto) |
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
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

  @B5
  Scenario: B.5 - 4 Eye (B.2, B.3, B.4)
    When I log into NetReveal as "l1_analyst_rpb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    Then I am on Alert Details Page and I assign the alert to myself
    Then I am on Alert Details Page and I complete Analysis section
    And I click Escalate button from Key Actions
    Then I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    Then I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I click Link Alert to New Case button from Key Actions
    Then I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTest            |
      | Description       | AutoTest            |
      | Type/Sub-Type     | AML - SA Compliance |
      | Organization Unit | BNPP Fortis         |
    Then I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "My Active Cases" tab
    Then I search for and select the case on My Active Cases tab
    Then I am on case details page and I complete "Investigation" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action | Update Case Narrative |
      # | Comment | Investigation-->test narrative|
    Then I am on case details page and select "4 eye" button
    Then I provide reason and comment and click save button:
      | Reason  | Irrelevant |
      | Comment | AutoTest   |
    Then I assert that New Case properties are correct:
      | Assigned To | Tech L2 Senior Investigator |
      | Status      | 4 Eye                       |
    Then I assert that action is visible in case audit log and has correct data:
      | Action      | 4 Eye                |
      | PerformedBy | Demo L2 Investigator |
      | Comment     | AutoTest - AutoTest  |
      | Reason      | Irrelevant           |
    Then I select the alert from current alerts section on case details page
    Then I assert that the alert properties are correct:
      | Status        | Linked                      |
      | Assigned To   | Tech L2 Senior Investigator |
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases  | Not Visible |
    Then I am on Main Menu
    And I am logging out

  @B6
  Scenario: B.6 Assign to me (B.2, B.3, B.4, B.5)
    When I log into NetReveal as "l1_analyst_rpb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    Then I am on Alert Details Page and I assign the alert to myself
    Then I am on Alert Details Page and I complete Analysis section
    And I click Escalate button from Key Actions
    Then I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    Then I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I click Link Alert to New Case button from Key Actions
    Then I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTest            |
      | Description       | AutoTest            |
      | Type/Sub-Type     | AML - SA Compliance |
      | Organization Unit | BNPP Fortis         |
    Then I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "My Active Cases" tab
    Then I search for and select the case on My Active Cases tab
    Then I am on case details page and I complete "Investigation" section
    Then I am on case details page and select "4 eye" button
    Then I provide reason and comment and click save button:
      | Reason  | Irrelevant |
      | Comment | AutoTest   |
    Then I am on Main Menu
    And I am logging out
    Then I log into NetReveal as "L2_Senior_Investigator"
    And At Home Page I switch to "4Eye Cases" tab
    Then I search for and select the case on 4Eye Cases tab
    And I am on case details page and select "Assign to me" button
    Then I assert that action is visible in case audit log and has correct data:
      | Action | Assign to me |
    Then I assert that New Case properties are correct:
      | Assigned To | Demo L2 Senior Investigator |
      | Status      | 4 Eye                       |
    Then I select the alert from current alerts section on case details page
    Then I assert that the alert properties are correct:
      | Status      | Linked                      |
      | Assigned To | Demo L2 Senior Investigator |
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases | Visible |
      | 4 Eye Cases     | Visible |
    Then I am on Main Menu
    And I am logging out

  @B7
  Scenario: B.6 Assign to me (B.2, B.3, B.4, B.5, B.6)
    When I log into NetReveal as "l1_analyst_rpb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    Then I am on Alert Details Page and I assign the alert to myself
    Then I am on Alert Details Page and I complete Analysis section
    And I click Escalate button from Key Actions
    Then I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    Then I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I click Link Alert to New Case button from Key Actions
    Then I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTest            |
      | Description       | AutoTest            |
      | Type/Sub-Type     | AML - SA Compliance |
      | Organization Unit | BNPP Fortis         |
    Then I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "My Active Cases" tab
    Then I search for and select the case on My Active Cases tab
    Then I am on case details page and I complete "Investigation" section
    Then I am on case details page and select "4 eye" button
    Then I provide reason and comment and click save button:
      | Reason  | Irrelevant |
      | Comment | AutoTest   |
    Then I am on Main Menu
    And I am logging out
    Then I log into NetReveal as "L2_Senior_Investigator"
    And At Home Page I switch to "4Eye Cases" tab
    Then I search for and select the case on 4Eye Cases tab
    And I am on case details page and select "Assign to me" button
    Then I am on Main Menu
    And I am logging out
    Then I log into NetReveal as "L2_Senior_Investigator"
    And At Home Page I switch to "4Eye Cases" tab
    Then I search for and select the case on 4Eye Cases tab
    And I assert that content of "Investigation" section is visible
    Then I am on case details page and I complete "Investigation" section
    And I am on case details page and select "Close" button
    Then I provide reason and comment and click save button:
      | Reason  | Confirmed Irrelevant |
      | Comment | AutoTest             |
    Then I assert that New Case properties are correct:
      | Assigned To | Demo L2 Senior Investigator |
      | Status      | Closed                      |
    Then I assert that action is visible in case audit log and has correct data:
      | Action      | Closed               |
      | PerformedBy | Demo L2 Investigator |
      | Comment     | AutoTest - AutoTest  |
      | Reason      | Confirmed Irrelevant |
    Then I select the alert from current alerts section on case details page
    Then I assert that the alert properties are correct:
      | Status      | Linked Closed               |
      | Assigned To | Demo L2 Senior Investigator |
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases | Not Visible |
      | 4 Eyes Cases    | Not Visible |
    Then I am on Main Menu
    And I am logging out



