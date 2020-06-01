#mvn clean verify -Dtags="@AXAGC-1316" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-1316" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P1
@GoldenGoal
@GoneButNeverForgotten
@TestCaseId:TESTAUTOAI-506
@AXAGC-1316

Feature: As a Coe Supervisor L2 I need to have access to WLM alerts in status Linked/Confirmed (linked to a case)

  Background:
    Given I open NetReveal Environment

  Scenario: As a Coe Supervisor L2 I need to have access to WLM alerts in status Linked/Confirmed (linked to a case)
    When I log into NetReveal as "test_coe_supervisor_l2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value            |
      | Date From       | 01/10/2009       |
      | Type/Sub-Type   | WLM              |
      | Active/Inactive | Active           |
      | Status          | Linked/Confirmed |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that status of the alert is "Linked/Confirmed" on WLM Alert Details page
    And I assert that there is no error message on WLM Alert Details page
    And I log out
