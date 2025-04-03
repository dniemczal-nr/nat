#mvn clean verify -Dcucumber.filter.tags="@SmokeTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SmokeTest

Feature: Check if indexing is finished

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check If list have last build time
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard List"
    And I wait here for: "1" seconds
    And I enter value: "AVAL_local_blacklist_new" to text field with title: "List Name"
    And I click link with title: "List Name: AVAL_local_blacklist_new"
    And I wait here for: "1" seconds
    And I can see any build time on index id row

    Examples:
      | user      |
      | admin     |

  Scenario Outline: Check If there any indexing pending
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I check if indexation has ended

    Examples:
      | user      |
      | admin     |


