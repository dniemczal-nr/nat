#mvn clean verify -Dcucumber.filter.tags=@SNBV8_391 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_391

Feature: SNBV8-391 - WLM S&P Screen Changes - Listing all Associated Parties

  Background:
    Given I open NetReveal Environment

  Scenario: Changing field text name Section 8.2 Listing all Associated Parties
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I enter value: "% %" to text field with Id: "EIM_SearchAssociatedParties__EIM_SearchAssociatedPartyName"
    And I click button with label: "Search"
    Then I see value: "Client ID" in field: "pairLeft captionspan_EIM__SearchAssociatedParty_TaxNumber"
    And I do not see field: "Tax Number"
    And I see value: "Client ID" in field: "DataTables_sort_wrapper"
    And I do not see field: "Tax Number"
    And I see value: "Unified National Number" in field: "DataTables_sort_wrapper"
    And I do not see field: "Registration Number"