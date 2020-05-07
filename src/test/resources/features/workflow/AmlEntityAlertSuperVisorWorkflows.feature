#mvn clean verify -Dtags="@AXAGC-510" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@Dungeons&Dragons
@TestCaseId:TESTAUTOAI-471
@AXAGC-685

Feature: To check if privilege to unlink alert for CoE Supervisor is visible

  Background:
    Given I open NetReveal Environment

  @AXAGC-Smoke
  Scenario: To check if screen All Alert is visible for test to check visibility of unlink alert for AML Supervisor
    When I log into NetReveal as "test_aml_entity_alert_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    And I log out

  Scenario: To check Unlink Alert From Case workflow for AML Entity Alert Supervisor
    When I log into NetReveal as "test_aml_entity_alert_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value            |
      | Date From       | 01/10/2009       |
      | Type/Sub-Type   | AML              |
      | Active/Inactive | Active           |
      | Status          | Linked/Confirmed |
    And I save alert identifier values for first "1" alerts in Matching Alerts section on All Alerts page
    And I select check box for first "1" alerts in Matching Alerts section on All Alerts page
    And I click on first not locked alert id link on All Alerts page
    Then I assert that status of the alert is "Linked/Confirmed" on Alert Details page
    When I click on "Unlink Alert From Case" action button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_Edit"
    When I enter a comment "AT unlinking alert from case" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that status of the alert is "Escalated" on Alert Details page
    When I click on Audit button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | AT unlinking alert from case |
      | Performed By | Aml Supervisor_AT            |
      | Action       | Unlink Alert from Case       |
      | From Status  | Linked/Confirmed             |
      | To Status    | Escalated                    |
    When I click on Alert Details button on Alert Audit Log page
    And I go to tab with label "Alert Management" on Alert Details page
    Then I assert that alert is assigned to "" on Alert Details page
    And I log out

  Scenario: To check Closed Non Suspicious workflow for AML Entity Alert Supervisor
    When I log into NetReveal as "test_aml_entity_alert_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value                 |
      | Date From       | 01/10/2009            |
      | Type/Sub-Type   | AML                   |
      | Active/Inactive | Inactive              |
      | Status          | Closed Non Suspicious |
    And I save alert identifier values for first "1" alerts in Matching Alerts section on All Alerts page
    And I select check box for first "1" alerts in Matching Alerts section on All Alerts page
    And I click on first not locked alert id link on All Alerts page
    Then I assert that status of the alert is "Closed Non Suspicious" on Alert Details page
    When I click on "Reopen Alert" action button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_Edit"
    When I enter a comment "AT unlinking alert from case" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that status of the alert is "Escalated " on Alert Details page
    When I click on Audit button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | AT unlinking alert from case |
      | Performed By | Aml Supervisor_AT            |
      | Action       | Reopen Alert                 |
      | From Status  | Closed Non Suspicious        |
      | To Status    | Escalated                    |
    When I click on Alert Details button on Alert Audit Log page
    And I go to tab with label "Alert Management" on Alert Details page
    Then I assert that alert is assigned to "" on Alert Details page
    And I log out