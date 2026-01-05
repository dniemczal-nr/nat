#mvn clean verify -Dcucumber.filter.tags="@SmokeTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SmokeTest
  @WIP

Feature: 005 - Smoke - Check if configuration is deployed

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if file with proper version are existing on UI
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I check and remember core version from SVN
    Then I check if configuration is deployed

    Examples:
      | users     |
      | admin     |
