#mvn clean verify -Dcucumber.filter.tags=@SNBV8_685b -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_685
@SNBV8_685b

Feature: SNBV8-685 - Base Platform Configuration - Opssupervisor WFA

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "opssupervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page

  @SNBV8_685_WFA1
  Scenario: Add new role - Operations Supervisor - Match Requested - Escalate to sanctions / Real Time
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Date From       | 01/05/2025      |
      | Active/Inactive | Active          |
      | Status          | Match Requested |
      | Source          | Real Time       |
      | Type/Sub-Type   | Operations WLM  |
    Then I select the first not locked alert on All Alerts Page
    When I select key action type: "Assign"
    And I search and select for "SNB Operations Superv*" user in "Operations Supervisory Group" group on the Search EIM User Page
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    And I select key action type: "Escalate To Sanctions"
    And I click button with label: "Confirm"
    And I search and select for "SNB Sanctions Inv*" user in "Sanctions Investigation Group" group on the Search EIM User Page
    And I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    Then I see page with title: "Search Alerts - WLM View"

  @SNBV8_685_WFA2
  Scenario: Add new role - Operations Supervisor - Match Requested - Investigation Required / Real Time
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Date From       | 01/05/2025      |
      | Active/Inactive | Active          |
      | Status          | Match Requested |
      | Source          | Real Time       |
      | Type/Sub-Type   | Operations WLM  |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign"
    And I search and select for "SNB Operations Superv*" user in "Operations Supervisory Group" group on the Search EIM User Page
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    Then I add and save comment on the Reason and Comment page
    When I select key action type: "Investigation Required"
    And I search and select for "SNB Ops Investigator*" user in "Operations Investigation Group" group on the Search EIM User Page Investigator Only
    And I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    Then I add and save comment on the Reason and Comment page
    When I navigate to Alert Management on Alert Details Page
    Then I assert that Alert status is "New"
    And I see value: "SNB Ops Investigator Test User" in text field with class: "ASSIGNED_TO_NAME"
    And I see value: "SNB Operations Supervisor Test User" in text field with class: "ASSIGNED_BY"
    And I see value: "SNB Operations Supervisor Test User" in text field with class: "WW_LATEST_ACTION_USERNAME"

  @CreateAlertInCloseRequestedStatusRT
  @SNBV8_685_WFA3
  Scenario: Add new role - Operations Supervisor - Close Requested - Escalate to sanctions / Real Time
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Date From       | 01/05/2025      |
      | Active/Inactive | Active          |
      | Status          | Close Requested |
      | Source          | Real Time       |
      | Type/Sub-Type   | Operations WLM  |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign"
    And I search and select for "SNB Operations Superv*" user in "Operations Supervisory Group" group on the Search EIM User Page
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    And I select key action type: "Escalate To Sanctions"
    And I click button with label: "Confirm"
    And I search and select for "SNB Sanctions Inv*" user in "Sanctions Investigation Group" group on the Search EIM User Page
    And I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    Then I see page with title: "Search Alerts - WLM View"

  @CreateAlertInCloseRequestedStatusRT
  @SNBV8_685_WFA4
  Scenario: Add new role - Operations Supervisor - Close Requested - Investigation Required / Real Time
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Date From       | 01/05/2025      |
      | Active/Inactive | Active          |
      | Status          | Close Requested |
      | Source          | Real Time       |
      | Type/Sub-Type   | Operations WLM  |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign"
    And I search and select for "SNB Operations Superv*" user in "Operations Supervisory Group" group on the Search EIM User Page
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    Then I add and save comment on the Reason and Comment page
    When I hove over Key Actions button
    And I select key action type: "Investigation Required"
    And I search and select for "SNB Ops Investigator*" user in "Operations Investigation Group" group on the Search EIM User Page Investigator Only
    And I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    Then I add and save comment on the Reason and Comment page
    When I navigate to Alert Management on Alert Details Page
    Then I assert that Alert status is "New"
    And I see value: "SNB Ops Investigator Test User" in text field with class: "ASSIGNED_TO_NAME"
    And I see value: "SNB Operations Supervisor Test User" in text field with class: "ASSIGNED_BY"
    And I see value: "SNB Operations Supervisor Test User" in text field with class: "WW_LATEST_ACTION_USERNAME"

  @CreateAlertInCloseRequestedStatusRT
  @SNBV8_685_WFA5
  Scenario: Add new role - Operations Supervisor - Close Requested - Close without Exclusion / Real Time
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Date From       | 01/05/2025      |
      | Active/Inactive | Active          |
      | Status          | Close Requested |
      | Source          | Real Time       |
      | Type/Sub-Type   | Operations WLM  |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign"
    And I search and select for "SNB Operations Superv*" user in "Operations Supervisory Group" group on the Search EIM User Page
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    And I hove over Key Actions button
    And I select key action type: "Close Without Exclusion"
    And I click button with label: "Confirm"
    And I see following values in dropdown field
      | VALUE       | DROPDOWN FIELD NAME |
      | False Match | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I navigate to Alert Management on Alert Details Page
    Then I assert that Alert status is "Closed"
    And I see value: "SNB Operations Supervisor Test User" in text field with class: "ASSIGNED_TO_NAME"
    And I see value: "SNB Operations Supervisor Test User" in text field with class: "ASSIGNED_BY"
    And I see value: "SNB Operations Supervisor Test User" in text field with class: "WW_LATEST_ACTION_USERNAME"

  @SNBV8_685_WFA6
  Scenario: Add new role - Operations Supervisor - Match Requested - Escalate to sanctions / Single Lookup
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Date From       | 01/05/2025      |
      | Active/Inactive | Active          |
      | Status          | Match Requested |
      | Source          | Single Lookup   |
      | Type/Sub-Type   | Operations WLM  |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign"
    And I search and select for "SNB Operations Superv*" user in "Operations Supervisory Group" group on the Search EIM User Page
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    And I select key action type: "Escalate To Sanctions"
    And I click button with label: "Confirm"
    And I search and select for "SNB Sanctions Inv*" user in "Sanctions Investigation Group" group on the Search EIM User Page
    And I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    Then I see page with title: "Search Alerts - WLM View"

  @SNBV8_685_WFA7
  Scenario: Add new role - Operations Supervisor - Match Requested - Investigation Required / Single Lookup
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Date From       | 01/05/2025      |
      | Active/Inactive | Active          |
      | Status          | Match Requested |
      | Source          | Single Lookup   |
      | Type/Sub-Type   | Operations WLM  |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign"
    And I search and select for "SNB Operations Superv*" user in "Operations Supervisory Group" group on the Search EIM User Page
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    Then I add and save comment on the Reason and Comment page
    When I select key action type: "Investigation Required"
    And I search and select for "SNB Ops Investigator*" user in "Operations Investigation Group" group on the Search EIM User Page Investigator Only
    And I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    Then I add and save comment on the Reason and Comment page
    When I navigate to Alert Management on Alert Details Page
    Then I assert that Alert status is "New"
    And I see value: "SNB Ops Investigator Test User" in text field with class: "ASSIGNED_TO_NAME"
    And I see value: "SNB Operations Supervisor Test User" in text field with class: "ASSIGNED_BY"
    And I see value: "SNB Operations Supervisor Test User" in text field with class: "WW_LATEST_ACTION_USERNAME"

  @CreateAlertInCloseRequestedStatusSL
  @SNBV8_685_WFA8
  Scenario: Add new role - Operations Supervisor - Close Requested - Escalate to sanctions / Single Lookup
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Date From       | 01/05/2025      |
      | Active/Inactive | Active          |
      | Status          | Close Requested |
      | Source          | Single Lookup   |
      | Type/Sub-Type   | Operations WLM  |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign"
    And I search and select for "SNB Operations Superv*" user in "Operations Supervisory Group" group on the Search EIM User Page
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    And I select key action type: "Escalate To Sanctions"
    And I click button with label: "Confirm"
    And I search and select for "SNB Sanctions Inv*" user in "Sanctions Investigation Group" group on the Search EIM User Page
    And I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    Then I see page with title: "Search Alerts - WLM View"

  @CreateAlertInCloseRequestedStatusSL
  @SNBV8_685_WFA9
  Scenario: Add new role - Operations Supervisor - Close Requested - Investigation Required / Single Lookup
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Date From       | 01/05/2025      |
      | Active/Inactive | Active          |
      | Status          | Close Requested |
      | Source          | Single Lookup   |
      | Type/Sub-Type   | Operations WLM  |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign"
    And I search and select for "SNB Operations Superv*" user in "Operations Supervisory Group" group on the Search EIM User Page
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    And I hove over Key Actions button
    And I select key action type: "Investigation Required"
    And I search and select for "SNB Ops Investigator*" user in "Operations Investigation Group" group on the Search EIM User Page Investigator Only
    And I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    Then I add and save comment on the Reason and Comment page
    When I navigate to Alert Management on Alert Details Page
    Then I assert that Alert status is "New"
    And I see value: "SNB Ops Investigator Test User" in text field with class: "ASSIGNED_TO_NAME"
    And I see value: "SNB Operations Supervisor Test User" in text field with class: "ASSIGNED_BY"
    And I see value: "SNB Operations Supervisor Test User" in text field with class: "WW_LATEST_ACTION_USERNAME"

  @CreateAlertInCloseRequestedStatusSL
  @SNBV8_685_WFA10
  Scenario: Add new role - Operations Supervisor - Close Requested - Close without Exclusion / Single Lookup
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Date From       | 01/05/2025      |
      | Active/Inactive | Active          |
      | Status          | Close Requested |
      | Source          | Single Lookup   |
      | Type/Sub-Type   | Operations WLM  |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign"
    And I search and select for "SNB Operations Superv*" user in "Operations Supervisory Group" group on the Search EIM User Page
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    And I hove over Key Actions button
    And I select key action type: "Close Without Exclusion"
    And I click button with label: "Confirm"
    And I see following values in dropdown field
      | VALUE       | DROPDOWN FIELD NAME |
      | False Match | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I navigate to Alert Management on Alert Details Page
    And I assert that Alert status is "Closed"
    And I see value: "SNB Operations Supervisor Test User" in text field with class: "ASSIGNED_TO_NAME"
    And I see value: "SNB Operations Supervisor Test User" in text field with class: "ASSIGNED_BY"
    And I see value: "SNB Operations Supervisor Test User" in text field with class: "WW_LATEST_ACTION_USERNAME"