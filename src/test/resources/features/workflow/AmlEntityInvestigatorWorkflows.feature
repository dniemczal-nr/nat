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

  Scenario: As AML Entity Investigator I want to perform Close as non suspicious key action on escalated alerts
    When I save alert identifier value for opened alert on Alert Details page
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
      | Performed By | AML Investigator_AT                                                                |
      | Action       | Close as Non Suspicious                                                            |
      | From Status  | Escalated                                                                          |
      | To Status    | Closed Non Suspicious                                                              |
      | Reason       | Already Investigated                                                               |
    And I log out

  Scenario: As AML Entity Investigator I want to perform Review the alert action (back to L1) on escalated alerts
    When I click on "Rework Needed" action button on Alert Details page
    Then I assert that workflow action is completed successfully on All Alerts page
    And I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that status of the alert is "New" on Alert Details page
    When I click on Alert Details button on Alert Details page
    And I click on Alert Management tab on Alert Details page
    And I expand People And Dates section on Alert Details page
    Then I assert that alert is assigned to " " on Alert Details page
    When I click on Audit button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | Rework needed       |
      | Performed By | AML Investigator_AT |
      | Action       | Rework Needed       |
      | From Status  | Escalated           |
      | To Status    | New                 |
      | Reason       | Not True Match      |
    And I log out

  Scenario: As AML Entity Investigator I want to perform Link alert to new case action (back to L1) on escalated alerts
    When I click on "Link alert to new case" action button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_Edit"
    When I enter a comment "AT for AXAGC-680 link to new case" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "EIM__CreateCaseStep1"
    When I enter case name "Case for AXAGC-680" on Create Case page
    And I enter text "Case created by automated test for AXAGC-680" into description on Create Case page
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
    And I assert that Key Actions section has no buttons on Alert Details page
    When I click on Audit button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | From: AML Investigator_AT<br>To: alert@case.nr<br>CC: <br>Subject: Alert<br>e-mail body |
      | Performed By | AML Investigator_AT                                                                     |
      | Action       | Link alert to new case                                                                  |
      | From Status  | Linked/Confirmed                                                                        |
      | To Status    | Linked/Confirmed                                                                        |
      | Reason       | Communication Required                                                                  |
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | Change alert status to Linked |
      | Performed By | AML Investigator_AT           |
      | Action       | Link alert to new case        |
      | From Status  | Escalated                     |
      | To Status    | Linked/Confirmed              |
      | Reason       | Alert must be Reported        |
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | Linking alert, User Comment: AT for AXAGC-680 link to new case |
      | Performed By | AML Investigator_AT                                            |
      | Action       | Link alert to new case                                         |
      | From Status  | Escalated                                                      |
      | To Status    | Escalated                                                      |
      | Reason       | Alert must be Reported                                         |
    And I log out

  Scenario: As AML Entity Investigator I want to perform Link alert to existing case action (back to L1) on escalated alerts
    When I click on "Link alert to existing case" action button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM__SearchCaseForLinking_ToAlert"
    When I provide and submit a search criteria on Search Case page:
      | field     | value              |
      | Case Name | Case for AXAGC-680 |
    And I select first case link on Search Case page
    And I enter a comment "AT Link alert to existing case AXAGC-680" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "AXA_GC_Alert_CreateEmail"
    When I enter "Alert" in Subject field on Create Email workflow
    And I enter "linkalert@existingcase.nr" in To field on Create Email workflow
    And I enter "e-mail body test" in Body field on Create Email workflow
    And I click Send button on Create Email workflow
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that status of the alert is "Linked/Confirmed" on Alert Details page
    And I assert that Key Actions section has no buttons on Alert Details page
    When I click on Audit button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | From: AML Investigator_AT<br>To: linkalert@existingcase.nr<br>CC: <br>Subject: Alert<br>e-mail body test |
      | Performed By | AML Investigator_AT                                                                                      |
      | Action       | Link alert to existing case                                                                              |
      | From Status  | Linked/Confirmed                                                                                         |
      | To Status    | Linked/Confirmed                                                                                         |
      | Reason       | Communication Required                                                                                   |
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | Change alert status to Linked |
      | Performed By | AML Investigator_AT           |
      | Action       | Link alert to existing case   |
      | From Status  | Escalated                     |
      | To Status    | Linked/Confirmed              |
      | Reason       | Doubt Present                 |
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | Linking alert, User Comment: AT Link alert to existing case AXAGC-680 |
      | Performed By | AML Investigator_AT                                                   |
      | Action       | Link alert to existing case                                           |
      | From Status  | Escalated                                                             |
      | To Status    | Escalated                                                             |
      | Reason       | Doubt Present                                                         |
    And I log out