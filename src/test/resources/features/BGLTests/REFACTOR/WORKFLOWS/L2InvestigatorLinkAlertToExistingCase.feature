#mvn clean verify -Dtags="@L2InvestigatorLinkAlertToExistingCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorLinkAlertToExistingCase
@EBE000407-178
@BGL
@WORKFLOWS

Feature: L2 Investigator - Link Alert To Existing Case
  Description: L2 Investigator Creates alert manually and links it to new case

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "Demo L2 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                   |
      | Description   | AutoTest                |
      | Type/Sub-Type | UAR - External Triggers |
      | Score         | 8888                    |
    And I click save button to create new alert
    Then The alert is created and I am on details page

  Scenario: L2 Investigator - Link Alert To Existing Case - assert cases types
    When I click Link Alert to Existing Case button from Key Actions
    And I list all cases on Search for Cases Page
    Then I assert that the list of searched cases is empty for all the status options except for:
      | Under Investigation        |
      | Awaiting Information       |
      | Suspicious Facts Analysis  |
      | Update SAR / Investigation |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator - Link Alert To Existing Case (1)
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field         | value                    |
      | Name          | Test                     |
      | Description   | AutoTest - Existing Case |
      | Type/Sub-Type | UAR - External Triggers  |
      | Category      | CAF                      |
    Then The case is created and I am on alert details page
    When I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                               |
      | Description   | AutoTest - L2 Investigator - Link alert to new case |
      | Type/Sub-Type | UAR - External Triggers                             |
      | Score         | 8888                                                |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I click Link Alert to Existing Case button from Key Actions
    And I am on Search Case Page and search and select matching case using caseName
    And I provide reason and comment and click save button:
      | Reason  | Linked to Existing Case (auto) |
      | Comment | AutoTest                       |
    Then I assert that the alert properties are correct:
      | status        | Linked                                    |
      | assigned To   | Demo BGL group L2 Investigator Commercial |
      | Type/Sub-Type | UAR - External Triggers                   |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Link to Existing Case                     |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | FromStatus  | Escalated                                 |
      | ToStatus    | Linked                                    |
      | Reason      | Linked to Existing Case (auto)            |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    When I am on Alert Details Page and I go to attached case
    Then I am on Case Details page and I see the alert on list on Current Alerts tab
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Link to Existing Case                     |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | ToStatus    | Under Investigation                       |
      | Reason      | Linked to Existing Case (auto)            |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator - Link Alert To Existing Case (2)
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field         | value                    |
      | Name          | Test                     |
      | Description   | AutoTest - Existing Case |
      | Type/Sub-Type | UAR - External Triggers  |
      | Category      | CAF                      |
    Then The case is created and I am on alert details page
    When I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                               |
      | Description   | AutoTest - L2 Investigator - Link alert to new case |
      | Type/Sub-Type | UAR - External Triggers                             |
      | Score         | 8888                                                |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I am on Main Menu
    And I open menu item: "Home Page"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    When I click Link Alert to Existing Case button from Key Actions
    And I am on Search Case Page and search and select matching case using caseName
    And I provide reason and comment and click save button:
      | Reason  | Linked to Existing Case (auto) |
      | Comment | AutoTest                       |
    Then I assert that the alert properties are correct:
      | status        | Linked                                    |
      | assigned To   | Demo BGL group L2 Investigator Commercial |
      | Type/Sub-Type | UAR - External Triggers                   |
    When I am on Alert Details Page and I go to attached case
    Then I am on Case Details page and I see the alert on list on Current Alerts tab
    When I am on Main Menu
    And I open menu item: "Home Page"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Alerts L2 | Not Visible |
    And I am on Main Menu
    And I am logging out