#mvn clean verify -Dcucumber.filter.tags="@SNBV8_687b" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_687
@SNBV8_687b

Feature: SNBV8-687 - WLM S&P Screen Changes - Sanctions Investigator - WFA

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "sanctinvestigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Generic"
    And I click element by id: "EIM__AllAlerts_SupplementaryAttributes"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"

  @SNBV8_687_WFA1
  Scenario Outline: Add new role - Sanctions Investigator / WFA - Request To Match
    When I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "<Source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Assign"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test Users"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    And I hove over Key Actions button
    When I run action: "Request to Match"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Match Requested"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"

    Examples:
      | Source           |
      | Real Time        |
      | Single Lookup    |

  @SNBV8_687_WFA2
  Scenario Outline: Add new role - Sanctions Investigator / WFA - Ops Investigation Required(Match Requested)
    When I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "<Source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Assign"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test Users"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    When I click button with label: "Ops Investigation Required (Match Requested)"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Additional Investigation Required                 | REASON_CODE          |
      | Other                                             | REASON_CODE          |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Match Requested"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"

    Examples:
      | Source           |
      | Real Time        |
      | Single Lookup    |

  @SNBV8_687_WFA3
  Scenario Outline: Add new role - Sanctions Investigator / WFA - Ops Investigation Required(Close Requested)
    When I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "<Source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Assign"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test Users"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    When I click button with label: "Ops Investigation Required (Close Requested)"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Additional Investigation Required                 | REASON_CODE          |
      | Other                                             | REASON_CODE          |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Close Requested"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"

    Examples:
      | Source           |
      | Real Time        |
      | Single Lookup    |

  @SNBV8_687_WFA4_WFA5_WFA6
  Scenario Outline: Add new role - Sanctions Investigator / WFA - Request Info / WFA - Info Received / WFA - Request to Close
    When I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "<Source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Assign"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test Users"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    And I hove over Key Actions button
    When I click button with label: "Request Info"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Information Required                              | REASON_CODE          |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Awaiting Information"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    And I hove over Key Actions button
    When I click button with label: "Info Received"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Information Required                              | REASON_CODE          |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "New"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    And I hove over Key Actions button
    When I click element by id: "WLM__uReferSingleAlert(New)_EimInt_spanicon"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test Users"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Investigation Needed                              | REASON_CODE          |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Close Requested"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"

    Examples:
      | Source           |
      | Real Time        |
      | Single Lookup    |

  @SNBV8_687_WFA7_WFA8_WFA9
  Scenario Outline: Add new role - Sanctions Investigator / WFA - Request Info / WFA - Info Received / WFA - Request to Match
    When I select value: "Reopened" from dropdown list with name: "STATUS_ID"
    And I select value: "<Source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test Users"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    And I hove over Key Actions button
    When I click button with label: "Request Info"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Information Required                              | REASON_CODE          |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Awaiting Information"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
   And I hove over Key Actions button
    When I click button with label: "Info Received"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Information Required                              | REASON_CODE          |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Reopened"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    And I hove over Key Actions button
    When I run action: "Request to Match"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Match Requested"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"

    Examples:
      | Source           |
      | Real Time        |
      | Single Lookup    |

  @SNBV8_687_WFA10
  Scenario Outline: Add new role - Sanctions Investigator / WFA - Request to Close
    When I select value: "Reopened" from dropdown list with name: "STATUS_ID"
    And I select value: "<Source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test Users"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    And I hove over Key Actions button
    When I click element by id: "WLM__uReferSingleAlert(Reopened)_EimInt_spanicon"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test Users"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Investigation Needed                              | REASON_CODE          |
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Close Requested"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"

    Examples:
      | Source           |
      | Real Time        |
      | Single Lookup    |