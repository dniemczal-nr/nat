#mvn clean verify -Dtags="@AXAGC-556" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-556" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@Dungeons&Dragons
@GoldenCode
@TestCaseId:@TESTAUTOAI-404
@AXAGC-1466

Feature: Tests if RT Alert source filter is working correctly

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Tests if RT Alert source filter is working correctly
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field        | value        |
      | Date From    | 01/10/2009   |
      | Alert Source | SM Real Time |
    Then I assert that there is no error message on Common NetReveal page
    And I log out

    Examples:
      | USER                             |
      | test_coe_investigator            |
      | test_coe_supervisor_l2           |
      | test_entity_alert_supervisor     |
      | test_aml_alert_supervisor        |
      | test_aml_entity_investigator     |
      | test_aml_entity_alert_supervisor |
      | test_cdd_investigator            |
      | test_cdd_entity_alert_supervisor |