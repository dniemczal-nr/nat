#mvn clean verify -Dtags="@servertest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@servertest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=trueó

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2

Feature: E-mail notification workflow action

  Background:
#    Given I open NetReveal Environment
#    When I log into NetReveal as "admin"
#    And I am on Main Menu

  @AXAGC-195
  @TESTAUTOAI-286
  @FromAXAWithLove
  Scenario:
    When I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts screen
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value           |
      | Date From     | 01/10/2009      |
      | Type/Sub-Type | AML - Insurance |
    And I select check box for first alert in Matching Alerts section on All Alerts page
    And I click on Assign button on All Alerts page
    And I am searching and selecting user "admin lastname" on Assign Alert workflow
    And I am entering a comment "test" and submitting on Assign Alert workflow
    And I am entering email address "centos@localhost.ld" and sending a test message on Assign Alert workflow
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    And I assert that workflow action is completed successfully on All Alerts page
    And I assert that file from server confirms e-mail was sent
    And I am on Main Menu
    And I am logging out

  @servertest
  Scenario:
    Then I assert that file from server confirms e-mail was sent
