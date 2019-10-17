#mvn clean verify -Dtags="@L2LinkManualAlertToNewCaseWithFiscalFlagAndEdit" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2LinkManualAlertToNewCaseWithFiscalFlagAndEdit
@BGL
@BGLN
@workflow
@EBE000407-181
  
Feature: L2, link manual alert (L1) with fiscal flag to new case
  Description: L2, link manual alert (L1) with fiscal flag to new case

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "l1_analyst_cb"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                     |
      | Description   | AutoTest - L1, Create a manual alert (L1) |
      | Type/Sub-Type | CA - Non Sensitive                        |
      | Score         | 8888                                      |
     #| Fiscal Flag   | Yes |
    #todo: wkow: map Fiscal Flag after BGL Build
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete Analysis section
    And I click Escalate button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2


  Scenario: L2 Investigator - Link Alert To new Case - Assert type options
    When I click Link Alert to New Case button from Key Actions
    #todo: wkow: assert options for Type-SubType - requires list of correct options
    #todo: wkow: assert branch - field should be initially filled with alert's branch
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator - Link alert To new Case And Edit Linked Alert Fiscal Flag
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                             |
      | Name              | Test                              |
      | Description       | AutoTest - Link alert to new case |
      | Type/Sub-Type     | AML - SA Compliance               |
      | Organization Unit | BNPP Fortis                       |
    #todo: wkow: map organisation Unit to change after BGL Build
    Then The case is created and I am on alert details page
    And I assert that the alert properties are correct:
      | status        | Linked               |
      | assigned To   | Demo L2 Investigator |
      | Type/Sub-Type | CA - Non Sensitive     |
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
      | New Escalated Alerts L2  | Not Visible |
    And I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases | Visible |
    When I am on Main Menu
    And I open menu item: "Home Page"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    Then I assert that case properties are correct:
      | status | Under Investigation |
    # | Fiscal Flag   | No|
    #todo: wkow: map Fiscal Flag after BGL Build
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Link to New Case          |
      | PerformedBy | Demo L2 Investigator      |
      | ToStatus    | Under Investigation       |
      | Reason      | Linked to New Case (auto) |
    When I am on Main Menu
    And I open menu item: "Home Page"
    And At Home Page I switch to "My Active Alerts" tab
    And I search for and select the alert on My Active Alerts
    #And I am on Alert Details Page and I edit:
      # | Fiscal Flag   | Yes |
    #todo: wkow: map Fiscal Flag after BGL Build
    Then I assert that the alert properties are correct:
      # | Fiscal Flag   | Yes |
    #todo: wkow: map Fiscal Flag after BGL Build
      | Status  | Linked |
    When I am on Alert Details Page and I go to attached case
   #And I am on case details page and I edit:
      # | Fiscal Flag   | Yes |
    And I assert that case properties are correct:
      # | Fiscal Flag   | Yes |
      | Status  | Under Investigation |
    And I am on Case Details page and select the first alert from Current Alerts tab
    And I assert that the alert properties are correct:
     # | Fiscal Flag   | Yes |
      | Status  | Linked |
    And I am on Main Menu
    And I am logging out



