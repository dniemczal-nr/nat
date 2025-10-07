#mvn clean verify -Dcucumber.filter.tags=@SNBV8_77_34 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_77
@SNBV8_77_34

Feature: SNBV8-77 - SNB Workflow Actions - Escalate to Sanctions (Match Requested) and Ops Investigation Required (Match Requested)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: SNB Workflow Actions - Escalate to Sanctions (Match Requested)
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Source            | <source>   |
      | Active/Inactive   | Active     |
      | Status            | New        |
    And I wait here for: "1" seconds
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I click on Assign To Me link on the All Alerts Page
    And I select key action type: "Request to Close"
    And I search and select for "SNB Operations Super*" user in "Operations Supervisory Group" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    Then I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Close Without Exclusion"
    And I click button with label: "Confirm"
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Closed"

    Examples:
      | user1           | user2         | source        |
      | opsinvestigator | opssupervisor | Real Time     |
      | opsinvestigator | opssupervisor | Single Lookup |

  @SNBV8_77_34a
  Scenario Outline: SNB Workflow Actions - Investigation Required (Match Requested)
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Source            | <source>   |
      | Active/Inactive   | Active     |
      | Status            | New        |
    And I wait here for: "1" seconds
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I click on Assign To Me link on the All Alerts Page
    And I select key action type: "Request to Match"
    And I search and select for "SNB Operations Super*" user in "Operations Supervisory Group" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    Then I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Investigation Required"
    And I search and select for "SNB Ops Invest*" user in "Operations Investigation Group" group on the Search EIM User Page Investigator Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "New" on Alert Details Page

    Examples:
      | user1           | user2         | source        |
      | opsinvestigator | opssupervisor | Real Time     |
      | opsinvestigator | opssupervisor | Single Lookup |