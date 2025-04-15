#mvn clean verify -Dcucumber.filter.tags="@SmokeTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SmokeTest

Feature: 007 - Smoke - Check if expected processes are working

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if expected processes are working on Batch
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    Then I check if norkom processes are present on Batch
    And I check if kafka processes are present on Batch
    And I check if pulsar processes are present on Batch
    And I check if IGS processes are present on Batch

    Examples:
      | users     |
      | admin     |
