#mvn clean verify -Dtags="@EncoderUarOtherDepCreateManualAlertL2InvestigatorAssign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EncoderUarOtherDepCreateManualAlertL2InvestigatorAssign
@EBE000407-224
@BGL
@WORKFLOWS
@ok

Feature: Workflow: Encoder UAR Other Department create manual alert (L2), L2  'assign to me'

  Background:
    Given I open NetReveal Environment

  Scenario: Encoder UAR Other Department - Create Manual Alert - Assert domain options
    When I log into NetReveal as "encoder_uar_other_department_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "*"
    And I select first customer from the list
    Then I assert that domain dropdown does not contain options:
      | CA - Non Sensitive     |
      | CA - Sensitive         |
      | UAR - Escalated BH     |
      | UAR - Spontaneous      |
      | UAR - External trigger |
      | UAR - External trigger |
    Then I assert that domain dropdown contains only options:
      | UAR - Other Department |
    And I am on Main Menu
    And I am logging out

  Scenario: Encoder UAR Other Department - Create Manual Alert
    When I log into NetReveal as "encoder_uar_other_department_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                                                    |
      | Description   | AutoTest - Encoder UAR Other Department Commercial - Create Manual Alert |
      | Type/Sub-Type | UAR - Other Department                                                   |
      | Score         | 8888                                                                     |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I assert that the alert properties are correct:
      | status      | Escalated            |
      | Assigned To | Tech L2 Investigator |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert                                        |
      | PerformedBy | Demo BGL group Encoder UAR other department Commercial |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator - 'assign to me' action on alert created by Encoder
    When I log into NetReveal as "encoder_uar_other_department_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                                                    |
      | Description   | AutoTest - Encoder UAR Other Department Commercial - Create Manual Alert |
      | Type/Sub-Type | UAR - Other Department                                                   |
      | Score         | 8888                                                                     |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I am on All Alerts Page and I select the first non locked alert from the list
    And I am on Alert Details Page and I assign the alert to myself
    Then I am on Alert Details Page and I see success label
    And I assert that the alert properties are correct:
      | Status      | Escalated                                 |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me                              |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | ToStatus    | Escalated                                 |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    And I am on Main Menu
    And I am logging out

