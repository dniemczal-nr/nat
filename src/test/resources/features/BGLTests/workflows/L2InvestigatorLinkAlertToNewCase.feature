#mvn clean verify -Dtags="@L2InvestigatorLinkAlertToNewCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorLinkAlertToNewCase
@BGL
@BGLN
@workflow
@EBE000407-175

Feature: L2 Investigator - Link Alert To New Case
  Description: L2 Investigator Creates alert manually and links it to new case

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "l2_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                               |
      | Description   | AutoTest - L2 Investigator - Link alert to new case |
      | Type/Sub-Type | External Triggers                                   |
      | Score         | 8888                                                |
    And I click save button to create new alert
    Then The alert is created and I am on details page

  Scenario: L2 Investigator - Link Alert To new Case - Assert type options
    When I click Link Alert to New Case button from Key Actions
    And I am on Create Case Page and I asserts that following domain options are available:
      | AML - SA Compliance      |
      | CA - Non Sensitive       |
      | CA - Sensitive           |
      | UAR - Other Department   |
      | UAR - External Triggers  |
      | UAR - UAR - Escalated BH |
      | UAR - Spontaneous        |
    #todo: lw0: assert branch - field should be initially filled with alert's branch
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator - Link Alert To new Case (1)
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                             |
      | Name              | Test                              |
      | Description       | AutoTest - Link alert to new case |
      | Type/Sub-Type     | AML - SA Compliance               |
      | Organization Unit | BNPP Fortis                       |
    Then The case is created and I am on alert details page
    And I assert that the alert properties are correct:
      | status        | Linked               |
      | assigned To   | Demo L2 Investigator |
      | Type/Sub-Type | External Triggers    |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Link to New Case          |
      | PerformedBy | Demo L2 Investigator      |
      | FromStatus  | Escalated                 |
      | ToStatus    | Linked                    |
      | Reason      | Linked to New Case (auto) |
      | AssignedTo  | Demo L2 Investigator      |
    When I am on Main Menu
    And I open menu item: "Home Page"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    Then I assert that case properties are correct:
      | status | Under Investigation |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Link to New Case          |
      | PerformedBy | Demo L2 Investigator      |
      | ToStatus    | Under Investigation       |
      | Reason      | Linked to New Case (auto) |
    And I am on Main Menu
    And I am logging out


  Scenario: L2 Investigator - Link Alert To new Case (2)
    When I am on Main Menu
    And I open menu item: "Home Page"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                             |
      | Name              | Test                              |
      | Description       | AutoTest - Link alert to new case |
      | Type/Sub-Type     | AML - SA Compliance               |
      | Organization Unit | BNPP Fortis                       |
    Then The case is created and I am on alert details page
    And I assert that the alert properties are correct:
      | status        | Linked               |
      | assigned To   | Demo L2 Investigator |
      | Type/Sub-Type | External Triggers    |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Link to New Case          |
      | PerformedBy | Demo L2 Investigator      |
      | FromStatus  | Escalated                 |
      | ToStatus    | Linked                    |
      | Reason      | Linked to New Case (auto) |
      | AssignedTo  | Demo L2 Investigator      |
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
      | Action      | Link to New Case          |
      | PerformedBy | Demo L2 Investigator      |
      | ToStatus    | Under Investigation       |
      | Reason      | Linked to New Case (auto) |
    And I am on Main Menu
    And I am logging out