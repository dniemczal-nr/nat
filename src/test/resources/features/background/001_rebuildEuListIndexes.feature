#mvn clean verify -Dcucumber.filter.tags="@RebuildEuListIndexes" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PsBackground
@SNBV8_workflowactions
@RebuildEuListIndexes

Feature: Watchlist Manager Standard List Rebuild indexes

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Watchlist Manager Standard List Rebuild indexes for "EU list"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I wait here for: "1" seconds
    And I click link with title: "List Name: AML Internal List"
    And I wait here for: "1" seconds
    And I click element by id: "sys_wlm_section_SearchIndexessys_wlm_button_RebuildIndexes2_spanicon"
    And I wait here for: "1" seconds
    And I click button with label: "Rebuild Indexes"
    Then I see section with name: "List Details"

    Examples:
      | user  |
      | admin |
