#mvn clean verify -Dtags="@L2GetNextAlertFunctionality" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2GetNextAlertFunctionality
@EBE000407-174
@EBE000407-118
@BGL
@WORKFLOWS

Feature: L2 Investigator clicks MyWork>Get Next Alert L2
  Description: The GET NEXT functionality at Level 2

  Background:
    Given I open NetReveal Environment

  Scenario: Check GET NEXT button functionality at level 2 (New Escalated Automated Alerts L2)
    When I log into NetReveal as "Demo L2 Investigator Commercial"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I get ID of the first alert from the New Escalated Automated Alerts L2 list
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert Auto L2"
    Then I am on Alert Details Page and I check the alert ID
    And I assert that the alert properties are correct:
      | Status      | Escalated                                 |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Get Next Alert                            |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | FromStatus  | Escalated                                 |
      | ToStatus    | Escalated                                 |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    And I am on Main Menu
    And I am logging out

  Scenario: Check GET NEXT button functionality at level 2 (New Escalated Automated Alerts L2)
    When I log into NetReveal as "Demo L2 Investigator Commercial"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I get ID of the first alert from the New Escalated Automated Alerts L2 list
    And I click Get Next Alert Button on New Escalated Automated Alerts L2
    Then I am on Alert Details Page and I check the alert ID
    And I assert that the alert properties are correct:
      | Status      | Escalated                                 |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Get Next Alert                            |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | FromStatus  | Escalated                                 |
      | ToStatus    | Escalated                                 |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    And I am on Main Menu
    And I am logging out

  Scenario: Check GET NEXT button functionality at level 2 (New Escalated Alerts L2)
    When I log into NetReveal as "demo l2 investigator commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value              |
      | Description   | AutoTest           |
      | Type/Sub-Type | UAR - Escalated BH |
      | Score         | 8888               |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Demo L2 Investigator Commercial"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I get ID of the first alert from the list
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert L2"
    Then I am on Alert Details Page and I check the alert ID
    And I assert that the alert properties are correct:
      | Status      | Escalated                                 |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Get Next Alert                            |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | FromStatus  | Escalated                                 |
      | ToStatus    | Escalated                                 |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    And I am on Main Menu
    And I am logging out

  Scenario: Check GET NEXT button functionality at level 2 (New Escalated Alerts L2)
    When I log into NetReveal as "demo l2 investigator commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value              |
      | Description   | AutoTest           |
      | Type/Sub-Type | UAR - Escalated BH |
      | Score         | 8888               |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Demo L2 Investigator Commercial"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I get ID of the first alert from the New Escalated Alerts L2 list
    And I click Get Next Alert Button on New Escalated Alerts L2
    Then I am on Alert Details Page and I check the alert ID
    And I assert that the alert properties are correct:
      | Status      | Escalated                                 |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Get Next Alert                            |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | FromStatus  | Escalated                                 |
      | ToStatus    | Escalated                                 |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    And I am on Main Menu
    And I am logging out
