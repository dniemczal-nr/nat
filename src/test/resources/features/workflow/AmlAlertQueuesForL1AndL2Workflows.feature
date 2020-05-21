#mvn clean verify -Dtags="@AXAGC-687" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-685" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@Dungeons&Dragons
@TestCaseId:TESTAUTOAI-496
@AXAGC-687

Feature: To check if AML alerts queues for L1 and L2 have proper options on screens

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_aml_entity_investigator"
    And I am on Main Menu

  Scenario: To check if CRR Score value is visible for test to check visibility of CRR Score column alert for AML Investigator
    When I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    Then I assert that the value "CRR Score" is present on the Select to hide or show columns on All Alerts page
    And I log out

  Scenario: To check if CRR Score value is visible for test to check visibility of CRR Score column alert for AML Investigator
    When I open menu item: "My Work->My Alerts->My Active Alerts"
    Then I assert that the screen ID of the page contains: "INS__iMyAlertsSearch"
    Then I assert that the value "CRR Score" is present on the Select to hide or show columns on My Active Alerts page
    And I log out