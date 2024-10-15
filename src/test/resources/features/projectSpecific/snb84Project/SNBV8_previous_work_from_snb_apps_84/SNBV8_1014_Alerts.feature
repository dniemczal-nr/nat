#mvn clean verify -Dcucumber.filter.tags="@SNBV8_1014_Alerts2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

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
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Date From       | 01/01/2000      |
      | Active/Inactive | Active          |
      | Status          | Close Requested |
    And I select the first not locked alert on All Alerts Page
    And I select first matching Alert checkbox on Alert Details Page
    And I click element by id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47WLM_OutcomeActionFromAllMatches15"
    And I click radio button with label: "Stay on this alert"
    And I click element by id: "WLM_OutcomeActionFromAllMatchesWLM_SaveOutcomeActionFromAllMatches5_spanicon"
    And I click element by id: "WLM_AuditLogs_New_EimInt_v47tab"
    Then I logout

    Examples:
      | users           | values        |
      | sanctsupervisor | Sanctions WLM |
      | ssusupervisor   | SSU WLM       |

  @SNBV8_1014_Alerts2
  Scenario Outline: Validating Operations Supervisor Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I click button with label: "Select View"
    And I click on link with text: "Generic"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_4"
    #And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    When I enter value: "Sanctions WLM" to filter field: "Type/Sub-Type"
    Then I see value: "No records found" in field: "dataTables_empty"
    #When I enter value: "SSU WLM" to filter select field with title: "Type/Sub-Type"
    When I enter value: "SSU WLM" to filter field: "Type/Sub-Type"
    Then I see value: "No records found" in field: "dataTables_empty"
    #When I enter value: "SAMA WLM" to filter select field with title: "Type/Sub-Type"
    When I enter value: "SAMA WLM" to filter field: "Type/Sub-Type"
    Then I see value: "No records found" in field: "dataTables_empty"
    #When I enter value: "Operations WLM" to filter select field with title: "Type/Sub-Type"
    When I enter value: "Operations WLM" to filter field: "Type/Sub-Type"
    Then I see at least: "1" rows in section name: "Matching Alerts"
    And I logout
    Examples:
      | users         |
      | opssupervisor |

  @SNBV8_1014_Alerts3
  Scenario Outline: Validating Sanctions Supervisor Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I click button with label: "Select View"
    And I click on link with text: "Generic"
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
    And I am clearing search criteria on All Alerts Page
    And I click button with label: "Select View"
    And I click on link with text: "Generic"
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
