#clean verify -Dcucumber.filter.tags=@SNBV8_77_WFA19 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_77
@SNBV8_77_19

Feature: SNBV8-77 - SNB Workflow Actions - Close Without Exclusion

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Operations WLM" from dropdown list with name: "DOMAIN_ID"

  @SNBV8_77_19a
  Scenario: WFA - Close Without Exclusion / Real Time
    When I select value: "Close Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "Sys*" to text field: "USER_NAME"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "System User"
    And I enter value: "SNBV8 77 Assign-WFA Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    When I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click element by id: "SNB_WLM__uCloseWithoutExclusion"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | False Match                                       | REASON_CODE          |
    When I enter value: "SNBV8 77 Assign-WFA Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Closed" on Alert Details Page
    When I wait here for: "3" seconds
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

  @SNBV8_77_19b
  Scenario: WFA - Close Without Exclusion / Single Lookup
    When I select value: "Close Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "Single Lookup" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "Sys*" to text field: "USER_NAME"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "System User"
    And I enter value: "SNBV8 77 Assign-WFA Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    When I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click element by id: "SNB_WLM__uCloseWithoutExclusion"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | False Match                                       | REASON_CODE          |
    When I enter value: "SNBV8 77 Assign-WFA Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Closed" on Alert Details Page
    When I wait here for: "3" seconds
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

  #@SNBV8_77_19c
  #Scenario: WFA - Close Without Exclusion / Batch
    #When I select value: "Close Requested" from dropdown list with name: "STATUS_ID"
    #And I select value: "Batch" from dropdown list with name: "SOURCE_SYSTEM"
    #And I click button with label: "Search"
    #And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    #And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    #And I select the first not locked alert on All Alerts Page
    #And I click button with label: "Assign"
    #And I enter value: "Sys*" to text field: "USER_NAME"
    #And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    #And I click element by id: "Search"
    #And I click on link with text: "System User"
    #And I enter value: "SNBV8 77 Assign-WFA Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    #Then I see following values in dropdown field
     # | VALUE                                             | DROPDOWN FIELD NAME  |
     # | Alert ready for treatment                         | REASON_CODE          |
     # | Other                                             | REASON_CODE          |
     # | Reassign in absence                               | REASON_CODE          |
    #When I click button with label: "Save"
    #And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    #Then I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    #When I click element by id: "SNB_WLM__uCloseWithoutExclusion"
    #Then I see following values in dropdown field
     # | VALUE                                             | DROPDOWN FIELD NAME  |
     # | False Match                                       | REASON_CODE          |
    #When I enter value: "SNBV8 77 Assign-WFA Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    #And I click button with label: "Save"
    #Then I assert that Alert status is "Closed" on Alert Details Page
    #When I wait here for: "3" seconds
    #And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    #Then I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

  @SNBV8_77_19a1
  Scenario: WFA - Report - Match Requested / Real Time
    When I select value: "Match Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "Sys*" to text field: "USER_NAME"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "System User"
    And I enter value: "SNBV8 77 Assign-WFA Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    When I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click element by id: "SNB_WLM_uAlertReport"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Other                                             | REASON_CODE          |
    When I click radio button with label: "Stay on this alert"
    And I enter the comment on Action Comment Section and choosing checkbox "On PEP List" on Alert Details Page
    Then I assert that Alert status is "Reported" on Alert Details Page
    When I wait here for: "3" seconds
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

  @SNBV8_77_19b1
  Scenario: WFA - Report - Match Requested / Single Lookup
    When I select value: "Match Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "Single Lookup" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "Sys*" to text field: "USER_NAME"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "System User"
    And I enter value: "SNBV8 77 Assign-WFA Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    When I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click element by id: "SNB_WLM_uAlertReport"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Other                                             | REASON_CODE          |
    When I click radio button with label: "Stay on this alert"
    And I enter the comment on Action Comment Section and choosing checkbox "On PEP List" on Alert Details Page
    Then I assert that Alert status is "Reported" on Alert Details Page
    When I wait here for: "3" seconds
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

  #@SNBV8_77_19c1
  #Scenario: WFA - Report - Match Requested / Batch
    #When I select value: "Match Requested" from dropdown list with name: "STATUS_ID"
    #And I select value: "Batch" from dropdown list with name: "SOURCE_SYSTEM"
    #And I click button with label: "Search"
    #And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    #And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    #And I select the first not locked alert on All Alerts Page
    #And I click button with label: "Assign"
    #And I enter value: "Sys*" to text field: "USER_NAME"
    #And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    #And I click element by id: "Search"
    #And I click on link with text: "System User"
    #And I enter value: "SNBV8 77 Assign-WFA Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    #Then I see following values in dropdown field
      #| VALUE                                             | DROPDOWN FIELD NAME  |
      #| Alert ready for treatment                         | REASON_CODE          |
      #| Other                                             | REASON_CODE          |
      #| Reassign in absence                               | REASON_CODE          |
    #When I click button with label: "Save"
    #And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    #Then I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    #When I click element by id: "SNB_WLM_uAlertReport"
    #Then I see following values in dropdown field
      #| VALUE                                             | DROPDOWN FIELD NAME  |
      #| Other                                             | REASON_CODE          |
    #When I click radio button with label: "Stay on this alert"
    #And I enter the comment on Action Comment Section and choosing checkbox "On PEP List" on Alert Details Page
    #Then I assert that Alert status is "Reported" on Alert Details Page
    #When I wait here for: "3" seconds
    #And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    #Then I see value: "System User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    #And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
