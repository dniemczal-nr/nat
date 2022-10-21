#mvn clean verify -Dcucumber.filter.tags="@SNBV8_sanctionswlm" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PsBackground
@SNBV8_sanctionswlm

Feature: SNB Workflow Actions - Sanctions WLM

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"

  Scenario Outline: Escalate To Sanctions - WLMView
    When I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    When I click button with label: "Assign"
    And I enter value: "sys*" to text field: "USER_NAME"
    And I select value: "System Administration Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "System User"
    And I enter value: "Assign Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    When I click button with label: "Save"
    And I click button with label: "Request to Match"
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    When I click button with label: "Escalate To Sanctions"
    And I enter value: "snb *" to text field: "USER_NAME"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test Users"
    And I click element by id: "WLM__ReasonAndCommentEdit__REASON_CODE"
    Then I see value: "Additional Investigation Required" in field: "pairRight fieldspan_EIM_Reason "
    And I see value: "Other" in field: "pairRight fieldspan_EIM_Reason "
    When I enter value: "Test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click element by id: "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_GoToAlertDetails110_spanicon"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    And I click element by id: "WLM_AuditLogs_New_EimInt_v47tab"
    Then I see value: "New" in field: "pairRight fieldspan_SNB_Alert_Status_Resource_Key"
    And I see value: "SNB Sanctions Investigator Test Users" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    When I click button with label: "Assign"
    And I enter value: "Sys*" to text field: "USER_NAME"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: System User"
    And I click element by id: "WLM__ReasonAndCommentEdit__REASON_CODE"
    Then I see value: "Alert ready for treatment" in field: "pairRight fieldspan_EIM_Reason "
    And I see value: "Other" in field: "pairRight fieldspan_EIM_Reason "
    And I see value: "Reassign in absence" in field: "pairRight fieldspan_EIM_Reason "
    And I enter value: "Test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"

    Examples:
      | domain         | source        |
      | Operations WLM | Single Lookup |
      | Operations WLM | Single Lookup |
      | Operations WLM | Real Time     |
      | Operations WLM | Real Time     |
      | Operations WLM | Single Lookup |
      | Operations WLM | Single Lookup |
      | Operations WLM | Real Time     |
      | Operations WLM | Real Time     |
      | Operations WLM | Single Lookup |
      | Operations WLM | Single Lookup |
      | Operations WLM | Real Time     |
      | Operations WLM | Real Time     |
      | Operations WLM | Single Lookup |
      | Operations WLM | Single Lookup |
      | Operations WLM | Real Time     |
      | Operations WLM | Real Time     |
      | Operations WLM | Single Lookup |
      | Operations WLM | Single Lookup |
      | Operations WLM | Real Time     |
      | Operations WLM | Real Time     |
      | Operations WLM | Single Lookup |
      | Operations WLM | Single Lookup |
      | Operations WLM | Real Time     |
      | Operations WLM | Real Time     |
      | Operations WLM | Single Lookup |
      | Operations WLM | Single Lookup |
      | Operations WLM | Real Time     |
      | Operations WLM | Real Time     |