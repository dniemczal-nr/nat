#mvn clean verify -Dtags="@AXAGC-700" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@TestCaseId:TESTAUTOAI-385
@AXAGC-700
@P2
@NoTimeToFail
@GoldenCode
@draft

Feature: Set of RT queues for WLM Sanction and PEP alerts

  Background:
    Given I open NetReveal Environment

  @AXAGC-Sanctions
  Scenario Outline: To check next Sanction alerts
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    And I save first Alert ID from specific OrgUnit queues from database
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that Alert ID from header contains saved prefix on WLM Alert Details page
    And I log out

    Examples:
     | USER                  |
     | test_coe_analyst      |
     | test_coe_investigator |