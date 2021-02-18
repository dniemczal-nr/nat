#mvn clean verify -Dtags="@AXAGC-1071" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-1071" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@GoldenGoal
@TestCaseId:TESTAUTOAI-423
@AXAGC-1071

Feature: As a Local Entity Supervisor I want to perform actions for CDD/ODD alerts

  Background:
    Given I open NetReveal Environment

  @helper
  Scenario: As local CDD Investigator I set new CDD alert to be ready for review
    When I log into NetReveal as "test_cdd_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
    And I assert that status of the alert is "New" on CDD Alert Details page
    When I click on "Assign to me" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    And I assert that status of the alert is "Under Investigation" on CDD Alert Details page
    When I click on "Send for Review" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    And I log out

  @helper
  Scenario: As local CDD Investigator I set new ODD alert to be ready for review
    When I log into NetReveal as "test_cdd_investigator_odd_queues"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
    And I assert that status of the alert is "New" on CDD Alert Details page
    When I click on "Assign to me" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    And I assert that status of the alert is "Under Investigation" on CDD Alert Details page
    When I click on "Send for Review" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    And I log out

  Scenario Outline: As a Local Entity Supervisor I want to Close Accept CDD - Customer Acceptance alerts
    When I log into NetReveal as "test_cdd_entity_alert_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value            |
      | Date From       | 01/10/2009       |
      | Type/Sub-Type   | <Type/Sub-Type>  |
      | Active/Inactive | Active           |
      | Status          | Ready for review |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    When I click on "Close Accept" action button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_GetNextAlert"
    When I select Stay on this alert on Select Reason and Comment page
    And I enter a comment "automated test" and submit on Action Comment section
    Then I assert that status of the alert is "Closed Accepted" on CDD Alert Details page
    And I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
    And I log out

    Examples:
      | Type/Sub-Type             |
      | CDD - Customer Acceptance |
      | CDD - ODD                 |

  @helper
  Scenario: As local CDD Investigator I set new CDD alert to be ready for review
    When I log into NetReveal as "test_cdd_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
    And I assert that status of the alert is "New" on CDD Alert Details page
    When I click on "Assign to me" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    And I assert that status of the alert is "Under Investigation" on CDD Alert Details page
    When I click on "Send for Review" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    And I log out

  @helper
  Scenario: As local CDD Investigator I set new ODD alert to be ready for review
    When I log into NetReveal as "test_cdd_investigator_odd_queues"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
    And I assert that status of the alert is "New" on CDD Alert Details page
    When I click on "Assign to me" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    And I assert that status of the alert is "Under Investigation" on CDD Alert Details page
    When I click on "Send for Review" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    And I log out

  Scenario: As a Local Entity Supervisor I want to link CDD/ODD alerts to new cases
    When I log into NetReveal as "test_cdd_entity_alert_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value                     |
      | Date From       | 01/10/2009                |
      | Type/Sub-Type   | CDD - Customer Acceptance |
      | Active/Inactive | Active                    |
      | Status          | Ready for review          |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    When I click on "Link alert to new CDD Case" action button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_GetNextAlert_LinkAlToCase"
    When I select action "Go to case details" on save on Select Reason and Comment page
    And I enter a comment "automated test for AXAGC-1071" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "CDD_Case_CreateCDDCA"
    When I enter case name "AT case AXAGC-1071" on Create CDD Case page
    And I enter text "Case created by automated test for AXAGC-1071" into description on Create CDD Case page
    And I click Continue button on Create CDD Case page
    Then I assert that the screen ID of the page contains: "CDD__iCddTlCreateCaseStep2"
    And I assert that section with name "Create Case(Step2)" is visible on Create CDD Case page
    When I enter "01/01/2025" as a Due Date on Create CDD Case page
    And I click on Save button on Create CDD Case page
    Then I assert that the screen ID of the page contains: "CDD__iCddCaseDetails_v41"
    And I assert that status of the case is "Under Investigation" on CDD Case Details page
    When I click on Audit button on CDD Case Details page
    Then I assert that the screen ID of the page contains: "EIM_Case_AuditLog"
    When I provide and submit a search criteria on Case Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Comment      | Linking alert automated customer to Case |
      | Performed By | Cdd Supervisor_AT                        |
      | Action       | Link alert to new CDD Case               |
      | From Status  | Under Investigation                      |
      | To Status    | Under Investigation                      |
      | Reason       | Relationship Identified                  |
    And I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Comment      | Linking alert to case. User comment: automated test for AXAGC-1071 |
      | Performed By | Cdd Supervisor_AT                                                  |
      | Action       | Link alert to new CDD Case                                         |
      | From Status  | Under Investigation                                                |
      | To Status    | Under Investigation                                                |
      | Reason       | Alert must be Reported                                             |
    And I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Comment      | Creating Case                 |
      | Performed By | Cdd Supervisor_AT             |
      | Action       | Link alert to new CDD Case    |
      | From Status  | No Status                     |
      | To Status    | Under Investigation           |
      | Reason       | Further Investigation on Case |
    When I click Case Details button on Case Audit Log page
    And I open first alert from the list of current alerts on CDD Case Details page
    Then I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
    And I assert that status of the alert is "Linked/Confirmed" on CDD Alert Details page
    When I click on Audit button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | Changing the Status. User comments : automated test for AXAGC-1071 |
      | Performed By | Cdd Supervisor_AT                                                  |
      | Action       | Link alert to new CDD Case                                         |
      | From Status  | Ready for review                                                   |
      | To Status    | Linked/Confirmed                                                   |
      | Reason       | Alert must be Reported                                             |
    And I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | Linking alert to case. User comment: automated test for AXAGC-1071 |
      | Performed By | Cdd Supervisor_AT                                                  |
      | Action       | Link alert to new CDD Case                                         |
      | From Status  | Ready for review                                                   |
      | To Status    | Ready for review                                                   |
      | Reason       | Alert must be Reported                                             |
    And I log out

  Scenario: As a Local Entity Supervisor I want to link CDD/ODD alerts to new cases
    When I log into NetReveal as "test_cdd_entity_alert_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value            |
      | Date From       | 01/10/2009       |
      | Type/Sub-Type   | CDD - ODD        |
      | Active/Inactive | Active           |
      | Status          | Ready for review |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    When I click on "Link alert to a new ODD Case" action button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_GetNextAlert_LinkAlToCase"
    When I select action "Stay on this alert" on save on Select Reason and Comment page
    And I enter a comment "automated test for AXAGC-1071" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "EIM__CreateCaseStep1"
    When I enter case name "AT case AXAGC-1071" on Create CDD Case page
    And I enter text "Case created by automated test for AXAGC-1071" into description on Create CDD Case page
    And I click Continue button on Create CDD Case page
    Then I assert that the screen ID of the page contains: "CDD__iCddTlCreateCaseStep2"
    And I assert that section with name "Create Case(Step2)" is visible on Create CDD Case page
    When I enter "01/01/2025" as a Due Date on Create CDD Case page
    And I click on Save button on Create CDD Case page
    Then I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
    And I assert that status of the alert is "Linked/Confirmed" on CDD Alert Details page
    When I click on Audit button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | Changing the Status. User comments : automated test for AXAGC-1071 |
      | Performed By | Cdd Supervisor_AT                                                  |
      | Action       | Link alert to a new ODD Case                                       |
      | From Status  | Ready for review                                                   |
      | To Status    | Linked/Confirmed                                                   |
      | Reason       | Alert must be Reported                                             |
    And I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | Linking alert to case. User comment: automated test for AXAGC-1071 |
      | Performed By | Cdd Supervisor_AT                                                  |
      | Action       | Link alert to a new ODD Case                                       |
      | From Status  | Ready for review                                                   |
      | To Status    | Ready for review                                                   |
      | Reason       | Alert must be Reported                                             |
    And I log out

  @helper
  Scenario: As local CDD Investigator I set new CDD alert to be ready for review
    When I log into NetReveal as "test_cdd_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
    And I assert that status of the alert is "New" on CDD Alert Details page
    When I click on "Assign to me" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    And I assert that status of the alert is "Under Investigation" on CDD Alert Details page
    When I click on "Send for Review" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    And I log out


  @helper
  Scenario: As local CDD Investigator I set new ODD alert to be ready for review
    When I log into NetReveal as "test_cdd_investigator_odd_queues"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
    And I assert that status of the alert is "New" on CDD Alert Details page
    When I click on "Assign to me" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    And I assert that status of the alert is "Under Investigation" on CDD Alert Details page
    When I click on "Send for Review" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    And I log out

  Scenario Outline: As a Local Entity Supervisor I want to link CDD/ODD alerts to existing CDD/ODD cases
    When I log into NetReveal as "test_cdd_entity_alert_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value            |
      | Date From       | 01/10/2009       |
      | Type/Sub-Type   | <Type/Sub-Type>  |
      | Active/Inactive | Active           |
      | Status          | Ready for review |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    When I click on "<Action>" action button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_GetNextAlert_LinkAlToCase"
    When I select action "Go to case details" on save on Select Reason and Comment page
    And I enter a comment "AT linking to existing case" and submit on Action Comment section
    And I provide and submit a search criteria on Search Case page:
      | field         | value               |
      | Case Name     | AT case AXAGC-1071  |
      | Case Status   | Under Investigation |
      | Type/Sub-Type | <Type/Sub-Type>     |
    And I select first case link on Search Case page
    Then I assert that workflow action is completed successfully on CDD Case Details page
    And I assert that the screen ID of the page contains: "CDD__iCddTlCaseDetails"
    When I click on Audit button on CDD Case Details page
    Then I assert that the screen ID of the page contains: "EIM_Case_AuditLog"
    When I provide and submit a search criteria on Case Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Comment      | Linking alert automated customer to Case |
      | Performed By | Cdd Supervisor_AT                        |
      | Action       | <Action>                                 |
      | From Status  | Under Investigation                      |
      | To Status    | Under Investigation                      |
      | Reason       | Relationship Identified                  |
    And I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Comment      | Linking alert to case. User comment: AT linking to existing case |
      | Performed By | Cdd Supervisor_AT                                                |
      | Action       | <Action>                                                         |
      | From Status  | Under Investigation                                              |
      | To Status    | Under Investigation                                              |
      | Reason       | Alert must be Reported                                           |
    When I click Case Details button on Case Audit Log page
    And I open first alert from the list of current alerts on CDD Case Details page
    Then I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
    And I assert that status of the alert is "Linked/Confirmed" on CDD Alert Details page
    When I click on Audit button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | Changing the Status. User comments : AT linking to existing case |
      | Performed By | Cdd Supervisor_AT                                                |
      | Action       | <Action>                                                         |
      | From Status  | Ready for review                                                 |
      | To Status    | Linked/Confirmed                                                 |
      | Reason       | Alert must be Reported                                           |
    And I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | Linking alert to case. User comment: AT linking to existing case |
      | Performed By | Cdd Supervisor_AT                                                |
      | Action       | <Action>                                                         |
      | From Status  | Ready for review                                                 |
      | To Status    | Ready for review                                                 |
      | Reason       | Alert must be Reported                                           |
    And I log out

    Examples:
      | Type/Sub-Type             | Action                          |
      | CDD - ODD                 | Link alert to existing ODD Case |
      | CDD - Customer Acceptance | Link alert to existing CDD Case |

