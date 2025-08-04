#mvn clean verify -Dcucumber.filter.tags=@SNBV8_380 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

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
    And I change search view to "Watch List Manager" on All Alerts Page
    And I open section with text: "Linked To" if it is not opened
    Then I see following fields in section
      | FIELD LABEL | SECTION NAME |
      | Subject CIF | Linked To    |
    But I do not see field: "Subject ID"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    When I add the "Customer CIF" column to the result section on all alerts if not visible
    Then I see column: "Customer CIF" in section: "Matching Alerts"
    But I do not see field: "Customer ID"
    When I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    When I add the "Subject CIF" column to the result section on all alerts if not visible
    Then I see column: "Subject CIF" in section: "Matching Alerts"
    But I do not see field: "Subject ID"
    When I click element by id: "popup_SNB_WLM_AlertsSearchResultsrow0__EIM_AlertMoreDetails__EIM_AlertListOtherDetails"
    Then I see value: "Main Customer CIF" in field: "pairLeft captionspan_EIM_AlertListOtherDetails_MainCustId"

  @SNBV8_380b
  Scenario: Changing field text name - section 4.3 Listing All Alerts / Generic
    When I click button with label: "Select View"
    And I click on link with text: "Generic"
    And I open section with text: "Linked To" if it is not opened
    Then I see value: "Main Customer CIF" in field: "pairLeft captionspan_EIM_SearchCustomerId"
    And I do not see field: "Main Customer Id"