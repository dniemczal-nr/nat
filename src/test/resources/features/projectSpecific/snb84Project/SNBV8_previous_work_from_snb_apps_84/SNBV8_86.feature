#mvn clean verify -Dcucumber.filter.tags=@SNBV8_86 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_86

Feature: SNBV8-86 - Rename existing Workflow actions - Renamed key actions Request to Match / Request to Close / Match / Close

  Scenario Outline: CONF - Rename existing Workflow actions
    Given I open NetReveal Environment
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Active/Inactive   | Active     |
      | Status            | New        |
      | Source            | <Source>   |
      | Type/Sub Type     | SSU WLM    |
    And I wait here for: "1" seconds
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    Then I assert that Key Action "Request to Match" is present on Alert Details Page
    And I assert that Key Action "Request to Close" is present on Alert Details Page
    And I do not see button with label: "Match"
    And I do not see button with label: "Refer"
    When I hove over Key Actions button
    And I wait here for: "1" seconds
    And I select key action type: "Assign"
    And I search and select for "SNB SSU Invest*" user in "SSU Investigation Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I select key action type: "Request to Match"
    And I search and select for "SSU Supervisor*" user in "SSU Supervisory Group" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    Then I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click button with label: "Select View"
    When I click on link with text: "Watch List Manager"
    And I click button with label: "Clear"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I wait here for: "1" seconds
    Then I assert that Key Action "Match" is present on Alert Details Page
    And I do not see button with label: "Confirm"
    When I select key action type: "Match"
    And I click button with label: "Confirm"
    And I see following values in dropdown field
      | VALUE         | DROPDOWN FIELD NAME |
      | Domestic      | PEP_TYPE            |
      | Foreign       | PEP_TYPE            |
      | International | PEP_TYPE            |
      | Unknown       | PEP_TYPE            |
    And I click radio button with label: "Stay on this alert"
    And I enter the comment on Action Comment Section and choosing checkbox "On PEP List" on Alert Details Page
    Then I assert that Alert status is "Matched"
    When I select key action type: "Reopen"
    And I search and select for "SNB SSU Investigator*" user in "SSU Investigation Group" group on the Search EIM User Page Investigator Only
    And I add and save comment on the Reason and Comment page
    Then I logout

    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click button with label: "Clear" 
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I wait here for: "1" seconds
    And I click button with label: "Request to Close"
    And I search and select for "SSU Supervisor*" user in "SSU Supervisory Group" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    Then I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click button with label: "Clear"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I wait here for: "1" seconds
    And I click button with label: "Investigation Required"
    And I search and select for "SNB SSU Investigator*" user in "SSU Investigation Group" group on the Search EIM User Page Investigator Only
    And I add and save comment on the Reason and Comment page
    And I click element by id: "WLM_AuditLogs_New_EimInt_v47tab"
    Then I see text: "Request to Match" in : "Action"
    And I see text: "Match" in : "Action"
    And I see text: "Request to Close" in : "Action"

    Examples:
      | user1           | user2         | Source        |
      | ssuinvestigator | ssusupervisor | Real Time     |
      | ssuinvestigator | ssusupervisor | Single Lookup |