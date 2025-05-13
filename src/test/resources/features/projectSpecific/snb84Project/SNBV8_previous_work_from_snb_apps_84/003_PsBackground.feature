#mvn clean verify -Dcucumber.filter.tags="@SNBV8_statusflip" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PsBackground
@SNBV8_workflowactions
@SNBV8_statusflip

Feature: SNBV8 SNB Workflow Actions to move alerts into required status in QA

  @QAWFA_1
  Scenario Outline: Switching Alerts from Status New to Match Requested of domains OPS_WLM and Source "<source>"
    Given I open NetReveal Environment
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Active/Inactive   | Active     |
      | Status            | New        |
      | Type/Sub-Type     | <type>     |
    And I select value: "Operations WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Ops Investigator Test User"
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "New" on Alert Details Page
    When I hove over Key Actions button
    And I click button with label: "Request to Match"
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Match Requested" on Alert Details Page

    Examples:
      | source        | user1           | user2         | username1                      | assignedToUser1                | username2                  | assignedToUser2                     | group1                         | group2                       | type           |
      | Real Time     | opsinvestigator | opssupervisor | SNB Ops Investigator Test User | SNB Ops Investigator Test User | SNB Operations Supervisor* | SNB Operations Supervisor Test User | Operations Investigation Group | Operations Supervisory Group | Operations WLM |
      | Single Lookup | opsinvestigator | opssupervisor | SNB Ops Investigator Test User | SNB Ops Investigator Test User | SNB Operations Supervisor* | SNB Operations Supervisor Test User | Operations Investigation Group | Operations Supervisory Group | Operations WLM |
      #| Batch         | opsinvestigator | opssupervisor | SNB Ops Investigator Test User | SNB Ops Investigator Test User | SNB Operations Supervisor* | SNB Operations Supervisor Test User | Operations Investigation Group | Operations Supervisory Group | Operations WLM |

  @QAWFA_1a
  Scenario Outline: Switching Alerts from Status New to Match Requested of domains SANC_WLM and Source "<source>"
    Given I open NetReveal Environment
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Active/Inactive   | Active     |
      | Status            | New        |
    And I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter field: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Sanctions Investigator Test User"
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "New" on Alert Details Page
    When I hove over Key Actions button
    And I click button with label: "Request to Match"
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Match Requested" on Alert Details Page

    Examples:
      | source        | user1           | user2         | username1                      | assignedToUser1                | username2                  | assignedToUser2                     | group1                         | group2                       | type           |
      | Real Time     | sanctinvestigator | sanctsupervisor | SNB Sanctions Investigator Test User | SNB Sanctions Investigator Test User | SNB Sanctions Supervisor* | SNB Sanctions Supervisor Test User | Sanctions Investigation Group | Sanctions Supervisory Group | Sanctions WLM | 
      | Single Lookup | sanctinvestigator | sanctsupervisor | SNB Sanctions Investigator Test User | SNB Sanctions Investigator Test User | SNB Sanctions Supervisor* | SNB Sanctions Supervisor Test User | Sanctions Investigation Group | Sanctions Supervisory Group | Sanctions WLM |
      #| Batch         | sanctinvestigator | sanctsupervisor | SNB Sanctions Investigator Test User | SNB Sanctions Investigator Test User | SNB Sanctions Supervisor* | SNB Sanctions Supervisor Test User | Sanctions Investigation Group | Sanctions Supervisory Group | Sanctions WLM |


  @QAWFA_2
  Scenario Outline: Switching Alerts from Status New to Close Requested of domains OPS_WLM and Source "<source>"
    Given I open NetReveal Environment
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Active/Inactive   | Active     |
      | Status            | New        |
      | Type/Sub-Type     | <type>     |
    And I select value: "Operations WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Ops Investigator Test User"
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "New" on Alert Details Page
    When I hove over Key Actions button
    And I click button with label: "Request to Close"
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Close Requested" on Alert Details Page

    Examples:
      | source        | user1           | user2         | username1                      | assignedToUser1                | username2                  | assignedToUser2                     | group1                         | group2                       | type           |
      | Real Time     | opsinvestigator | opssupervisor | SNB Ops Investigator Test User | SNB Ops Investigator Test User | SNB Operations Supervisor* | SNB Operations Supervisor Test User | Operations Investigation Group | Operations Supervisory Group | Operations WLM |
      | Single Lookup | opsinvestigator | opssupervisor | SNB Ops Investigator Test User | SNB Ops Investigator Test User | SNB Operations Supervisor* | SNB Operations Supervisor Test User | Operations Investigation Group | Operations Supervisory Group | Operations WLM |
      #| Batch         | opsinvestigator | opssupervisor | SNB Ops Investigator Test User | SNB Ops Investigator Test User | SNB Operations Supervisor* | SNB Operations Supervisor Test User | Operations Investigation Group | Operations Supervisory Group | Operations WLM |


  @QAWFA_2a
  Scenario Outline: Switching Alerts from Status New to Close Requested of domains SANC_WLM and Source "<source>"
    Given I open NetReveal Environment
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts: 
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Active/Inactive   | Active     |
      | Status            | New        |
    And I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter field: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button 
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search" 
    And I click on link with text: "SNB Sanctions Investigator Test User"
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "New" on Alert Details Page
    When I hove over Key Actions button
    And I click button with label: "Request to Close"
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page 
    Then I assert that Alert status is "Close Requested" on Alert Details Page
    
    Examples:
      | source        | user1           | user2         | username1                      | assignedToUser1                | username2                  | assignedToUser2                     | group1                         | group2                       | type           |
      | Real Time     | sanctinvestigator | sanctsupervisor | SNB Sanctions Investigator Test User | SNB Sanctions Investigator Test User | SNB Sanctions Supervisor* | SNB Sanctions Supervisor Test User | Sanctions Investigation Group | Sanctions Supervisory Group | Sanctions WLM | 
      | Single Lookup | sanctinvestigator | sanctsupervisor | SNB Sanctions Investigator Test User | SNB Sanctions Investigator Test User | SNB Sanctions Supervisor* | SNB Sanctions Supervisor Test User | Sanctions Investigation Group | Sanctions Supervisory Group | Sanctions WLM |
      #| Batch         | sanctinvestigator | sanctsupervisor | SNB Sanctions Investigator Test User | SNB Sanctions Investigator Test User | SNB Sanctions Supervisor* | SNB Sanctions Supervisor Test User | Sanctions Investigation Group | Sanctions Supervisory Group | Sanctions WLM |

  @QAWFA_2b
  Scenario Outline: Switching Alerts from Status New to Close Requested of domains SSU_WLM and Source "<source>"
    Given I open NetReveal Environment
    And I log into NetReveal as "ssuinvestigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    When I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "SSU WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Assign"
    And I select value: "SSU Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB SSU Investigator Test User"
    And I add and save comment on the Reason and Comment page
    When I hove over Key Actions button
    And I click button with label: "Request to Close"
    And I select value: "SSU Investigation Group*" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB SSU Investigator Test User"
    And I add and save comment on the Reason and Comment page

    Examples:
      | source        |
      | Real Time     |
      | Single Lookup |
      #| Batch         |
      #| Batch         |
      #| Batch         |
      #| Batch         |

  @QAWFA_3
  Scenario Outline: Switching Alerts from Status New to Reopened of domains Sanction_WLM and WLMView
    Given I open NetReveal Environment
    And I log into NetReveal as "sanctinvestigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    When I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter field: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Assign"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test User"
    And I add and save comment on the Reason and Comment page
    And I hove over Key Actions button
    And I wait here for: "3" seconds
    And I select key action type: "Request to Match"
    And I hove over Key Actions button
    And I select key action type: "Assign"
    And I select value: "Sanctions Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Supervisor Test User"
    And I add and save comment on the Reason and Comment page
    And I logout
    And I log into NetReveal as "sanctsupervisor"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click button with label: "Select View"
    When I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_MyAlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_MyAlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter field: "Type/Sub-Type"
    And I enter value: "Match Requested" to filter field: "Status"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I wait here for: "3" seconds
    When I click button with label: "Match"
    And I enter value: "test" to text field with Id: "WLM__ReasonCommentFlags__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I enter the comment on Action Comment Section and choosing checkbox "On PEP List" on Alert Details Page
    When I hove over Key Actions button
    And I click button with label: "Reopen"
    And I click button with label: "Save"

    Examples:
      | source        |
      | Real Time     |
      | Single Lookup |
      #| Batch         |
      #| Batch         |
