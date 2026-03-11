#mvn clean verify -Dcucumber.filter.tags=@SNBV8_378 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_378

Feature: SNBV8-378 - WLM S&P Screen Changes - My Open Alerts

  Scenario: Changing field text name section 3_2_2 My Open Alerts
    Given I open NetReveal Environment
    When I log into NetReveal as "opssupervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I reset result view on All Alerts Page
    And I click element with label: "Reset to Default View"
    And I add the "Client ID" column to the result section on all alerts if not visible
    Then I see value: "Client ID" in field: "DataTables_sort_wrapper"
    And I do not see field: "Main Subject Tax Number"
    And I do not see field: "Main Subject Tax Number Type"
    And I do not see field: "Subject CIF"