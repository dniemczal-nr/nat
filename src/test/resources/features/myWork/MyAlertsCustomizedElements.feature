#mvn clean verify -Dtags="@TestCaseId:TESTAUTOAI-317" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@TESTAUTOAI-317" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@AXADEMO

Feature: Changes on the screen My Active Alerts

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin_at"
    And I am on Main Menu

  @FromAXAWithLove
  @TestCaseId:TESTAUTOAI-317
  @AXAGC-187
  Scenario: Checking correct display of dropdowns and added fields on My Alerts page
    When I open menu item: "My Work->My Alerts->My Active Alerts"
    Then I assert that the screen ID of the page contains: "INS__iMyAlertsSearch"
    And I select "Insurance" view on My Alerts page
    And I assert that dropdown contains option with text on My Alerts page
      | dropdown name               | dropdown option |
      | Create New Case             | AML - Insurance |
      | Create New Alert            | AML - Insurance |
      | Type/Sub-Type               | AML - Insurance |
      | Link alert(s) to a new case | AML - Insurance |
    And I assert that following fields on My Alerts page are present:
      | Policy ID          |
      | Policy Holder Name |
    And I log out