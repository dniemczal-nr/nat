#mvn clean verify -Dtags="@TESTAUTOAI-381" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@TESTAUTOAI-366-tabs_switching" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.247

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P3
@TestCaseId:TESTAUTOAI-381
@AXAGC-520

Feature: Check if Corporate Customer Details screen ID is displayed correctly

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu

  Scenario: Check if Corporate Customer Details screen ID is displayed correctly
    When I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field      | value      |
      | Date From  | 01/10/2009 |
      | Party Type | Corporate  |
    When I click on first alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__CorporateCustomerSummary"
    When I am on Main Menu
    And I am logging out