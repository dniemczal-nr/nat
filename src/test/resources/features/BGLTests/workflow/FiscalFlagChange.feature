#mvn clean verify -Dtags="@FiscalFlagChange" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@FiscalFlagChange
@BGL
@EBE000407-216
@todo

Feature: Fiscal flag change for cases
  Description:

  Background:
    Given I open NetReveal Environment

    # === (17-20) Case / L2 Investigator ===============================================================================

  Scenario: Fiscal flag change - L2 Investigator - Case status: Suspicious Facts Analysis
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
    Then The case is created and I am on alert details page
    When I am on Alert Details Page and I go to attached case
    And I am on Case Details Page and I click Analyse action button
    And I am on Search User Page and I select "Demo BGL group L2 Investigator Commercial"
    And I provide reason and comment and click save button:
      | Reason  | Suspicious |
      | Comment | AutoTest   |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Test L2 Investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "Suspicious Facts Analysis"
    And I am on All Cases Page and I filter the list with user Assignee "Demo BGL group L2"
    And I am on All Cases Page and I select the first not locked case from the list
    Then I am on Case Details Page and I assert that fiscal flag change is not available
    When I am on Case Details Page and I click Assign to me action button
    And I am on Case Details page and I change Fiscal flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Fiscal flag is set to "yes"
    When I am on Case Details page and I change Fiscal flag to "Empty"
    And I am on Case Details page and I see success label
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag        |
      | Comment    | changed to value: Y       |
      | FromStatus | Suspicious Facts Analysis |
      | ToStatus   | Suspicious Facts Analysis |
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag        |
      | Comment    | changed to value: empty   |
      | FromStatus | Suspicious Facts Analysis |
      | ToStatus   | Suspicious Facts Analysis |
    And I am on Main Menu
    And I am logging out

  Scenario: Fiscal flag change - L2 Investigator - Case status: Awaiting information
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
    Then The case is created and I am on alert details page
    When I am on Alert Details Page and I go to attached case
    And I am on Case Details Page and I click Request For Info action button
    And I provide reason and comment and click save button:
      | Reason  | Additional information needed |
      | Comment | AutoTest                      |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Test L2 Investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "Awaiting Information"
    And I am on All Cases Page and I filter the list with user Assignee "Demo BGL group L2"
    And I am on All Cases Page and I select the first not locked case from the list
    Then I am on Case Details Page and I assert that fiscal flag change is not available
    When I am on Case Details Page and I click Assign to me action button
    And I am on Case Details page and I change Fiscal flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Fiscal flag is set to "yes"
    When I am on Case Details page and I change Fiscal flag to "Empty"
    And I am on Case Details page and I see success label
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag   |
      | Comment    | changed to value: Y  |
      | FromStatus | Awaiting Information |
      | ToStatus   | Awaiting Information |
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag      |
      | Comment    | changed to value: empty |
      | FromStatus | Awaiting Information    |
      | ToStatus   | Awaiting Information    |
    And I am on Main Menu
    And I am logging out

  Scenario: Fiscal flag change - L2 Investigator - Case status: SAR Ready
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
    Then The case is created and I am on alert details page
    When I am on Alert Details Page and I go to attached case
    And I am on Case Details Page and I click Analyse action button
    And I am on Search User Page and I select "Demo BGL group L2 Investigator Commercial"
    And I provide reason and comment and click save button:
      | Reason  | Suspicious |
      | Comment | AutoTest   |
    And I am on Case Details Page and I click SAR Sign Off action button
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Demo L3 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "SAR Review"
    And I am on All Cases Page and I filter the list with user Assignee "Tech L3"
    Then I am on All Cases Page and I select the first not locked case from the list
    And I am on Case Details Page and I click Assign to me action button
    And I am on Case Details Page and I click File action button
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Test L2 Investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "SAR Ready"
    And I am on All Cases Page and I filter the list with user Assignee "Demo BGL group L2"
    And I am on All Cases Page and I select the first not locked case from the list
    Then I am on Case Details Page and I assert that fiscal flag change is not available
    When I am on Case Details Page and I click Assign to me action button
    And I am on Case Details page and I change Fiscal flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Fiscal flag is set to "yes"
    When I am on Case Details page and I change Fiscal flag to "Empty"
    And I am on Case Details page and I see success label
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag  |
      | Comment    | changed to value: Y |
      | FromStatus | SAR Ready           |
      | ToStatus   | SAR Ready           |
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag      |
      | Comment    | changed to value: empty |
      | FromStatus | SAR Ready               |
      | ToStatus   | SAR Ready               |
    And I am on Main Menu
    And I am logging out

  Scenario: Fiscal flag change - L2 Investigator - Case status: Update SAR / Investigation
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
    Then The case is created and I am on alert details page
    When I am on Alert Details Page and I go to attached case
    And I am on Case Details Page and I click Analyse action button
    And I am on Search User Page and I select "Demo BGL group L2 Investigator Commercial"
    And I provide reason and comment and click save button:
      | Reason  | Suspicious |
      | Comment | AutoTest   |
    And I am on Case Details Page and I click SAR Sign Off action button
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Demo L3 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "SAR Review"
    And I am on All Cases Page and I filter the list with user Assignee "Tech L3"
    Then I am on All Cases Page and I select the first not locked case from the list
    And I am on Case Details Page and I click Assign to me action button
    And I am on Case Details Page and I click Rework action button
    And I provide reason and comment and click save button:
      | Reason  | Rework Investigation |
      | Comment | AutoTest             |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Test L2 Investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "Update SAR / Investigation"
    And I am on All Cases Page and I filter the list with user Assignee "Demo BGL group L2"
    And I am on All Cases Page and I select the first not locked case from the list
    Then I am on Case Details Page and I assert that fiscal flag change is not available
    When I am on Case Details Page and I click Assign to me action button
    And I am on Case Details page and I change Fiscal flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Fiscal flag is set to "yes"
    When I am on Case Details page and I change Fiscal flag to "Empty"
    And I am on Case Details page and I see success label
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag         |
      | Comment    | changed to value: Y        |
      | FromStatus | Update SAR / Investigation |
      | ToStatus   | Update SAR / Investigation |
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag         |
      | Comment    | changed to value: empty    |
      | FromStatus | Update SAR / Investigation |
      | ToStatus   | Update SAR / Investigation |
    And I am on Main Menu
    And I am logging out

    # === (15) Case / L3 Investigator / Any Active Status ==============================================================

  Scenario: Fiscal flag change - L3 Investigator - Case status: Awaiting Information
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
    Then The case is created and I am on alert details page
    When I am on Alert Details Page and I go to attached case
    And I am on Case Details Page and I click Request For Info action button
    And I provide reason and comment and click save button:
      | Reason  | Additional information needed |
      | Comment | AutoTest                      |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Demo L3 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "Awaiting Information"
    Then I am on All Cases Page and I select the first not locked case from the list
    When I am on Case Details page and I change Fiscal flag to "yes"
    And I am on Case Details page and I see success label
    Then I am on Case Details page and I assert that Fiscal flag is set to "yes"
    When I am on Case Details page and I change Fiscal flag to "Empty"
    And I am on Case Details page and I see success label
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Fiscal Flag                        |
      | Comment     | changed to value: Y                       |
      | PerformedBy | Demo BGL group L3 Investigator Commercial |
      | FromStatus  | Awaiting Information                      |
      | ToStatus    | Awaiting Information                      |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Fiscal Flag                        |
      | Comment     | changed to value: empty                   |
      | PerformedBy | Demo BGL group L3 Investigator Commercial |
      | FromStatus  | Awaiting Information                      |
      | ToStatus    | Awaiting Information                      |
    And I am on Main Menu
    And I am logging out

  Scenario: Fiscal flag change - L3 Investigator - Case status: Under Investigation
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
    Then The case is created and I am on alert details page
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Demo L3 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "Under Investigation"
    And I am on All Cases Page and I filter the list with user Assignee "Demo BGL group L2"
    And I am on All Cases Page and I select the first not locked case from the list
    And I am on Case Details page and I change Fiscal flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Fiscal flag is set to "yes"
    When I am on Case Details page and I change Fiscal flag to "Empty"
    And I am on Case Details page and I see success label
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag  |
      | Comment    | changed to value: Y |
      | FromStatus | Under Investigation |
      | ToStatus   | Under Investigation |
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag      |
      | Comment    | changed to value: empty |
      | FromStatus | Under Investigation     |
      | ToStatus   | Under Investigation     |
    And I am on Main Menu
    And I am logging out

  Scenario: Fiscal flag change - L3 Investigator - Case status: 4 Eye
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
    Then The case is created and I am on alert details page
    And I am on Alert Details Page and I go to attached case
    And I am on Case Details page and I click 4EYE Action Button
    And I provide reason and comment and click save button:
      | Reason  | Other    |
      | Comment | AutoTest |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Demo L3 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "4 Eye"
    And I am on All Cases Page and I filter the list with user Assignee "Demo BGL group L2"
    And I am on All Cases Page and I select the first not locked case from the list
    And I am on Case Details page and I change Fiscal flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Fiscal flag is set to "yes"
    When I am on Case Details page and I change Fiscal flag to "Empty"
    And I am on Case Details page and I see success label
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag  |
      | Comment    | changed to value: Y |
      | FromStatus | 4 Eye               |
      | ToStatus   | 4 Eye               |
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag      |
      | Comment    | changed to value: empty |
      | FromStatus | 4 Eye                   |
      | ToStatus   | 4 Eye                   |
    And I am on Main Menu
    And I am logging out

  Scenario: Fiscal flag change - L3 Investigator - Case status: Suspicious Facts Analysis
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
    Then The case is created and I am on alert details page
    When I am on Alert Details Page and I go to attached case
    And I am on Case Details Page and I click Analyse action button
    And I am on Search User Page and I select "Demo BGL group L2 Investigator Commercial"
    And I provide reason and comment and click save button:
      | Reason  | Suspicious |
      | Comment | AutoTest   |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Demo L3 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "Suspicious Facts Analysis"
    And I am on All Cases Page and I filter the list with user Assignee "Demo BGL group L2"
    And I am on All Cases Page and I select the first not locked case from the list
    And I am on Case Details page and I change Fiscal flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Fiscal flag is set to "yes"
    When I am on Case Details page and I change Fiscal flag to "Empty"
    And I am on Case Details page and I see success label
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag        |
      | Comment    | changed to value: Y       |
      | FromStatus | Suspicious Facts Analysis |
      | ToStatus   | Suspicious Facts Analysis |
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag        |
      | Comment    | changed to value: empty   |
      | FromStatus | Suspicious Facts Analysis |
      | ToStatus   | Suspicious Facts Analysis |
    And I am on Main Menu
    And I am logging out

  Scenario: Fiscal flag change - L3 Investigator - Case status: SAR Ready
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
    Then The case is created and I am on alert details page
    When I am on Alert Details Page and I go to attached case
    And I am on Case Details Page and I click Analyse action button
    And I am on Search User Page and I select "Demo BGL group L2 Investigator Commercial"
    And I provide reason and comment and click save button:
      | Reason  | Suspicious |
      | Comment | AutoTest   |
    And I am on Case Details Page and I click SAR Sign Off action button
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Demo L3 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "SAR Review"
    And I am on All Cases Page and I filter the list with user Assignee "Tech L3"
    Then I am on All Cases Page and I select the first not locked case from the list
    And I am on Case Details Page and I click Assign to me action button
    And I am on Case Details Page and I click File action button
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Test L3 Investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "SAR Ready"
    And I am on All Cases Page and I filter the list with user Assignee "Demo BGL group L2"
    And I am on All Cases Page and I select the first not locked case from the list
    And I am on Case Details page and I change Fiscal flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Fiscal flag is set to "yes"
    When I am on Case Details page and I change Fiscal flag to "Empty"
    And I am on Case Details page and I see success label
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag  |
      | Comment    | changed to value: Y |
      | FromStatus | SAR Ready           |
      | ToStatus   | SAR Ready           |
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag      |
      | Comment    | changed to value: empty |
      | FromStatus | SAR Ready               |
      | ToStatus   | SAR Ready               |
    And I am on Main Menu
    And I am logging out

  Scenario: Fiscal flag change - L3 Investigator - Case status: SAR Review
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
    Then The case is created and I am on alert details page
    When I am on Alert Details Page and I go to attached case
    And I am on Case Details Page and I click Analyse action button
    And I am on Search User Page and I select "Demo BGL group L2 Investigator Commercial"
    And I provide reason and comment and click save button:
      | Reason  | Suspicious |
      | Comment | AutoTest   |
    And I am on Case Details Page and I click SAR Sign Off action button
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Demo L3 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "SAR Review"
    And I am on All Cases Page and I filter the list with user Assignee "Tech L3"
    And I am on All Cases Page and I select the first not locked case from the list
    And I am on Case Details page and I change Fiscal flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Fiscal flag is set to "yes"
    When I am on Case Details page and I change Fiscal flag to "Empty"
    And I am on Case Details page and I see success label
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag  |
      | Comment    | changed to value: Y |
      | FromStatus | SAR Review          |
      | ToStatus   | SAR Review          |
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag      |
      | Comment    | changed to value: empty |
      | FromStatus | SAR Review              |
      | ToStatus   | SAR Review              |
    And I am on Main Menu
    And I am logging out

  Scenario: Fiscal flag change - L3 Investigator - Case status: Update SAR / Investigation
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
    Then The case is created and I am on alert details page
    When I am on Alert Details Page and I go to attached case
    And I am on Case Details Page and I click Analyse action button
    And I am on Search User Page and I select "Demo BGL group L2 Investigator Commercial"
    And I provide reason and comment and click save button:
      | Reason  | Suspicious |
      | Comment | AutoTest   |
    And I am on Case Details Page and I click SAR Sign Off action button
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Demo L3 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "Update SAR / Investigation"
    And I am on All Cases Page and I filter the list with user Assignee "Demo BGL group L2 Investigator"
    And I am on All Cases Page and I select the first not locked case from the list
    And I am on Case Details page and I change Fiscal flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Fiscal flag is set to "yes"
    When I am on Case Details page and I change Fiscal flag to "Empty"
    And I am on Case Details page and I see success label
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag         |
      | Comment    | changed to value: Y        |
      | FromStatus | Update SAR / Investigation |
      | ToStatus   | Update SAR / Investigation |
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag         |
      | Comment    | changed to value: empty    |
      | FromStatus | Update SAR / Investigation |
      | ToStatus   | Update SAR / Investigation |
    And I am on Main Menu
    And I am logging out

  Scenario: Fiscal flag change - L3 Investigator - Case status: Challenge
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
    Then The case is created and I am on alert details page
    When I am on Alert Details Page and I go to attached case
    And I am on Case Details Page and I click Analyse action button
    And I am on Search User Page and I select "Demo BGL group L2 Investigator Commercial"
    And I provide reason and comment and click save button:
      | Reason  | Suspicious |
      | Comment | AutoTest   |
    And I am on Case Details Page and I click SAR Sign Off action button
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Demo L3 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "SAR Review"
    And I am on All Cases Page and I filter the list with user Assignee "Tech L3"
    Then I am on All Cases Page and I select the first not locked case from the list
    When I am on Case Details Page and I click Assign to me action button
    And I am on Case Details Page and I click Decline action button
    And I am on Search User Page and I select "Demo BGL group L3 Senior Investigator Commercial"
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Test L3 Investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "Challenge"
    And I am on All Cases Page and I filter the list with user Assignee "Demo BGL group L3 Senior Investigator Commercial"
    And I am on All Cases Page and I select the first not locked case from the list
    And I am on Case Details page and I change Fiscal flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Fiscal flag is set to "yes"
    When I am on Case Details page and I change Fiscal flag to "Empty"
    And I am on Case Details page and I see success label
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag         |
      | Comment    | changed to value: Y        |
      | FromStatus | Challenge |
      | ToStatus   | Challenge |
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag         |
      | Comment    | changed to value: empty    |
      | FromStatus | Challenge |
      | ToStatus   | Challenge |
    And I am on Main Menu
    And I am logging out


    #Examples:
    #  | active status              |
    #  | Awaiting Information       | done
    #  | Under Investigation        | done
    #  | 4-eyes                     | done
    #  | Suspicious Facts Analysis  | done
    #  | SAR Ready                  | done
    #  | SAR Review                 | done
    #  | Challenge                  | done
    #  | Update SAR / Investigation | done