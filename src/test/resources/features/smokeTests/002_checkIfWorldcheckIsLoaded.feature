#mvn clean verify -Dcucumber.filter.tags="@SmokeTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SmokeTest

Feature: 002 - Smoke - Check If Worldcheck Is Loaded

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if there is no error in any worldcheck list
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I wait here for: "1" seconds
    And I enter value: "ADB" to text field with title: "List Name"
    And I click link with title: "List Name: ADB"
    And I wait here for: "1" seconds
    Then I can see any row on List Data

    Examples:
      | user      |
      | admin     |

  Scenario Outline: Check If there any indexing pending
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I check if list import has ended

    Examples:
      | user      |
      | admin     |