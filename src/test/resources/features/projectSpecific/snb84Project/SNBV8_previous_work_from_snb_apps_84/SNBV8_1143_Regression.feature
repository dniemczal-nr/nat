#mvn clean verify -Dcucumber.filter.tags=@SNBV8_1143b -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_1143
@SNBV8_1143b

Feature: SNBV8-1143 - Verifying Fields on All Alert Screen

  Scenario: Verifying Fields on Screen
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    Then I see value: "Alert ID" in field: "pairLeft captionspan_WLM_AlertsSearch_AlertID"
    And I see value: "Assigned To" in field: "pairLeft captionspan_WLM_AlertsSearch_AssignedTo"
    And I see value: "Last Updated Between" in field: "pairLeft captionspan_WLM_AlertsSearch_LastUpdatedBetween"
    And I see value: "Assigned By" in field: "pairLeft captionspan_WLM_AlertsSearch_AssignedBy"
    And I see value: "Created Between" in field: "pairLeft captionspan_WLM_AlertsSearch_CreatedBetween"
    When I click element by id: "WLM_AlertsSearch_AssignmentAttr_Static"
    Then I see value: "Assignment Status" in field: "pairLeft captionspan_WLM_AlertsSearch_AssignmentStatus"
    When I click element by id: "WLM_AlertsSearch_LinkedTo_Static"
    Then I see value: "Subject Name" in field: "pairLeft captionspan_WLM_AlertsSearch_SubjectName"
    And I see value: "Subject CIF" in field: "pairLeft captionspan_WLM_AlertsSearch_SubjectID"
    And I see value: "Message ID" in field: "pairLeft captionspan_WLM_AlertsSearch_MessageID"
    And I see value: "Account ID" in field: "pairLeft captionspan_WLM_AlertsSearch_AccountID"
    And I see value: "Case Name" in field: "pairLeft captionspan_WLM_AlertsSearch_CaseName"
    And I see value: "Case Identifier" in field: "pairLeft captionspan_WLM_AlertsSearch_CaseID"
    When I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    Then I see value: "Data Source" in field: "pairLeft captionspan_SNB_WLM_AlertsSearch_DataSource"
    And I see value: "Detection Check" in field: "pairLeft captionspan_WLM_AlertsSearch_DetectionCheck"
    And I see value: "Alerted Watch List" in field: "pairLeft captionspan_WLM_AlertsSearch_AlertedWatchList"
    And I see value: "Check Reason" in field: "pairLeft captionspan_WLM_AlertsSearch_CheckReason"
    When I select value: "SAMA" from multi-choice dropdown list with name: "REASON_CHECK_REASON"
    And I select value: "SSU" from multi-choice dropdown list with name: "REASON_CHECK_REASON"
    And I select value: "Sanctions" from multi-choice dropdown list with name: "REASON_CHECK_REASON"
    Then I see value: "Source" in field: "pairLeft captionspan_WLM_AlertsSearch_Source"
    And I see value: "Batch Name" in field: "pairLeft captionspan_WLM_AlertsSearch_BatchName"
    And I see value: "Active/Inactive" in field: "pairLeft captionspan_WLM_AlertsSearch_ActiveInactive"
    And I see value: "Status" in field: "pairLeft captionspan_WLM_AlertsSearch_Status"
    And I see following values in dropdown field
      | VALUE    | DROPDOWN FIELD NAME |
      | Active   | ACTIVE_FLAG         |
      | Inactive | ACTIVE_FLAG         |
    When I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    Then I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Awaiting Information | STATUS_ID           |
      | Block Requested      | STATUS_ID           |
      | Close Requested      | STATUS_ID           |
      | Information Received | STATUS_ID           |
      | Linked               | STATUS_ID           |
      | Match Requested      | STATUS_ID           |
      | New                  | STATUS_ID           |
      | Pending              | STATUS_ID           |
      | Reopened             | STATUS_ID           |
      | Review Completed     | STATUS_ID           |
      | Review Requested     | STATUS_ID           |
    When I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    Then I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | Blocked                | STATUS_ID           |
      | Blocked - Not Reported | STATUS_ID           |
      | Closed                 | STATUS_ID           |
      | Closed By System       | STATUS_ID           |
      | Linked Closed          | STATUS_ID           |
      | Linked Confirmed       | STATUS_ID           |
      | Matched                | STATUS_ID           |
      | Released               | STATUS_ID           |
      | Unlinked               | STATUS_ID           |
    And I see value: "Organization Unit" in field: "pairLeft captionspan_WLM_AlertsSearch_OrganizationUnit"
    And I see following values in dropdown field
      | VALUE      | DROPDOWN FIELD NAME |
      | SNBAMLMAIN | ORGUNIT_ID          |
    And I see value: "Alert Closed Between" in field: "pairLeft captionspan_WLM_AlertsSearch_AlertClosedBetween"
    And I see value: "Type/Sub Type" in field: "pairLeft captionspan_WLM_AlertsSearch_TypeSubType"
    And I see following values in dropdown field
      | VALUE          | DROPDOWN FIELD NAME |
      | Operations WLM | DOMAIN_ID           |
      | SAMA           | DOMAIN_ID           |
      | SAMA WLM       | DOMAIN_ID           |
      | SSU            | DOMAIN_ID           |
      | SSU WLM        | DOMAIN_ID           |
      | Sanctions      | DOMAIN_ID           |
      | Sanctions WLM  | DOMAIN_ID           |
    And I see value: "Score Between" in field: "pairLeft captionspan_WLM_AlertsSearch_ScoreBetween"
    And I see value: "Customer Segment" in field: "pairLeft captionspan_WLM_AlertsSearch_CustomerSegment"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I see value: "Alert Identifier" in field: "DataTables_sort_wrapper"
    And I see value: "Type/Sub-Type" in field: "DataTables_sort_wrapper"
    And I see value: "Description" in field: "DataTables_sort_wrapper"
    And I see value: "Age in Days" in field: "DataTables_sort_wrapper"
    And I see value: "Assigned To" in field: "DataTables_sort_wrapper"
    And I see value: "Case Name" in field: "DataTables_sort_wrapper"
    And I see value: "Priority" in field: "DataTables_sort_wrapper"
    And I see value: "Status" in field: "DataTables_sort_wrapper"
    And I see value: "Score" in field: "DataTables_sort_wrapper"
    And I see value: "Organization Unit" in field: "DataTables_sort_wrapper"
    And I see header with name: "Related Cases" in field: "RELATED_CASE ui-state-default sorting_disabled"
    And I see header with name: "Other Details" in field: "OTHER_DETAILS ui-state-default sorting_disabled"
    And I see value: "Source" in field: "DataTables_sort_wrapper"
    And I see value: "Data source" in field: "DataTables_sort_wrapper"
    And I see value: "Detection Check" in field: "DataTables_sort_wrapper"
    And I see value: "Check Reason" in field: "DataTables_sort_wrapper"
    And I see value: "Message ID" in field: "DataTables_sort_wrapper"
    And I see header with name: "Input Data" in field: "INPUT_DATA ui-state-default sorting_disabled"
    And I see value: "Number of Matches" in field: "DataTables_sort_wrapper"
    And I see header with name: "Related Alerts" in field: "RELATED_ALERTS ui-state-default sorting_disabled"
    When I click element with label: "Select to hide or show columns"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_38"
    Then I see value: "Subject CIF" in field: "DataTables_sort_wrapper"
    When I click element with label: "Select to hide or show columns"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_18"
    Then I see value: "Customer CIF" in field: "DataTables_sort_wrapper"
    And I see value: "Realtime Message ID" in field: "DataTables_sort_wrapper"
    And I see value: "Model Name" in field: "DataTables_sort_wrapper"
    And I assert that icon "Attach new Note to selected alert(s)" is displayed on All Alerts Page
    And I assert that icon "Send notification" is displayed on All Alerts Page
    And I assert that icon "Send Email" is displayed on All Alerts Page
    And I assert that icon "Create new task and associate with selected alert(s)" is displayed on All Alerts Page
    And I assert that icon "Assign" is displayed on All Alerts Page
    And I assert that icon "Key Actions" is displayed on All Alerts Page
    And I assert that icon "Select to save a new view" is displayed on All Alerts Page
    And I assert that icon "Select to change a view or reset view to default" is displayed on All Alerts Page
    And I assert that icon "Select to clear or hide/show filters" is displayed on All Alerts Page
    And I assert that icon "Select to hide or show columns" is displayed on All Alerts Page
    And I assert that icon "Export to CSV" is displayed on All Alerts Page
