#mvn clean verify -Dcucumber.filter.tags="@RebuildEuListIndexes" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PsBackground
@SNBV8_workflowactions
@SNBV8_ImportEuList

Feature: Watchlist Manager Standard List Import Standard List

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Watchlist Manager Standard List Rebuild indexes for "EU list"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I wait here for: "1" seconds
    And I click link with title: "List Name: <List>"
    And I wait here for: "1" seconds
    And I click element by id: "sys_wlm_section_ListData_StdListsys_wlm_button_StdList_Import8_spanicon"
    And I wait here for: "1" seconds
    And I click button with label: "Next"
    And I wait here for: "1" seconds
    And I upload Standard List with name "<List File>" and choose load method "Refresh" on Lists Page
    And I wait here for: "1" seconds
    And I click button with label: "Import"
    And I wait here for: "3" seconds
    And I click button with label: "Refresh Import"
    Then I assert that I can see any element with text "Importing Lists completed successfully"

    Examples:
      | user  | List                    | List File                   |
      | admin | AML Internal List       | AML_Internal_List.txt       |
      | admin | SAMA Internal List      | SAMA_Internal_List.txt      |
      | admin | SSU Internal List       | SSU_Internal_List.txt       |
      | admin | Sanctions Internal List | Sanctions_Internal_List.txt |
