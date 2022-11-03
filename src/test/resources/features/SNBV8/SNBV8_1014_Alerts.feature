#mvn clean verify -Dcucumber.filter.tags="@SNBV8_1014b" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_1014
@SNBV8_1014b

Feature: SNBV8-1014 - WLM List - Role Domain configuration - Alerts

  Background:
    Given I open NetReveal Environment

  @SNBV8_1014_Alerts1
  Scenario Outline: Performing Exclusion workflow action on SSU WLM Alert and Sanctions WLM Alert
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I enter value: "01/09/2022" to text field: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "<values>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Close Requested" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "1" to text field with Id: "SNB_WLM_AlertsSearchResults_interactiveListTable_WLM_NumberOfMatchesSearch_filterCell_1"
    And I select the first not locked alert on All Alerts Page
    And I select first matching Alert checkbox on Alert Details Page
    And I click element by id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47WLM_OutcomeActionFromAllMatches15"
    And I click radio button with label: "Stay on this alert"
    And I click element by id: "WLM_OutcomeActionFromAllMatchesWLM_SaveOutcomeActionFromAllMatches5_spanicon"
    And I click element by id: "WLM_AuditLogs_New_EimInt_v47tab"
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Action | Outcome and Reason Mass |

    Examples:
      | users           | values        |
      | sanctsupervisor | Sanctions WLM |
      | ssusupervisor   | SSU WLM       |

  @SNBV8_1014_Alerts2
  Scenario Outline: Validating Operations Supervisor Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Generic"
    And I enter value: "01/09/2022" to text field: "CREATION_TIMESTAMP_FROM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    Then I see value: "No records found" in field: "dataTables_empty"
    When I enter value: "SSU WLM" to filter select field with title: "Type/Sub-Type"
    Then I see value: "No records found" in field: "dataTables_empty"
    When I enter value: "SAMA WLM" to filter select field with title: "Type/Sub-Type"
    Then I see value: "No records found" in field: "dataTables_empty"
    When I enter value: "Operations WLM" to filter select field with title: "Type/Sub-Type"
    Then I see at least: "1" rows in section name: "Matching Alerts"

    Examples:
      | users         |
      | opssupervisor |

  @SNBV8_1014_Alerts3
  Scenario Outline: Validating Sanctions Supervisor Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Generic"
    And I enter value: "01/09/2022" to text field: "CREATION_TIMESTAMP_FROM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "SSU WLM" to filter select field with title: "Type/Sub-Type"
    Then I see value: "No records found" in field: "dataTables_empty"
    When I enter value: "SAMA WLM" to filter select field with title: "Type/Sub-Type"
    Then I see value: "No records found" in field: "dataTables_empty"
    When I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    Then I see at least: "1" rows in section name: "Matching Alerts"
    When I enter value: "Operations WLM" to filter select field with title: "Type/Sub-Type"
    Then I see at least: "1" rows in section name: "Matching Alerts"

    Examples:
      | users           |
      | sanctsupervisor |

  @SNBV8_1014_Alerts4
  Scenario Outline: Validating SSU Supervisor Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Generic"
    And I enter value: "01/09/2022" to text field: "CREATION_TIMESTAMP_FROM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    Then I see value: "No records found" in field: "dataTables_empty"
    When I enter value: "Operations WLM" to filter select field with title: "Type/Sub-Type"
    Then I see value: "No records found" in field: "dataTables_empty"
    When I enter value: "SAMA WLM" to filter select field with title: "Type/Sub-Type"
    Then I see value: "No records found" in field: "dataTables_empty"
    When I enter value: "SSU WLM" to filter select field with title: "Type/Sub-Type"
    Then I see at least: "1" rows in section name: "Matching Alerts"

    Examples:
      | users         |
      | ssusupervisor |