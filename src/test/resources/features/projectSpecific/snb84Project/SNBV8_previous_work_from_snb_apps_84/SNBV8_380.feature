#clean verify -Dcucumber.filter.tags=@SNBV8_380 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_380

Feature: SNBV8-380 - WLM S&P Screen Changes - Search criteria section / Result section / Popup section

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"

  @SNBV8_380a
  Scenario: Changing field text name - section 4.3 Listing All Alerts / Watch List Manager
    When I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_LinkedTo_Static"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I wait for end of the processing
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    Then I see value: "Subject CIF" in field: "pairLeft captionspan_WLM_AlertsSearch_SubjectID"
    But I do not see field: "Subject ID"
    When I click element with label: "Select to hide or show columns"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_19"
    When I click element by text: "[Alt+R]Refresh"
    Then I see value: "Customer CIF" in field: "DataTables_sort_wrapper"
    But I do not see field: "Customer ID"
    When I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I wait for end of the processing
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I click element with label: "Select to hide or show columns"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_39"
    And I wait for end of the processing
    Then I see value: "Customer CIF" in field: "DataTables_sort_wrapper"
    But I do not see field: "Subject ID"
    #And I wait here for: "5" seconds
    And I wait for end of the processing
    #When I click icon button with hint: "Other Details"
    When I hove over element with title: "Other Details"
    And I wait for end of the processing
    Then I see value: "Main Customer CIF" in field: "pairLeft captionspan_EIM_AlertListOtherDetails_MainCustId"

  @SNBV8_380b
  Scenario: Changing field text name - section 4.3 Listing All Alerts / Generic
    When I click button with label: "Select View"
    And I click on link with text: "Generic"
    And I click element by id: "EIM_SearchLinkedTo"
    Then I see value: "Main Customer CIF" in field: "pairLeft captionspan_EIM_SearchCustomerId"
    And I do not see field: "Main Customer Id"