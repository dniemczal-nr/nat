#mvn clean verify -Dcucumber.filter.tags="@SmokeTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SmokeTest

Feature: 004 - Smoke - Check if WLM-Shared is available

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check WLM-Shared on all relevant nodes
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    Then I check WLM Shared mount on "UI" host
    And I check WLM Shared mount on "BATCH" host
    And I check WLM Shared mount on "RT" host
    And I check WLM Shared mount on "PROC" host

    Examples:
      | users     |
      | admin     |
