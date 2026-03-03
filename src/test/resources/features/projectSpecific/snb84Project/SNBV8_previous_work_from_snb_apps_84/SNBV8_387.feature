#mvn clean verify -Dcucumber.filter.tags=@SNBV8_387 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_387

Feature: SNBV8-387 - WLM S&P Screen Changes - Listing Associated Subjects

  Scenario: Listing Associated customer
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value          |
      | Date From         | 01/05/2025     |
      | Active/Inactive   | Active         |
      | Status            | New            |
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Subjects"
    And I click on link with text: "Customers"
    Then I see value: "CIF" in field: "DataTables_sort_wrapper"
    And I do not see field: "ID"