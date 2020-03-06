#mvn clean verify -Dtags="@FiscalFlagChange" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@FiscalFlagChange
@BGL
@EBE000407-216

Feature: Flags: Fiscal flag change for cases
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
    When I log into NetReveal as "demo eim case investigator bgl"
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
      | Category      | CAF                     |
    Then The case is created and I am on alert details page
    When I am on Alert Details Page and I go to attached case
    And I am on Case Details Page and I click Request For Info action button
    And I provide reason and comment and click save button:
      | Reason  | Additional information needed |
      | Comment | AutoTest                      |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "demo.eimcaseinvestigatorbgl"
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
      | Category      | CAF                     |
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
    When I log into NetReveal as "demo.eimcaseinvestigatorbgl"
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
      | Category      | CAF                     |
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
    When I log into NetReveal as "demo.eimcaseinvestigatorbgl"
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
      | Category      | CAF                     |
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
      | Category      | CAF                     |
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
      | Category      | CAF                     |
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
      | Category      | CAF                     |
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
    When I log into NetReveal as "demo.amlinvestigatorbgl"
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
      | Category      | CAF                     |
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
      | Category      | CAF                     |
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
    When I log into NetReveal as "demo.amlinvestigatorbgl"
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
      | Category      | CAF                     |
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
    When I log into NetReveal as "demo.amlinvestigatorbgl"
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
      | Action     | Update Fiscal Flag  |
      | Comment    | changed to value: Y |
      | FromStatus | Challenge           |
      | ToStatus   | Challenge           |
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag      |
      | Comment    | changed to value: empty |
      | FromStatus | Challenge               |
      | ToStatus   | Challenge               |
    And I am on Main Menu
    And I am logging out

    # === (16) Case/Alert / L2 Investigator / Under Invesigation =======================================================
  Scenario: Fiscal flag change - L2 Investigator - Case status: Under Investigation / Linked Alert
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
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "demo.eimcaseinvestigatorbgl"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "Under Investigation"
    And I am on All Cases Page and I filter the list with user Assignee "Demo BGL group L2"
    And I am on All Cases Page and I select the first not locked case from the list
    Then I am on Case Details Page and I assert that fiscal flag change is not available
    When I am on Case Details page and I select the first alert from Current Alerts
    Then I am on Alert Details Page and I assert that fiscal flag change is not available
    When I am on Alert Details Page and I go to attached case
    And I am on Case Details Page and I click Assign to me action button
    And I am on Case Details page and I change Fiscal flag to "yes"
    Then I am on Case Details page and I see success label
    When I am on Case Details page and I assert that Fiscal flag is set to "yes"
    And I am on Case Details page and I select the first alert from Current Alerts
    And I am on Alert Details Page and I change Fiscal flag to "yes"
    Then I am on Alert Details Page and I see success label
    And I am on Main Menu
    And I am logging out

    # === (21-22) Alert / L1 Analyst  ==================================================================================
  Scenario: Fiscal flag change - L1 Analyst - Alert status: Assigned
    When I log into NetReveal as "demo l1 analyst commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value              |
      | Description   | AutoTest           |
      | Type/Sub-Type | CA - Non Sensitive |
      | Score         | 8888               |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I am on Alert Details Page and I assign the alert to myself
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "demo.amlinvestigatorbgl"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am on All Alerts Page and I list all alerts
    And I am on All Alerts Page and I filter the list with Status "Assigned"
    And I am on All Alerts Page and I filter the list with Description "AutoTest"
    And I am on All Alerts Page and I filter the list with user Assignee "Demo BGL group L1 Analyst Com"
    And I am on All Alerts Page and I select the first non locked alert from the list
    Then I am on Alert Details Page and I assert that fiscal flag change is not available
    When I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I change Fiscal flag to "yes"
    Then I am on Alert Details Page and I see success label
    And I am on Alerts Details page and I assert that Fiscal flag is set to "yes"
    When I am on Alert Details Page and I change Fiscal flag to "Empty"
    Then I am on Alert Details Page and I see success label
    And I assert that action is visible in audit log and has correct data:
      | Action     | Update Fiscal Flag  |
      | Comment    | changed to value: Y |
      | FromStatus | Assigned            |
      | ToStatus   | Assigned            |
    And I assert that action is visible in audit log and has correct data:
      | Action     | Update Fiscal Flag      |
      | Comment    | changed to value: empty |
      | FromStatus | Assigned                |
      | ToStatus   | Assigned                |
    And I am on Main Menu
    And I am logging out

  Scenario: Fiscal flag change - L1 Analyst - Alert status: Awaiting Information
    When I log into NetReveal as "demo l1 analyst commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value              |
      | Description   | AutoTest           |
      | Type/Sub-Type | CA - Non Sensitive |
      | Score         | 8888               |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I am on Alert Details Page and I assign the alert to myself
    When I am on Alert Details Page and I click Request Information button
    And I provide reason and comment and click save button:
      | Reason  | Additional information needed |
      | Comment | AutoTest                      |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "demo.amlinvestigatorbgl"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am on All Alerts Page and I list all alerts
    And I am on All Alerts Page and I filter the list with Status "Awaiting Information"
    And I am on All Alerts Page and I filter the list with Description "AutoTest"
    And I am on All Alerts Page and I filter the list with user Assignee "Demo BGL group L1 Analyst Com"
    And I am on All Alerts Page and I select the first non locked alert from the list
    Then I am on Alert Details Page and I assert that fiscal flag change is not available
    When I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I change Fiscal flag to "yes"
    Then I am on Alert Details Page and I see success label
    And I am on Alerts Details page and I assert that Fiscal flag is set to "yes"
    When I am on Alert Details Page and I change Fiscal flag to "Empty"
    Then I am on Alert Details Page and I see success label
    And I assert that action is visible in audit log and has correct data:
      | Action     | Update Fiscal Flag   |
      | Comment    | changed to value: Y  |
      | FromStatus | Awaiting Information |
      | ToStatus   | Awaiting Information |
    And I assert that action is visible in audit log and has correct data:
      | Action     | Update Fiscal Flag      |
      | Comment    | changed to value: empty |
      | FromStatus | Awaiting Information    |
      | ToStatus   | Awaiting Information    |
    And I am on Main Menu
    And I am logging out

    # === (23-24) Alert / L1 QA  =======================================================================================
  Scenario: Fiscal flag change - L1 QA - Alert status: Reopened After QA
    When I log into NetReveal as "demo l1 analyst commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am on All Alerts Page and I list all alerts
    And I am on All Alerts Page and I filter the list with Status "New"
    And I am on All Alerts Page and I filter the list with FS Incident "No"
    And I am on All Alerts Page and I select the first non locked alert from the list
    When I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete Analysis section
    And I am on Alert Details Page and I click close button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Irrelevant Alert |
      | Comment | AutoTest         |
    And I am on Alert Details Page and I see success label
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "demo l1 support commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I select searched alert on All Alerts Page
    And I am on Alert Details Page and I click Quality Assurance action button
    And I provide reason and comment and click save button:
      | Reason  | Other    |
      | Comment | AutoTest |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "demo.amlinvestigatorbgl"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am on All Alerts Page and I list all alerts
    And I am on All Alerts Page and I filter the list with Status "Quality Assurance"
    And I am on All Alerts Page and I filter the list with user Assignee "Tech L1 Quality Reviewer"
    And I am on All Alerts Page and I select the first non locked alert from the list
    When I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete QA Review section
    And I am on Alert Details Page and I click Assurance NOK action button
    And I provide reason and comment and click save button:
      | Reason  | Other    |
      | Comment | AutoTest |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "demo l1 qa reviewer commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am on All Alerts Page and I list all alerts
    And I am on All Alerts Page and I filter the list with Status "Reopened After QA"
    And I am on All Alerts Page and I filter the list with user Assignee "Demo BGL group L1 Analyst Commercial"
    And I am on All Alerts Page and I select the first non locked alert from the list
    Then I am on Alert Details Page and I assert that fiscal flag change is not available
    When I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I change Fiscal flag to "yes"
    Then I am on Alert Details Page and I see success label
    And I am on Alerts Details page and I assert that Fiscal flag is set to "yes"
    When I am on Alert Details Page and I change Fiscal flag to "Empty"
    Then I am on Alert Details Page and I see success label
    And I assert that action is visible in audit log and has correct data:
      | Action     | Update Fiscal Flag  |
      | Comment    | changed to value: Y |
      | FromStatus | Reopened After QA   |
      | ToStatus   | Reopened After QA   |
    And I assert that action is visible in audit log and has correct data:
      | Action     | Update Fiscal Flag      |
      | Comment    | changed to value: empty |
      | FromStatus | Reopened After QA       |
      | ToStatus   | Reopened After QA       |
    And I am on Main Menu
    And I am logging out

  Scenario: Fiscal flag change - L1 QA - Alert status: Quality Assurance
    When I log into NetReveal as "demo l1 analyst commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am on All Alerts Page and I list all alerts
    And I am on All Alerts Page and I filter the list with Status "New"
    And I am on All Alerts Page and I filter the list with FS Incident "No"
    And I am on All Alerts Page and I select the first non locked alert from the list
    When I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete Analysis section
    And I am on Alert Details Page and I click close button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Irrelevant Alert |
      | Comment | AutoTest         |
    And I am on Alert Details Page and I see success label
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "demo l1 support commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I select searched alert on All Alerts Page
    And I am on Alert Details Page and I click Quality Assurance action button
    And I provide reason and comment and click save button:
      | Reason  | Other    |
      | Comment | AutoTest |
    # alert is in quality assurance status
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "demo l1 qa reviewer commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am on All Alerts Page and I list all alerts
    And I am on All Alerts Page and I filter the list with Status "Quality Assurance"
    And I am on All Alerts Page and I filter the list with user Assignee "Tech L1 Quality Reviewer"
    And I am on All Alerts Page and I select the first non locked alert from the list
    Then I am on Alert Details Page and I assert that fiscal flag change is not available
    When I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I change Fiscal flag to "yes"
    Then I am on Alert Details Page and I see success label
    And I am on Alerts Details page and I assert that Fiscal flag is set to "yes"
    When I am on Alert Details Page and I change Fiscal flag to "Empty"
    Then I am on Alert Details Page and I see success label
    And I assert that action is visible in audit log and has correct data:
      | Action     | Update Fiscal Flag  |
      | Comment    | changed to value: Y |
      | FromStatus | Quality Assurance   |
      | ToStatus   | Quality Assurance   |
    And I assert that action is visible in audit log and has correct data:
      | Action     | Update Fiscal Flag      |
      | Comment    | changed to value: empty |
      | FromStatus | Quality Assurance       |
      | ToStatus   | Quality Assurance       |
    And I am on Main Menu
    And I am logging out
