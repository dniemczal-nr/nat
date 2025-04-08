#mvn clean verify -Dcucumber.filter.tags="@SmokeTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SmokeTest

Feature: Check if configuration is deployed

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Generate Single Lookup Transaction Filtering Alert for value: "<values>"
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    Then I check if configuration is deployed

    Examples:
      | users     |
      | admin     |
