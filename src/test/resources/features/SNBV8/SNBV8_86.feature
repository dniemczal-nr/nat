#clean verify -Dcucumber.filter.tags=@SNBV8_86 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_86

Feature: SNBV8-86 - CONF - Rename existing Workflow actions - Renamed key actions Request to Match / Request to Close / Match / Close

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "SSU" from dropdown list with name: "DOMAIN_ID"

  Scenario Outline: CONF - Rename existing Workflow actions
    When I select value: "<Source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I click element by id: "WLM_KeyActions_SanctionsAndPEPtab"
    Then I see the key action value: "Request to Match"
    And I see the key action value: "Request to Close"
    And I do not see button with label: "Match"
    And I do not see button with label: "Refer"
    When I click button with label: "Assign"
    And I enter value: "Sys*" to text field: "USER_NAME"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: System User"
    And I enter value: "SNBV8-86" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click button with label: "Request to Match"
    Then I see the key action value: "Match"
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
    And I click button with label: "Request to Close"
    And I enter value: "Sys*" to text field: "USER_NAME"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: System User"
    And I enter value: "SNBV8-86" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I see the key action value: "Close"
    And I do not see button with label: "Outcome"
    When I click element by id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47tab"
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I click element by id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47WLM_OutcomeActionFromAllMatches15_spanicon"
    And I click radio button with label: "Stay on this alert"
    And I click element by id: "WLM_OutcomeActionFromAllMatchesWLM_SaveOutcomeActionFromAllMatches5"
    Then I see the key action value: "Reopen"
    When I click element by id: "WLM_AuditLogs_New_EimInt_v47tab"
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Action | Request to Match |
    And I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Action | Match |
    And I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Action | Request to Close |
    And I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Action | Outcome and Reason Mass |

    Examples:
      | Source        |
      | Real Time     |
      | Single Lookup |
      | Batch         |