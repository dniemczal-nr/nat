#mvn clean verify -Dcucumber.filter.tags="@SNBv8_GeneratingAlertsWithStatusClosed" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_GeneratingAlertsWithStatusReopened

Feature: Generating alerts with status Reopened

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if <user> can perform Reopen action from Confirmed status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Type/Sub-Type   | <type>     |
      | Date From       | 01/05/2025 |
      | Active/Inactive | Inactive   |
      | Status          | Closed     |
    And I wait here for: "1" seconds
    #And I click button with label: "Search"
    And I scroll to element with id: "SNB_WLM_AlertsSearchResults_interactiveListTable"
    #And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    #And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter field: "Type/Sub-Type"
    #And I select the first not locked alert on All Alerts Page
    #And I select value: "<type>" from dropdown list with name: "DOMAIN_ID"
    #And I enter value: "<type>" to filter field: "Type/Sub-Type"
    #And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    #And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    #And I enter value: "<type>" to filter field: "Type/Sub-Type"
    #And I select the first not locked alert on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I assert that Alert status is "Closed" on Alert Details Page
    When I hove over Key Actions button
    And I select key action "Reopen" on Alert Details Page
    And I search and select for "<assignToUser>" user in "<group>" group on the Search EIM User Page Investigator Only
    And I continue reopening action "without" removing from Exclusion List & reason "<reason>" on Alert Details Page
    Then I assert that Alert status is "Reopened" on Alert Details Page

    Examples:
      | user            | reason | type          | assignToUser       | group                         |
      #| samasupervisor  | Other  | SAMA WLM      | SNB SAMA Inv*      | SAMA Investigation Group      |
      #| ssusupervisor   | Other  | SSU WLM       | SNB SSU Inv*       | SSU Investigation Group       |
      | sanctsupervisor | Other  | Sanctions WLM | SNB Sanctions Inv* | Sanctions Investigation Group |
