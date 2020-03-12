#mvn clean verify -Dtags="@AXAGC-473" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@TestCaseId:TESTAUTOAI-338
@AXAGC-473
@ignore

Feature: Tests on the customer details screen entered from Group Work->All Alerts menu item

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu

  Scenario:
    When I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | WLM        |
      | Party Type    | Corporate  |
    And I click on first customer name link on All Alerts page
    Then I assert that the screen ID of the page contains: "EIM__CorporateCustomerSummary"
    And I assert that "Matching Policies" tab is present on Corporate Customer Summary page
    When I am on Main Menu
    And I am logging out
