#mvn clean verify -Dcucumber.filter.tags="@AIB_SmokeTests" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_SmokeTests
@testt

Feature: Smoke - 05 - Check Application.Log for node errors

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if Application.Log have node registration errors
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    Then I check Application.Log on "RT" for errors
    Then I check Application.Log on "BATCH" for errors

    Examples:
      | users |
      | admin |