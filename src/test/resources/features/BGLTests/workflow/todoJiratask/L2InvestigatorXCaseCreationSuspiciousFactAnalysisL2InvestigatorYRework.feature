#mvn clean verify -Dtags="@L2InvestigatorXCaseCreationSuspiciousFactAnalysisL2InvestigatorYRework" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorXCaseCreationSuspiciousFactAnalysisL2InvestigatorYRework
@BGL
@BGLN
@workflow
@EBE000407-sth13

Feature: L2 Investigator, case creation --> SFI --> Rework
  Description:  L2 Investigator X check alert properties
                L2 Investigator X link alert to new case
                L2 Investigator X Analysis
                L2 Investigator Y Rework


  Background:
    Given I open NetReveal Environment
    And I find in database alert:
      | Type/sub-type                 | Ca - Non Sensitive |
      | Status                        | Escalated          |
      | Alert Source                  | Batch Bridge       |
      | Customer has any ongoing case | Yes                |
      | Employee of Bank              | No                 |
      | Fs Flag                       | No                 |

  Scenario: L2 Investigator X - check alert properties
    When I log into NetReveal as "l2_investigator_commercial"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    Then I assert that the alert properties are correct:
      | Status        | Escalated            |
      | Assigned To   | Tech L2 Investigator |
      | Type/sub-type | Ca - Non Sensitive   |
     # | Branch | todo  |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator X -  link alert to new case - assert domain options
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
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Automated Alerts L2
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                                       |
      | Name              | Test                                        |
      | Description       | AutoTest - Link Automated Alert to New Case |
      | Type/Sub-Type     | Ca - Non Sensitive                          |
      | Organization Unit | FRTSLUCML                                   |
    Then The case is created and I am on alert details page
    And I assert that the alert properties are correct:
      | Status        | Linked                                    |
      | Assigned To   | Demo BGL group L2 Investigator Commercial |
      | Type/sub-type | Ca - Non Sensitive                      |
    # | Branch | todo  |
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

  Scenario: L2 Investigator X, analyst
#todo
  Scenario: L2 Investigator Y, rework
    #todo

