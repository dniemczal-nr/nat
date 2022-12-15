#clean verify -Dcucumber.filter.tags=@SNBV8_76 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_76

Feature: SNBV8-76 - Rename existing workflow statuses

  @SNBV8_76_a
  Scenario Outline: CONF - Rename existing workflow statuses
    Given I open NetReveal Environment
    And I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
    When I select value: "<Source>" from dropdown list with name: "SOURCE_SYSTEM"
    Then I see following values in dropdown field
      | VALUE           | DROPDOWN FIELD NAME |
      | Close Requested | STATUS_ID           |
      | Match Requested | STATUS_ID           |
    And I enter value: "Close Requested" to filter select field with title: "Status"
    And I enter value: "Match Requested" to filter select field with title: "Status"
    Then I do not see any value: "Referred " in column name: "Status" in section: "Matching Alerts"
    And I do not see any value: "Suspected " in column name: "Status" in section: "Matching Alerts"
    When I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    Then I see following values in dropdown field
      | VALUE   | DROPDOWN FIELD NAME |
      | Closed  | STATUS_ID           |
      | Matched | STATUS_ID           |
    And I enter value: "Closed" to filter select field with title: "Status"
    And I enter value: "Matched" to filter select field with title: "Status"
    Then I do not see any value: "Confirmed " in column name: "Status" in section: "Matching Alerts"
    And I do not see any value: "Disproved " in column name: "Status" in section: "Matching Alerts"
    And I enter value: "New" to filter select field with title: "Status"
    When I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Assign"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test Users"
    And I enter value: "Assign Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I hove over Key Actions button
    And I wait here for: "3" seconds
    And I select key action type: "Request to Match"
    And I hove over Key Actions button
    And I select key action type: "Assign"
    And I enter value: "SNB*" to text field with Id: "SNB_EIM_WLM_searchEIMUser_Common__EIM_searchEIMUser_userName_Common"
    And I select value: "Sanctions Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Supervisor Test User"
    And I enter value: "Assign Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I logout
    And I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click button with label: "Select View"
    When I click on link with text: "Watch List Manager"
    And I wait here for: "3" seconds
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "<Source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_MyAlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_MyAlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    And I enter value: "Match Requested" to filter select field with title: "Status"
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
    And I hove over Key Actions button
    And I click button with label: "Assign"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test Users"
    And I enter value: "Assign Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I logout
    And I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click button with label: "Select View"
    When I click on link with text: "Watch List Manager"
    And I wait here for: "5" seconds
    And I expand all collapsed elements on the page
    And I select value: "<Source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_MyAlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_MyAlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    And I enter value: "Reopened" to filter select field with title: "Status"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I wait here for: "3" seconds
    When I click element by id: "WLM__uReferSingleAlert(Reopened)_EimInt"
    And I enter value: "SNB*" to text field with Id: "SNB_EIM_WLM_searchEIMUser_Common__EIM_searchEIMUser_userName_Common"
    And I select value: "Sanctions Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Supervisor Test User"
    And I enter value: "Assign Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I logout
    And I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click button with label: "Select View"
    When I click on link with text: "Watch List Manager"
    And I wait here for: "5" seconds
    And I expand all collapsed elements on the page
    And I select value: "<Source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_MyAlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_MyAlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    And I enter value: "Close Requested" to filter select field with title: "Status"
    And I select the first not locked alert on All Alerts Page
    When I select all checkboxes in All Matches tab on Alert Details Page
    And I click button with label: "Close"
    And I click radio button with label: "WLM_OutcomeActionFromAllMatches__WLM_FMGetNextSPAlert__1"
    And I click element by id: "WLM_OutcomeActionFromAllMatchesWLM_SaveOutcomeActionFromAllMatches5"
    And I wait here for: "3" seconds
    When I click element by id: "WLM__uSPReOpen(Disproved)"
    And I click button with label: "Save"
    And I click element by id: "WLM_AuditLogs_New_EimInt_v47tab"
    And I wait here for: "5" seconds
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Status | Close Requested |
    And I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Status | Match Requested |
    And I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Status | Matched |
    And I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Status | Closed |

    Examples:
      | user1             | user2           | Source        |
      | sanctinvestigator | sanctsupervisor | Real Time     |
      | sanctinvestigator | sanctsupervisor | Single Lookup |
      | sanctinvestigator | sanctsupervisor | Batch         |