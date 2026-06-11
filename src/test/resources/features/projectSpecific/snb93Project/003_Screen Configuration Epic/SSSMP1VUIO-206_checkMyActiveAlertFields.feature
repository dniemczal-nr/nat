#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-206 -Dheadless=false


@snb_apps_93
@SSSMP1VUIO-206
@MyActiveAlertsScreenCheck
@snb_apps_93_003
@myalertsanity

Feature: SSSMP1VUIO-206-Ensure My Works My Active Alerts contain expected OOTB fields

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify search criteria and matching result on My Active Alerts screen
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
      And I am providing and submitting a search criteria on My Alerts:
          | field       | value              |
          | Date From   | 01/05/2009         |
          | Alert ID    | %W%                |

    #Check search criteria fields
And I see value: "Alert ID" in field: "pairLeft captionspan_WLM_AlertsSearch_AlertID"
    And I see value: "Created Between" in field: "pairLeft captionspan_WLM_AlertsSearch_CreatedBetween"
    And I see value: "Last Updated Between" in field: "pairLeft captionspan_WLM_AlertsSearch_LastUpdatedBetween"
    And I see value: "Assigned By" in field: "pairLeft captionspan_WLM_MyAlertsSearch_AssignedBy"
#    And I click element by id: "WLM_AlertsSearch_LinkedTo_Static"
    And I see value: "Main Customer Name" in field: "pairLeft captionspan_WLM_AlertsSearch_SubjectName"
    And I see value: "Main Customer ID" in field: "pairLeft captionspan_WLM_AlertsSearch_SubjectID"
    And I see value: "Message ID" in field: "pairLeft captionspan_WLM_AlertsSearch_MessageID"
    And I see value: "Case Name" in field: "pairLeft captionspan_WLM_AlertsSearch_CaseName"
    And I see value: "Case Identifier" in field: "pairLeft captionspan_WLM_AlertsSearch_CaseID"
#    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I see value: "Data Source" in field: "pairLeft captionspan_SNB_WLM_AlertsSearch_DataSource"
    And I see value: "Alerted Watch List" in field: "pairLeft captionspan_WLM_AlertsSearch_AlertedWatchList"
    And I see value: "Source" in field: "pairLeft captionspan_WLM_AlertsSearch_Source"
    And I see value: "Batch Name" in field: "pairLeft captionspan_WLM_AlertsSearch_BatchName"
    And I see value: "Type/Sub Type" in field: "pairLeft captionspan_WLM_AlertsSearch_TypeSubType"
    And I see value: "Alert Closed Between" in field: "pairLeft captionspan_WLM_AlertsSearch_AlertClosedBetween"
    And I see value: "Detection Check" in field: "pairLeft captionspan_WLM_AlertsSearch_DetectionCheck"
    And I see value: "Check Reason" in field: "pairLeft captionspan_WLM_AlertsSearch_CheckReason"
    And I see value: "Status" in field: "pairLeft captionspan_WLM_MyAlertsSearch_Status"
    And I see value: "Organization Unit" in field: "pairLeft captionspan_WLM_AlertsSearch_OrganizationUnit"
    And I see value: "Customer Segment" in field: "pairLeft captionspan_WLM_AlertsSearch_CustomerSegment"
    #search for some alerts
    And I am providing and submitting a search criteria on My Alerts:
      | field    | value |
      | Alert ID | %W%   |
    #Check matching alerts section column
    And I see value: "Alert Identifier" in field: "DataTables_sort_wrapper"
    And I see value: "Type/Sub-Type" in field: "DataTables_sort_wrapper"
    And I see value: "Description" in field: "DataTables_sort_wrapper"
    And I see value: "Age in Days" in field: "DataTables_sort_wrapper"
    And I see value: "Case Name" in field: "DataTables_sort_wrapper"
    And I see value: "Customer Segment" in field: "DataTables_sort_wrapper"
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
    And I see value: "Realtime Message ID" in field: "DataTables_sort_wrapper"
    And I see value: "Model Name" in field: "DataTables_sort_wrapper"
    Then I am logging out

    Examples:
      | users |
      | admin |