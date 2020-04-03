#mvn clean verify -Dtags="@AXAGC-3" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P4

Feature: Filtering alerts by party type on All Alerts screen

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu

  @FromAXAWithLove
  @AXAGC-3
  @TESTAUTOAI-288
  Scenario: Filtering alerts by party type (Corporate and Personal) on All Alerts screen
    When I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field      | value      |
      | Date From  | 01/09/2009 |
      | Party Type | Corporate  |
    Then I see at least: "1" rows in All Alerts section
    When I provide and submit a search criteria on All Alerts page:
      | field      | value      |
      | Date From  | 01/09/2009 |
      | Party Type | Personal   |
    Then I see at least: "1" rows in All Alerts section
    And I am on Main Menu
    And I am logging out