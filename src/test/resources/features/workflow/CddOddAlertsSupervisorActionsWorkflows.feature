#mvn clean verify -Dtags="@AXAGC-1071" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-1071" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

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
    When I log into NetReveal as "test_cdd_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "EIM__iAlertsSearch"

  Scenario Outline: As a Local Entity Supervisor I want to Close Accept CDD - Customer Acceptance alerts
    When I provide and submit a search criteria on All Alerts page:
      | field           | value            |
      | Date From       | 01/10/2009       |
      | Type/Sub-Type   | <Type/Sub-Type>  |
      | Active/Inactive | Active           |
      | Status          | Ready for review |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "CDD__iCDDAlertDetailsSM_v48"
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    When I click "Close Accept" key action button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_GetNextAlert"
    When I select Stay on this alert on Select Reason and Comment page
    And I enter a comment "automated test" and submit on Action Comment section
    Then I assert that status of the alert is "Closed Accepted" on CDD Alert Details page
    And I assert that the screen ID of the page contains: "CDD__iCDDAlertDetailsSM_v48"
    And I log out
    #TODO: check if test needs to be extended with audit log check
    Examples:
      | Type/Sub-Type             |
      | CDD - Customer Acceptance |
#      | CDD - ODD                 |

  Scenario Outline: As a Local Entity Supervisor I want to link CDD/ODD alerts to cases
    When I provide and submit a search criteria on All Alerts page:
      | field           | value            |
      | Date From       | 01/10/2009       |
      | Type/Sub-Type   | <Type/Sub-Type>  |
      | Active/Inactive | Active           |
      | Status          | Ready for review |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "CDD__iCDDAlertDetailsSM_v48"
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    When I click "Link alert to new CDD Case" key action button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_GetNextAlert_LinkAlToCase"
    When I select Go to case details on Select Reason and Comment page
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
    Then I assert that elements are displayed on list table on Case Audit Log page:
      | field        | value                                    |
      | Comment      | Linking alert automated customer to Case |
      | Performed By | Cdd Supervisor_AT                        |
      | Action       | Link alert to new CDD Case               |
      | From Status  | Under Investigation                      |
      | To Status    | Under Investigation                      |
      | Reason       | Relationship Identified                  |
    Then I assert that elements are displayed on list table on Case Audit Log page:
      | field        | value                                                              |
      | Comment      | Linking alert to case. User comment: automated test for AXAGC-1071 |
      | Performed By | Cdd Supervisor_AT                                                  |
      | Action       | Link alert to new CDD Case                                         |
      | From Status  | Under Investigation                                                |
      | To Status    | Under Investigation                                                |
      | Reason       | Alert must be Reported                                             |
    Then I assert that elements are displayed on list table on Case Audit Log page:
      | field        | value                         |
      | Comment      | Creating Case                 |
      | Performed By | Cdd Supervisor_AT             |
      | Action       | Link alert to new CDD Case    |
      | From Status  | No Status                     |
      | To Status    | Under Investigation           |
      | Reason       | Further Investigation on Case |
    When I click Case Details button on Case Audit Log page
    And I open first alert from the list of current alerts on CDD Case Details page
    Then I assert that the screen ID of the page contains: "CDD__iCDDAlertDetailsSM_v48"
    Then I assert that status of the alert is "Linked/Confirmed" on CDD Alert Details page
    And I click on Audit button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that elements are displayed on list table on Alert Audit Log page:
      | field        | value |
      | Comment      | Changing the Status. User comments : automated test for AXAGC-1071     |
      | Performed By | Cdd Supervisor_AT      |
      | Action       | Link alert to new CDD Case      |
      | From Status  | Ready for review      |
      | To Status    |       |
      | Reason       |       |
    Then I assert that elements are displayed on list table on Alert Audit Log page:
      | field        | value |
      | Comment      | Changing the Status. User comments : automated test for AXAGC-1071      |
      | Performed By | Cdd Supervisor_AT      |
      | Action       | Link alert to new CDD Case      |
      | From Status  | Ready for review      |
      | To Status    |       |
      | Reason       |       |


  Within section Search Audit Log, in field Performed between I enter TO today, and click on Search button.
  Within Audit Log section, I assume that 2 newest row has information below (top to bottom):
  Action: Link alert to new CDD Case, Link alert to new CDD Case
  Comment: Changing the Status. User comments : testCaseComment, Linking alert to case. User comment: testCaseComment
  Performed by: current_user, current_user
  From Status: Ready for review, Ready for review
  To Status: Linked/Confirmed, Ready for review

  Within Audit Log section, I assume that 3 newest row has information below (top to bottom):
  Action: Link alert to new CDD Case, Link alert to new CDD Case, Link alert to new CDD Case
  Comment: Linking alert automated customer to Case, Linking alert to case. User comment: testCaseComment, Creating Case
  Performed by: current_user, current_user, current_user
  From status: Under Investigation, Under Investigation, any status
  To status: Under Investigation, Under Investigation, Under Investigation
  Reason: Relationship Identified, Alert must be Reported, any reason

    Examples:
      | Type/Sub-Type             |
      | CDD - Customer Acceptance |
#      | CDD - ODD                 |

    #TODO: add another scenarios when AXAGC-1073 is updated