#  Scenario Outline: As a Local Entity Supervisor I want to unlink CDD/ODD alerts to from CDD/ODD cases
#    When I log into NetReveal as "test_cdd_entity_alert_supervisor"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
#    When I provide and submit a search criteria on All Alerts page:
#      | field           | value            |
#      | Date From       | 01/10/2009       |
#      | Type/Sub-Type   | <Type/Sub-Type>  |
#      | Active/Inactive | Active           |
#      | Status          | Linked/Confirmed |
#    And I click on first not locked alert id link on All Alerts page
#    Then I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
#    And I assert that status of the alert is "Linked/Confirmed" on CDD Alert Details page
#    When I click on "<Action>" action button on CDD Alert Details page
#    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_Edit"
#    When I enter a comment "AT unlinking alert from case" and submit on Action Comment section
#    Then I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
#    And I assert that status of the alert is "Closed Accepted" on CDD Alert Details page
#    When I click on Audit button on CDD Alert Details page
#    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
#    When I provide and submit a search criteria on Alert Audit Log page:
#      | field                  | value      |
#      | Performed Between From | 01/01/2000 |
#    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
#      | Comment      | AT unlinking alert from case |
#      | Performed By | Cdd Supervisor_AT            |
#      | Action       | Unlink from Case             |
#      | From Status  | Linked/Confirmed             |
#      | To Status    | Closed Accepted              |
#      | Reason       |                              |
#    When I click on Alert Details button on Alert Audit Log page
#    And I go to tab with label "Alert Management" on CDD Alert Details page
#    Then I assert that alert is assigned to " " on CDD Alert Details page
#    And I log out
#
#    Examples:
#      | Type/Sub-Type             | Action           |
#      | CDD - Customer Acceptance | Unlink from Case |
#      | CDD - ODD                 | Unlink from Case |