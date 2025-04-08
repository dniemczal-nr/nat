#mvn clean verify -Dcucumber.filter.tags="@SmokeTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SmokeTest

Feature: 006 - Smoke - Check if any model is Used

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if any model has status "Currently in Use"
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Model Repository"
    Then I see text: "Currently in Use" in: ""

    Examples:
      | users     |
      | admin     |
