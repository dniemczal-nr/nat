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

Feature: As a CDD Supervisor L2 I want to perform Actions for CDD/ODD Cases as part of investigation from All Cases

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_cdd_supervisor"
    And I am on Main Menu

  Scenario: As a CDD Supervisor L2 I want to perform Actions for CDD - Customer Acceptance Cases as part of investigation from All Cases
    When I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field              | value                     |
      | Created Between To | /Today/                   |
      | Type/Sub-Type      | CDD - Customer Acceptance |
      | Status             | Ready for review          |
    And I select first not locked case link on All Cases page
    Then I assert that the screen ID of the page contains: "CDD__iCddCaseDetails_v41"
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    When I click "Submit Case for Final Review" key action button on CDD Alert Details page
    And I search and select user "*amlo_at*" on Assign Alert workflow
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "CDD__iCddCaseDetails_v41"
    Then I assert that status of the alert is "Final Review" on CDD Alert Details page
    When I click on Audit button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that elements are displayed on list table on Alert Audit Log page:
      | field        | value                        |
      | Comment      | test                         |
      | Performed By | Cdd Supervisor_AT            |
      | Action       | Submit Case for Final Review |
      | From Status  | Ready for review             |
      | To Status    | Final Review                 |
      | Reason       | Other                        |
    When I click on Case Details button on CDD Alert Details page
    Then I assert that alert is assigned to "Cdd Amlo_AT" on CDD Alert Details page
    And I log out

  Scenario: As a CDD Supervisor L2 I want to perform Actions for CDD - ODD Cases as part of investigation from All Cases
    When I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field              | value            |
      | Created Between To | /Today/          |
      | Type/Sub-Type      | CDD - ODD        |
      | Status             | Ready for review |
    And I select first not locked case link on All Cases page
    Then I assert that the screen ID of the page contains: "CDD__iCddTlCaseDetails"
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    When I click "Submit Case for Final Review" key action button on CDD Alert Details page
    And I search and select user "*amlo_at*" on Assign Alert workflow
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "CDD__iCddTlCaseDetails"
    Then I assert that status of the alert is "Final Review" on CDD Alert Details page
    When I click on Audit button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that elements are displayed on list table on Alert Audit Log page:
      | field        | value                        |
      | Comment      | test                         |
      | Performed By | Cdd Supervisor_AT            |
      | Action       | Submit Case for Final Review |
      | From Status  | Ready for review             |
      | To Status    | Final Review                 |
      | Reason       | Other                        |
    When I click on Case Details button on CDD Alert Details page
    Then I assert that alert is assigned to "Cdd Amlo_AT" on CDD Alert Details page
    And I log out

