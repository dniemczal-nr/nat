#mvn clean verify -Dtags="@L2InvestigatorCreateCaseRfi4EyesL2SeniorInvestigatorClose" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorCreateCaseRfi4EyesL2SeniorInvestigatorClose
@EBE000407-sth13
@BGL
@WORKFLOWS
@todo
  #todo: wkow: sprawdzići poprwić

Feature: L2 Investigator, case creation --> RFI --> 4 eyes --> L2 Senior Investigator, close
  Description:  L2 Investigator check alert properties
  L2 Investigator link alert to new case
  L2 Investigator request for information
  L2 Investigator info received
  L2 Investigator 4 Eye Review
  L2 Senior Investigator action assign to me
  L2 Senior Investigator close

  Background:
    Given I open NetReveal Environment
    And I find in database alert:
      | Type/sub-type | UAR - Escalated BH |
      | Alert Source  | batch bridge       |

  Scenario: L2 Investigator - check alert properties
    When I log into NetReveal as "l2_investigator_commercial"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    Then I assert that the alert properties are correct:
      | Status        | Escalated            |
      | Assigned To   | Tech L2 Investigator |
      | Type/sub-type | UAR - Escalated BH   |
      # | Alert Category | Métiers              |
      # | Business Line  | to fill              |
      # | Branch         | to fill              |
      # | Market         | to fill              |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator -  link alert to new case - assert domain options
    When I log into NetReveal as "l2_investigator_commercial"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    When I click Link Alert to New Case button from Key Actions
    Then I am on create case page and I assert that domain dropdown contains only options:
      | AML - SA Compliance     |
      | CA - Non Sensitive      |
      | CA - Sensitive          |
      | UAR - Other Department  |
      | UAR - External Triggers |
      | UAR - Escalated BH      |
      | UAR Spontaneous         |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator -  link alert to new case
    When I log into NetReveal as "l2_investigator_commercial"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                                       |
      | Name              | Test                                        |
      | Description       | AutoTest - Link Automated Alert to New Case |
      | Type/Sub-Type     | UAR - Escalated BH                          |
      | Organization Unit | BGL                                         |
    Then The case is created and I am on alert details page
    And I assert that the alert properties are correct:
      | Status        | Linked                                    |
      | Assigned To   | Demo BGL group L2 Investigator Commercial |
      | Type/sub-type | UAR - Escalated BH                        |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Link to New Case                          |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | ToStatus    | Linked                                    |
      | Reason      | Linked to New Case (auto)                 |
    When I am on Alert Details Page and I go to attached case
    Then I assert that case properties are correct:
      | Status      | Under Investigation                       |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    #  | Branch        | to fill              |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Alerts L2 | Not Visible |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases | Visible |
    When I search for and select the case on My Active Cases tab
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator, case request for information
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and select "Request for Info" button
    And I provide reason and comment and click save button:
      | Reason  | Additional information needed  |
      | Comment | AutoTest - Request Information |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Request Information                       |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | Reason      | Additional information needed             |
      | Comment     | AutoTest - Request Information            |
      | From Status | Under Investigation                       |
      | To Status   | Awaiting Information                      |
    And I assert that case properties are correct:
      | Assigned To | Demo BGL group L2 Investigator Commercial |
      | Status      | Awaiting Information                      |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Status      | Linked                                    |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Cases | Visible |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator, case info received
    When I log into NetReveal as "l2_investigator_commercial"
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and I complete "Investigation" section
    And I am on case details page and I complete "SAR" section
    And I am on case details page and select "Info Result" button
    And I provide reason and comment and click save button:
      | Reason  | Answer Incomplete       |
      | Comment | AutoTest -  Info Result |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Info Result                               |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | Reason      | Answer Incomplete                         |
      | Comment     | AutoTest - Request Information            |
      | From Status | Awaiting Information                      |
      | To Status   | Under Investigation                       |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Update SAR narrative                      |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | Reason      | Other                                     |
      | Comment     | AutoTest                                  |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Update Case Narrative                     |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | Reason      | All                                       |
      | Comment     | AutoTest                                  |
    And I assert that case properties are correct:
      | Assigned To | Demo BGL group L2 Investigator Commercial |
      | Status      | Under Investigation                       |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Status      | Linked                                    |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Cases | Visible |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator, case 4 EYE
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    Then I assert that content of "Investigation" section is visible
    And I assert that content of "SAR" section is visible
    And I am on case details page and I complete "Investigation" section
    And I am on case details page and I complete "Sar" section
    And I am on case details page and select "4 eye" button
    And I provide reason and comment and click save button:
      | Reason  | Irrelevant |
      | Comment | AutoTest   |
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update Case Investigation            |
      | Comment | Investigation test narrative updated |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | 4 Eye                                     |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | Comment     | AutoTest - AutoTest                       |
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

  Scenario: L2 Senior Investigator, 'assign to me'
    When I log into NetReveal as "l2_senior_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "4 Eye Cases" tab
    And I search for and select the case on 4Eye Cases tab
    And I am on case details page and select "assign to me" button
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
    And I am on case details page and  assert that linked alerts properties are correct:
      | Status | Linked |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases  | Visible |
      | SAR Review Cases | Visible |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Senior Investigator, close
    When I log into NetReveal as "l2_senior_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "4 Eye Cases" tab
    And I search for and select the case on 4Eye Cases tab
    Then  I am on case details page and I assert that content of "Investigation" section is visible
    And I am on case details page and I assert that content of "Sar" section is visible
    When I am on case details page and I complete "Sar" section
    And I am on case details page and select "Close" button
    And I provide reason and comment and click save button:
      | Reason  | Confirmed Irrelevant |
      | Comment | AutoTest             |
    Then I assert that action is visible in case audit log and has correct data:
      | Action      | Close                                            |
      | PerformedBy | Demo BGL group L2 Senior Investigator Commercial |
      | Comment     | AutoTest - AutoTest                              |
      | Reason      | Confirmed Irrelevant                             |
    And I assert that action is visible in case audit log and has correct data:
      | Action  | Update Case Investigation            |
      | Comment | Investigation test narrative updated |
    And I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR Narrative               |
      | Comment | SAR test narrative updated updated |
    And I assert that case properties are correct:
      | Assigned To | Demo BGL group L2 Senior Investigator Commercial |
      | Status      | Closed                                           |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Assigned To | Demo BGL group L2 Senior Investigator Commercial |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Status | Linked |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases | Not Visible |
      | 4 Eye Cases     | Not Visible |
    And I am on Main Menu
    And I am logging out

