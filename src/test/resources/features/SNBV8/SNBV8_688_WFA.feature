#clean verify -Dcucumber.filter.tags=@SNBV8_688b -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_688
@SNBV8_688b

Feature: SNBV8-688 Add new role - Sanctions Supervisor - WFA

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "sanctsupervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"

  @SNBV8_688_WFA1
  Scenario Outline: WFA - Investigation Required / Close Requested
    When I select value: "<Source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Close Requested" from dropdown list with name: "STATUS_ID"
    And I wait here for: "3" seconds
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Sanctions Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Sanctions Supervisor Test User"
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Investigation Required"
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    When I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "New" on Alert Details Page
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | Source        |
      | Real Time     |
      | Single Lookup |
      | Batch         |

  @SNBV8_688_WFA2
  Scenario Outline: WFA - Close and WFA - Reopen / Close Requested
    When I select value: "<Source2>" from dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Close Requested" from dropdown list with name: "STATUS_ID"
    And I wait here for: "3" seconds
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    And I enter value: "1" to text field with Id: "SNB_WLM_AlertsSearchResults_interactiveListTable_WLM_NumberOfMatchesSearch_filterCell_1"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Sanctions Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Sanctions Supervisor Test User"
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    When I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I select all checkboxes in All Matches tab on Alert Details Page
    And I click button with label: "Close"
    And I click radio button with label: "WLM_OutcomeActionFromAllMatches__WLM_FMGetNextSPAlert__1"
    And I click element by id: "WLM_OutcomeActionFromAllMatchesWLM_SaveOutcomeActionFromAllMatches5"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Closed"
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Reopen"
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    When I enter value: "test" to text field with Id: "WLM__ReasonAndComment_for_ReOpen__WLM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Reopened" on Alert Details Page
    And I wait here for: "3" seconds
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | Source2       |
      | Real Time     |
      | Single Lookup |
      | Batch         |

  @SNBV8_688_WFA2_MM
  Scenario Outline: WFA - Close and WFA - Reopen / Close Requested
    When I select value: "<SourceM>" from dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Close Requested" from dropdown list with name: "STATUS_ID"
    And I wait here for: "3" seconds
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    And I enter value: "2" to text field with Id: "SNB_WLM_AlertsSearchResults_interactiveListTable_WLM_NumberOfMatchesSearch_filterCell_0"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Sanctions Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Sanctions Supervisor Test User"
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I select all checkboxes in All Matches tab on Alert Details Page
    And I click button with label: "Close"
    And I click radio button with label: "WLM_OutcomeActionFromAllMatches__WLM_FMGetNextSPAlert__1"
    And I click element by id: "WLM_OutcomeActionFromAllMatchesWLM_SaveOutcomeActionFromAllMatches5"
    And I wait here for: "3" seconds
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Closed" on Alert Details Page
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Reopen"
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndComment_for_ReOpen__WLM_Comment"
    When I click button with label: "Save"
    Then I assert that Alert status is "Reopened" on Alert Details Page
    And I wait here for: "3" seconds
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    Examples:
      | SourceM       |
      | Real Time     |
      | Single Lookup |
      | Batch         |

  @SNBV8_688_WFA3
  Scenario Outline: WFA - Investigation Required / Match Requested
    When I select value: "<Source3>" from dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Match Requested" from dropdown list with name: "STATUS_ID"
    And I wait here for: "3" seconds
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Sanctions Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Sanctions Supervisor Test User"
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    When I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Investigation Required"
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I assert that Alert status is "New" on Alert Details Page
    And I wait here for: "3" seconds
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | Source3       |
      | Real Time     |
      | Single Lookup |
      | Batch         |

  @SNBV8_688_WFA4
  Scenario Outline: WFA - Match and WFA - Reopen / Match Requested
    When I select value: "<Source4>" from dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Match Requested" from dropdown list with name: "STATUS_ID"
    And I wait here for: "3" seconds
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Sanctions Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Sanctions Supervisor Test User"
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Match"
    Then I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME |
      | Other | REASON_CODE         |
    And I enter value: "test" to text field with Id: "WLM__ReasonCommentFlags__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I enter the comment on Action Comment Section and choosing checkbox "On PEP List" on Alert Details Page
    Then I assert that Alert status is "Matched" on Alert Details Page
    And I wait here for: "3" seconds
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Reopen"
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I assert that Alert status is "Reopened" on Alert Details Page
    And I wait here for: "3" seconds
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | Source4       |
      | Real Time     |
      | Single Lookup |
      | Batch         |

  @SNBV8_688_WFA5
  Scenario Outline: WFA - Report and WFA - Feedback Received / Match Requested
    When I select value: "<Source5>" from dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Match Requested" from dropdown list with name: "STATUS_ID"
    And I wait here for: "3" seconds
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Sanctions Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Sanctions Supervisor Test User"
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Report"
    Then I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME |
      | Other | REASON_CODE         |
    And I enter value: "test" to text field with Id: "WLM__ReasonCommentFlags__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I enter the comment on Action Comment Section and choosing checkbox "On PEP List" on Alert Details Page
    And I assert that Alert status is "Reported" on Alert Details Page
    And I wait here for: "3" seconds
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Feedback Received"
    Then I see following values in dropdown field
      | VALUE              | DROPDOWN FIELD NAME |
      | Reporting Required | REASON_CODE         |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I assert that Alert status is "Matched" on Alert Details Page
    And I wait here for: "3" seconds
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | Source5       |
      | Real Time     |
      | Single Lookup |
      | Batch         |

  @SNBV8_688_WFA6
  Scenario Outline: WFA - Report and WFA - Reopen / Match Requested
    When I select value: "<Source6>" from dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Match Requested" from dropdown list with name: "STATUS_ID"
    And I wait here for: "3" seconds
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Sanctions Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Sanctions Supervisor Test User"
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Report"
    Then I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME |
      | Other | REASON_CODE         |
    When I enter value: "test" to text field with Id: "WLM__ReasonCommentFlags__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I enter the comment on Action Comment Section and choosing checkbox "On PEP List" on Alert Details Page
    Then I assert that Alert status is "Reported" on Alert Details Page
    And I wait here for: "3" seconds
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Reopen"
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    When I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Reopened" on Alert Details Page
    And I wait here for: "3" seconds
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | Source6       |
      | Real Time     |
      | Single Lookup |
      | Batch         |