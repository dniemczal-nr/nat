#mvn clean verify -Dtags="@L2InvestigatorLinkAlertToNewCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorLinkAlertToNewCase
@EBE000407-175
@BGL
@WORKFLOWS

Feature: L2 Investigator - Link Alert To New Case
  Description: L2 Investigator Creates alert manually and links it to new case

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "Demo L2 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                               |
      | Description   | AutoTest - L2 Investigator - Link alert to new case |
      | Type/Sub-Type | UAR - External Triggers                             |
      | Score         | 8888                                                |
    And I click save button to create new alert
    Then The alert is created and I am on details page

  Scenario: L2 Investigator - Link Alert To new Case - Assert type options
    When I click Link Alert to New Case button from Key Actions
    And I am on Create Case Page and I asserts that following domain options are available:
      | CA - Non Sensitive      |
      | CA - Sensitive          |
      | UAR - Escalated BH      |
      | UAR - External Triggers |
      | UAR - Other Department  |
      | UAR - Spontaneous       |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator - Link Alert To new Case (1)
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field         | value                             |
      | Name          | Test                              |
      | Description   | AutoTest - Link alert to new case |
      | Type/Sub-Type | UAR - External Triggers           |
      | Category      | CAF                               |
    Then The case is created and I am on alert details page
    And I assert that the alert properties are correct:
      | status        | Linked                                    |
      | assigned To   | Demo BGL group L2 Investigator Commercial |
      | Type/Sub-Type | UAR - External Triggers                   |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Link to New Case                          |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | FromStatus  | Escalated                                 |
      | ToStatus    | Linked                                    |
      | Reason      | Linked to New Case (auto)                 |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    When I am on Main Menu
    And I open menu item: "Home Page"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    Then I assert that case properties are correct:
      | status | Under Investigation |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Link to New Case                          |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | ToStatus    | Under Investigation                       |
      | Reason      | Linked to New Case (auto)                 |
    And I am on Main Menu
    And I am logging out


  Scenario: L2 Investigator - Link Alert To new Case (2)
    When I am on Main Menu
    And I open menu item: "Home Page"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field         | value                             |
      | Name          | Test                              |
      | Description   | AutoTest - Link alert to new case |
      | Type/Sub-Type | CA - Non Sensitive                |
      | Category      | CAF                               |
    Then The case is created and I am on alert details page
    And I assert that the alert properties are correct:
      | status        | Linked                                    |
      | assigned to   | Demo BGL group L2 Investigator Commercial |
      | type/sub-type | UAR - External Triggers                   |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Link to New Case                          |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | FromStatus  | Escalated                                 |
      | ToStatus    | Linked                                    |
      | Reason      | Linked to New Case (auto)                 |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    When I am on Main Menu
    And I open menu item: "Home Page"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Alerts L2 | Not Visible |
    When I am on Main Menu
    And I open menu item: "Home Page"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    Then I assert that case properties are correct:
      | status | Under Investigation |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Link to New Case                          |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | ToStatus    | Under Investigation                       |
      | Reason      | Linked to New Case (auto)                 |
    And I am on Main Menu
    And I am logging out

  Scenario: Assert branch inheritance
    When I am on Alert Details Page and I check branch
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field         | value                             |
      | Name          | Test                              |
      | Description   | AutoTest - Link alert to new case |
      | Type/Sub-Type | UAR - External Triggers           |
      | Category      | CAF                               |
    Then The case is created and I am on alert details page
    When I am on Alert Details Page and I go to attached case
    Then I am on Case Details Page and I assert that case branch is the same as alerts
    And I am on Main Menu
    And I am logging out