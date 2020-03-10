#mvn clean verify -Dtags="@AXAGC-556" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-556" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@GoldenCode
@TESTAUTOAI-404
@AXAGC-556
@draft
@ignore

Feature: Tests if there are no discrepancies regarding highlighting on WLM Alerts Comparison Page

  Background:
    Given I open NetReveal Environment

  Scenario: Checking if field differences are highlighted only when it should on WLM Alerts Comparison page
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | WLM        |
    And I select check box for first "2" alerts in Matching Alerts section on All Alerts page
    And I click Compare button on All Alerts page
    Then I assert that the screen ID of the page contains: "AXA_GC_Alert_Comparison"
    And I assert highlighting is working correctly for Creation Date fields on WLM Alerts Comparison page
    And I assert highlighting is working correctly for Modification Date fields on WLM Alerts Comparison page
#    And I assert highlighting is working correctly for Incorporation Date fields on WLM Alerts Comparison page
#    And I assert that highlighting is working correctly for Date of Birth fields on WLM Alerts Comparison page
#    And I assert that highlighting is working correctly for Blacklisted fields on WLM Alerts Comparison page
    When I am on Main Menu
    And I am logging out
