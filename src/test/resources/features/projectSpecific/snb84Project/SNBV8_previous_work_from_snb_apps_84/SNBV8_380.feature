#mvn clean verify -Dcucumber.filter.tags=@SNBV8_380 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_380

Feature: SNBV8-380 - WLM S&P Screen Changes - Search criteria section / Result section / Popup section

  Background:
    Given I open NetReveal Environment

  @SNBV8_380a
  Scenario: Changing field text name - section 4.3 Listing All Alerts / Watch List Manager
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I open section with text: "Linked To" if it is not opened
    Then I see following fields in section
      | FIELD LABEL | SECTION NAME |
      | Subject CIF | Linked To    |
    But I do not see field: "Subject ID"
    When I click button with label: "Search"
    And I reset results to default view
    And I add the "Customer CIF" column to the result section on all alerts if not visible
    Then I see column: "Customer CIF" in section: "Matching Alerts"
    But I do not see field: "Customer ID"
    When I reset results to default view
    And I add the "Client ID" column to the result section on all alerts if not visible
    Then I see column: "Client ID" in section: "Matching Alerts"
    But I do not see field: "Subject ID"
    When I click on popup icon in column: "Other Details" for row: "1" in section "Matching Alerts"
    Then I see value: "Main Customer CIF" in field: "pairLeft captionspan_EIM_AlertListOtherDetails_MainCustId"

  @SNBV8_380b
  Scenario: Changing field text name - section 4.3 Listing All Alerts / Generic
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I open section with text: "Linked To" if it is not opened
    Then I see following fields in section
      | FIELD LABEL       | SECTION NAME |
      | Main Customer CIF | Linked To    |
    But I do not see field: "Main Customer Id"