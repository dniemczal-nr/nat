#mvn clean verify -Dtags="@L2InvestigatorCreateCaseRfi4EyesL2SeniorInvestigatorClose" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorCreateCaseRfi4EyesL2SeniorInvestigatorClose
@BGL
@WORKFLOWS
@TESTBUGS

Feature: Workflow: L2 Inv RFI, info result, 4 eyes --> L2 Senior Inv, close
  Description:
  L2 Investigator create new case
  L2 Investigator request for info
  L2 Investigator info result
  L2 Investigator 4 eyes
  L2 Senior Investigator close

  Background:
    Given I open NetReveal Environment


  Scenario: L2 Investigator, case creation, request for info, info result
    When I log into NetReveal as "l2_investigator_commercial"
    And I find in database alert:
      | Type/sub-type     | CA - Sensitive       |
      | Status            | Escalated            |
      | Organization Unit | Commercial           |
      | Assigned To       | Tech L2 Investigator |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I select searched alert on All Alerts Page
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                                                     |
      | Name              | Test                                                      |
      | Description       | L2InvestigatorCreateCaseRfi4EyesL2SeniorInvestigatorClose |
      | Type/Sub-Type     | CA - Sensitive                                            |
      | Organization Unit | Commercial                                                |
      | Category          | CAF                                                       |
    Then The case is created and I am on alert details page
    And I assert that the alert properties are correct:
      | Status        | Linked                                    |
      | Assigned To   | Demo BGL group L2 Investigator Commercial |
      | Type/sub-type | CA - Sensitive                       |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Link to New Case                          |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | ToStatus    | Linked                                    |
      | Reason      | Linked to New Case (auto)                 |
    When I am on Alert Details Page and I go to attached case
    Then I assert that case properties are correct:
      | Status      | Under Investigation                       |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Automated Alerts L2 | Not Visible |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases | Visible |
    When I search for and select the case on My Active Cases tab
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_investigator_commercial"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and select "Request for Info" button
    And I provide reason and comment and click save button:
      | Reason  | Additional information needed |
      | Comment | Request Information           |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Request For Info                          |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | Reason      | Additional information needed             |
      | Comment     | AutoTest - Request Information            |
      | FromStatus  | Under Investigation                       |
      | ToStatus    | Awaiting Information                      |
    And I assert that case properties are correct:
      | Assigned To | Demo BGL group L2 Investigator Commercial |
      | Status      | Awaiting Information                      |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Status      | Linked                                    |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases | Visible |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_investigator_commercial"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and I complete "Investigation" section
    And I am on case details page and I complete "SAR" section
    And I am on case details page and select "Info Result" button
    And I provide reason and comment and click save button:
      | Reason  | Answer Incomplete |
      | Comment | Info Result       |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Info Result                               |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | Reason      | Answer Incomplete                         |
      | Comment     | AutoTest - Info Result                    |
      | FromStatus | Awaiting Information                      |
      | ToStatus   | Under Investigation                       |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update SAR narrative                      |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | Reason      | Other                                     |
      | Comment     | SAR test narrative                        |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Case Narrative                     |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | Reason      | All                                       |
      | Comment     | Investigation test narrative              |
    And I assert that case properties are correct:
      | Assigned To | Demo BGL group L2 Investigator Commercial |
      | Status      | Under Investigation                       |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Status      | Linked                                    |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    When I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator, 4 Eyes
    When I log into NetReveal as "l2_investigator_commercial"
    And I find in database alert:
      | Type/sub-type     | CA - Sensitive       |
      | Status            | Escalated            |
      | Organization Unit | Commercial           |
      | Assigned To       | Tech L2 Investigator |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I select searched alert on All Alerts Page
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                                                     |
      | Name              | Test                                                      |
      | Description       | L2InvestigatorCreateCaseRfi4EyesL2SeniorInvestigatorClose |
      | Type/Sub-Type     | CA - Sensitive                                            |
      | Organization Unit | Commercial                                                |
      | Category          | CAF                                                       |
    Then The case is created and I am on alert details page
    And I am on Alert Details Page and I go to attached case
    And I am on case details page and select "Request for Info" button
    And I provide reason and comment and click save button:
      | Reason  | Additional information needed |
      | Comment | Request Information           |
    And I am on case details page and I complete "Investigation" section
    And I am on case details page and I complete "SAR" section
    And I am on case details page and select "Info Result" button
    And I provide reason and comment and click save button:
      | Reason  | Answer Incomplete |
      | Comment | Info Result       |
    Then I am on case details page and I assert that content of "Investigation" section is visible
    And I am on case details page and I assert that content of "Sar" section is visible
    When I am on case details page and I complete "Investigation" section
    When I am on case details page and I complete "Sar" section
    And I am on case details page and select "4 eye" button
    And I provide reason and comment and click save button:
      | Reason  | Irrelevant |
      | Comment | 4 Eye      |
    Then I assert that action is visible in case audit log and has correct data:
      | Action      | Update SAR narrative                      |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | Reason      | Other                                     |
      | Comment     | SAR test narrative updated                |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Case Narrative                     |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | Reason      | All                                       |
      | Comment     | Investigation test narrative updated      |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | 4 Eye                                     |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | Comment     | AutoTest - 4 Eye                          |
      | Reason      | Irrelevant                                |
    And I assert that case properties are correct:
      | Assigned To | Tech L2 Senior Investigator |
      | Status      | 4 Eye                       |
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

  Scenario: L2 Senior Investigator, close
    When I log into NetReveal as "l2_investigator_commercial"
    And I find in database alert:
      | Type/sub-type     | CA - Sensitive       |
      | Status            | Escalated            |
      | Organization Unit | Commercial           |
      | Assigned To       | Tech L2 Investigator |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I select searched alert on All Alerts Page
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                                                     |
      | Name              | Test                                                      |
      | Description       | L2InvestigatorCreateCaseRfi4EyesL2SeniorInvestigatorClose |
      | Type/Sub-Type     | CA - Sensitive                                            |
      | Organization Unit | Commercial                                                |
      | Category          | CAF                                                       |
    Then The case is created and I am on alert details page
    And I am on Alert Details Page and I go to attached case
    And I am on case details page and select "Request for Info" button
    And I provide reason and comment and click save button:
      | Reason  | Additional information needed |
      | Comment | Request Information           |
    And I am on case details page and I complete "Investigation" section
    And I am on case details page and I complete "SAR" section
    And I am on case details page and select "Info Result" button
    And I provide reason and comment and click save button:
      | Reason  | Answer Incomplete |
      | Comment | Info Result       |
    Then I am on case details page and I assert that content of "Investigation" section is visible
    And I am on case details page and I assert that content of "Sar" section is visible
    When I am on case details page and I complete "Investigation" section
    When I am on case details page and I complete "Sar" section
    And I am on case details page and select "4 eye" button
    And I provide reason and comment and click save button:
      | Reason  | Irrelevant |
      | Comment | 4 Eye      |
    Then I am on Case Details page and I see success label
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_senior_investigator_commercial"
    And At Home Page I switch to "4 Eye Cases" tab
    And I search for and select the case on 4Eye Cases tab
    And I am on case details page and select "Assign to me" button
    Then I am on Case Details page and I see success label
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Assign to me                                     |
      | PerformedBy | Demo BGL group L2 Senior Investigator Commercial |
      | Reason      | Case Ready For Treatment                         |
    And I assert that case properties are correct:
      | Assigned To | Demo BGL group L2 Senior Investigator Commercial |
      | Status      | 4 Eye                                            |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Assigned To | Demo BGL group L2 Senior Investigator Commercial |
      | Status      | Linked                                           |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases | Visible |
      | 4 Eye Cases    | Visible |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_senior_investigator_commercial"
    And At Home Page I switch to "4 Eye Cases" tab
    And I search for and select the case on 4Eye Cases tab
    Then  I am on case details page and I assert that content of "Investigation" section is visible
    And I am on case details page and I assert that content of "Sar" section is visible
    When I am on case details page and I complete "Sar" section
    And I am on case details page and I complete "Investigation" section
    And I am on case details page and select "Close" button
    And I provide reason and comment and click save button:
      | Reason  | Confirmed Irrelevant |
      | Comment | Close                |
    Then I assert that action is visible in case audit log and has correct data:
      | Action      | Close                                            |
      | PerformedBy | Demo BGL group L2 Senior Investigator Commercial |
      | Comment     | AutoTest - Close                                 |
      | Reason      | Confirmed Irrelevant                             |
    Then I assert that action is visible in case audit log and has correct data:
      | Action      | Update SAR narrative                             |
      | PerformedBy | Demo BGL group L2 Senior Investigator Commercial |
      | Reason      | Other                                            |
      | Comment     | SAR test narrative updated updated               |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Case Narrative                            |
      | PerformedBy | Demo BGL group L2 Senior Investigator Commercial |
      | Reason      | All                                              |
      | Comment     | Investigation test narrative updated updated     |
    And I assert that case properties are correct:
      | Assigned To | Demo BGL group L2 Senior Investigator Commercial |
      | Status      | Closed                                           |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Assigned To | Demo BGL group L2 Senior Investigator Commercial |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Status | Linked Closed |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases | Not Visible |
      | 4 Eye Cases     | Not Visible |
    And I am on Main Menu
    And I am logging out



