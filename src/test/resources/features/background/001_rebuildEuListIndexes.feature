#mvn clean verify -Dcucumber.filter.tags="@RebuildEuListIndexes" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@RebuildEuListIndexes

Feature: Watchlist Manager Standard List Rebuild indexes

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Watchlist Manager Standard List Rebuild indexes for "EU list"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Lists"
    And I wait here for: "1" seconds
    And I click link with title: "List Name: EU list"
    And I wait here for: "1" seconds
    And I check and add example entity

    Examples:
      | user  |
      | admin |

  Scenario Outline: Watchlist Manager Standard List Rebuild indexes for "EU list"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Lists"
    And I wait here for: "1" seconds
    And I click link with title: "List Name: EU list"
    And I wait here for: "1" seconds
    And I click element by id: "sys_wlm_section_SearchIndexessys_wlm_button_RebuildIndexes2_spanicon"
    And I wait here for: "1" seconds
    And I click button with label: "Rebuild Indexes"
    Then I see section with name: "List Details"

    Examples:
      | user  |
      | admin |

  Scenario Outline: Switching Transaction Filtering Alert from Status "New" to "Block Requested"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I wait here for: "1" seconds
    And I enter value: "Admin" to text field with title: "Login"
    And I click link with title: "Login: admin"
    And I click element by id: "base_UserDetailGroupstab"
    And I check and add RBI groups

    Examples:
      | user  |
      | admin |


