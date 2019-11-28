#mvn clean verify -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2

Feature: Changes on the screen My Active Alerts

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @FromAXAWithLove
  @TESTAUTOAI-317
  @AXAGC-187
  Scenario:
    When I open menu item: "My Work->My Alerts->My Active Alerts"
    Then I assert that the screen ID of the page contains: "INS__iMyAlertsSearch"
    And I assert that dropdown contains option with text on My Alerts page
      | drop down name              | drop down option |
      | Create New Case             | AML - Insurance  |
      | Create New Alert            | AML - Insurance  |
      | Type/Sub-Type               | AML - Insurance  |
      | Link alert(s) to a new case | AML - Insurance  |
    When I select "Insurance" view on My Alerts page
    #Then I assert that dropdown Organization Unit options are equal to list fetched from database on My Alerts page
    Then I assert that fields on My Alerts page are:
      | Policy ID:          |
      | Policy Holder Name: |