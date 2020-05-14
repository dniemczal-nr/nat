#mvn clean verify -Dtags="@AXAGC-1109" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-1109" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@GoldenGoal
@TestCaseId:TESTAUTOAI-435
@AXAGC-1109

Feature: As a CDD Supervisor L2 I want to perform Actions for CDD/ODD Cases as part of investigation from All Cases

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_cdd_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "CDD__iCDDAlertDetailsSM_v48"
    And I assert that status of the alert is "New" on CDD Alert Details page
    When I click on "Assign to me" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    And I assert that status of the alert is "Under Investigation" on CDD Alert Details page
    When I click on "Send for Review" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    And I log out
    When I log into NetReveal as "test_cdd_supervisor"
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
    Then I assert that the screen ID of the page contains: "CDD__iCDDAlertDetailsSM_v48"
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    When I click on "Link alert to new CDD Case" action button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_GetNextAlert_LinkAlToCase"
    When I select Go to case details on Select Reason and Comment page
    And I enter a comment "automated test for AXAGC-1109" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "CDD_Case_CreateCDDCA"
    When I enter case name "AT case AXAGC-1109" on Create CDD Case page
    And I enter text "Case created by automated test for AXAGC-1109" into description on Create CDD Case page
    And I click Continue button on Create CDD Case page
    Then I assert that the screen ID of the page contains: "CDD__iCddTlCreateCaseStep2"
    And I assert that section with name "Create Case(Step2)" is visible on Create CDD Case page
    When I enter "01/01/2025" as a Due Date on Create CDD Case page
    And I click on Save button on Create CDD Case page
    Then I assert that the screen ID of the page contains: "CDD__iCddCaseDetails_v41"
    And I assert that status of the case is "Under Investigation" on CDD Case Details page
    When I click on "Send for Review" action button on CDD Case Details page
    Then I assert that status of the case is "Ready for review" on CDD Case Details page
    When I log out
    And I log into NetReveal as "test_cdd_supervisor"
    And I am on Main Menu

  Scenario: As a CDD Supervisor L2 I want to perform Submit Case for Final Review Action for CDD - Customer Acceptance Cases as part of investigation from All Cases
    When I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field              | value                     |
      | Created Between To | /Today/                   |
      | Type/Sub-Type      | CDD - Customer Acceptance |
      | Status             | Ready for review          |
    And I click on first not locked case id link on All Cases page
    Then I assert that the screen ID of the page contains: "CDD__iCddCaseDetails_v41"
    And I assert that status of the case is "Ready for review" on CDD Case Details page
    When I click on "Submit Case for Final Review" action button on CDD Case Details page
    And I search and select user "Cdd Amlo_AT" on Assign Alert workflow
    And I enter a comment "test" and submit on Action Comment section
    And I enter a comment "test" and submit on Action Comment section
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "CDD__iCddCaseDetails_v41"
    And I assert that status of the case is "Final Review" on CDD Case Details page
    When I click on Audit button on CDD Case Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Case Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Comment      | test                         |
      | Performed By | Cdd Supervisor_AT            |
      | Action       | Submit Case for Final Review |
      | From Status  | Ready for review             |
      | To Status    | Final Review                 |
      | Reason       | Other                        |
    When I click Case Details button on Case Audit Log page
    Then I assert that case is assigned to "Cdd Amlo_AT" on CDD Case Details page
    And I log out

  Scenario: As a CDD Supervisor L2 I want to perform Submit Case for Final Review Action for CDD - ODD Cases as part of investigation from All Cases
    When I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field              | value            |
      | Created Between To | /Today/          |
      | Type/Sub-Type      | CDD - ODD        |
      | Status             | Ready for review |
    And I click on first not locked case id link on All Cases page
    Then I assert that the screen ID of the page contains: "CDD__iCddTlCaseDetails"
    And I assert that status of the case is "Ready for review" on CDD Case Details page
    When I click on "Submit Case for Final Review" action button on CDD Case Details page
    And I search and select user "Cdd Amlo_AT" on Assign Alert workflow
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "CDD__iCddTlCaseDetails"
    And I assert that status of the case is "Final Review" on CDD Case Details page
    When I click on Audit button on CDD Case Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Case Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Comment      | test                         |
      | Performed By | Cdd Supervisor_AT            |
      | Action       | Submit Case for Final Review |
      | From Status  | Ready for review             |
      | To Status    | Final Review                 |
      | Reason       | Other                        |
    When I click Case Details button on Case Audit Log page
    Then I assert that case is assigned to "Cdd Amlo_AT" on CDD Case Details page
    And I log out

  Scenario: As a CDD Supervisor L2 I want to perform Rework needed Action for CDD - Customer Acceptance Cases as part of investigation from All Cases
    When I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field              | value                     |
      | Created Between To | /Today/                   |
      | Type/Sub-Type      | CDD - Customer Acceptance |
      | Status             | Ready for review          |
    And I click on first not locked case id link on All Cases page
    Then I assert that the screen ID of the page contains: "CDD__iCddCaseDetails_v41"
    And I assert that status of the case is "Ready for review" on CDD Case Details page
    When I click on "Rework needed" action button on CDD Case Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_Edit"
    When I enter a comment "test" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on CDD Case Details page
    And I assert that status of the case is "Under Investigation" on CDD Case Details page
    When I click on Audit button on CDD Case Details page
    Then I assert that the screen ID of the page contains: "EIM_Case_AuditLog"
    When I provide and submit a search criteria on Case Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Comment      | test                          |
      | Performed By | Cdd Supervisor_AT             |
      | Action       | Rework needed                 |
      | From Status  | Ready for review              |
      | To Status    | Under Investigation           |
      | Reason       | Missing/Incorrect Information |
    When I click Case Details button on Case Audit Log page
    Then I assert that case is assigned to "Cdd Investigator_AT" on CDD Case Details page
    And I log out

  Scenario: As a CDD Supervisor L2 I want to perform Rework needed Action for CDD - ODD Cases as part of investigation from All Cases
    When I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field              | value            |
      | Created Between To | /Today/          |
      | Type/Sub-Type      | CDD - ODD        |
      | Status             | Ready for review |
    And I click on first not locked case id link on All Cases page
    Then I assert that the screen ID of the page contains: "CDD__iCddTlCaseDetails"
    And I assert that status of the case is "Ready for review" on CDD Case Details page
    When I click on "Rework needed" action button on CDD Case Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_Edit"
    When I enter a comment "test" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on CDD Case Details page
    And I assert that status of the case is "Under Investigation" on CDD Case Details page
    When I click on Audit button on CDD Case Details page
    Then I assert that the screen ID of the page contains: "EIM_Case_AuditLog"
    When I provide and submit a search criteria on Case Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Comment      | test                          |
      | Performed By | Cdd Supervisor_AT             |
      | Action       | Rework needed                 |
      | From Status  | Ready for review              |
      | To Status    | Under Investigation           |
      | Reason       | Missing/Incorrect Information |
    When I click Case Details button on Case Audit Log page
    Then I assert that case is assigned to "Cdd Investigator_AT" on CDD Case Details page
    And I log out
