#mvn clean verify -Dtags="@AssertionsTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="AssertionsTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AssertionsTest

Feature: Tests refactored assertions with equalTo method

  Background:
    Given I open NetReveal Environment

  @AssignedToUserAssertion
  Scenario: Assert that first alert is assigned to user XXX
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | WLM        |
    And I assert that first alert is assigned to user "test_coe_analyst" on All Alerts page
    When I am on Main Menu
    And I am logging out