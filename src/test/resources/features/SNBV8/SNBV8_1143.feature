#clean verify -Dcucumber.filter.tags=@SNBV8_1143a -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_1143
@SNBV8_1143a

Feature: SNBV8-1143 - Verifying Data Source Dropdown List

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verifying Data Source Dropdown List
    When I log into NetReveal as "<Users>"
    And I am on Main Menu
    And I open menu item: "<Menu>"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I enter value: "27/08/2022" to text field: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    Then I see following values in dropdown field
      | VALUE   | DROPDOWN FIELD NAME |
      | Subject | AT_DATASOURCE_ID    |
    And I select value: "Subject" from dropdown list with name: "AT_DATASOURCE_ID"
    When I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Subject" to filter select field with title: "Data source"
    Then I see value: "Subject" in field: " AT_DATASOURCE_ID"

    Examples:
      | Users             | Menu                                 |
      | opsinvestigator   | Group Work->All Alerts               |
      | opssupervisor     | Group Work->All Alerts               |
      | sanctinvestigator | Group Work->All Alerts               |
      | sanctsupervisor   | Group Work->All Alerts               |
      | opsinvestigator   | My Work->My Alerts->My Active Alerts |
      | opssupervisor     | My Work->My Alerts->My Active Alerts |
      | sanctinvestigator | My Work->My Alerts->My Active Alerts |
      | sanctsupervisor   | My Work->My Alerts->My Active Alerts |