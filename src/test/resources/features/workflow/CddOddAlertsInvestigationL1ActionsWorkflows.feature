#mvn clean verify -Dtags="@AXAGC-1104" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@GoldenGoal
@TestCaseId:TESTAUTOAI-436
@AXAGC-1104
@AXAGC-1566

Feature: As a CDD Investigator I want to perform Ready for Review for CDD/ODD Cases as part of investigation from All Cases

  Background:
    Given I open NetReveal Environment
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
    And I search and select user "Cdd Supervisor_AT" on Assign Alert workflow
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    And I log out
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
    When I select Go to case details on Select Reason and Comment page
    And I enter a comment "automated test for AXAGC-1104" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "CDD_Case_CreateCDDCA"
    When I enter case name "AT case AXAGC-1104" on Create CDD Case page
    And I enter text "Case created by automated test for AXAGC-1104" into description on Create CDD Case page
    And I click Continue button on Create CDD Case page
    Then I assert that the screen ID of the page contains: "CDD__iCddTlCreateCaseStep2"
    And I assert that section with name "Create Case(Step2)" is visible on Create CDD Case page
    When I enter "01/01/2025" as a Due Date on Create CDD Case page
    And I click on Save button on Create CDD Case page
    Then I assert that the screen ID of the page contains: "CDD__iCddCaseDetails_v41"
    And I assert that status of the case is "Under Investigation" on CDD Case Details page
    And I log out
    When I log into NetReveal as "test_cdd_investigator"
    And I am on Main Menu

  Scenario: As a CDD Investigator I want to perform Ready for Review for CDD/ODD Cases as part of investigation from All Cases
    When I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field              | value               |
      | Created Between To | /Today/             |
      | Type/Sub-Type      | CDD                 |
      | Status             | Under Investigation |
    And I click on first not locked case id link on All Cases page
    Then I assert that status of the case is "Under Investigation" on CDD Case Details page
    When I click on "Send for Review" action button on CDD Case Details page
    And I search and select user "Cdd Supervisor_AT" on Assign Alert workflow
    Then I assert that status of the case is "Ready for review" on CDD Case Details page
    And I assert that Key Actions section has no buttons on CDD Case Details page
    And I log out

  Scenario: As a CDD Investigator I want to perform Ready for Review for CDD - Customer Acceptance Cases and check Audit Log as part of investigation from All Cases
    When I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field              | value                     |
      | Created Between To | /Today/                   |
      | Type/Sub-Type      | CDD - Customer Acceptance |
      | Status             | Under Investigation       |
    And I click on first not locked case id link on All Cases page
    Then I assert that the screen ID of the page contains: "CDD__iCddCaseDetails_v41"
    And I assert that status of the case is "Under Investigation" on CDD Case Details page
    When I save case ID on CDD Case Details page
    And I click on "Send for Review" action button on CDD Case Details page
    And I search and select user "Cdd Supervisor_AT" on Assign Alert workflow
    Then I assert that status of the case is "Ready for review" on CDD Case Details page
    And I assert that Key Actions section has no buttons on CDD Case Details page
    And I log out
    When I log into NetReveal as "test_cdd_entity_alert_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field           | value |
      | Case Identifier | saved |
    And I click on first not locked case id link on All Cases page
    Then I assert that the screen ID of the page contains: "CDD__iCddCaseDetails_v41"
    And I assert that status of the case is "Ready for review" on CDD Case Details page
    When I click on Audit button on CDD Case Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Comment      | Ready for review      |
      | Performed By | Cdd Supervisor_AT     |
      | Action       | Send for Review       |
      | From Status  | Under Investigation   |
      | To Status    | Ready for review      |
      | Reason       | Final Risk for Review |
    And I log out

  Scenario: As a CDD Investigator I want to perform Ready for Review for CDD - ODD Cases and check Audit Log as part of investigation from All Cases
    When I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field              | value               |
      | Created Between To | /Today/             |
      | Type/Sub-Type      | CDD - ODD           |
      | Status             | Under Investigation |
    And I click on first not locked case id link on All Cases page
    Then I assert that the screen ID of the page contains: "CDD__iCddTlCaseDetails"
    And I assert that status of the case is "Under Investigation" on CDD Case Details page
    When I save case ID on CDD Case Details page
    And I click on "Send for Review" action button on CDD Case Details page
    And I search and select user "Cdd Supervisor_AT" on Assign Alert workflow
    Then I assert that status of the case is "Ready for review" on CDD Case Details page
    And I assert that Key Actions section has no buttons on CDD Case Details page
    And I log out
    When I log into NetReveal as "test_cdd_entity_alert_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field           | value |
      | Case Identifier | saved |
    And I click on first not locked case id link on All Cases page
    Then I assert that the screen ID of the page contains: "CDD__iCddCaseDetails_v41"
    And I assert that status of the case is "Ready for review" on CDD Case Details page
    When I click on Audit button on CDD Case Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Comment      | Ready for review      |
      | Performed By | Cdd Supervisor_AT     |
      | Action       | Send for Review       |
      | From Status  | Under Investigation   |
      | To Status    | Ready for review      |
      | Reason       | Final Risk for Review |
    And I log out