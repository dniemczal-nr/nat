#mvn clean verify -Dtags="@PriorityFlagChange" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PriorityFlagChange
@EBE000407-215
@BGL

Feature: Flags: Priority flag change for cases
  Description:

  Background:
    Given I open NetReveal Environment

  Scenario: Priority flag change for cases - L2 Investigator - Case status: Suspicious Facts Analysis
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
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field         | value                   |
      | Name          | Test                    |
      | Description   | AutoTest                |
      | Type/Sub-Type | UAR - External Triggers |
      | Category      | CAF                     |
    Then The case is created and I am on alert details page
    When I am on Alert Details Page and I go to attached case
    And I am on Case Details Page and I click Analyse action button
    And I am on Search User Page and I select "Demo BGL role EIM Case Investigator BGL"
    And I provide reason and comment and click save button:
      | Reason  | Suspicious |
      | Comment | AutoTest   |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Demo L2 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "Suspicious Facts Analysis"
    And I am on All Cases Page and I filter the list with user Assignee "Demo BGL role"
    And I am on All Cases Page and I select the first not locked case from the list
    Then I am on Case Details Page and I assert that priority flag change is not available
    When I am on Case Details Page and I click Assign to me action button
    And I am on Case Details page and I change priority flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Priority flag is set to "yes"
    When I am on Case Details page and I change priority flag to "no"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Priority flag is set to "no"
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Priority Flag                      |
      | Comment     | changed to value: Y                       |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | FromStatus  | Suspicious Facts Analysis                 |
      | ToStatus    | Suspicious Facts Analysis                 |
      | Reason      | Update Priority Flag                      |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Priority Flag                      |
      | Comment     | changed to value: N                       |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | FromStatus  | Suspicious Facts Analysis                 |
      | ToStatus    | Suspicious Facts Analysis                 |
      | Reason      | Update Priority Flag                      |
    And I am on Main Menu
    And I am logging out

  Scenario: Priority flag change for cases - L2 Support - Case status: Suspicious Facts Analysis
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
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field         | value                   |
      | Name          | Test                    |
      | Description   | AutoTest                |
      | Type/Sub-Type | UAR - External Triggers |
      | Category      | CAF                     |
    Then The case is created and I am on alert details page
    When I am on Alert Details Page and I go to attached case
    And I am on Case Details Page and I click Analyse action button
    And I am on Search User Page and I select "Demo BGL group L2 Investigator Commercial"
    And I provide reason and comment and click save button:
      | Reason  | Suspicious |
      | Comment | AutoTest   |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "demo l2 support commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "Suspicious Facts Analysis"
    Then I am on All Cases Page and I select the first not locked case from the list
    When I am on Case Details page and I change priority flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Priority flag is set to "yes"
    When I am on Case Details page and I change priority flag to "no"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Priority flag is set to "no"
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Priority Flag                 |
      | Comment     | changed to value: Y                  |
      | PerformedBy | Demo BGL group L2 Support Commercial |
      | FromStatus  | Suspicious Facts Analysis            |
      | ToStatus    | Suspicious Facts Analysis            |
      | Reason      | Update Priority Flag                 |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Priority Flag                 |
      | Comment     | changed to value: N                  |
      | PerformedBy | Demo BGL group L2 Support Commercial |
      | FromStatus  | Suspicious Facts Analysis            |
      | ToStatus    | Suspicious Facts Analysis            |
      | Reason      | Update Priority Flag                 |
    And I am on Main Menu
    And I am logging out