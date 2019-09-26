#mvn clean verify -Dtags="@CloseAutomatedAlertLinkedToACaseAtLevel2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CloseAutomatedAlertLinkedToACaseAtLevel2
@BGL
@P0

Feature: Close automated alert linked to a case @ level 2
  Description: Smoke Tests P0

  Background:
    Given I open NetReveal Environment

  Scenario: B.2 - Assign to me
    When I log into NetReveal as "l1_analyst_rpb"
    And I create "20" alerts
      | field         | value                                             |
      | Description   | AutoTest - Create Manual Alert (CA Non Sensitive) |
      | Type/Sub-Type | CA - Non Sensitive                                |
      | Score         | 8888                                              |
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    And I am on Alert Details Page and I assign the alert to myself
    Then I assert that the alert properties are correct:
      | Status      | Assigned            |
      | Assigned To | Demo L1 Analyst RPB |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me        |
      | PerformedBy | Demo L1 Analyst RPB |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Visible     |
      | New Alerts L1    | Not Visible |
    And I am on Main Menu
    And I am logging out

  Scenario: B.3 - Escalate (B.2)
    When I log into NetReveal as "l1_analyst_rpb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    And I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete Analysis section
    And I click Escalate button from Key Actions
    And I provide reason and comment and click save button:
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
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
    And I am on Main Menu
    And I am logging out
    
  Scenario: B.4 - Link to New Case (B.2, B.3)
    When I log into NetReveal as "l1_analyst_rpb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    And I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete Analysis section
    And I click Escalate button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTest            |
      | Description       | AutoTest            |
      | Type/Sub-Type     | AML - SA Compliance |
      | Organization Unit | BNPP Fortis         |
    Then The case is created and I am on alert details page
    And I assert that the alert properties are correct:
      | Status        | Linked               |
      | Assigned To   | Demo L2 Investigator |
      | Type/Sub-Type | CA - Non Sensitive   |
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
    Then I assert that New Case properties are correct:
      | Reason        | Further Investigation on Case |
      | Status        | Under Investigation           |
      | Type/Sub-Type | AML - SA Compliance           |
    And I am on Main Menu
    And I am logging out

  @B
  @B5
  Scenario: B.5 - 4 Eye (B.2, B.3, B.4)
    When I log into NetReveal as "l1_analyst_rpb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    And I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete Analysis section
    When I click Escalate button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTest            |
      | Description       | AutoTest            |
      | Type/Sub-Type     | AML - SA Compliance |
      | Organization Unit | BNPP Fortis         |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and I complete "Investigation" section
    And I am on case details page and select "4 eye" button
    And I provide reason and comment and click save button:
      | Reason  | Irrelevant |
      | Comment | AutoTest   |
    Then I assert that action is visible in case audit log and has correct data:
      | Action | Update Case Investigation |
      # | Comment | Investigation-->test narrative|
    And I assert that New Case properties are correct:
      | Assigned To | Tech L2 Senior Investigator |
      | Status      | 4 Eye                       |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | 4 Eye                |
      | PerformedBy | Demo L2 Investigator |
      | Comment     | AutoTest - AutoTest  |
      | Reason      | Irrelevant           |
    When I select the alert from current alerts section on case details page
    Then I assert that the alert properties are correct:
      | Status      | Linked                      |
      | Assigned To | Tech L2 Senior Investigator |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases | Not Visible |
    And I am on Main Menu
    And I am logging out

  @B
  @B6
  Scenario: B.6 Assign to me (B.2, B.3, B.4, B.5)
    When I log into NetReveal as "l1_analyst_rpb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    And I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete Analysis section
    And I click Escalate button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTest            |
      | Description       | AutoTest            |
      | Type/Sub-Type     | AML - SA Compliance |
      | Organization Unit | BNPP Fortis         |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and I complete "Investigation" section
    And I am on case details page and select "4 eye" button
    And I provide reason and comment and click save button:
      | Reason  | Irrelevant |
      | Comment | AutoTest   |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "L2_Senior_Investigator"
    And At Home Page I switch to "4Eye Cases" tab
    And I search for and select the case on 4Eye Cases tab
    And I am on case details page and select "Assign to me" button
    Then I assert that action is visible in case audit log and has correct data:
      | Action | Assign to me |
    And I assert that New Case properties are correct:
      | Assigned To | Demo L2 Senior Investigator |
      | Status      | 4 Eye                       |
    When I select the alert from current alerts section on case details page
    Then I assert that the alert properties are correct:
      | Status      | Linked                      |
      | Assigned To | Demo L2 Senior Investigator |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases | Visible |
      | 4 Eye Cases     | Visible |
    And I am on Main Menu
    And I am logging out

  @B
  @B7
  Scenario: B.7 Close (B.2, B.3, B.4, B.5, B.6)
    When I log into NetReveal as "l1_analyst_rpb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    And I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete Analysis section
    And I click Escalate button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTest            |
      | Description       | AutoTest            |
      | Type/Sub-Type     | AML - SA Compliance |
      | Organization Unit | BNPP Fortis         |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and I complete "Investigation" section
    And I am on case details page and select "4 eye" button
    And I provide reason and comment and click save button:
      | Reason  | Irrelevant |
      | Comment | AutoTest   |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "L2_Senior_Investigator"
    And At Home Page I switch to "4Eye Cases" tab
    And I search for and select the case on 4Eye Cases tab
    And I am on case details page and select "Assign to me" button
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "L2_Senior_Investigator"
    And At Home Page I switch to "4Eye Cases" tab
    And I search for and select the case on 4Eye Cases tab
    Then I assert that content of "Investigation" section is visible
    When I am on case details page and I complete "Investigation" section
    And I am on case details page and select "Close" button
    And I provide reason and comment and click save button:
      | Reason  | Confirmed Irrelevant |
      | Comment | AutoTest             |
    Then I assert that New Case properties are correct:
      | Assigned To | Demo L2 Senior Investigator |
      | Status      | Closed                      |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Close                       |
      | PerformedBy | Demo L2 Senior Investigator |
      | Comment     | AutoTest - AutoTest         |
      | Reason      | Confirmed Irrelevant        |
    When I select the alert from current alerts section on case details page
    Then I assert that the alert properties are correct:
      | Status      | Linked Closed               |
      | Assigned To | Demo L2 Senior Investigator |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases | Not Visible |
      | 4 Eye Cases     | Not Visible |
    And I am on Main Menu
    And I am logging out

  @C
  @C2
  Scenario: C.2 - Assign to me
    When I log into NetReveal as "l1_analyst_cb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    And I am on Alert Details Page and I assign the alert to myself
    Then I assert that the alert properties are correct:
      | Status      | Assigned           |
      | Assigned To | Demo L1 Analyst CB |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me                                     |
      | PerformedBy | Demo L1 Analyst CB                               |
      | Comment     | Automated comment when assigning alert to myself |
      | Reason      | Alert Ready For Treatment                        |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Visible     |
      | New Alerts L1    | Not Visible |
    And I am on Main Menu
    And I am logging out

  @C
  @C3
  Scenario: C.3 - Escalate (C.2)
    When I log into NetReveal as "l1_analyst_cb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    And I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete Analysis section
    And I click Escalate button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    Then I assert that the alert properties are correct:
      | Status      | Escalated            |
      | Assigned To | Tech L2 Investigator |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Analysis           |
      | Comment     | AutoTest           |
      | PerformedBy | Demo L1 Analyst CB |
      | Reason      | Other              |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Escalate                     |
      | Comment     | AutoTest                     |
      | PerformedBy | Demo L1 Analyst CB           |
      | Reason      | Deemed suspicious by Level 1 |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
    And I am on Main Menu
    And I am logging out

  @C
  @C4
  Scenario: C.4 - Link to New Case (C.2, C.3)
    When I log into NetReveal as "l1_analyst_cb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    And I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete Analysis section
    And I click Escalate button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTest            |
      | Description       | AutoTest            |
      | Type/Sub-Type     | AML - SA Compliance |
      | Organization Unit | BNPP Fortis         |
    Then The case is created and I am on alert details page
    And I assert that the alert properties are correct:
      | Status        | Linked               |
      | Assigned To   | Demo L2 Investigator |
      | Type/Sub-Type | CA - Non Sensitive   |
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
    Then I assert that New Case properties are correct:
      | Reason        | Further Investigation on Case |
      | Status        | Under Investigation           |
      | Type/Sub-Type | AML - SA Compliance           |
    And I am on Main Menu
    And I am logging out

  @C
  @C5
  Scenario: C.5 - SAR Sign off (C.2, C.3, C.4)
    When I log into NetReveal as "l1_analyst_cb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    And I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete Analysis section
    And I click Escalate button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTest            |
      | Description       | AutoTest            |
      | Type/Sub-Type     | AML - SA Compliance |
      | Organization Unit | BNPP Fortis         |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and I complete "Investigation" section
    And I am on case details page and I complete "SAR" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action | Update Case Investigation |
      # | Comment | Investigation-->test narrative|
    And I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR narrative |
      | Comment | SAR-->test narrative |
    When I am on case details page and select "SAR Sign Off" button
    Then I assert that New Case properties are correct:
      | Assigned To   | Tech L3 Investigator |
      | Status        | SAR Review           |
      | Type/Sub-Type | AML - SA Compliance  |
    When I select the alert from current alerts section on case details page
    Then I assert that the alert properties are correct:
      | Status      | Linked               |
      | Assigned To | Tech L3 Investigator |
    And I assert that action is visible in audit log and has correct data:
      | Action      | SAR Sign Off                   |
      | PerformedBy | Demo L2 Investigator           |
      | Comment     | Alert reassigned to Case Owner |
      | Reason      | Suspicious/SAR proposal        |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases  | Not Visible |
      | SAR Review Cases | Visible     |
    And I am on Main Menu
    And I am logging out

  @C
  @C6
  Scenario: C.6 Assign to me (C.2, C.3, C.4, C.5)
    When I log into NetReveal as "l1_analyst_cb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    And I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete Analysis section
    And I click Escalate button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTest            |
      | Description       | AutoTest            |
      | Type/Sub-Type     | AML - SA Compliance |
      | Organization Unit | BNPP Fortis         |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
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
    Then I assert that action is visible in case audit log and has correct data:
      | Action      | Assign to me              |
      | PerformedBy | Demo L3 Investigator      |
      | Comment     | Assigning alert to myself |
      | Reason      | Case Ready For Treatment  |
    And I assert that New Case properties are correct:
      | Assigned To | Demo L3 Investigator |
      | Status      | SAR Review           |
    When I select the alert from current alerts section on case details page
    Then I assert that the alert properties are correct:
      | Status      | Linked               |
      | Assigned To | Demo L3 Investigator |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases  | Visible |
      | SAR Review Cases | Visible |
    And I am on Main Menu
    And I am logging out

  @C
  @C7
  Scenario: C.7 File (C.2, C.3, C.4, C.5, C.6)
    When I log into NetReveal as "l1_analyst_cb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    And I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete Analysis section
    And I click Escalate button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTest            |
      | Description       | AutoTest            |
      | Type/Sub-Type     | AML - SA Compliance |
      | Organization Unit | BNPP Fortis         |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and I complete "Investigation" section
    And I am on case details page and I complete "SAR" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR narrative |
      | Comment | SAR test narrative   |
    When I am on case details page and select "SAR Sign Off" button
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
      | Action  | Update Case Narrative                |
      | Comment | Investigation test narrative updated |
    And I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR narrative       |
      | Comment | SAR test narrative updated |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | File                     |
      | PerformedBy | Demo L3 Investigator     |
      | Comment     | Case sent for SAR Filing |
      | Reason      | Proceed With SAR Filing  |
    And I assert that New Case properties are correct:
      | Assigned To | Demo L2 Investigator |
      | Status      | SAR Ready            |
    When I select the alert from current alerts section on case details page
    Then I assert that the alert properties are correct:
      | Status      | Linked               |
      | Assigned To | Demo L2 Investigator |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases  | Not Visible |
      | SAR Review Cases | Not Visible |
    And I am on Main Menu
    And I am logging out

  @C
  @C8
  Scenario: C.8 Close (C.2, C.3, C.4, C.5, C.6, C.7)
    When I log into NetReveal as "l1_analyst_cb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    And I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete Analysis section
    And I click Escalate button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTest            |
      | Description       | AutoTest            |
      | Type/Sub-Type     | AML - SA Compliance |
      | Organization Unit | BNPP Fortis         |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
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
    And I am on case details page and select "Close" button
    Then I assert that content of "Investigation" section is visible
    And I assert that content of "SAR" section is visible
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Close                                           |
      | PerformedBy | Demo L2 Investigator                            |
      | Comment     | This is an automated comment for closing a case |
      | Reason      | SAR Filed                                       |
    And I assert that New Case properties are correct:
      | Assigned To | Demo L2 Investigator |
      | Status      | Closed Reported      |
    When I select the alert from current alerts section on case details page
    Then I assert that the alert properties are correct:
      | Status      | Linked Closed Reported |
      | Assigned To | Demo L2 Investigator   |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases | Not Visible |
    And I am on Main Menu
    And I am logging out






