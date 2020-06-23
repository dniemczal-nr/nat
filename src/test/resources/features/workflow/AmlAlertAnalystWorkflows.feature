#mvn clean verify -Dtags="@AXAGC-675" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-675" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@GoldenGoal
@GoneButNeverForgotten
@TestCaseId:TESTAUTOAI-498
@AXAGC-675

Feature: To check if workflow actions are working correctly for AML Alert Analyst

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_aml_alert_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next AMM Alert"
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"

  Scenario: As AML Alert Analyst I want to perform Assign To Me key action on escalated alerts
    When I click on "Assign To Me" action button on Alert Details page
    Then I assert that workflow action is completed successfully on All Alerts page
    And I assert that status of the alert is "New" on Alert Details page
    And I assert that in Key Actions section available actions on Alert Details page are:
      | Assign To Me                  |
      | Close Alert as Non-Suspicious |
      | Investigate (Escalate)        |
    And I log out

  Scenario: As AML Alert Analyst I want to perform Assign To Me key action on escalated alerts
    When I click on "Assign To Me" action button on Alert Details page
    Then I assert that workflow action is completed successfully on All Alerts page
    And I assert that status of the alert is "New" on Alert Details page
    When I click on "Investigate (Escalate)" action button on Alert Details page
    Then I assert that workflow action is completed successfully on All Alerts page
    And I assert that status of the alert is "Escalated" on Alert Details page
    And I assert that Key Actions section has no buttons on Alert Details page
    When I click on Audit button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | Update Alert Details           |
      | Performed By | AML Analyst_AT                 |
      | Action       | Investigate (Escalate)         |
      | From Status  | New                            |
      | To Status    | Escalated                      |
      | Reason       | Further investigation required |
    And I log out

  Scenario: As AML Alert Analyst I want to perform Close Alert as Non-Suspicious key action on escalated alerts
    When I save alert identifier value for opened alert on Alert Details page
    And I click on "Assign To Me" action button on Alert Details page
    Then I assert that workflow action is completed successfully on All Alerts page
    And I assert that status of the alert is "New" on Alert Details page
    When I click on "Close Alert as Non-Suspicious" action button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_GetNextAlert"
    When I select Stay on this alert on Select Reason and Comment page
    And I enter a comment "@AXAGC-675 AT" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on All Alerts page
    And I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that status of the alert is "Closed Non Suspicious" on Alert Details page
    And I assert that Key Actions section has no buttons on Alert Details page
    When I click on Audit button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | Close Alert /saved_alert_id/ as Non Suspicious, Comments Entered: @AXAGC-675 AT |
      | Performed By | AML Analyst_AT                                                                  |
      | Action       | Close Alert as Non-Suspicious                                                   |
      | From Status  | New                                                                             |
      | To Status    | Closed Non Suspicious                                                           |
      | Reason       | Already Investigated                                                            |
    And I log out