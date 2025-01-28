#mvn clean verify -Dcucumber.filter.tags=@SNBV8_75 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_75

  Feature: SNBV8-75 - WLM S&P Screen Changes - Hide Mass WLM S&P Alert Workflow Actions

    Scenario Outline: Hide Mass WLM S&P Alert Workflow Actions
      When I open NetReveal Environment
      And I log into NetReveal as "admin"
      And I am on Main Menu
      And I open menu item: "Group Work->All Alerts"
      And I click button with label: "Select View"
      And I click on link with text: "Watch List Manager"
      And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
      And I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
      And I select value: "<Source>" from dropdown list with name: "SOURCE_SYSTEM"
      And I click button with label: "Search"
      And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
      And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
      And I select first checkbox on Alert Details Page
      And I hove over element with title: "Key Actions"
      And I click element by id: "SNB_WLM_AlertsSearchResultsWLM_MassActionWorkflowBatchWLM_MassActionWorkflows20_spanicon"
      And I click element by id: "WLM_MassActionWorkflowBatch_Popup__ACTION_CODE"
      Then I see value: "Assign" in dropdown list with name: "ACTION_CODE"

      Examples:
        | Source        |
        | Real Time     |
        | Single Lookup |
        #| Batch         |