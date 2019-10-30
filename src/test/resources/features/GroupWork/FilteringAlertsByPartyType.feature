#mvn clean verify -Dtags="@AXAGC-3" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P3

Feature: Filtering alerts by party type on All Alerts screen

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @AXAGC-3
  Scenario:
    When I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts screen
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I am providing and submitting a search criteria on All Alerts:
      | field      | value      |
      | Date From  | 01/09/2009 |
      | Party Type | Corporate  |
    #//TODO Then I assert that there is at least one alert found in the Matching Alerts section
    When I am providing and submitting a search criteria on All Alerts:
      | field      | value      |
      | Date From  | 01/09/2009 |
      | Party Type | Personal   |
    #//TODO Then I assert that there is at least one alert found in the Matching Alerts section