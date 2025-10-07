#mvn clean verify -Dcucumber.filter.tags=@SNBV8_77_2 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_77
@SNBV8_77_2

Feature: SNBV8-77 - SNB Workflow Actions - Investigation Required

  Background:
    Given I open NetReveal Environment

  @SNBV8_77_2a
  Scenario Outline: WFA - Investigation Required - Match Requested / Real Time
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Source            | Real Time  |
      | Active/Inactive   | Active     |
      | Status            | New        |
    And I wait here for: "1" seconds
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I click on Assign To Me link on the All Alerts Page
    And I select key action type: "Request to Match"
    And I search and select for "SNB Operations Super*" user in "Operations Supervisory Group" group on the Search EIM User Page Supervisor Only
    And I see following values in dropdown field
      | VALUE           | DROPDOWN FIELD NAME |
      | Suspected Match | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I am getting Alert ID from main content on Alert Details Page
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
    And I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "New" on Alert Details Page
    When I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | user1           | user2         |
      | opsinvestigator | opssupervisor |

  @SNBV8_77_2b
  Scenario Outline: WFA - Investigation Required - Match Requested / Single Lookup
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value         |
      | Date From         | 01/05/2025    |
      | Assignment Status | Unassigned    |
      | Source            | Single Lookup |
      | Active/Inactive   | Active        |
      | Status            | New           |
    And I wait here for: "1" seconds
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I click on Assign To Me link on the All Alerts Page
    And I select key action type: "Request to Match"
    And I search and select for "SNB Operations Super*" user in "Operations Supervisory Group" group on the Search EIM User Page Supervisor Only
    And I see following values in dropdown field
      | VALUE           | DROPDOWN FIELD NAME |
      | Suspected Match | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I am getting Alert ID from main content on Alert Details Page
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
    And I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "New" on Alert Details Page
    When I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | user1           | user2         |
      | opsinvestigator | opssupervisor |

  @SNBV8_77_2a1
  Scenario Outline: WFA - Investigation Required (Close Requested) / Real Time
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Source            | Real Time  |
      | Active/Inactive   | Active     |
      | Status            | New        |
    And I wait here for: "1" seconds
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I click on Assign To Me link on the All Alerts Page
    And I select key action type: "Request to Close"
    And I search and select for "SNB Operations Super*" user in "Operations Supervisory Group" group on the Search EIM User Page Supervisor Only
    And I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Investigation Needed | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I am getting Alert ID from main content on Alert Details Page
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
    And I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "New" on Alert Details Page
    When I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | user1           | user2         |
      | opsinvestigator | opssupervisor |

  @SNBV8_77_2b1
 Scenario Outline: WFA - Investigation Required (Close Requested) / Single Lookup
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value         |
      | Date From         | 01/05/2025    |
      | Assignment Status | Unassigned    |
      | Source            | Single Lookup |
      | Active/Inactive   | Active        |
      | Status            | New           |
    And I wait here for: "1" seconds
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I click on Assign To Me link on the All Alerts Page
    And I select key action type: "Request to Close"
    And I search and select for "SNB Operations Super*" user in "Operations Supervisory Group" group on the Search EIM User Page Supervisor Only
    And I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Investigation Needed | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I am getting Alert ID from main content on Alert Details Page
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
    And I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "New" on Alert Details Page
    When I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | user1           | user2         |
      | opsinvestigator | opssupervisor |

  #@SNBV8_77_2c1
  #Scenario: WFA - Investigation Required (Close Requested) / Batch
    #When I select value: "Batch" from dropdown list with name: "SOURCE_SYSTEM"
    #And I select value: "Close Requested" from dropdown list with name: "STATUS_ID"
    #And I click button with label: "Search"
    #And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    #And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    #And I select the first not locked alert on All Alerts Page
    #And I click button with label: "Assign"
    #And I enter value: "Sys*" to text field: "USER_NAME"
    #And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    #And I click element by id: "Search"
    #And I click on link with text: "System User"
    #And I enter value: "SNBV8 77 Assign-WFA Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    #Then I see following values in dropdown field
    #  | VALUE                                             | DROPDOWN FIELD NAME  |
    #  | Alert ready for treatment                         | REASON_CODE          |
    #  | Other                                             | REASON_CODE          |
    #  | Reassign in absence                               | REASON_CODE          |
    #When I click button with label: "Save"
    #And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    #Then I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    #And I hove over Key Actions button
    #And I select key action type: "Investigation Required"
    #And I click element by id: "WLM__ReasonAndCommentEdit__REASON_CODE"
    #Then I see value: "Additional Investigation Required" in field: "pairRight fieldspan_EIM_Reason "
    #And I see value: "Other" in field: "pairRight fieldspan_EIM_Reason "
    #When I enter value: "SNBV8 77 Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    #And I select value: "Additional Investigation Required" from dropdown list with name: "REASON_CODE"
    #And I click button with label: "Save"
    #Then I assert that Alert status is "New" on Alert Details Page
    #When I wait here for: "3" seconds
    #And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    #Then I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "