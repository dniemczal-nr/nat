#mvn clean verify -Dtags="@AXAGC-685" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-685" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@Dungeons&Dragons
@TestCaseId:TESTAUTOAI-471
@TestCaseId:TESTAUTOAI-480
@AXAGC-685
@AXAGC-698
@AXAGC-694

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

  @helper
  Scenario: To create alert in status Linked/Confirmed so it can be used by AML Entity Alert Supervisor
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | AML        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I click on first not locked alert id link on All Alerts page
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
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | AML        |
      | Active/Inactive | Active     |
      | Status          | Escalated  |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that status of the alert is "Escalated" on Alert Details page
    When I click on "Link alert to new case" action button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_Edit"
    When I enter a comment "AT for AXAGC-685 link to new case" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "EIM__CreateCaseStep1"
    When I enter case name "Case for AXAGC-685" on Create Case page
    And I enter text "Case created by automated test for AXAGC-685" into description on Create Case page
    And I click Continue button on Create Case page
    Then I assert that the screen ID of the page contains: "AML__iCreateCaseStep2_v32"
    When I click on Save button on Create Case page
    Then I assert that the screen ID of the page contains: "AXA_GC_Alert_CreateEmail"
    When I enter "Alert" in Subject field on Create Email workflow
    And I enter "alert@case.nr" in To field on Create Email workflow
    And I enter "e-mail body" in Body field on Create Email workflow
    And I click Send button on Create Email workflow
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that status of the alert is "Linked/Confirmed" on Alert Details page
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
    And I click on first not locked alert id link on All Alerts page
    Then I assert that status of the alert is "Linked/Confirmed" on Alert Details page
    When I click on "Unlink Alert from Case" action button on Alert Details page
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
      | Comment      | Unlinking Alert from Case. Comment: AT unlinking alert from case |
      | Performed By | AML Supervisor_AT                                                |
      | Action       | Unlink Alert from Case                                           |
      | From Status  | Linked/Confirmed                                                 |
      | To Status    | Escalated                                                        |
      | Reason       | Creation of A Specific Case                                      |
    When I click on Alert Details button on Alert Audit Log page
    And I go to tab with label "Alert Management" on Alert Details page
    And I expand People And Dates section on Alert Details page
    Then I assert that alert is assigned to " " on Alert Details page
    And I log out

  @helper
  Scenario: To create alert in status Closed Non Suspicious so it can be used by AML Entity Alert Supervisor
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | AML        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I click on first not locked alert id link on All Alerts page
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
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | AML        |
      | Active/Inactive | Active     |
      | Status          | Escalated  |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that status of the alert is "Escalated" on Alert Details page
    When I click on "Close as Non Suspicious" action button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_Edit"
    When I enter a comment "AT for AXAGC-685" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that status of the alert is "Closed Non Suspicious" on Alert Details page
    And I assert that Key Actions section has no buttons on Alert Details page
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
    And I click on first not locked alert id link on All Alerts page
    Then I assert that status of the alert is "Closed Non Suspicious" on Alert Details page
    When I click on "Reopen Alert" action button on Alert Details page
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
      | Performed By | AML Supervisor_AT            |
      | Action       | Reopen Alert                 |
      | From Status  | Closed Non Suspicious        |
      | To Status    | Escalated                    |
      | Reason       | Justification Received       |
    When I click on Alert Details button on Alert Audit Log page
    And I go to tab with label "Alert Management" on Alert Details page
    And I expand People And Dates section on Alert Details page
    Then I assert that alert is assigned to " " on Alert Details page
    And I log out