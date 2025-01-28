#mvn clean verify -Dcucumber.filter.tags=@SNBV8_387 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_387

Feature: SNBV8-387 - WLM S&P Screen Changes - Listing Associated Subjects

  Scenario: Listing Associated customer
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I wait here for: "3" seconds
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Subjects"
    And I click on link with text: "Customers"
    Then I see value: "CIF" in field: "DataTables_sort_wrapper"
    And I do not see field: "ID"