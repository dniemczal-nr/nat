#clean verify -Dcucumber.filter.tags=@SNBV8_86 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_86

Feature: SNBV8-86 - Rename existing Workflow actions - Renamed key actions Request to Match / Request to Close / Match / Close

  Scenario Outline: CONF - Rename existing Workflow actions
    Given I open NetReveal Environment
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "SSU WLM" from dropdown list with name: "DOMAIN_ID"
    When I select value: "<Source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    #And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I click element by id: "WLM_KeyActions_SanctionsAndPEPtab"
    Then I assert that Key Action "Request to Match" is present on Alert Details Page
    And I assert that Key Action "Request to Close" is present on Alert Details Page
    And I do not see button with label: "Match"
    And I do not see button with label: "Refer"
    And I hove over Key Actions button
    And I wait here for: "3" seconds
    And I select key action type: "Assign"
    And I select value: "SSU Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB SSU Investigator Test User"
    And I enter value: "SNBV8-86" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click button with label: "Request to Match"
    And I select key action type: "Assign"
    And I select value: "SSU Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SSU Supervisor Test User"
    And I enter value: "Assign Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I logout
    And I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click button with label: "Select View"
    When I click on link with text: "Watch List Manager"
    #And I search remembered Alert on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I wait here for: "3" seconds
    #Then I see the key action value: "Match"
    Then I assert that Key Action "Match" is present on Alert Details Page
    And I do not see button with label: "Confirm"
    When I click button with label: "Match"
    And I click element by id: "WLM__ReasonCommentFlags__PEP_TYPE"
    Then I see value: "Domestic" in field: "pairRight fieldspan_WLM__PEPType "
    And I see value: "Foreign" in field: "pairRight fieldspan_WLM__PEPType "
    And I see value: "International" in field: "pairRight fieldspan_WLM__PEPType "
    And I see value: "Unknown" in field: "pairRight fieldspan_WLM__PEPType "
    When I click radio button with label: "Stay on this alert"
    And I enter the comment on Action Comment Section and choosing checkbox "On PEP List" on Alert Details Page
    And I click button with label: "Reopen"
    And I click button with label: "Save"
    And I select key action type: "Assign"
    And I select value: "SSU Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB SSU Investigator Test User"
    And I enter value: "Assign Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I logout
    And I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click button with label: "Select View"
    When I click on link with text: "Watch List Manager"
    #And I search remembered Alert on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I wait here for: "3" seconds
    And I click button with label: "Request to Close"
    And I enter value: "S*" to text field: "USER_NAME"
    And I select value: "SSU Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SSU Supervisor Test User"
    And I enter value: "Assign Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I click button with label: "Save"
    And I logout
    And I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click button with label: "Select View"
    When I click on link with text: "Watch List Manager"
    #And I search remembered Alert on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I wait here for: "3" seconds
    #Then I see the key action value: "Close"
    Then I assert that Key Action "Close" is present on Alert Details Page
    And I do not see button with label: "Outcome"
    When I click element by id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47tab"
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I click element by id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47WLM_OutcomeActionFromAllMatches15_spanicon"
    And I click radio button with label: "Stay on this alert"
    And I click element by id: "WLM_OutcomeActionFromAllMatchesWLM_SaveOutcomeActionFromAllMatches5"
    #Then I see the key action value: "Reopen"
    Then I assert that Key Action "Reopen" is present on Alert Details Page
    When I click element by id: "WLM_AuditLogs_New_EimInt_v47tab"
    #Then I assert that following keys and values are present in audit log entries on Alert Details Page:
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page:
      | Action | Request to Match |
    #When I go to previous page "1" in Audit Log tab on Alert Details Page
    When I navigate to "Audit Logs" tab on Alert Details screen on Alert Details Page
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page:
      | Action | Match |
    When I navigate to "Audit Logs" tab on Alert Details screen on Alert Details Page
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page:
      | Action | Request to Close |
    When I navigate to "Audit Logs" tab on Alert Details screen on Alert Details Page
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page:
      | Action | Outcome and Reason Mass |

    Examples:
      | user1           | user2         | Source        |
      | ssuinvestigator | ssusupervisor | Real Time     |
      | ssuinvestigator | ssusupervisor | Single Lookup |
      #| ssuinvestigator | ssusupervisor | Batch         |
