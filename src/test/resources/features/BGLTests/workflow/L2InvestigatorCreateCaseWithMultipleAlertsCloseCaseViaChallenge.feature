#mvn clean verify -Dtags="@L2InvestigatorCreateCaseWithMultipleAlertsCloseCaseViaChallenge" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorCreateCaseWithMultipleAlertsCloseCaseViaChallenge
@EBE000407-sth17
@BGL
@WORKFLOWS
@todo
  #todo: wkow: sprawdzići poprwić

Feature: L2 Investigator, search --> assign to me
  Description:  L2 Investigator check alert X properties
  L2 Investigator link alert X to new case

  Background:
    Given I open NetReveal Environment
    And I find in database alert:
      | Type/sub-type                 | Ca Sensitive |
      | Alert Source                  | SM           |
      | Customer has any ongoing case | No           |
      | Fs Flag                       | Yes          |
    And I find in database customer:
      | Customer has any ongoing case | No  |
      | Fs Flag                       | Yes |

  Scenario: L2 Investigator - check alert X properties
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    Then I assert that the alert properties are correct:
      | Status        | Escalated            |
      | Assigned To   | Tech L2 Investigator |
      | Type/sub-type | Ca Sensitive         |
      | Fs Flag       | Yes                  |
     # | Branch      | to fil                 |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator -  link alert X to new case - assert domain options
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Automated Alerts L2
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

  Scenario: L2 Investigator -  link alert X to new case
    When I log into NetReveal as "l2_investigator_commercial"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                                       |
      | Name              | Test                                        |
      | Description       | AutoTest - Link Automated Alert to New Case |
      | Type/Sub-Type     | CA - Sensitive                              |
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

  Scenario: L2 Investigator - create manual alert
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create L2 Alert"
    And I search for a customer using Id from database
    And I fill the step2 fields with the following data:
      | field         | value                                                           |
      | Description   | AutoTest - L2, Create a manual alert UAR External Trigger) (L2) |
      | Type/Sub-Type | UAR - Other Department                                          |
      | Score         | 8888                                                            |
    And I click save button to create new alert
    Then The second alert is created and I am on details page
    And I assert that the alert properties are correct:
      | status     | Escalated            |
      | assignedTo | Tech L2 Investigator |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert      |
      | PerformedBy | Demo L2 Investigator |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts        | Not Visible |
      | New Escalated Alerts L2 | Visible     |
    And I am on Main Menu
    And I am logging out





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