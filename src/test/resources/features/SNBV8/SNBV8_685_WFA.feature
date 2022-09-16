@SNBV8
@SNBV8_685
@SNBV8_685b

Feature: SNBV8-685 - Base Platform Configuration -WFA

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "opssupervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I enter value: "16/08/2022" to text field with Id: "WLM_AlertsSearch__WLM_AlertsSearch_CreatedBetween__FROM"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"

  @SNBV8_685_WFA1
  Scenario: Add new role - Operations Supervisor - Match Requested - Escalate to sanctions--Real Time
    When I select value: "Match Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I select value: "Operations Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Operations Supervisor Test User"
    And I click button with label: "Save"
    And I click button with label: "Escalate To Sanctions"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test Users"
    And I click button with label: "Save"
    Then I see page with title: "Search Alerts - WLM View"

  @SNBV8_685_WFA2
  Scenario: Add new role - Operations Supervisor - Match Requested - Investigation Required --Real Time
    When I select value: "Match Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I select value: "Operations Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Operations Supervisor Test User"
    And I click button with label: "Save"
    And I click button with label: "Investigation Required"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    And I click element by id: "WLM_AuditLogs_New_EimInt_v47tab"
    Then I see value: "New" in field: "pairRight fieldspan_SNB_Alert_Status_Resource_Key"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"

  @SNBV8_685_WFA3
  Scenario: Add new role - Operations Supervisor - Close Requested - Escalate to sanctions--Real Time
    And I select value: "Close Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I select value: "Operations Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Operations Supervisor Test User"
    And I click button with label: "Save"
    And I click button with label: "Escalate To Sanctions"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test Users"
    And I click button with label: "Save"
    Then I see page with title: "Search Alerts - WLM View"

  @SNBV8_685_WFA4
  Scenario: Add new role - Operations Supervisor - Close Requested - Investigation Required--Real Time
    When I select value: "Close Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I select value: "Operations Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Operations Supervisor Test User"
    And I click button with label: "Save"
    And I click button with label: "Investigation Required"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "New" in field: "pairRight fieldspan_SNB_Alert_Status_Resource_Key"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"

  @SNBV8_685_WFA5
  Scenario: Add new role - Operations Supervisor - Close Requested - Close without Exclusion--Real Time
    When I select value: "Close Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I select value: "Operations Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Operations Supervisor Test User"
    And I click button with label: "Save"
    And I click button with label: "Close Without Exclusion"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "Closed" in field: "pairRight fieldspan_SNB_Alert_Status_Resource_Key"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"

  @SNBV8_685_WFA6
  Scenario: Add new role - Operations Supervisor - Match Requested - Escalate to sanctions--Single Lookup
    When I select value: "Match Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "Single Lookup" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I select value: "Operations Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Operations Supervisor Test User"
    And I click button with label: "Save"
    And I click button with label: "Escalate To Sanctions"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test Users"
    And I click button with label: "Save"
    Then I see page with title: "Search Alerts - WLM View"

  @SNBV8_685_WFA7
  Scenario: Add new role - Operations Supervisor - Match Requested - Investigation Required --Single Lookup
    When I select value: "Match Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "Single Lookup" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I select value: "Operations Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Operations Supervisor Test User"
    And I click button with label: "Save"
    And I click button with label: "Investigation Required"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    And I click element by id: "WLM_AuditLogs_New_EimInt_v47tab"
    Then I see value: "New" in field: "pairRight fieldspan_SNB_Alert_Status_Resource_Key"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"

  @SNBV8_685_WFA8
  Scenario: Add new role - Operations Supervisor - Close Requested - Escalate to sanctions--Single Lookup
    When I select value: "Close Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "Single Lookup" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I select value: "Operations Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Operations Supervisor Test User"
    And I click button with label: "Save"
    And I click button with label: "Escalate To Sanctions"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test Users"
    And I click button with label: "Save"
    Then I see page with title: "Search Alerts - WLM View"

  @SNBV8_685_WFA9
  Scenario: Add new role - Operations Supervisor - Close Requested - Investigation Required--Single Lookup
    When I select value: "Close Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "Single Lookup" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I select value: "Operations Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Operations Supervisor Test User"
    And I click button with label: "Save"
    And I click button with label: "Investigation Required"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "New" in field: "pairRight fieldspan_SNB_Alert_Status_Resource_Key"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"

  @SNBV8_685_WFA10
  Scenario: Add new role - Operations Supervisor - Close Requested - Close without Exclusion--Single Lookup
    When I select value: "Close Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "Single Lookup" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I select value: "Operations Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Operations Supervisor Test User"
    And I click button with label: "Save"
    And I click button with label: "Close Without Exclusion"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "Closed" in field: "pairRight fieldspan_SNB_Alert_Status_Resource_Key"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"