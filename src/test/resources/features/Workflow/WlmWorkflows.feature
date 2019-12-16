#mvn clean verify -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2

Feature: Tests for WLM workflows

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

    Scenario:
      When I open menu item: "Group Work->All Alerts"
      And I am providing and submitting a search criteria on All Alerts:
        | field         | value      |
        | Date From     | 01/10/2009 |
        | Type/Sub-Type | WLM        |
      And I filter found matching alerts by Status "<text>" on All Alerts page