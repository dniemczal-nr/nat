#clean verify -Dcucumber.filter.tags=@SNBV8_378 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_378

Feature: SNBV8-378 WLM S&P Screen Changes - My Open Alerts

  Scenario: Changing field text name section 3_2_2 My Open Alerts
    Given I open NetReveal Environment
    When I log into NetReveal as "opssupervisor"
    And I click icon button with hint: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I click icon button with hint: "Select to hide or show columns"
    And I click element with label: "Main Subject Client ID Type"
    Then I see value: "Main Subject Client ID" in field: "DataTables_sort_wrapper"
    And I do not see field: "Main Subject Tax Number"
    And I see value: "Main Subject Client ID Type" in field: "DataTables_sort_wrapper"
    And I do not see field: "Main Subject Tax Number Type"