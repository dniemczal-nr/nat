#mvn clean verify -Dcucumber.filter.tags=@SNBV8_378 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_378

Feature: SNBV8-378 - WLM S&P Screen Changes - My Open Alerts

  Scenario: Changing field text name section 3_2_2 My Open Alerts
    Given I open NetReveal Environment
    When I log into NetReveal as "opssupervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element with label: "Reset to Default View"
    And I click link with title: "Select to hide or show columns"
    And I click element with label: "Subject CIF"
    Then I see value: "Subject CIF" in field: "DataTables_sort_wrapper"
    And I do not see field: "Main Subject Tax Number"
    And I see value: "Subject CIF" in field: "DataTables_sort_wrapper"
    And I do not see field: "Main Subject Tax Number Type"
    And I logout
