#mvn clean verify -Dtags="@L2InvestigatorXCaseCreationSuspiciousFactAnalysisL2InvestigatorYRework" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorXCaseCreationSuspiciousFactAnalysisL2InvestigatorYRework
@EBE000407-sth13
@BGL
@WORKFLOWS

Feature: L2 Investigator X, check alert properties , create case, suspicious fact analyst to L2 Y, L2 Y rework to L2 X
  Description:
  L2 Investigator X check alert properties
  L2 Investigator X link alert to new case
  L2 Investigator X Analysis to Y
  L2 Investigator Y Rework to X

  Background:
    Given I open NetReveal Environment
    And I find in database alert:
      | Assigned to   | Tech L2 Investigator |
      | Org Unit      | Commercial           |
      | Type/sub-type | CA - Sensitive       |
      | Status        | Escalated            |


  Scenario: L2 Investigator X - check alert properties
    When I log into NetReveal as "l2_investigator_commercial"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Automated Alerts L2
    Then I assert that the alert properties are correct:
      | Status        | Escalated            |
      | Assigned To   | Tech L2 Investigator |
      | Type/sub-type | CA - Sensitive   |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator X -  create case, Suspicious fact analyst to Y, L2 Investigator Y - rework to X
    When I log into NetReveal as "l2_investigator_commercial"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Automated Alerts L2
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field         | value                                       |
      | Name          | Test                                        |
      | Description   | AutoTest - Link Automated Alert to New Case |
      | Type/Sub-Type | CA - Sensitive                              |
    Then The case is created and I am on alert details page
    And I assert that the alert properties are correct:
      | Status        | Linked                                    |
      | Assigned To   | Demo BGL group L2 Investigator Commercial |
      | Type/sub-type | CA - Sensitive                        |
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
      | New Escalated Alerts L2 | Not Visible |
    And I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases         | Visible     |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "Home Page"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and I complete "Investigation" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update Case Narrative        |
      | Comment | Investigation test narrative |
    When I am on case details page and I complete "SAR" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR narrative |
      | Comment | SAR test narrative   |
    And I am on case details page and select "Analyse" button
    And I search for and select "Test L2 Investigator" user on case reassign user search page
    Then I assert that there are following options available on Reason Dropdown:
      | Suspicious |
    And I provide reason and comment and click save button:
      | Reason  | Suspicious                     |
      | Comment | Suspicious Facts Analysis Test |
    Then I assert that New Case properties are correct:
      | Assigned To   | Test L2 Investigator      |
      | Status        | Suspicious Facts Analysis |
      | Type/Sub-Type | CA - Sensitive        |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Status        | Linked               |
      | Assigned to   | Test L2 Investigator |
      | Type/sub-type | CA - Sensitive       |
    And I assert that action is visible in case audit log and has correct data:
      | Action  | Analyse                        |
      | Comment | Suspicious Facts Analysis Test |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "Home Page"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and I complete "Investigation" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update Case Narrative               |
      | Comment | Investigation test narrative update |
    When I am on case details page and I complete "SAR" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR narrative      |
      | Comment | SAR test narrative update |
    When I am on case details page and select "Rework" button
    And I provide reason and comment and click save button:
      | Reason  | Rework Investigation      |
      | Comment | Rework Investigation Test |
    Then I assert that New Case properties are correct:
      | Assigned To   | Demo BGL group L2 Investigator Commercial |
      | Status        | Under Investigation                       |
      | Type/Sub-Type | CA - Sensitive                            |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "test_l2_investigator"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases  | Not Visible |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_investigator_commercial"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases  | Visible |
    And I am on Main Menu
    And I am logging out


