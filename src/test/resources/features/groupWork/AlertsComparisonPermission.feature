#mvn clean verify -Dtags="@TestCaseId:TESTAUTOAI-451" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@messagecomparison" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@TestCaseId:TESTAUTOAI-451
@AXAGC-1208

Feature: Tests alert comparison button visibility on All Alerts page

  Background:
    Given I open NetReveal Environment

  @AXAGC-Smoke
  Scenario Outline: Check if compare button is visible for user
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    And I assert that Compare button is visible on All Alerts page
    And I log out

    Examples:
     | USER                         |
     | admin                        |
     | test_coe_analyst             |
     | test_coe_investigator        |
     | test_coe_supervisor_l2       |
     | test_coe_qa_analyst          |
     | test_entity_alert_supervisor |
