#clean verify -Dcucumber.filter.tags=@SNBV8_77_WFA7810 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_77
@SNBV8_77_WFA7810

Feature: SNBV8-77 - SNB Workflow Actions - Reopen (from Reported) | WFA: Request Info (from Reopened)

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Generic"
    And I enter value: "01/09/2022" to text field with Id: "EIM_AlertsSearch__EIM_SearchAlertCreatedBetween__FROM"
    And I click element by id: "EIM__AllAlerts_SupplementaryAttributes"
    And I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Reported" from dropdown list with name: "STATUS_ID"
    And I select value: "Operations WLM" from dropdown list with name: "DOMAIN_ID"

  @SNBV8_77_WFA7810a
  Scenario: WFA - Reopen (from Reported) / WFA - Request Info (from Reopened) / Info Received / Real Time
    When I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "system *" to text field with Id: "SNB_EIM_searchEIMUser_Common__EIM_searchEIMUser_userName_Common"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: System User"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    When I enter value: "SNBV8 Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    When I click button with label: "Reopen"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Additional Investigation Required                 | REASON_CODE          |
      | Other                                             | REASON_CODE          |
    When I enter value: "SNBV8 Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Reopened"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    When I click button with label: "Request Info"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Information Required                              | REASON_CODE          |
    When I enter value: "SNBV8 Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Awaiting Information"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    When I click button with label: "Info Received"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Information Required                              | REASON_CODE          |
    When I enter value: "SNBV8 Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Reopened" on Alert Details Page
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"

  @SNBV8_77_WFA7810b
  Scenario: WFA - Reopen (from Reported) / WFA - Request Info (from Reopened) / Info Received / Single Lookup
    When I select value: "Single Lookup" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "system *" to text field with Id: "SNB_EIM_searchEIMUser_Common__EIM_searchEIMUser_userName_Common"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: System User"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    When I enter value: "SNBV8 Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    When I click button with label: "Reopen"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Additional Investigation Required                 | REASON_CODE          |
      | Other                                             | REASON_CODE          |
    When I enter value: "SNBV8 Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Reopened"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    When I click button with label: "Request Info"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Information Required                              | REASON_CODE          |
    When I enter value: "SNBV8 Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Awaiting Information"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    When I click button with label: "Info Received"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Information Required                              | REASON_CODE          |
    When I enter value: "SNBV8 Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Reopened" on Alert Details Page
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"

  #@SNBV8_77_WFA7810c
  #Scenario: WFA - Reopen (from Reported) / WFA - Request Info (from Reopened) / Info Received / Batch
    #When I select value: "Batch" from dropdown list with name: "SOURCE_SYSTEM"
    #And I click button with label: "Search"
    #And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_1"
    #And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_4"
    #And I select the first not locked alert on All Alerts Page
    #And I click button with label: "Assign"
    #And I enter value: "system *" to text field with Id: "SNB_EIM_searchEIMUser_Common__EIM_searchEIMUser_userName_Common"
    #And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    #And I click button with label: "Search"
    #And I click element with label: "Select User: System User"
    #Then I see following values in dropdown field
     # | VALUE                                             | DROPDOWN FIELD NAME  |
     # | Alert ready for treatment                         | REASON_CODE          |
     # | Other                                             | REASON_CODE          |
     # | Reassign in absence                               | REASON_CODE          |
    #When I enter value: "SNBV8 Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    #And I click button with label: "Save"
    #And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    #Then I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    #When I click button with label: "Reopen"
    #Then I see following values in dropdown field
    #  | VALUE                                             | DROPDOWN FIELD NAME  |
    #  | Additional Investigation Required                 | REASON_CODE          |
    #  | Other                                             | REASON_CODE          |
    #When I enter value: "SNBV8 Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    #And I click button with label: "Save"
    #And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    #Then I assert that Alert status is "Reopened"
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    #When I click button with label: "Request Info"
    #Then I see following values in dropdown field
    #  | VALUE                                             | DROPDOWN FIELD NAME  |
    #  | Information Required                              | REASON_CODE          |
    #When I enter value: "SNBV8 Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    #And I click button with label: "Save"
    #And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    #Then I assert that Alert status is "Awaiting Information"
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    #When I click button with label: "Info Received"
    #Then I see following values in dropdown field
    #  | VALUE                                             | DROPDOWN FIELD NAME  |
    #  | Information Required                              | REASON_CODE          |
    #When I enter value: "SNBV8 Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    #And I click button with label: "Save"
    #And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    #Then I assert that Alert status is "Reopened" on Alert Details Page
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
