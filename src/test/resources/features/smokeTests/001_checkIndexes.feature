#mvn clean verify -Dcucumber.filter.tags="@SmokeTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SmokeTest

Feature: 001 - Smoke - Check if indexing is finished

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check If list have last build time
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I wait here for: "1" seconds
    And I enter value: "group" to text field with title: "List Name"
    And I click link with title: "EU-ART5_GROUP"
    And I wait here for: "1" seconds
    Then I can see any build time on index id row

    Examples:
      | user      |
      | admin     |

  Scenario Outline: Check If there any db indexing pending
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I check if indexation has ended

    Examples:
      | user      |
      | admin     |


