#mvn clean verify -Dcucumber.filter.tags="@44_ChangeRelationshipTypeOfCustomerToCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"
@SNBV8
@Sprint1

Feature: SNBV8-391 - WLM S&P Screen Changes

  Background:
    Given I open NetReveal Environment

  @SNBV8_391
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