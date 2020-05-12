#mvn clean verify -Dtags="@AXAGC-680" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-680" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@GoldenGoal
@TestCaseId:TESTAUTOAI-494
@AXAGC-680

Feature: To check if workflow actions are working correctly for AML Entity Investigator

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_aml_alert_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next AMM Alert"
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    When I click on "Assign To Me" action button on Alert Details page
    Then I assert that workflow action is completed successfully on All Alerts page
    When I click on "Investigate (Escalate)" action button on Alert Details page
    Then I assert that workflow action is completed successfully on All Alerts page
    And I assert that status of the alert is "Escalated" on Alert Details page
    When I log out
    And I log into NetReveal as "test_aml_entity_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"

  Scenario: As AML Entity Investigator I want to perform Close as non suspicious key action on escalated alerts
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | AML        |
      | Active/Inactive | Active     |
      | Status          | Escalated  |
    And I click on first not locked alert id link on All Alerts page
    And I save alert identifier value for opened alert on Alert Details page
    Then I assert that status of the alert is "Escalated" on Alert Details page
    And I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    When I click on "Close as Non Suspicious" action button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_Edit"
    When I enter a comment "AT for AXAGC-680" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that Key Actions section has no buttons on Alert Details page
    When I click on Audit button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | Close Alert /saved_alert_id/ as Non Suspicious, Comments Entered: AT for AXAGC-680 |
      | Performed By | Aml Investigator_AT                                                                |
      | Action       | Close as Non Suspicious                                                            |
      | From Status  | Escalated                                                                          |
      | To Status    | Closed Non Suspicious                                                              |
      | Reason       | Already Investigated                                                               |
    And I log out
